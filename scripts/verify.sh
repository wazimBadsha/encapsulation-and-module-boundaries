#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

for command_name in python3 go cargo rustc javac java; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    printf 'Missing required tool: %s\n' "$command_name" >&2
    exit 1
  fi
done

echo "== Python: runtime attribute behavior and unit tests =="
PYTHONPATH="$ROOT/python" python3 -m unittest discover -s "$ROOT/python/tests" -v
PYTHONPATH="$ROOT/python" python3 "$ROOT/python/demo.py"

echo "== Go: package API and tests =="
(
  cd "$ROOT/go"
  go test ./...
  go run ./cmd/demo
)

echo "== Go: external package access must fail =="
mkdir -p "$TMP_DIR/go/account"
cp "$ROOT/go/go.mod" "$TMP_DIR/go.mod"
cp "$ROOT/go/account/account.go" "$TMP_DIR/go/account/account.go"
cp "$ROOT/go/negative/access.go.txt" "$TMP_DIR/main.go"
if (cd "$TMP_DIR" && go run . >"$TMP_DIR/go-negative.log" 2>&1); then
  echo "ERROR: Go unexpectedly allowed access to an unexported field." >&2
  exit 1
fi
if ! grep -Eqi "unexported field|balance undefined|no field or method balance" "$TMP_DIR/go-negative.log"; then
  cat "$TMP_DIR/go-negative.log" >&2
  echo "ERROR: Go failed for an unexpected reason." >&2
  exit 1
fi
echo "PASS: Go compiler rejected the unexported field selection."

echo "== Rust: module API and tests =="
(
  cd "$ROOT/rust"
  cargo test
  cargo run
)

echo "== Rust: private field access must fail =="
mkdir -p "$TMP_DIR/rust"
if rustc "$ROOT/rust/negative-access.rs" --crate-name negative_access --out-dir "$TMP_DIR/rust" >"$TMP_DIR/rust-negative.log" 2>&1; then
  echo "ERROR: Rust unexpectedly allowed access to a private field." >&2
  exit 1
fi
if ! grep -qi "private" "$TMP_DIR/rust-negative.log"; then
  cat "$TMP_DIR/rust-negative.log" >&2
  echo "ERROR: Rust failed for an unexpected reason." >&2
  exit 1
fi
echo "PASS: Rust compiler rejected the private field access."

echo "== Java: member API and demo =="
mkdir -p "$TMP_DIR/java/classes" "$TMP_DIR/java/negative"
find "$ROOT/java/src/main/java" -name '*.java' -print0 \
  | xargs -0 javac -d "$TMP_DIR/java/classes"
java -ea -cp "$TMP_DIR/java/classes" com.example.consumer.Demo

echo "== Java: private field access must fail =="
if javac -cp "$TMP_DIR/java/classes" -d "$TMP_DIR/java/negative" \
  "$ROOT/java/negative/Consumer.java" >"$TMP_DIR/java-negative.log" 2>&1; then
  echo "ERROR: Java unexpectedly allowed access to a private field." >&2
  exit 1
fi
if ! grep -qi "private access" "$TMP_DIR/java-negative.log"; then
  cat "$TMP_DIR/java-negative.log" >&2
  echo "ERROR: Java failed for an unexpected reason." >&2
  exit 1
fi
echo "PASS: Java compiler rejected the private field access."

echo "ALL CHECKS PASSED"

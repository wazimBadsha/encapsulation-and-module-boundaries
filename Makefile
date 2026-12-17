.PHONY: verify python go rust java

verify:
	./scripts/verify.sh

python:
	PYTHONPATH=python python3 -m unittest discover -s python/tests -v
	PYTHONPATH=python python3 python/demo.py

go:
	cd go && go test ./... && go run ./cmd/demo

rust:
	cd rust && cargo test && cargo run

java:
	@tmp=$$(mktemp -d); trap 'rm -rf "$$tmp"' EXIT; \
	mkdir -p "$$tmp/classes"; \
	find java/src/main/java -name '*.java' -print0 | xargs -0 javac -d "$$tmp/classes"; \
	java -ea -cp "$$tmp/classes" com.example.consumer.Demo

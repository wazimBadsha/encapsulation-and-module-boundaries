# Encapsulation and Module Boundaries

A small, executable comparison of how Python, Go, Rust, and Java express and enforce visibility boundaries.

The goal is not to rank languages. It is to make one architectural distinction concrete:

> A namespace tells us where a name lives. An access-control rule determines whether code at a particular boundary is allowed to name it.

## What this repository demonstrates

| Language | Boundary in this experiment | Enforcement |
| --- | --- | --- |
| Python | Module attributes | Conventional API design; ordinary module attributes remain accessible by name |
| Go | Package exports | Compiler rejects access to unexported identifiers from another package |
| Rust | Module visibility | Compiler checks visibility along the module path |
| Java | Class member access | Compiler checks access modifiers; Java modules can additionally export selected packages |

These mechanisms are not identical. They operate at different scopes and should not be described as interchangeable forms of “private.”

## Quick start

Run the examples from the repository root:

- Python: `python3 -m unittest discover -s python/tests -v` and `PYTHONPATH=python python3 python/demo.py`
- Go: `cd go && go test ./... && go run ./cmd/demo`
- Rust: `cd rust && cargo test && cargo run`
- Java: compile the sources under `java/src/main/java` and run `com.example.consumer.Demo` (see `scripts/verify.sh`).

Run the full verification script with:

~~~sh
./scripts/verify.sh
~~~

The script verifies positive examples and also checks that the deliberately invalid Go, Rust, and Java examples fail to compile. Those negative examples are kept outside the normal build inputs on purpose.

## What to look for

### Python

A module has its own namespace. Code can nevertheless read or assign a module attribute using ordinary attribute syntax, including an underscore-prefixed name. A leading underscore communicates “internal” by convention; it is not a runtime access-control boundary. `__all__` controls the names included by `from module import *`; it does not prevent explicit attribute access or explicit imports.

### Go

A package exposes identifiers whose names begin with a Unicode uppercase letter when declared at package level, or as a field or method name. Other identifiers are not exported. The compiler enforces that package boundary for importing packages. Code in the same package can still access unexported identifiers.

### Rust

Items are private by default (with language-defined exceptions). A private item is accessible from its current module and descendants; public visibility is also constrained by the visibility of ancestor modules. The compiler checks each use against these rules.

### Java

Java checks access to classes and members at compile time. The example uses a private field behind public methods. At the broader package/module level, a public top-level type in a non-exported package is not accessible to other modules; a module's `exports` directive declares packages available to consumers.

## Important limitations

- Visibility is not immutability. A private or unexported field can still be changed by code that is allowed to access it, and public methods can expose mutation.
- Visibility is not a complete security boundary against hostile code, reflection, unsafe facilities, native code, or privileged runtime mechanisms.
- A compiler-enforced boundary does not guarantee good architecture. Package/module design, dependency direction, tests, ownership, review, and CI remain important.
- Python is entirely capable of large systems. Its convention-oriented module API model can be complemented with type checking, linting, import-boundary rules, architecture tests, and review.
- The examples are intentionally small teaching examples, not production account or banking implementations.

## Research and evidence

The explanation and comparison are documented in:

- [Research notes](docs/research.md)
- [Claims, scope, and limitations](docs/claims-and-limitations.md)

Primary references are linked in those documents. The source audit for this initial version was performed on 18 December 2026.

## Repository layout

~~~text
python/     module attribute demonstration and tests
go/         package export demonstration and negative compile example
rust/       module privacy demonstration and negative compile example
java/       member access demonstration and negative compile example
docs/       source-backed research and claim boundaries
scripts/    one-command positive and negative verification
.github/    continuous integration
~~~

## License

MIT. See [LICENSE](LICENSE).

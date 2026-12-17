# Research notes

**Research snapshot:** 18 December 2026  
**Scope:** language-level visibility and access control at module, package, class, and module-system boundaries.

## Research question

When a language gives a module or package an internal namespace, does it also prevent unrelated code from naming implementation details across the intended boundary?

The answer depends on the language and on what boundary is being discussed. The word *private* is not a portable description of one identical mechanism.

## Findings by language

### Python: module namespace and convention-led API

The Python tutorial describes each module as having its own namespace, used as the global namespace for functions defined in that module. It also explicitly explains that a caller who knows the module attribute name can access a module global through ordinary attribute syntax such as **module.item**.

A leading underscore is a weak internal-use signal. PEP 8 describes **_name** as a convention and explicitly notes that Python does not make ordinary attributes truly private. The underscore affects wildcard imports; it does not stop explicit attribute access.

The module-level **__all__** variable defines which names are treated as public for wildcard imports and helps communicate the intended API. It is not an access-control rule: code can still explicitly access **module._internal_name** or explicitly import a named attribute.

This repository demonstrates the narrow runtime fact: a consumer can read and assign an underscore-prefixed module attribute. It does not claim that teams must accept that practice. Static analysis, linting, package structure, documented interfaces, import-linter rules, architecture tests, and review can add enforceable project-level constraints.

Primary references:

- [Python 3.14 tutorial: Modules](https://docs.python.org/3.14/tutorial/modules.html)
- [Python 3.14 reference: The import statement and public names](https://docs.python.org/3.14/reference/simple_stmts.html)
- [PEP 8: Naming conventions and public/internal interfaces](https://peps.python.org/pep-0008/)

### Go: package export visibility

Go programs are composed from packages. The language specification defines an identifier as exported when its first character is a Unicode uppercase letter and it is declared in the package block, or is a field or method name. Other identifiers are not exported.

An importing package can refer to exported identifiers from the imported package. It cannot directly select an unexported field or identifier. This is a compile-time boundary at the package API. It does not hide implementation details from other files in the same package: those files share the package's declarations and can use unexported identifiers.

The example uses an exported **Account** type with an unexported **balance** field and exported constructor/operations. The negative example is intentionally compiled separately and is expected to fail when it selects **balance** from another package.

Primary reference:

- [The Go Programming Language Specification: Exported identifiers and packages](https://go.dev/ref/spec#Exported_identifiers)

### Rust: module visibility and privacy

Rust has an explicit visibility system. Items are private by default, subject to documented language exceptions. A private item may be accessed from the module where it is defined and that module's descendants. An externally usable public item must also be reachable through public ancestor modules.

The compiler checks each use against the visibility rules. Rust therefore expresses a module hierarchy as an access-control boundary, rather than relying only on a naming convention.

The positive example exposes an **Account** type while leaving its state field private. The separate negative example tries to select that field from outside the defining module and is expected to fail compilation.

Primary reference:

- [The Rust Reference: Visibility and privacy](https://doc.rust-lang.org/reference/visibility-and-privacy.html)

### Java: member access, packages, and modules

The Java Language Specification describes access control as a static property that can be determined at compile time. Class and member declarations can use access modifiers; a declaration without an access modifier generally has package access. The example uses a **private** field and public methods to expose a controlled API.

Java's module system adds another level. A public top-level type is not accessible to other modules merely because it is public: it must belong to a package exported by its declaring module. The **exports** directive specifies packages made accessible to other modules. The **opens** directive is a distinct mechanism for runtime reflective access and should not be conflated with compile-time exports.

This repository's runnable Java example focuses on class-member access. The module-system behavior is documented here but is not represented as a second compiled module fixture in this initial teaching repository.

Primary references:

- [Java Language Specification, Java SE 26: §6.6 Access Control](https://docs.oracle.com/en/java/javase/26/docs/specs/jls/jls-6.html#jls-6.6)
- [Java Language Specification, Java SE 26: §7.7.2 Exported and Opened Packages](https://docs.oracle.com/en/java/javase/26/docs/specs/jls/jls-7.html#jls-7.7.2)

## Comparative interpretation

| Language | Boundary shown | What is enforced | What remains possible |
| --- | --- | --- | --- |
| Python | Module attribute | The module maintains its own namespace; conventions describe intended public API | Other code can name and assign ordinary module attributes |
| Go | Package export | Importing packages cannot select unexported identifiers | Files within the same package can use unexported identifiers |
| Rust | Module visibility | The compiler checks access according to module ancestry and visibility | Items remain usable within the visibility scope that owns them |
| Java | Class member / module package | The compiler checks access modifiers; modules control exported packages | Code permitted by the access rules can use the member; exported API still needs good design |

This is intentionally not a feature ranking. The access scopes differ. Go's unexported identifiers are package-scoped; Rust visibility follows a module hierarchy; Java combines member access and module exports; Python's leading underscore is a convention, not an access modifier.

## Validation boundaries

The documentation supports the language semantics described above. The sample programs test representative access outcomes. It does not prove that one language produces better architecture or team outcomes in every project. Those are empirical organizational questions and would require a different study design, such as repository-level coupling metrics, defect studies, or controlled developer experiments.

# Claims, scope, and limitations

This document keeps the public argument tied to what the language specifications actually establish.

## Supported claims

| Claim | Status | Scope / qualification |
| --- | --- | --- |
| Python modules have their own namespaces. | Supported | Namespace separation is not the same as enforced access control. |
| Python code can access ordinary module attributes with module attribute syntax. | Supported | This includes underscore-prefixed names when present. |
| A leading underscore in Python communicates non-public intent by convention. | Supported | It does not make an attribute inaccessible at runtime. |
| Python __all__ defines wildcard-import public names. | Supported | It is not a privacy or authorization mechanism. |
| Go uses capitalization to determine whether eligible identifiers are exported. | Supported | Export visibility is package-scoped; same-package code can use unexported names. |
| Rust checks visibility when items are used across module boundaries. | Supported | Privacy is relative to the defining module and descendants; public paths also require visible ancestors. |
| Java access control is checked as a static/compile-time property. | Supported | Exact access depends on type, member, package, subclass, and module context. |
| Java modules can restrict external access to public types by exporting selected packages. | Supported | exports and opens have different semantics. |

## Claims this repository does not make

- “Python has no namespaces.” False: Python modules have their own namespaces.
- “Python has no encapsulation at all.” Too broad. Python supports API design and object encapsulation patterns, but ordinary leading-underscore module attributes are not runtime-private.
- “Go makes fields private from every other file.” False: unexported fields are accessible within the same package.
- “Rust makes every private item inaccessible to the rest of its crate.” False: private items are accessible from their defining module and descendants; module ancestry matters.
- “Java's private means inaccessible in every imaginable circumstance.” The language defines access rules, while reflection and privileged mechanisms have separate rules and constraints.
- “Compiler-enforced visibility guarantees good architecture.” It does not. Dependency direction, API design, ownership boundaries, cohesion, and testing still matter.
- “Python cannot scale to large teams or large systems.” This comparison does not support that conclusion.
- “Private means immutable or secure.” Visibility does not itself guarantee either.

## Keep these concepts separate

**Namespace:** the naming environment in which identifiers live.

**Visibility/access control:** whether code at a particular source location is allowed to refer to an item.

**Encapsulation:** the design practice of exposing a deliberate interface while keeping implementation decisions behind it. Language visibility mechanisms can support this, but do not replace interface design.

**Immutability:** whether state can change. Private fields may still be mutable by permitted code.

**Security boundary:** a boundary intended to resist hostile actors. Ordinary language visibility is not, by itself, a complete sandbox or security boundary.

## Fair interpretation

The strongest defensible argument is not that a particular language is “better.” It is:

> When an architecture depends on internal boundaries, language-enforced visibility can make some accidental dependencies unrepresentable at compile time. In languages where a boundary is convention-led, teams can still establish enforcement through tooling, tests, packaging, and review—but those controls need to be configured and maintained.

The language feature is one layer of architectural governance, not the architecture itself.

# Swift Evolution Timeline (v1.0 – v6.4)

A chronological vertical timeline of **The Swift Programming Language** based on the [Official Document Revision History](https://docs.swift.org/latest/documentation/the-swift-programming-language/revisionhistory/), highlighting features **Added**, **Improved**, and **Deleted / Deprecated** in each release.

> **Legend:** `✦` **Added** &nbsp;|&nbsp; `⚡` **Improved** &nbsp;|&nbsp; `⊘` **Deleted / Deprecated**

<br>

### ● **Swift 6.4** &nbsp;·&nbsp; `2026-09-14`
│ *Body Macros, Raw Identifiers & Superclass Protocol Rules*
│
│ ✦ **Added**
│ - Body macros documentation in the *Attached Macros* section.
│ - Raw identifiers syntax and usage rules in the *Identifiers* section.
│ - Protocols with superclass requirements documented under *Class-Only Protocols*.
│
│ ⚡ **Improved**
│ - Clarified protocol composition and class-bound inheritance constraints.
│
│
### ● **Swift 6.3** &nbsp;·&nbsp; `2026-03-23`
│ *Language Refinements & Documentation Corrections*
│
│ ✦ **Added**
│ - Minor language additions and edge-case clarifications across core chapters.
│
│ ⚡ **Improved**
│ - Editorial corrections and accuracy improvements throughout *The Swift Programming Language*.
│
│
### ● **Swift 6.2.3** &nbsp;·&nbsp; `2025-12-12`
│ *Module Definition Exporting*
│
│ ✦ **Added**
│ - `export` section documenting how to export definitions to client modules.
│
│
### ● **Swift 6.2.1** &nbsp;·&nbsp; `2025-11-03`
│ *Integer Generic Parameters*
│
│ ✦ **Added**
│ - *Integer Generic Parameters* section covering generic parameters that carry a numeric value.
│
│ ⚡ **Improved**
│ - Guidance on choosing between integers and floating-point numbers in *The Basics*.
│
│
### ● **Swift 6.2** &nbsp;·&nbsp; `2025-09-15`
│ *Implicit Conformance, Isolation Controls & Memory Safety*
│
│ ✦ **Added**
│ - *Memory Safety* section detailing memory corruption and race issues Swift prevents.
│ - *Patterns* section covering the concise `if case` pattern-matching syntax.
│ - *Implicit Conformance to a Protocol* & *Implicit Constraints* sections for common protocols.
│ - Detailed `MainActor`, isolation, and global actors guidance in the *Concurrency* chapter.
│
│ ⚡ **Improved**
│ - Ability to suppress implicit protocol conformance when needed.
│
│
### ● **Swift 6.1** &nbsp;·&nbsp; `2025-03-31`
│ *Opaque Parameter Types & Availability Enhancements*
│
│ ✦ **Added**
│ - *Opaque Parameter Types* section explaining `some` as lightweight generic parameter syntax.
│ - `noasync` argument documentation in the `@available` attribute section.
│
│
### ● **Swift 6.0** &nbsp;·&nbsp; `2024-09-23`
│ *Strict Concurrency, Typed Throws & Package Access Control*
│
│ ✦ **Added**
│ - `@preconcurrency` section for migrating incrementally to strict concurrency checking.
│ - *Specifying the Error Type* (Typed Throws) for throwing errors of a concrete type.
│ - `package` access level in the *Access Control* chapter for multi-target Swift packages.
│
│ ⚡ **Improved**
│ - Macro-Expansion Expressions: any macro can now serve as a default parameter value.
│
│ ⊘ **Deleted / Deprecated**
│ - Data-race unsafe patterns flagged as compile-time errors under Swift 6 language mode.
│
│
### ● **Swift 5.10** &nbsp;·&nbsp; `2024-03-05`
│ *Nested Protocols & Full Data-Race Isolation*
│
│ ✦ **Added**
│ - Nested protocols documentation within the *Delegation* section.
│
│ ⚡ **Improved**
│ - Complete data-race safety enforcement across all concurrency boundaries.
│
│ ⊘ **Deleted / Deprecated**
│ - Deprecated `@UIApplicationMain` and `@NSApplicationMain` in favor of `@main`.
│
│
### ● **Swift 5.9.2** &nbsp;·&nbsp; `2023-12-11`
│ *Ownership Modifiers & Back Deployment*
│
│ ✦ **Added**
│ - `borrowing` and `consuming` ownership modifiers in *Parameter Modifiers*.
│ - `@backDeployed` attribute section for back-deploying APIs to older OS versions.
│ - Guide for implementing macros inside an existing Swift package.
│
│ ⚡ **Improved**
│ - Setting a constant's value after declaration in *Declaring Constants and Variables*.
│ - Expanded coverage of Tasks, Task Groups, and Task Cancellation.
│
│ ⊘ **Deleted / Deprecated**
│ - Conformance macros replaced by Extension macros in attached macro declarations.
│
│
### ● **Swift 5.9** &nbsp;·&nbsp; `2023-09-18`
│ *Compile-Time Macros, if/switch Expressions & visionOS*
│
│ ✦ **Added**
│ - *Macros* chapter introducing compile-time code generation (`#freestanding` and `@attached`).
│ - `if` and `switch` expressions for returning values directly from conditional branches.
│ - `visionOS` platform target added to `@available` and `#if os(...)` blocks.
│ - `buildPartialBlock(first:)` and `buildPartialBlock(accumulated:next:)` in Result Builders.
│
│ ⚡ **Improved**
│ - Expanded discussion of Optionals, Boxed Protocol Types, and *A Swift Tour* concurrency.
│
│
### ● **Swift 5.8** &nbsp;·&nbsp; `2023-03-30`
│ *Swift-DocC Adoption & Deferred Actions*
│
│ ✦ **Added**
│ - *Deferred Actions* section demonstrating `defer` outside of error-handling scopes.
│
│ ⚡ **Improved**
│ - Adopted **Swift-DocC** for official book publication and interactive navigation.
│
│
### ● **Swift 5.7** &nbsp;·&nbsp; `2022-09-12`
│ *Regex Literals, Sendable & Shorthand Optional Binding*
│
│ ✦ **Added**
│ - Regular Expression Literals (`/regex/`) for compile-time checked pattern matching.
│ - `Sendable` types, `@Sendable` closures, and `@unchecked Sendable` for safe concurrency.
│ - Shorthand `if let x` and `guard let x` optional unwrapping syntax.
│ - `#unavailable` condition for checking API unavailability.
│
│ ⚡ **Improved**
│ - Lightweight existential `any` and primary associated types ergonomics.
│
│
### ● **Swift 5.6** &nbsp;·&nbsp; `2022-03-14`
│ *Postfix #if Compilation & Visual Styling*
│
│ ✦ **Added**
│ - Support for `#if` conditional compilation around chained method calls and postfix expressions.
│
│ ⚡ **Improved**
│ - Refreshed visual styling of diagrams and figures across all chapters.
│
│
### ● **Swift 5.5** &nbsp;·&nbsp; `2021-09-20`
│ *Structured Concurrency: async/await, Tasks & Actors*
│
│ ✦ **Added**
│ - *Concurrency* chapter introducing `async`/`await`, `Task`, `TaskGroup`, and `AsyncSequence`.
│ - `actor` declarations and actor isolation to protect mutable state.
│
│ ⚡ **Improved**
│ - Identifiers starting with an underscore (`_`) clarified in *Lexical Structure*.
│
│
### ● **Swift 5.4** &nbsp;·&nbsp; `2021-04-26`
│ *Result Builders & Multiple Variadic Parameters*
│
│ ✦ **Added**
│ - Result Builders (`@resultBuilder`) powering declarative DSLs like SwiftUI.
│ - Implicit conversion of `in-out` parameters to unsafe pointers in function calls.
│
│ ⚡ **Improved**
│ - Functions and subscripts can now accept multiple variadic parameters.
│ - Implicit member expressions can now be chained together (e.g., `.default.bold`).
│
│
### ● **Swift 5.3** &nbsp;·&nbsp; `2020-09-16`
│ *Multiple Trailing Closures, @main & Contextual Where*
│
│ ✦ **Added**
│ - Multiple trailing closures syntax for cleaner multi-callback APIs.
│ - `@main` attribute for designating type-based program entry points.
│ - Contextual `where` clauses on generic declarations and extensions.
│ - Synthesized `Comparable` conformance for enumerations without raw values.
│ - Unowned optional references and `#filePath` literal expression.
│
│ ⚡ **Improved**
│ - Implicit `self` allowed in escaping closures when `self` is a value type or explicitly captured.
│ - `catch` clauses can match multiple comma-separated error patterns.
│ - `lazy` properties can now define `willSet` and `didSet` property observers.
│
│
### ● **Swift 5.2** &nbsp;·&nbsp; `2020-03-24`
│ *Callable Values (callAsFunction) & Key Path Expressions*
│
│ ✦ **Added**
│ - `callAsFunction` methods allowing instances of structs, classes, and enums to be called like functions.
│ - Passing Key Path expressions (`\Root.value`) directly as `(Root) -> Value` functions.
│
│ ⚡ **Improved**
│ - Subscripts now support parameters with default values.
│ - `Self` can be used in a broader set of class, struct, and enum contexts.
│
│
### ● **Swift 5.1** &nbsp;·&nbsp; `2019-09-10`
│ *Opaque Return Types (some), Property Wrappers & Module Stability*
│
│ ✦ **Added**
│ - Opaque Return Types (`some Protocol`) hiding concrete return types while preserving identity.
│ - Property Wrappers (`@propertyWrapper`) for reusable property storage behaviors.
│ - Implicit `return` in single-expression functions, getters, and closures.
│ - Synthesized memberwise initializers with default parameter values for structs.
│
│ ⚡ **Improved**
│ - Dynamic member lookup extended to key paths (`@dynamicMemberLookup`).
│
│
### ● **Swift 5.0** &nbsp;·&nbsp; `2019-03-25`
│ *ABI Stability, Raw Strings & @unknown default*
│
│ ✦ **Added**
│ - Extended String Delimiters (`#"..."#`) for raw strings without backslash escaping.
│ - `@unknown default` switch case attribute for handling future enum cases safely.
│ - Dynamic callable types (`@dynamicCallable`) for Python/JS interoperability.
│
│ ⚡ **Improved**
│ - **ABI Stability** on Apple platforms—Swift runtime embedded directly in the OS.
│ - Exclusive memory access enforced at runtime by default in release builds.
│
│
### ● **Swift 4.2** &nbsp;·&nbsp; `2018-09-17`
│ *CaseIterable, Dynamic Member Lookup & In-Place Randomness*
│
│ ✦ **Added**
│ - `CaseIterable` protocol with compiler-synthesized `allCases` collection.
│ - `@dynamicMemberLookup` attribute for dot-syntax subscripting.
│ - `#warning` and `#error` compile-time diagnostic directives.
│ - `@inlinable` and `@usableFromInline` attributes for cross-module optimization.
│
│ ⚡ **Improved**
│ - Unified, cryptographically secure random number generation APIs (`Int.random(in:)`).
│
│
### ● **Swift 4.0** &nbsp;·&nbsp; `2017-09-20`
│ *Codable, Multi-Line Strings, Key Paths & One-Sided Ranges*
│
│ ✦ **Added**
│ - Multi-line string literals (`"""..."""`).
│ - Smart Key-Path Expressions (`\Type.property`).
│ - One-sided ranges (`a...`, `...b`, `..<b`) and `String` as a `Collection` again.
│ - `canImport()` and `targetEnvironment()` conditional compilation checks.
│ - Protocol-oriented `Codable` (`Encodable` & `Decodable`) archival.
│
│ ⚡ **Improved**
│ - Exclusive access to memory model introduced in the *Memory Safety* chapter.
│ - `private` declarations accessible within extensions of the same type in the same file.
│
│
### ● **Swift 3.0** &nbsp;·&nbsp; `2016-09-13`
│ *Grand Renaming, Swift API Design Guidelines & Modern Syntax*
│
│ ✦ **Added**
│ - `fileprivate` and `open` access control levels.
│ - Error handling updates and `Never` uninhabited return type.
│ - Implicitly unwrapped optionals redesigned as `T?` with `@_autounwrapped` semantics.
│
│ ⚡ **Improved**
│ - Consistent first-argument labels across all Swift functions and methods.
│ - Modernized Grand Central Dispatch (GCD) and Core Graphics C-API imports.
│
│ ⊘ **Deleted / Deprecated**
│ - Removed `++` and `--` increment/decrement operators.
│ - Removed C-style `for (var i = 0; i < n; i++)` loops.
│ - Removed `var` in function parameters and tuple splat syntax in function calls.
│ - Removed currying function declaration syntax.
│
│
### ● **Swift 2.0 – 2.2** &nbsp;·&nbsp; `2015-09-16`
│ *Error Handling (do-try-catch), guard, Protocol Extensions & Open Source*
│
│ ✦ **Added**
│ - Native error handling with `ErrorType`, `throws`, `try`, `do-catch`, and `defer`.
│ - `guard` early-exit statement and `#available` API availability checking.
│ - Protocol Extensions enabling Protocol-Oriented Programming (POP).
│ - `#selector` expression (Swift 2.2) replacing stringly-typed selectors.
│
│ ⚡ **Improved**
│ - Swift became open source (December 2015) with Linux support.
│ - `println()` unified into `print()`.
│
│ ⊘ **Deleted / Deprecated**
│ - Deprecated `++`, `--`, and C-style `for` loops in Swift 2.2 ahead of Swift 3 removal.
│ - Removed `do-while` loop in favor of `repeat-while`.
│
│
### ● **Swift 1.0 – 1.2** &nbsp;·&nbsp; `2014-09-09`
│ *Genesis Release: Optionals, ARC, Generics & Native Set*
│
│ ✦ **Added**
│ - Initial Swift 1.0 release with type safety, Optionals, ARC, Closures, and Generics.
│ - Native `Set` collection type and `if let` pyramid-of-doom flattening (Swift 1.2).
│ - `as!` failable downcast operator and `@noescape` closure attribute (Swift 1.2).
│
│ ⚡ **Improved**
│ - Incremental compilation and faster `String` bridging in Swift 1.2.
│
│ ⊘ **Deleted / Deprecated**
│ - Removed implicit `NSString` to `String` bridging in Swift 1.2 (explicit `as` required).

# Changelog

All notable changes to this project will be documented in this file.
## [0.3.7] - 2026-12-14
### Fixed
- `missing` and `missing_some` now resolve dotted keys and array indexes (`"user.name"`, `"tags.1"`) like `var`. `missing_some` only checked top-level keys, and `missing` reported keys holding an object or array as missing.
- `substr` returns `""` when a negative length removes the whole rest of the string, instead of wrapping around (`["jsonlogic", 0, -10]` gave `"jsonlogi"`).
- `cat` prints whole numbers from arithmetic without `.0` (`"Total: 3"`, not `"Total: 3.0"`).

## [0.3.6] - 2026-03-06
### Changed
- Optimizes instantiation of scope stack for improved performance.
- Refactors min/max operations for improved performance.

## [0.3.5] - 2026-03-06
### Changed
- Reduces object allocations further in hot paths (iterator index tracking, early-exit via throw/catch, inline nil-wrapping, scope push simplification) for an additional ~12–18% throughput improvement over 0.3.4.
- Symbol values are now coerced to String before comparisons (`==`, `===`, `!=`, `!==`, `<`, `>`, `<=`, `>=`, `in`), so Ruby Symbol data round-trips cleanly through JSONLogic rules.

## [0.3.4] - 2026-03-06
### Changed
- Reduces object allocations in hot paths for improved performance.

## [0.3.3] - 2026-03-06
### Changed
- Refactors internal architecture to lookup operations with a helper instead of running a normalization pass before calculations, thus improving performance a lot.
- Removes double op lookup on engine.rb

### Added
- Includes `Utils::HashFetch` to allow fetching with any key type

## [0.3.2] - 2026-02-28
### Changed
- Refactors scope stack as an array of arrays in order to improve performance

## [0.3.1] - 2026-02-23
### Changed
- Removes operations validation pass for optimization purposes.
- Refactors Truthiness module for case/when in order to improve performance.

### Added
- Adds `Utils::DataHash` to differentiate context objects from rule objects allowing operation validity on the fly.

## [0.3.0] - 2026-02-21
### Changed
- Refactors internal architecture to improve performance by removing instantiation of operations.

## [0.2.16] - 2026-02-21
### Changed
- Removed simple delegator to check indifferent access in favour of key transformation . This improves performance and reduces memory usage.
- Removes instantiation of engine in favor of static evaluation to improve performance & memory usage.

## [0.2.15] - 2026-02-20
### Changed
- Refactors operation solvers to improve performance.
- Includes frozen string literals to optimize string handling.
- Stops relying in compat tables as a measure of validity.

## [0.2.14] - 2026-02-14
### Fixed
- `max`/`min` operators no longer incorrectly expand arrays from operations inside array wrapper.

## [0.2.13] - 2026-02-09
### Changed
- Empty objects `{}` are now falsy (previously truthy). This aligns with the official JSONLogic spec.
- Official tests now pass 100% (601/601).

## [0.2.12] - 2026-02-09
### Changed
- Fixes access error in var when value is false (previously returned nil due to bug).

## [0.2.11] - 2026-02-09
### Changed
- Removes monkey patches in favour of isolated modules.

### Added
- Supports hashes with string or symbol access indifferently (e.g. `{"a" => 1}` can be accessed with `:a` or `"a"`).

## [0.2.9] - 2026-02-08
### Added
- New specific error classes: `Errors::InvalidArguments`, `Errors::NotANumber`, `Errors::UnknownOperator`
  - All inherit from `Errors::Base`, so existing `rescue Errors::Base` will continue to work
### Changed
- Refactors max/min operators to use shared MinMaxCollection module
- Eliminates code duplication between max.rb and min.rb

## [0.2.8] - 2026-02-07
### Changed
- Improves error handling in try/throw/reduce operators
- Fixes error propagation in iterators (map/filter/all/some/none)
- Compatibility improved from 98.3% to 99.7%

## [0.2.7] - 2026-02-05
### Changed
- Refactors internal architecture to always enable lazy loading
- Improves compatibility of arithmetic operators
- Improves compatibility of logical operators

## [0.2.6] - 2026-02-02
### Changed
- Fixes bug with iterable when rules are empty

## [0.2.5] - 2026-02-02
### Changed
- Improves compatibility of Iterative operations

## [0.2.4] - 2026-02-02
### Changed
- Improves compatibility of addition operator
- Fixed bug when attempting to evaluate empty rules.

## [0.2.3] - 2026-02-02
### Changed
- Improves compatibility of multiplication operator

## [0.2.2] - 2026-02-02
### Changed
- Improves compatibility of modulo operator

## [0.2.1] - 2026-02-02
### Changed
- Improves compatibility of subtraction operator

## [0.2.0] - 2026-02-02
### Changed
- Improves compatibility of division operator

## [0.1.9] - 2026-02-02
### Added
- Adds support for `preserve` operator.
- Adds support for division with only one argument.
### Changed
- Throws error when division receives no arguments

## [0.1.8] - 2026-02-01
### Changed
- Removes debug prints.

## [0.1.7] - 2026-02-01
### Added
- Adds support for `try` and `throw` operators.
- Introduces context mechanism to allow other operations to leverage context data.
### Changed
- Refactors internal architecture to support context-aware operations.
- Returns to recursive approach as it is easier to develop this way
- If now handles rules calculation lazily

## [0.1.6] - 2026-01-25
### Added
- Improve CI support for Ruby 4.0 (no runtime changes).
- Adds GitHub Actions CI workflow for Ruby 4.0.

## [0.1.5] - 2026-01-25
### Changed
- Improve RubyGems gem description (no runtime changes).

## [0.1.4] - 2026-01-25
### Changed
- Improve RubyGems metadata and gem description (no runtime changes).
- Improves README md

## [0.1.3]
### Added
- Adds Support for `val`, `exists` and `??` operators.

## [0.1.0]
- Initial release with support for legacy JSON Logic operators.

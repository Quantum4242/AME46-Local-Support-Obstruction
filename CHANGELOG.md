# Changelog

## 0.1.0 — 2026-12-02

- Initial release candidate.
- Adds the Type-B twelve-point residual support pattern.
- Adds the exact integer projection-weight certificate.
- Adds a standard-library Python verifier and generated JSON result.
- Adds Lean 4/Mathlib formalization source and GitHub Actions workflow.
- Adds English and Chinese LaTeX manuscripts and compiled PDFs.
- Explicitly excludes any claim that the global AME(4,6) support lower bound has improved to 44.

## 0.1.1 — 2026-12-02

- Repaired the Lean finite-type enumeration and explicit admissibility decision procedure.
- Replaced finite native evaluation with kernel reduction using `decide +kernel`.
- Added the correctly located Lean GitHub Actions workflow and reproducible Lake manifest setup.
- Verified the Lean project with Lean 4.36.0 / Mathlib v4.36.0.
- Passed the axiom audit: 123 declarations under `AME46`, all within the allowlist `propext, Classical.choice, Quot.sound`.
- Passed the exact-integer Python CI check.
- Clarified that the verified result is the Type-B local obstruction only, not a global AME(4,6) support lower bound.

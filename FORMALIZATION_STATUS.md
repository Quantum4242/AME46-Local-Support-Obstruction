# Formalization status

The Lean 4 source is provided in `formalization/AME46/TypeB.lean`.

It is intended to prove the finite local statement:

> For the explicitly listed residual pattern `S_B`, there is no family of 30 four-tuples whose projection onto each of the six coordinate pairs is a bijection onto the complement of the corresponding residual projection.

The formalization uses exact integer weights and finite decidable checks. It does **not** formalize the derivation of the projection-system hypothesis from the full AME tensor equations, nor any classification of all possible 42-term supports.

**Build status at package creation:** not run in this environment, because a Lean/Mathlib toolchain was not installed in the file-generation runtime. The GitHub Actions workflow is included to run the build after upload. Until that CI run succeeds, call this a Lean source candidate, not a completed formal verification.

After a successful build, inspect the `#print axioms` output at the end of `TypeB.lean`. Do not remove the scope warning or upgrade the result to a global support theorem.

# Formalization status

<badge>Lean build and axiom audit passed</badge>

The Lean 4 source is provided in `formalization/AME46/TypeB.lean`.

It proves the finite local statement:

> For the explicitly listed residual pattern `S_B`, there is no family of 30 four-tuples whose projection onto each of the six coordinate pairs is a bijection onto the complement of the corresponding residual projection.

## Verification record

- **Commit:** `1bed7254d991743735843289fe8422dfa9374d47`
- **Lean:** 4.36.0
- **Mathlib:** v4.36.0
- **GitHub Actions:** [Lean build and axiom audit](https://github.com/Quantum4242/AME46-Local-Support-Obstruction/actions/runs/46867499040)
- **Build:** passed; Lake reported 18,254 jobs completed successfully.
- **Axiom audit:** passed; 123 declarations under `AME46` were audited and all dependencies were within the explicit allowlist `propext, Classical.choice, Quot.sound`.
- **Exact integer certificate:** [Python verification passed](https://github.com/Quantum4242/AME46-Local-Support-Obstruction/actions/runs/46867499133).

The five central declarations printed by Lean were:

- `AME46.forbidden_projection_card`
- `AME46.candidate_card`
- `AME46.totalWeight_nonnegative`
- `AME46.available_weight_sum_eq`
- `AME46.no_officer_system`

Each depends only on `propext`, `Classical.choice`, and `Quot.sound`. The audit did not permit `sorryAx`, and the run passed. The finite certificates use `decide +kernel`, not `native_decide`.

## Scope limitation

This formalization does **not** formalize the derivation of the projection-system hypothesis from the full AME tensor equations, nor any classification of all possible 42-term supports. It excludes one explicitly listed Type-B residual pattern under the stated 30-officer projection conditions. It does not prove a global AME(4,6) support lower bound of 44.

The successful CI verifies the Lean formalization of this local obstruction only. It does not enlarge the scope of the mathematical result.

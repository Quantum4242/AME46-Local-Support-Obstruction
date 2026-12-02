import Mathlib

/-!
# Exact local obstruction for a 12-point support pattern in AME(4,6)

This file formalizes only the Type-B local projection obstruction.  It does
not formalize the proposed global classification of all 42-term cases and
therefore does not prove an AME(4,6) support lower bound of 44.

All certificate calculations are over `Int` and finite types.
-/

open scoped BigOperators

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace AME46

/-- The six unordered coordinate pairs of a four-tuple. -/
inductive PairIndex
  | p12 | p13 | p14 | p23 | p24 | p34
  deriving DecidableEq

/-- Explicit enumeration of the six coordinate pairs. -/
def pairIndexEquiv : Fin 6 ≃ PairIndex where
  toFun := fun i =>
    match i.val with
    | 0 => .p12
    | 1 => .p13
    | 2 => .p14
    | 3 => .p23
    | 4 => .p24
    | _ => .p34
  invFun := fun p =>
    match p with
    | .p12 => 0
    | .p13 => 1
    | .p14 => 2
    | .p23 => 3
    | .p24 => 4
    | .p34 => 5
  left_inv := by
    intro i
    fin_cases i <;> rfl
  right_inv := by
    intro p
    cases p <;> rfl

instance : Fintype PairIndex := Fintype.ofEquiv (Fin 6) pairIndexEquiv

abbrev Symbol := Fin 6
abbrev Pair := Symbol × Symbol

/-- A four-symbol word over the alphabet `Fin 6`. -/
structure Quad where
  a : Symbol
  b : Symbol
  c : Symbol
  d : Symbol
  deriving DecidableEq, Fintype

/-- Projection of a four-tuple to one of its six coordinate pairs. -/
def project (p : PairIndex) (x : Quad) : Pair :=
  match p with
  | .p12 => (x.a, x.b)
  | .p13 => (x.a, x.c)
  | .p14 => (x.a, x.d)
  | .p23 => (x.b, x.c)
  | .p24 => (x.b, x.d)
  | .p34 => (x.c, x.d)

/-- The specified 12-point residual support pattern. -/
def q (a b c d : Symbol) : Quad := ⟨a, b, c, d⟩

def supportB : Finset Quad :=
  { q 0 0 0 0, q 0 0 0 1,
    q 0 1 1 0, q 0 1 1 1,
    q 1 0 2 0, q 1 0 2 1,
    q 1 2 1 0, q 1 2 1 1,
    q 2 1 2 0, q 2 1 2 1,
    q 2 2 0 0, q 2 2 0 1 }

/-- Pair projections occupied by the residual support. -/
def forbidden (p : PairIndex) : Finset Pair :=
  supportB.image (project p)

/-- The 30 pair labels not used by the residual support. -/
def available (p : PairIndex) : Finset Pair :=
  Finset.univ.filter (fun z => z ∉ forbidden p)

/-- The allowed labels, viewed as a set, are exactly the available finset. -/
def allowedSet (p : PairIndex) : Set Pair :=
  (available p : Set Pair)

abbrev AllowedPair (p : PairIndex) := {z : Pair // z ∈ allowedSet p}

/-- Give the allowed-pair subtype the exact finite enumeration from its finset. -/
instance allowedPairFintype (p : PairIndex) : Fintype (AllowedPair p) :=
  Fintype.ofFinset (available p) (by
    intro z
    rfl)

/-- Integer weights on five of the six coordinate-pair projections. -/
def pairWeight (p : PairIndex) (z : Pair) : Int :=
  match p with
  | .p12 =>
      if 3 ≤ z.1.val ∧ 3 ≤ z.2.val ∧ z.2.val ≤ 4 then 1
      else if z.1.val ≤ 2 ∧ z.2.val = 5 then -1
      else 0
  | .p13 =>
      if (z.1.val = 0 ∧ z.2.val = 2) ∨
         (z.1.val = 1 ∧ z.2.val = 0) ∨
         (z.1.val = 2 ∧ z.2.val = 1) then 1 else 0
  | .p14 => 0
  | .p23 =>
      if 3 ≤ z.1.val ∧ z.1.val ≤ 4 ∧ z.2.val ≤ 2 then -1
      else if z.1.val = 5 ∧ 3 ≤ z.2.val then 1
      else 0
  | .p24 =>
      if 3 ≤ z.1.val ∧ z.2.val = 0 then -1 else 0
  | .p34 =>
      if 3 ≤ z.1.val ∧ z.2.val = 1 then -1 else 0

/-- The total integer weight of a four-tuple. -/
def totalWeight (x : Quad) : Int :=
  ∑ p : PairIndex, pairWeight p (project p x)

/-- A four-tuple avoids every forbidden pair projection.
    Written as six explicit clauses so its decision procedure is transparent. -/
def admissible (x : Quad) : Prop :=
  project .p12 x ∈ available .p12 ∧
  project .p13 x ∈ available .p13 ∧
  project .p14 x ∈ available .p14 ∧
  project .p23 x ∈ available .p23 ∧
  project .p24 x ∈ available .p24 ∧
  project .p34 x ∈ available .p34

/-- The six explicit finite tests make admissibility decidable by computation. -/
instance : DecidablePred admissible := by
  intro x
  unfold admissible
  infer_instance

/-- The set of all admissible four-tuples. -/
def candidates : Finset Quad :=
  Finset.univ.filter admissible

/-- The sum of the weights over all available pair labels. -/
def availableWeightSum : Int :=
  ∑ p : PairIndex, ∑ z : AllowedPair p, pairWeight p z.val

/-- Every one of the six residual pair projections has size six. -/
theorem forbidden_projection_card :
    ∀ p : PairIndex, (forbidden p).card = 6 := by
  decide +kernel

/-- Consequently, every available pair-projection set has size thirty. -/
theorem available_projection_card :
    ∀ p : PairIndex, (available p).card = 30 := by
  decide +kernel

/-- The admissible four-tuples are exactly 606 in number. -/
theorem candidate_card : candidates.card = 606 := by
  decide +kernel

/-- Among admissible tuples, the weight is zero 486 times and one 120 times. -/
theorem candidate_weight_distribution :
    (candidates.filter (fun x => totalWeight x = 0)).card = 486 ∧
    (candidates.filter (fun x => totalWeight x = 1)).card = 120 := by
  decide +kernel

/-- The pointwise non-negativity certificate: W(x) is nonnegative
    whenever all six pair projections avoid the residual support. -/
theorem totalWeight_nonnegative :
    ∀ x : Quad, admissible x → 0 ≤ totalWeight x := by
  decide +kernel

/-- Summing each pair weight over its 30 available labels gives -3 in total. -/
theorem available_weight_sum_eq : availableWeightSum = -3 := by
  decide +kernel

/-- A hypothetical family of 30 officers whose six pair projections each
    biject onto the available 30 labels. -/
structure OfficerSystem where
  officer : Fin 30 → Quad
  projection : ∀ p : PairIndex, Fin 30 ≃ AllowedPair p
  projection_spec : ∀ (p : PairIndex) (k : Fin 30),
    (projection p k).val = project p (officer k)

/-- The Type-B support pattern cannot coexist with 30 officers whose six
    pair projections biject onto the complements of the six residual
    projection sets. -/
theorem no_officer_system : ¬ Nonempty OfficerSystem := by
  rintro ⟨O⟩
  have hnonneg :
      0 ≤ ∑ k : Fin 30, totalWeight (O.officer k) := by
    apply Finset.sum_nonneg
    intro k hk
    apply totalWeight_nonnegative
    exact ⟨
      (by
        rw [← O.projection_spec .p12 k]
        exact (O.projection .p12 k).property),
      (by
        rw [← O.projection_spec .p13 k]
        exact (O.projection .p13 k).property),
      (by
        rw [← O.projection_spec .p14 k]
        exact (O.projection .p14 k).property),
      (by
        rw [← O.projection_spec .p23 k]
        exact (O.projection .p23 k).property),
      (by
        rw [← O.projection_spec .p24 k]
        exact (O.projection .p24 k).property),
      (by
        rw [← O.projection_spec .p34 k]
        exact (O.projection .p34 k).property)⟩
  have hsum :
      (∑ k : Fin 30, totalWeight (O.officer k)) = availableWeightSum := by
    calc
      (∑ k : Fin 30, totalWeight (O.officer k))
          = ∑ p : PairIndex, ∑ k : Fin 30,
              pairWeight p (project p (O.officer k)) := by
                simp only [totalWeight]
                conv_lhs => rw [Finset.sum_comm]
      _ = ∑ p : PairIndex, ∑ z : AllowedPair p,
              pairWeight p z.val := by
                apply Finset.sum_congr rfl
                intro p hp
                let e := O.projection p
                calc
                  (∑ k : Fin 30, pairWeight p (project p (O.officer k)))
                      = ∑ k : Fin 30, pairWeight p (e k).val := by
                          apply Finset.sum_congr rfl
                          intro k hk
                          rw [← O.projection_spec p k]
                  _ = ∑ z : AllowedPair p, pairWeight p z.val := by
                        exact e.sum_comp (fun z => pairWeight p z.val)
      _ = availableWeightSum := rfl
  have hsum' :
      (∑ k : Fin 30, totalWeight (O.officer k)) = -3 :=
    hsum.trans available_weight_sum_eq
  rw [hsum'] at hnonneg
  norm_num at hnonneg

#print axioms forbidden_projection_card
#print axioms candidate_card
#print axioms totalWeight_nonnegative
#print axioms available_weight_sum_eq
#print axioms no_officer_system

end AME46

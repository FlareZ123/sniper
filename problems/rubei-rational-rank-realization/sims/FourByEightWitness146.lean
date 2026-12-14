import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

/-!
Literal rational rank-three witness for the integer-endpoint unit-width
4 by 8 box in unit-width-four-by-eight-agent146.md, blob
b359e7311f775d49111d27bd0739a219933bea16.

All scalar arithmetic is in Rat. Rank at most r is expressed by an explicit
r-term matrix factorization. The lower bound is an exact nonzero 3-minor;
its incompatibility with every two-term factorization is proved algebraically.
No assertion of the separate real-rank-two exclusion is made in this module.
-/

namespace Agent146FourByEightWitness

def q : Rat := 161803 / 100000

def lower (i : Fin 4) (j : Fin 8) : Rat :=
  match i.val, j.val with
  | 0, 0 => 999
  | 0, 1 => 1000
  | 0, 2 => -1
  | 0, 3 => 0
  | 0, 4 => -619
  | 0, 5 => -619
  | 0, 6 => 1000
  | 0, 7 => 999
  | 1, 0 => -1
  | 1, 1 => 0
  | 1, 2 => 999
  | 1, 3 => 1000
  | 1, 4 => 1000
  | 1, 5 => 999
  | 1, 6 => -619
  | 1, 7 => -619
  | 2, 0 => 1618
  | 2, 1 => 1618
  | 2, 2 => 1000
  | 2, 3 => 999
  | 2, 4 => 0
  | 2, 5 => -1
  | 2, 6 => 999
  | 2, 7 => 1000
  | 3, 0 => 1000
  | 3, 1 => 999
  | 3, 2 => 1618
  | 3, 3 => 1618
  | 3, 4 => 999
  | 3, 5 => 1000
  | 3, 6 => 0
  | 3, 7 => -1
  | _, _ => 0

def raw (i j : Nat) : Rat :=
  match i, j with
  | 0, 0 => 1
  | 0, 1 => 0
  | 0, 2 => -1 / q
  | 0, 3 => 1
  | 1, 0 => 0
  | 1, 1 => 1
  | 1, 2 => 1
  | 1, 3 => 1 - q
  | 2, 0 => q
  | 2, 1 => 1
  | 2, 2 => 0
  | 2, 3 => 1
  | 3, 0 => 1
  | 3, 1 => 1 + 1 / q
  | 3, 2 => 1
  | 3, 3 => 0
  | _, _ => 0

def witness (i : Fin 4) (j : Fin 8) : Rat :=
  1000 * raw i.val (j.val / 2)

def InUnitBox (M : Fin 4 → Fin 8 → Rat) : Prop :=
  ∀ i j, lower i j ≤ M i j ∧ M i j ≤ lower i j + 1

theorem literal_widths_one (i : Fin 4) (j : Fin 8) :
    (lower i j + 1) - lower i j = 1 := by
  grind

theorem witness_mem : InUnitBox witness := by
  unfold InUnitBox
  decide +kernel

theorem duplicated_columns (i : Fin 4) (j : Fin 4) :
    witness i ⟨2 * j.val, by omega⟩ =
      witness i ⟨2 * j.val + 1, by omega⟩ := by
  change 1000 * raw i.val (2 * j.val / 2) =
    1000 * raw i.val ((2 * j.val + 1) / 2)
  exact congrArg (fun n => (1000 : Rat) * raw i.val n) (by omega)

theorem row_relation : ∀ j : Fin 8,
    witness 2 j = q * witness 0 j + witness 1 j := by
  decide +kernel

def leftThree (i : Fin 4) (k : Fin 3) : Rat :=
  match i.val, k.val with
  | 0, 0 => 1
  | 1, 1 => 1
  | 2, 0 => q
  | 2, 1 => 1
  | 3, 2 => 1
  | _, _ => 0

def rightThree (k : Fin 3) (j : Fin 8) : Rat :=
  match k.val with
  | 0 => witness 0 j
  | 1 => witness 1 j
  | _ => witness 3 j

theorem factorization_three : ∀ i : Fin 4, ∀ j : Fin 8,
    witness i j =
      leftThree i 0 * rightThree 0 j +
      leftThree i 1 * rightThree 1 j +
      leftThree i 2 * rightThree 2 j := by
  decide +kernel

def FactorsThroughThree (M : Fin 4 → Fin 8 → Rat) : Prop :=
  ∃ L : Fin 4 → Fin 3 → Rat, ∃ R : Fin 3 → Fin 8 → Rat,
    ∀ i j, M i j = L i 0 * R 0 j + L i 1 * R 1 j + L i 2 * R 2 j

def FactorsThroughTwo (M : Fin 4 → Fin 8 → Rat) : Prop :=
  ∃ L : Fin 4 → Fin 2 → Rat, ∃ R : Fin 2 → Fin 8 → Rat,
    ∀ i j, M i j = L i 0 * R 0 j + L i 1 * R 1 j

theorem witness_rank_le_three : FactorsThroughThree witness :=
  ⟨leftThree, rightThree, factorization_three⟩

def det3 {K : Type} [Lean.Grind.Field K]
    (a b c d e f g h i : K) : K :=
  a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)

def selectedMinor (M : Fin 4 → Fin 8 → Rat) : Rat :=
  det3 (M 0 0) (M 0 2) (M 0 6)
    (M 1 0) (M 1 2) (M 1 6)
    (M 3 0) (M 3 2) (M 3 6)

theorem selected_minor_value :
    selectedMinor witness = (-891910000 : Rat) / 161803 := by
  decide +kernel

theorem selected_minor_nonzero : selectedMinor witness ≠ 0 := by
  decide +kernel

theorem det3_of_two_factors {K : Type} [Lean.Grind.Field K]
    (a0 a1 b0 b1 c0 c1 r0 r1 s0 s1 t0 t1 : K) :
    det3
      (a0*r0+a1*r1) (a0*s0+a1*s1) (a0*t0+a1*t1)
      (b0*r0+b1*r1) (b0*s0+b1*s1) (b0*t0+b1*t1)
      (c0*r0+c1*r1) (c0*s0+c1*s1) (c0*t0+c1*t1) = 0 := by
  unfold det3
  grind

theorem witness_not_rank_le_two : ¬ FactorsThroughTwo witness := by
  intro h
  obtain ⟨L, R, h⟩ := h
  apply selected_minor_nonzero
  unfold selectedMinor
  rw [h 0 0, h 0 2, h 0 6, h 1 0, h 1 2, h 1 6,
    h 3 0, h 3 2, h 3 6]
  exact det3_of_two_factors
    (L 0 0) (L 0 1) (L 1 0) (L 1 1) (L 3 0) (L 3 1)
    (R 0 0) (R 1 0) (R 0 2) (R 1 2) (R 0 6) (R 1 6)

theorem rational_rank_three_in_unit_box :
    InUnitBox witness ∧ FactorsThroughThree witness ∧
      ¬ FactorsThroughTwo witness :=
  ⟨witness_mem, witness_rank_le_three, witness_not_rank_le_two⟩

end Agent146FourByEightWitness

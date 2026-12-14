import PositiveWidthNoRat146

/-! Existence certificates for the literal positive-width interval matrix.
All computations and proofs are checked by Lean's kernel. -/
namespace PositiveWidth6

def rationalWitness (i j : Fin 6) : Rat :=
  match i.val, j.val with
  | 0,0 => 79/100
  | 0,_ => 1
  | _,0 => 1
  | 1,1 => 1
  | 1,2 => -1
  | 1,3 => -379/21
  | 1,4 => 4111/364
  | 1,5 => -74597/18928
  | 2,1 => 221/179
  | 2,2 => 1
  | 2,3 => -1
  | 2,4 => 127/52
  | 2,5 => 1771/2704
  | 3,1 => 38236/32041
  | 3,2 => 116/179
  | 3,3 => -4
  | 3,4 => 4
  | 3,5 => -2/13
  | 4,1 => 135092/96123
  | 4,2 => 3956/1611
  | 4,3 => 308/27
  | 4,4 => -4
  | 4,5 => 4
  | 5,1 => 8/7
  | 5,2 => 1052/4833
  | 5,3 => -4348/567
  | 5,4 => 124/21
  | 5,5 => -8/7
  | _,_ => 0

theorem rationalWitness_in_box : InBox6 rationalWitness := by
  unfold InBox6
  decide +kernel

def det4Six (M : Mat6) (i j k l a b c d : Fin 6) : Rat :=
  M i a * det3Six M j k l b c d -
  M i b * det3Six M j k l a c d +
  M i c * det3Six M j k l a b d -
  M i d * det3Six M j k l a b c

def RankLE3Six (M : Mat6) : Prop :=
  ∀ i j k l a b c d : Fin 6, det4Six M i j k l a b c d = 0

def rowCoeff0 (i : Fin 6) : Rat :=
  match i.val with
  | 0 => 1
  | 2 => 200/179
  | 3 => 29500/32041
  | 4 => 556700/288369
  | _ => 0

def rowCoeff1 (i : Fin 6) : Rat :=
  match i.val with
  | 1 => 1
  | 2 => 21/179
  | 3 => 8736/32041
  | 4 => -151424/288369
  | _ => 0

def rowCoeff5 (i : Fin 6) : Rat := if i=5 then 1 else 0

theorem rationalWitness_three_factorization : ∀ i j : Fin 6,
    rationalWitness i j =
      rowCoeff0 i * rationalWitness 0 j +
      rowCoeff1 i * rationalWitness 1 j +
      rowCoeff5 i * rationalWitness 5 j := by
  decide +kernel

set_option maxHeartbeats 0 in
theorem three_factor_minors_zero (M : Mat6)
    (u v w r s t : Fin 6 → Rat)
    (h : ∀ i j, M i j = u i*r j + v i*s j + w i*t j) :
    RankLE3Six M := by
  intro i j k l a b c d
  simp only [det4Six, det3Six, h]
  grind

theorem rationalWitness_all_four_minors_zero : RankLE3Six rationalWitness :=
  three_factor_minors_zero rationalWitness rowCoeff0 rowCoeff1 rowCoeff5
    (rationalWitness 0) (rationalWitness 1) (rationalWitness 5)
    rationalWitness_three_factorization

theorem rationalWitness_three_minor :
    det3Six rationalWitness 0 1 5 0 1 2 = 1/281925 := by
  decide +kernel

theorem rationalWitness_three_minor_nonzero :
    det3Six rationalWitness 0 1 5 0 1 2 ≠ 0 := by
  decide +kernel

-- Exact rank three in the ordinary minor characterization over a field.
theorem rational_exact_rank_three_exists :
    ∃ M : Mat6, InBox6 M ∧ RankLE3Six M ∧
      det3Six M 0 1 5 0 1 2 ≠ 0 :=
  ⟨rationalWitness, rationalWitness_in_box,
    rationalWitness_all_four_minors_zero, rationalWitness_three_minor_nonzero⟩

theorem rational_minimum_rank_three :
    (∃ M : Mat6, InBox6 M ∧ RankLE3Six M ∧
      det3Six M 0 1 5 0 1 2 ≠ 0) ∧
    (∀ M : Mat6, InBox6 M → RankLE2Six M → False) :=
  ⟨rational_exact_rank_three_exists, no_rational_rank_two_completion⟩

#print axioms rationalWitness_in_box
#print axioms rationalWitness_three_factorization
#print axioms three_factor_minors_zero
#print axioms rationalWitness_all_four_minors_zero
#print axioms rationalWitness_three_minor
#print axioms rational_exact_rank_three_exists
#print axioms rational_minimum_rank_three


/-! Conditional real-side theorem over an arbitrary ordered field.
No real numbers are axiomatized here. For any field element s with s*s=10
and 79/25<s<317/100, the literal radical matrix belongs to the field
interpretation of the rational box and has rank exactly two. -/

open Lean.Grind
open Std

section OrderedFieldWitness
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

abbrev FieldMat6 (K : Type) := Fin 6 → Fin 6 → K

def fieldBox (i j : Fin 6) : K × K :=
  match i.val, j.val with
  | 0,0 => (79/100,4/5)
  | 0,1 => (1-1/1000,1)
  | 0,2 => (1,1+1/1000)
  | 0,3 => (1-1/1000,1)
  | 0,4 => (1,1+1/1000)
  | 0,5 => (1,1+1/1000)
  | 1,0 => (1,1+1/1000)
  | 2,0 => (1,1+1/1000)
  | 3,0 => (1,1+1/1000)
  | 4,0 => (1,1+1/1000)
  | 5,0 => (1-1/1000,1)
  | 1,1 => (1-1/1000,1)
  | 2,2 => (1-1/1000,1)
  | 3,3 => (-4-1/1000,-4)
  | 4,4 => (-4-1/1000,-4)
  | 5,5 => (-8/7-1/1000,-8/7)
  | 1,2 => (-1,-1+1/1000)
  | 2,3 => (-1,-1+1/1000)
  | 3,4 => (4-1/1000,4)
  | 4,5 => (4-1/1000,4)
  | 5,1 => (8/7,8/7+1/1000)
  | _,_ => (-100,100)

def InFieldBox (M : FieldMat6 K) : Prop :=
  ∀ i j, (fieldBox i j).1 ≤ M i j ∧ M i j ≤ (fieldBox i j).2

-- This is exactly the same literal rational box as the nonexistence theorem.
theorem fieldBox_rat_agrees : ∀ i j : Fin 6,
    fieldBox (K := Rat) i j = box6 i j := by
  decide +kernel

def radicalWitness (s : K) (i j : Fin 6) : K :=
  match i.val, j.val with
  | 0,0 => s/4
  | 0,_ => 1
  | _,0 => 1
  | 1,1 => 1
  | 1,2 => -1
  | 1,3 => (-29-8*s)/3
  | 1,4 => 5+2*s
  | 1,5 => (-23-4*s)/9
  | 2,1 => (29-8*s)/3
  | 2,2 => 1
  | 2,3 => -1
  | 2,4 => (1+2*s)/3
  | 2,5 => (5+4*s)/27
  | 3,1 => -100+32*s
  | 3,2 => -12+4*s
  | 3,3 => -4
  | 3,4 => 4
  | 3,5 => (-52+16*s)/9
  | 4,1 => 52-16*s
  | 4,2 => (20-4*s)/3
  | 4,3 => (52+16*s)/9
  | 4,4 => -4
  | 4,5 => 4
  | 5,1 => 8/7
  | 5,2 => (-8+4*s)/21
  | 5,3 => -40/9-64*s/63
  | 5,4 => (16+8*s)/7
  | 5,5 => -8/7
  | _,_ => 0

set_option maxHeartbeats 0 in
theorem radicalWitness_in_box (s : K)
    (hl : (79/25 : K) < s) (hu : s < 317/100) :
    InFieldBox (radicalWitness s) := by
  intro i j
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [fieldBox, radicalWitness] <;> grind

-- The two-column anchor has determinant s/4-1.
theorem radicalWitness_anchor (s : K) (hu : s < 317/100) :
    radicalWitness s 0 0 * radicalWitness s 1 1 -
      radicalWitness s 0 1 * radicalWitness s 1 0 ≠ 0 := by
  simp [radicalWitness]
  grind

set_option maxHeartbeats 0 in
theorem radicalWitness_scaled_factorization (s : K) (hs : s*s=10) :
    ∀ i j : Fin 6,
    (s/4-1) * radicalWitness s i j =
      (radicalWitness s i 0 - radicalWitness s i 1) * radicalWitness s 0 j +
      (s/4 * radicalWitness s i 1 - radicalWitness s i 0) * radicalWitness s 1 j := by
  intro i j
  rcases i with ⟨i, hib⟩
  rcases j with ⟨j, hjb⟩
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl | rfl | rfl
  · change (s/4-1)*(s/4) =
      ((s/4)-(1))*(s/4) +
      (s/4*(1)-(s/4))*(1)
    grind
  · change (s/4-1)*(1) =
      ((s/4)-(1))*(1) +
      (s/4*(1)-(s/4))*(1)
    grind
  · change (s/4-1)*(1) =
      ((s/4)-(1))*(1) +
      (s/4*(1)-(s/4))*(-1)
    grind
  · change (s/4-1)*(1) =
      ((s/4)-(1))*(1) +
      (s/4*(1)-(s/4))*((-29-8*s)/3)
    grind
  · change (s/4-1)*(1) =
      ((s/4)-(1))*(1) +
      (s/4*(1)-(s/4))*(5+2*s)
    grind
  · change (s/4-1)*(1) =
      ((s/4)-(1))*(1) +
      (s/4*(1)-(s/4))*((-23-4*s)/9)
    grind
  · change (s/4-1)*(1) =
      ((1)-(1))*(s/4) +
      (s/4*(1)-(1))*(1)
    grind
  · change (s/4-1)*(1) =
      ((1)-(1))*(1) +
      (s/4*(1)-(1))*(1)
    grind
  · change (s/4-1)*(-1) =
      ((1)-(1))*(1) +
      (s/4*(1)-(1))*(-1)
    grind
  · change (s/4-1)*((-29-8*s)/3) =
      ((1)-(1))*(1) +
      (s/4*(1)-(1))*((-29-8*s)/3)
    grind
  · change (s/4-1)*(5+2*s) =
      ((1)-(1))*(1) +
      (s/4*(1)-(1))*(5+2*s)
    grind
  · change (s/4-1)*((-23-4*s)/9) =
      ((1)-(1))*(1) +
      (s/4*(1)-(1))*((-23-4*s)/9)
    grind
  · change (s/4-1)*(1) =
      ((1)-((29-8*s)/3))*(s/4) +
      (s/4*((29-8*s)/3)-(1))*(1)
    grind
  · change (s/4-1)*((29-8*s)/3) =
      ((1)-((29-8*s)/3))*(1) +
      (s/4*((29-8*s)/3)-(1))*(1)
    grind
  · change (s/4-1)*(1) =
      ((1)-((29-8*s)/3))*(1) +
      (s/4*((29-8*s)/3)-(1))*(-1)
    grind
  · change (s/4-1)*(-1) =
      ((1)-((29-8*s)/3))*(1) +
      (s/4*((29-8*s)/3)-(1))*((-29-8*s)/3)
    grind
  · change (s/4-1)*((1+2*s)/3) =
      ((1)-((29-8*s)/3))*(1) +
      (s/4*((29-8*s)/3)-(1))*(5+2*s)
    grind
  · change (s/4-1)*((5+4*s)/27) =
      ((1)-((29-8*s)/3))*(1) +
      (s/4*((29-8*s)/3)-(1))*((-23-4*s)/9)
    grind
  · change (s/4-1)*(1) =
      ((1)-(-100+32*s))*(s/4) +
      (s/4*(-100+32*s)-(1))*(1)
    grind
  · change (s/4-1)*(-100+32*s) =
      ((1)-(-100+32*s))*(1) +
      (s/4*(-100+32*s)-(1))*(1)
    grind
  · change (s/4-1)*(-12+4*s) =
      ((1)-(-100+32*s))*(1) +
      (s/4*(-100+32*s)-(1))*(-1)
    grind
  · change (s/4-1)*(-4) =
      ((1)-(-100+32*s))*(1) +
      (s/4*(-100+32*s)-(1))*((-29-8*s)/3)
    grind
  · change (s/4-1)*(4) =
      ((1)-(-100+32*s))*(1) +
      (s/4*(-100+32*s)-(1))*(5+2*s)
    grind
  · change (s/4-1)*((-52+16*s)/9) =
      ((1)-(-100+32*s))*(1) +
      (s/4*(-100+32*s)-(1))*((-23-4*s)/9)
    grind
  · change (s/4-1)*(1) =
      ((1)-(52-16*s))*(s/4) +
      (s/4*(52-16*s)-(1))*(1)
    grind
  · change (s/4-1)*(52-16*s) =
      ((1)-(52-16*s))*(1) +
      (s/4*(52-16*s)-(1))*(1)
    grind
  · change (s/4-1)*((20-4*s)/3) =
      ((1)-(52-16*s))*(1) +
      (s/4*(52-16*s)-(1))*(-1)
    grind
  · change (s/4-1)*((52+16*s)/9) =
      ((1)-(52-16*s))*(1) +
      (s/4*(52-16*s)-(1))*((-29-8*s)/3)
    grind
  · change (s/4-1)*(-4) =
      ((1)-(52-16*s))*(1) +
      (s/4*(52-16*s)-(1))*(5+2*s)
    grind
  · change (s/4-1)*(4) =
      ((1)-(52-16*s))*(1) +
      (s/4*(52-16*s)-(1))*((-23-4*s)/9)
    grind
  · change (s/4-1)*(1) =
      ((1)-(8/7))*(s/4) +
      (s/4*(8/7)-(1))*(1)
    grind
  · change (s/4-1)*(8/7) =
      ((1)-(8/7))*(1) +
      (s/4*(8/7)-(1))*(1)
    grind
  · change (s/4-1)*((-8+4*s)/21) =
      ((1)-(8/7))*(1) +
      (s/4*(8/7)-(1))*(-1)
    grind
  · change (s/4-1)*(-40/9-64*s/63) =
      ((1)-(8/7))*(1) +
      (s/4*(8/7)-(1))*((-29-8*s)/3)
    grind
  · change (s/4-1)*((16+8*s)/7) =
      ((1)-(8/7))*(1) +
      (s/4*(8/7)-(1))*(5+2*s)
    grind
  · change (s/4-1)*(-8/7) =
      ((1)-(8/7))*(1) +
      (s/4*(8/7)-(1))*((-23-4*s)/9)
    grind

def radicalCoeff0 (s : K) (i : Fin 6) : K :=
  (radicalWitness s i 0-radicalWitness s i 1)/(s/4-1)

def radicalCoeff1 (s : K) (i : Fin 6) : K :=
  (s/4*radicalWitness s i 1-radicalWitness s i 0)/(s/4-1)

theorem radicalWitness_two_factorization (s : K)
    (hs : s*s=10) (_hu : s < 317/100) :
    ∀ i j : Fin 6, radicalWitness s i j =
      radicalCoeff0 s i * radicalWitness s 0 j +
      radicalCoeff1 s i * radicalWitness s 1 j := by
  intro i j
  have hscale := radicalWitness_scaled_factorization s hs i j
  have hne : s/4-1 ≠ 0 := by grind
  have hinv := Field.mul_inv_cancel hne
  simp only [radicalCoeff0, radicalCoeff1, Field.div_eq_mul_inv]
  grind

def det3Field (M : FieldMat6 K) (i j k a b c : Fin 6) : K :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2Field (M : FieldMat6 K) : Prop :=
  ∀ i j k a b c : Fin 6, det3Field M i j k a b c = 0

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem two_factor_field_minors_zero (M : FieldMat6 K)
    (u v r s : Fin 6 → K)
    (h : ∀ i j, M i j=u i*r j+v i*s j) : RankLE2Field M := by
  intro i j k a b c
  simp only [det3Field, h]
  grind

theorem radicalWitness_all_three_minors_zero (s : K)
    (hs : s*s=10) (hu : s < 317/100) :
    RankLE2Field (radicalWitness s) :=
  two_factor_field_minors_zero (radicalWitness s)
    (radicalCoeff0 s) (radicalCoeff1 s)
    (radicalWitness s 0) (radicalWitness s 1)
    (radicalWitness_two_factorization s hs hu)

-- Bounds follow inside any ordered field from a positive square root.
theorem positive_sqrt_ten_bounds (s : K) (hs : s*s=10) (hp : 0<s) :
    (79/25 : K)<s ∧ s<317/100 := by
  constructor
  · by_cases hl : (79/25 : K)<s
    · exact hl
    · have hleft : 0 ≤ (79/25 : K)-s := by grind
      have hright : 0 ≤ (79/25 : K)+s := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind
  · by_cases hu : s<(317/100 : K)
    · exact hu
    · have hleft : 0 ≤ s-(317/100 : K) := by grind
      have hright : 0 ≤ s+(317/100 : K) := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind

theorem ordered_field_exact_rank_two_exists
    (s : K) (hs : s*s=10) (hl : (79/25 : K) < s) (hu : s < 317/100) :
    ∃ M : FieldMat6 K, InFieldBox M ∧ RankLE2Field M ∧
      M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0 :=
  ⟨radicalWitness s, radicalWitness_in_box s hl hu,
    radicalWitness_all_three_minors_zero s hs hu, radicalWitness_anchor s hu⟩

-- The only remaining real-analysis input is existence of a positive sqrt(10).
theorem positive_root_exact_rank_two_exists
    (s : K) (hs : s*s=10) (hp : 0<s) :
    ∃ M : FieldMat6 K, InFieldBox M ∧ RankLE2Field M ∧
      M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0 := by
  have hb := positive_sqrt_ten_bounds s hs hp
  exact ordered_field_exact_rank_two_exists s hs hb.1 hb.2

#print axioms fieldBox_rat_agrees
#print axioms radicalWitness_in_box
#print axioms radicalWitness_anchor
#print axioms radicalWitness_scaled_factorization
#print axioms radicalWitness_two_factorization
#print axioms radicalWitness_all_three_minors_zero
#print axioms ordered_field_exact_rank_two_exists
#print axioms positive_sqrt_ten_bounds
#print axioms positive_root_exact_rank_two_exists
end OrderedFieldWitness

end PositiveWidth6

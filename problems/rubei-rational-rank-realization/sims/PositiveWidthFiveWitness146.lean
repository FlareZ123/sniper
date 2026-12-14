import PositiveWidthFiveNoRat146

namespace PositiveWidth5

def rationalWitness5 (i j : Fin 5) : Rat :=
  match i.val, j.val with
  | 0,0 => 141/100
  | 0,1 => 1
  | 0,2 => 1
  | 0,3 => 1
  | 0,4 => 1
  | 1,0 => 1
  | 1,1 => 200/141
  | 1,2 => 1
  | 1,3 => 2
  | 1,4 => 3
  | 2,0 => 1
  | 2,1 => -1
  | 2,2 => 0
  | 2,3 => -241/100
  | 2,4 => -241/50
  | 3,0 => 1
  | 3,1 => -1/2
  | 3,2 => 41/200
  | 3,3 => -3/2
  | 3,4 => -641/200
  | 4,0 => 1
  | 4,1 => -1/3
  | 4,2 => 41/150
  | 4,3 => -359/300
  | 4,4 => -8/3
  | _,_ => 0

theorem rationalWitness5_in_box : InBox5 rationalWitness5 := by
  unfold InBox5
  decide +kernel

def det4Five (M : Mat5) (i j k l a b c d : Fin 5) : Rat :=
  M i a * det3Five M j k l b c d -
  M i b * det3Five M j k l a c d +
  M i c * det3Five M j k l a b d -
  M i d * det3Five M j k l a b c

def RankLE3Five (M : Mat5) : Prop :=
  ∀ i j k l a b c d : Fin 5, det4Five M i j k l a b c d = 0

def rowCoeff50 (i : Fin 5) : Rat :=
  match i.val with
  | 0 => 1
  | 3 => -1/2
  | 4 => -2/3
  | _ => 0

def rowCoeff51 (i : Fin 5) : Rat :=
  match i.val with
  | 1 => 1
  | 3 => 141/200
  | 4 => 47/50
  | _ => 0

def rowCoeff52 (i : Fin 5) : Rat := if i.val<2 then 0 else 1

theorem rationalWitness5_three_factorization : ∀ i j : Fin 5,
    rationalWitness5 i j =
      rowCoeff50 i * rationalWitness5 0 j +
      rowCoeff51 i * rationalWitness5 1 j +
      rowCoeff52 i * rationalWitness5 2 j := by
  decide +kernel

set_option maxHeartbeats 0 in
theorem three_factor5_minors_zero (M : Mat5)
    (u v w r s t : Fin 5 → Rat)
    (h : ∀ i j, M i j = u i*r j + v i*s j + w i*t j) :
    RankLE3Five M := by
  intro i j k l a b c d
  simp only [det4Five, det3Five, h]
  grind

theorem rationalWitness5_all_four_minors_zero : RankLE3Five rationalWitness5 :=
  three_factor5_minors_zero rationalWitness5 rowCoeff50 rowCoeff51 rowCoeff52
    (rationalWitness5 0) (rationalWitness5 1) (rationalWitness5 2)
    rationalWitness5_three_factorization

theorem rationalWitness5_three_minor :
    det3Five rationalWitness5 0 1 2 0 1 2 = -119/14100 := by
  decide +kernel

theorem rationalWitness5_three_minor_nonzero :
    det3Five rationalWitness5 0 1 2 0 1 2 ≠ 0 := by
  decide +kernel

theorem rational_exact_rank_three_exists5 :
    ∃ M : Mat5, InBox5 M ∧ RankLE3Five M ∧
      det3Five M 0 1 2 0 1 2 ≠ 0 :=
  ⟨rationalWitness5, rationalWitness5_in_box,
    rationalWitness5_all_four_minors_zero, rationalWitness5_three_minor_nonzero⟩

theorem rational_minimum_rank_three5 :
    (∃ M : Mat5, InBox5 M ∧ RankLE3Five M ∧
      det3Five M 0 1 2 0 1 2 ≠ 0) ∧
    (∀ M : Mat5, InBox5 M → RankLE2Five M → False) :=
  ⟨rational_exact_rank_three_exists5, no_rational_rank_two_completion⟩

#print axioms rationalWitness5_in_box
#print axioms rationalWitness5_three_factorization
#print axioms rationalWitness5_all_four_minors_zero
#print axioms rationalWitness5_three_minor
#print axioms rational_minimum_rank_three5

open Lean.Grind
open Std

section OrderedFieldWitness
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

abbrev FieldMat5 (K : Type) := Fin 5 → Fin 5 → K

def fieldBox5 (i j : Fin 5) : K × K :=
  match i.val, j.val with
  | 0,0 => (141/100,71/50)
  | 0,1 => (1-1/1000,1)
  | 0,2 => (1,1+1/1000)
  | 0,3 => (1-1/1000,1)
  | 0,4 => (1,1+1/1000)
  | 1,0 => (1,1+1/1000)
  | 1,1 => (-10,10)
  | 1,2 => (1-1/1000,1)
  | 1,3 => (2,2+1/1000)
  | 1,4 => (3-1/1000,3)
  | 2,0 => (1,1+1/1000)
  | 2,1 => (-1,-1+1/1000)
  | 2,2 => (-1/1000,0)
  | 2,3 => (-10,10)
  | 2,4 => (-10,10)
  | 3,0 => (1,1+1/1000)
  | 3,1 => (-1/2-1/1000,-1/2)
  | 3,2 => (-10,10)
  | 3,3 => (-3/2,-3/2+1/1000)
  | 3,4 => (-10,10)
  | 4,0 => (1-1/1000,1)
  | 4,1 => (-1/3,-1/3+1/1000)
  | 4,2 => (-10,10)
  | 4,3 => (-10,10)
  | 4,4 => (-8/3-1/1000,-8/3)
  | _,_ => (-10,10)

def InFieldBox5 (M : FieldMat5 K) : Prop :=
  ∀ i j, (fieldBox5 i j).1 ≤ M i j ∧ M i j ≤ (fieldBox5 i j).2

theorem fieldBox5_rat_agrees : ∀ i j : Fin 5,
    fieldBox5 (K := Rat) i j = box5 i j := by
  decide +kernel

def radicalWitness5 (s : K) (i j : Fin 5) : K :=
  match i.val, j.val with
  | 0,0 => s
  | 0,1 => 1
  | 0,2 => 1
  | 0,3 => 1
  | 0,4 => 1
  | 1,0 => 1
  | 1,1 => s
  | 1,2 => 1
  | 1,3 => 2
  | 1,4 => 3
  | 2,0 => 1
  | 2,1 => -1
  | 2,2 => 0
  | 2,3 => -s-1
  | 2,4 => -2*s-2
  | 3,0 => 1
  | 3,1 => -1/2
  | 3,2 => (s-1)/2
  | 3,3 => -3/2
  | 3,4 => -(s+5)/2
  | 4,0 => 1
  | 4,1 => -1/3
  | 4,2 => (2*s-2)/3
  | 4,3 => (s-5)/3
  | 4,4 => -8/3
  | _,_ => 0

theorem positive_sqrt_two_bounds (s : K) (hs : s*s=2) (hp : 0<s) :
    (141/100 : K)<s ∧ s<71/50 := by
  constructor
  · by_cases hl : (141/100 : K)<s
    · exact hl
    · have hleft : 0 ≤ (141/100 : K)-s := by grind
      have hright : 0 ≤ (141/100 : K)+s := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind
  · by_cases hu : s<(71/50 : K)
    · exact hu
    · have hleft : 0 ≤ s-(71/50 : K) := by grind
      have hright : 0 ≤ s+(71/50 : K) := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind

set_option maxHeartbeats 0 in
theorem radicalWitness5_in_box (s : K)
    (hl : (141/100 : K)<s) (hu : s<71/50) :
    InFieldBox5 (radicalWitness5 s) := by
  intro i j
  rcases i with ⟨i, hib⟩
  rcases j with ⟨j, hjb⟩
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl | rfl
  · change (141/100) ≤ (s) ∧ (s) ≤ (71/50)
    grind
  · change (1-1/1000) ≤ (1) ∧ (1) ≤ (1)
    grind
  · change (1) ≤ (1) ∧ (1) ≤ (1+1/1000)
    grind
  · change (1-1/1000) ≤ (1) ∧ (1) ≤ (1)
    grind
  · change (1) ≤ (1) ∧ (1) ≤ (1+1/1000)
    grind
  · change (1) ≤ (1) ∧ (1) ≤ (1+1/1000)
    grind
  · change (-10) ≤ (s) ∧ (s) ≤ (10)
    grind
  · change (1-1/1000) ≤ (1) ∧ (1) ≤ (1)
    grind
  · change (2) ≤ (2) ∧ (2) ≤ (2+1/1000)
    grind
  · change (3-1/1000) ≤ (3) ∧ (3) ≤ (3)
    grind
  · change (1) ≤ (1) ∧ (1) ≤ (1+1/1000)
    grind
  · change (-1) ≤ (-1) ∧ (-1) ≤ (-1+1/1000)
    grind
  · change (-1/1000) ≤ (0) ∧ (0) ≤ (0)
    grind
  · change (-10) ≤ (-s-1) ∧ (-s-1) ≤ (10)
    grind
  · change (-10) ≤ (-2*s-2) ∧ (-2*s-2) ≤ (10)
    grind
  · change (1) ≤ (1) ∧ (1) ≤ (1+1/1000)
    grind
  · change (-1/2-1/1000) ≤ (-1/2) ∧ (-1/2) ≤ (-1/2)
    grind
  · change (-10) ≤ ((s-1)/2) ∧ ((s-1)/2) ≤ (10)
    grind
  · change (-3/2) ≤ (-3/2) ∧ (-3/2) ≤ (-3/2+1/1000)
    grind
  · change (-10) ≤ (-(s+5)/2) ∧ (-(s+5)/2) ≤ (10)
    grind
  · change (1-1/1000) ≤ (1) ∧ (1) ≤ (1)
    grind
  · change (-1/3) ≤ (-1/3) ∧ (-1/3) ≤ (-1/3+1/1000)
    grind
  · change (-10) ≤ ((2*s-2)/3) ∧ ((2*s-2)/3) ≤ (10)
    grind
  · change (-10) ≤ ((s-5)/3) ∧ ((s-5)/3) ≤ (10)
    grind
  · change (-8/3-1/1000) ≤ (-8/3) ∧ (-8/3) ≤ (-8/3)
    grind

theorem radicalWitness5_anchor_value (s : K) (hs : s*s=2) :
    radicalWitness5 s 0 0 * radicalWitness5 s 1 1 -
      radicalWitness5 s 0 1 * radicalWitness5 s 1 0 = 1 := by
  change s*s-1*1=1
  grind

theorem radicalWitness5_anchor_nonzero (s : K) (hs : s*s=2) :
    radicalWitness5 s 0 0 * radicalWitness5 s 1 1 -
      radicalWitness5 s 0 1 * radicalWitness5 s 1 0 ≠ 0 := by
  rw [radicalWitness5_anchor_value s hs]
  have h := Field.zero_ne_one (α := K)
  grind

def radicalCoeff50 (s : K) (i : Fin 5) : K :=
  s*radicalWitness5 s i 0-radicalWitness5 s i 1

def radicalCoeff51 (s : K) (i : Fin 5) : K :=
  s*radicalWitness5 s i 1-radicalWitness5 s i 0

set_option maxHeartbeats 0 in
theorem radicalWitness5_two_factorization (s : K) (hs : s*s=2) :
    ∀ i j : Fin 5, radicalWitness5 s i j =
      radicalCoeff50 s i * radicalWitness5 s 0 j +
      radicalCoeff51 s i * radicalWitness5 s 1 j := by
  intro i j
  rcases i with ⟨i, hib⟩
  rcases j with ⟨j, hjb⟩
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl | rfl
  · change (s) =
      (s*(s)-(1))*(s) +
      (s*(1)-(s))*(1)
    grind
  · change (1) =
      (s*(s)-(1))*(1) +
      (s*(1)-(s))*(s)
    grind
  · change (1) =
      (s*(s)-(1))*(1) +
      (s*(1)-(s))*(1)
    grind
  · change (1) =
      (s*(s)-(1))*(1) +
      (s*(1)-(s))*(2)
    grind
  · change (1) =
      (s*(s)-(1))*(1) +
      (s*(1)-(s))*(3)
    grind
  · change (1) =
      (s*(1)-(s))*(s) +
      (s*(s)-(1))*(1)
    grind
  · change (s) =
      (s*(1)-(s))*(1) +
      (s*(s)-(1))*(s)
    grind
  · change (1) =
      (s*(1)-(s))*(1) +
      (s*(s)-(1))*(1)
    grind
  · change (2) =
      (s*(1)-(s))*(1) +
      (s*(s)-(1))*(2)
    grind
  · change (3) =
      (s*(1)-(s))*(1) +
      (s*(s)-(1))*(3)
    grind
  · change (1) =
      (s*(1)-(-1))*(s) +
      (s*(-1)-(1))*(1)
    grind
  · change (-1) =
      (s*(1)-(-1))*(1) +
      (s*(-1)-(1))*(s)
    grind
  · change (0) =
      (s*(1)-(-1))*(1) +
      (s*(-1)-(1))*(1)
    grind
  · change (-s-1) =
      (s*(1)-(-1))*(1) +
      (s*(-1)-(1))*(2)
    grind
  · change (-2*s-2) =
      (s*(1)-(-1))*(1) +
      (s*(-1)-(1))*(3)
    grind
  · change (1) =
      (s*(1)-(-1/2))*(s) +
      (s*(-1/2)-(1))*(1)
    grind
  · change (-1/2) =
      (s*(1)-(-1/2))*(1) +
      (s*(-1/2)-(1))*(s)
    grind
  · change ((s-1)/2) =
      (s*(1)-(-1/2))*(1) +
      (s*(-1/2)-(1))*(1)
    grind
  · change (-3/2) =
      (s*(1)-(-1/2))*(1) +
      (s*(-1/2)-(1))*(2)
    grind
  · change (-(s+5)/2) =
      (s*(1)-(-1/2))*(1) +
      (s*(-1/2)-(1))*(3)
    grind
  · change (1) =
      (s*(1)-(-1/3))*(s) +
      (s*(-1/3)-(1))*(1)
    grind
  · change (-1/3) =
      (s*(1)-(-1/3))*(1) +
      (s*(-1/3)-(1))*(s)
    grind
  · change ((2*s-2)/3) =
      (s*(1)-(-1/3))*(1) +
      (s*(-1/3)-(1))*(1)
    grind
  · change ((s-5)/3) =
      (s*(1)-(-1/3))*(1) +
      (s*(-1/3)-(1))*(2)
    grind
  · change (-8/3) =
      (s*(1)-(-1/3))*(1) +
      (s*(-1/3)-(1))*(3)
    grind

def det3Field5 (M : FieldMat5 K) (i j k a b c : Fin 5) : K :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2Field5 (M : FieldMat5 K) : Prop :=
  ∀ i j k a b c : Fin 5, det3Field5 M i j k a b c = 0

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem two_factor_field5_minors_zero (M : FieldMat5 K)
    (u v r s : Fin 5 → K)
    (h : ∀ i j, M i j=u i*r j+v i*s j) : RankLE2Field5 M := by
  intro i j k a b c
  simp only [det3Field5, h]
  grind

theorem radicalWitness5_all_three_minors_zero (s : K) (hs : s*s=2) :
    RankLE2Field5 (radicalWitness5 s) :=
  two_factor_field5_minors_zero (radicalWitness5 s)
    (radicalCoeff50 s) (radicalCoeff51 s)
    (radicalWitness5 s 0) (radicalWitness5 s 1)
    (radicalWitness5_two_factorization s hs)

theorem positive_root_exact_rank_two_exists5
    (s : K) (hs : s*s=2) (hp : 0<s) :
    ∃ M : FieldMat5 K, InFieldBox5 M ∧ RankLE2Field5 M ∧
      M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0 := by
  have hb := positive_sqrt_two_bounds s hs hp
  exact ⟨radicalWitness5 s, radicalWitness5_in_box s hb.1 hb.2,
    radicalWitness5_all_three_minors_zero s hs, radicalWitness5_anchor_nonzero s hs⟩

#print axioms fieldBox5_rat_agrees
#print axioms positive_sqrt_two_bounds
#print axioms radicalWitness5_in_box
#print axioms radicalWitness5_anchor_value
#print axioms radicalWitness5_two_factorization
#print axioms radicalWitness5_all_three_minors_zero
#print axioms positive_root_exact_rank_two_exists5
end OrderedFieldWitness
end PositiveWidth5

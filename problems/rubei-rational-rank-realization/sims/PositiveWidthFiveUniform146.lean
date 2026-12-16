import PositiveWidthFiveWitness146

/-! Literal uniform-width and unit-width five-by-five obstructions.
Both boxes have a rational exact-rank-three witness and have no rational
matrix of rank at most two. A positive square root of two supplies exact
rank-two witnesses over any ordered field containing that root. -/
namespace PositiveWidth5
open Lean.Grind
open Std

section BoxDefinitions
variable {K : Type} [Field K]

def uniformFieldBox5 (i j : Fin 5) : K × K :=
  match i.val, j.val with
  | 0,0 => (707/500,283/200)
  | 1,1 => (35343/25000,4421/3125)
  | 2,3 => (-7546/3125,-60343/25000)
  | 2,4 => (-241447/50000,-241397/50000)
  | 3,2 => (20661/100000,20761/100000)
  | 3,4 => (-320761/100000,-320661/100000)
  | 4,2 => (41347/150000,41497/150000)
  | 4,3 => (-14947/12500,-29869/25000)
  | _,_ => fieldBox5 i j

def unitFieldBox5 (i j : Fin 5) : K × K :=
  (1000*(uniformFieldBox5 i j).1,1000*(uniformFieldBox5 i j).2)
end BoxDefinitions

def uniformBox5 (i j : Fin 5) : Rat × Rat := uniformFieldBox5 i j
def unitBox5 (i j : Fin 5) : Rat × Rat := unitFieldBox5 i j

def InUniformBox5 (M : Mat5) : Prop :=
  ∀ i j, (uniformBox5 i j).1 ≤ M i j ∧ M i j ≤ (uniformBox5 i j).2

def InUnitBox5 (M : Mat5) : Prop :=
  ∀ i j, (unitBox5 i j).1 ≤ M i j ∧ M i j ≤ (unitBox5 i j).2

theorem uniform5_width_one_thousandth : ∀ i j : Fin 5,
    (uniformBox5 i j).2-(uniformBox5 i j).1=1/1000 := by decide +kernel

theorem unit5_width_one : ∀ i j : Fin 5,
    (unitBox5 i j).2-(unitBox5 i j).1=1 := by decide +kernel

theorem uniform5_box_subset : ∀ i j : Fin 5,
    (box5 i j).1 ≤ (uniformBox5 i j).1 ∧
    (uniformBox5 i j).2 ≤ (box5 i j).2 := by decide +kernel

theorem uniform5_membership_implies_original (M : Mat5)
    (hM : InUniformBox5 M) : InBox5 M := by
  intro i j
  have h := hM i j
  have hs := uniform5_box_subset i j
  grind

theorem no_rational_rank_two_uniform5 (M : Mat5)
    (hM : InUniformBox5 M) (hR : RankLE2Five M) : False :=
  no_rational_rank_two_completion M (uniform5_membership_implies_original M hM) hR

theorem unit5_normalization_membership (M : Mat5) (hM : InUnitBox5 M) :
    InUniformBox5 (fun i j => M i j/1000) := by
  intro i j
  have h := hM i j
  change 1000*(uniformBox5 i j).1 ≤ M i j ∧
    M i j ≤ 1000*(uniformBox5 i j).2 at h
  change (uniformBox5 i j).1 ≤ M i j/1000 ∧
    M i j/1000 ≤ (uniformBox5 i j).2
  grind

theorem unit5_normalization_minors (M : Mat5) (hR : RankLE2Five M) :
    RankLE2Five (fun i j => M i j/1000) := by
  intro i j k a b c
  have h := hR i j k a b c
  simp only [det3Five] at h ⊢
  grind

theorem no_rational_rank_two_unit5 (M : Mat5)
    (hM : InUnitBox5 M) (hR : RankLE2Five M) : False :=
  no_rational_rank_two_uniform5 (fun i j => M i j/1000)
    (unit5_normalization_membership M hM) (unit5_normalization_minors M hR)

def uniformRationalWitness5 (i j : Fin 5) : Rat :=
  match i.val, j.val with
  | 0,0 => 7071/5000
  | 0,1 => 1
  | 0,2 => 1
  | 0,3 => 1
  | 0,4 => 1
  | 1,0 => 1
  | 1,1 => 10000/7071
  | 1,2 => 1
  | 1,3 => 2
  | 1,4 => 3
  | 2,0 => 1
  | 2,1 => -1
  | 2,2 => 0
  | 2,3 => -12071/5000
  | 2,4 => -12071/2500
  | 3,0 => 1
  | 3,1 => -1/2
  | 3,2 => 2071/10000
  | 3,3 => -3/2
  | 3,4 => -32071/10000
  | 4,0 => 1
  | 4,1 => -1/3
  | 4,2 => 2071/7500
  | 4,3 => -17929/15000
  | 4,4 => -8/3
  | _,_ => 0

def uniformRowCoeff51 (i : Fin 5) : Rat :=
  match i.val with
  | 1 => 1
  | 3 => 7071/10000
  | 4 => 2357/2500
  | _ => 0

theorem uniformRationalWitness5_membership : InUniformBox5 uniformRationalWitness5 := by
  unfold InUniformBox5
  decide +kernel

theorem uniformRationalWitness5_factorization : ∀ i j : Fin 5,
    uniformRationalWitness5 i j =
      rowCoeff50 i * uniformRationalWitness5 0 j +
      uniformRowCoeff51 i * uniformRationalWitness5 1 j +
      rowCoeff52 i * uniformRationalWitness5 2 j := by decide +kernel

theorem uniformRationalWitness5_rank_le_three : RankLE3Five uniformRationalWitness5 :=
  three_factor5_minors_zero uniformRationalWitness5 rowCoeff50 uniformRowCoeff51 rowCoeff52
    (uniformRationalWitness5 0) (uniformRationalWitness5 1) (uniformRationalWitness5 2)
    uniformRationalWitness5_factorization

theorem uniformRationalWitness5_three_minor :
    det3Five uniformRationalWitness5 0 1 2 0 1 2 ≠ 0 := by decide +kernel

theorem uniform5_rational_minimum_rank_three :
    (∃ M : Mat5, InUniformBox5 M ∧ RankLE3Five M ∧
      det3Five M 0 1 2 0 1 2 ≠ 0) ∧
    (∀ M : Mat5, InUniformBox5 M → RankLE2Five M → False) :=
  ⟨⟨uniformRationalWitness5, uniformRationalWitness5_membership,
    uniformRationalWitness5_rank_le_three, uniformRationalWitness5_three_minor⟩,
    no_rational_rank_two_uniform5⟩

def unitRationalWitness5 (i j : Fin 5) : Rat := 1000*uniformRationalWitness5 i j

theorem unitRationalWitness5_membership : InUnitBox5 unitRationalWitness5 := by
  unfold InUnitBox5
  decide +kernel

theorem unitRationalWitness5_factorization : ∀ i j : Fin 5,
    unitRationalWitness5 i j =
      rowCoeff50 i * unitRationalWitness5 0 j +
      uniformRowCoeff51 i * unitRationalWitness5 1 j +
      rowCoeff52 i * unitRationalWitness5 2 j := by decide +kernel

theorem unitRationalWitness5_rank_le_three : RankLE3Five unitRationalWitness5 :=
  three_factor5_minors_zero unitRationalWitness5 rowCoeff50 uniformRowCoeff51 rowCoeff52
    (unitRationalWitness5 0) (unitRationalWitness5 1) (unitRationalWitness5 2)
    unitRationalWitness5_factorization

theorem unitRationalWitness5_three_minor :
    det3Five unitRationalWitness5 0 1 2 0 1 2 ≠ 0 := by decide +kernel

theorem unit5_rational_minimum_rank_three :
    (∃ M : Mat5, InUnitBox5 M ∧ RankLE3Five M ∧
      det3Five M 0 1 2 0 1 2 ≠ 0) ∧
    (∀ M : Mat5, InUnitBox5 M → RankLE2Five M → False) :=
  ⟨⟨unitRationalWitness5, unitRationalWitness5_membership,
    unitRationalWitness5_rank_le_three, unitRationalWitness5_three_minor⟩,
    no_rational_rank_two_unit5⟩

section OrderedFieldUniformWitness
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def InUniformFieldBox5 (M : FieldMat5 K) : Prop :=
  ∀ i j, (uniformFieldBox5 i j).1 ≤ M i j ∧ M i j ≤ (uniformFieldBox5 i j).2

def InUnitFieldBox5 (M : FieldMat5 K) : Prop :=
  ∀ i j, (unitFieldBox5 i j).1 ≤ M i j ∧ M i j ≤ (unitFieldBox5 i j).2

theorem positive_sqrt_two_fine_bounds (s : K) (hs : s*s=2) (hp : 0<s) :
    (141421/100000 : K)<s ∧ s<70711/50000 := by
  constructor
  · by_cases hl : (141421/100000 : K)<s
    · exact hl
    · have hleft : 0 ≤ (141421/100000 : K)-s := by grind
      have hright : 0 ≤ (141421/100000 : K)+s := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind
  · by_cases hu : s<(70711/50000 : K)
    · exact hu
    · have hleft : 0 ≤ s-(70711/50000 : K) := by grind
      have hright : 0 ≤ s+(70711/50000 : K) := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind

set_option maxHeartbeats 0 in
theorem radicalWitness5_in_uniform_box (s : K)
    (hl : (141421/100000 : K)<s) (hu : s<70711/50000) :
    InUniformFieldBox5 (radicalWitness5 s) := by
  intro i j
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl | rfl <;>
    simp [uniformFieldBox5, fieldBox5, radicalWitness5] <;> grind

theorem positive_root_exact_rank_two_uniform5
    (s : K) (hs : s*s=2) (hp : 0<s) :
    ∃ M : FieldMat5 K, InUniformFieldBox5 M ∧ RankLE2Field5 M ∧
      M 0 0*M 1 1-M 0 1*M 1 0 ≠ 0 := by
  have hb := positive_sqrt_two_fine_bounds s hs hp
  exact ⟨radicalWitness5 s, radicalWitness5_in_uniform_box s hb.1 hb.2,
    radicalWitness5_all_three_minors_zero s hs, radicalWitness5_anchor_nonzero s hs⟩

theorem unit5_field_membership (M : FieldMat5 K) (hM : InUniformFieldBox5 M) :
    InUnitFieldBox5 (fun i j => 1000*M i j) := by
  intro i j
  have h := hM i j
  change 1000*(uniformFieldBox5 i j).1 ≤ 1000*M i j ∧
    1000*M i j ≤ 1000*(uniformFieldBox5 i j).2
  grind

theorem unit5_field_minors (M : FieldMat5 K) (hR : RankLE2Field5 M) :
    RankLE2Field5 (fun i j => 1000*M i j) := by
  intro i j k a b c
  have h := hR i j k a b c
  simp only [det3Field5] at h ⊢
  grind

theorem unit5_radical_anchor (s : K) (hs : s*s=2) :
    (1000*radicalWitness5 s 0 0)*(1000*radicalWitness5 s 1 1)-
      (1000*radicalWitness5 s 0 1)*(1000*radicalWitness5 s 1 0) ≠ 0 := by
  have h := radicalWitness5_anchor_value s hs
  grind

theorem positive_root_exact_rank_two_unit5
    (s : K) (hs : s*s=2) (hp : 0<s) :
    ∃ M : FieldMat5 K, InUnitFieldBox5 M ∧ RankLE2Field5 M ∧
      M 0 0*M 1 1-M 0 1*M 1 0 ≠ 0 := by
  have hb := positive_sqrt_two_fine_bounds s hs hp
  exact ⟨(fun i j => 1000*radicalWitness5 s i j),
    unit5_field_membership (radicalWitness5 s) (radicalWitness5_in_uniform_box s hb.1 hb.2),
    unit5_field_minors (radicalWitness5 s) (radicalWitness5_all_three_minors_zero s hs),
    unit5_radical_anchor s hs⟩
end OrderedFieldUniformWitness

#print axioms uniform5_width_one_thousandth
#print axioms unit5_width_one
#print axioms uniform5_box_subset
#print axioms no_rational_rank_two_uniform5
#print axioms unit5_normalization_membership
#print axioms unit5_normalization_minors
#print axioms no_rational_rank_two_unit5
#print axioms uniformRationalWitness5_membership
#print axioms uniformRationalWitness5_factorization
#print axioms uniformRationalWitness5_rank_le_three
#print axioms uniformRationalWitness5_three_minor
#print axioms uniform5_rational_minimum_rank_three
#print axioms unitRationalWitness5_membership
#print axioms unitRationalWitness5_factorization
#print axioms unitRationalWitness5_rank_le_three
#print axioms unitRationalWitness5_three_minor
#print axioms unit5_rational_minimum_rank_three
#print axioms positive_sqrt_two_fine_bounds
#print axioms radicalWitness5_in_uniform_box
#print axioms positive_root_exact_rank_two_uniform5
#print axioms unit5_field_membership
#print axioms unit5_field_minors
#print axioms unit5_radical_anchor
#print axioms positive_root_exact_rank_two_unit5
end PositiveWidth5

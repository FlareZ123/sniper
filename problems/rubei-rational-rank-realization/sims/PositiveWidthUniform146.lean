import PositiveWidthWitness146

/-! A literal equal-width subbox of the certified six-by-six obstruction.
The rational impossibility is inherited from the larger literal box;
the real-side certificate is conditional only on a positive square root of ten. -/
namespace PositiveWidth6

open Lean.Grind
open Std

section UniformDefinitions
variable {K : Type} [Field K]

def uniformFieldBox (i j : Fin 6) : K × K :=
  match i.val, j.val with
  | 0,0 => (79/100,791/1000)
  | 1,3 => (-2714987/150000,-2714837/150000)
  | 1,4 => (566203/50000,566253/50000)
  | 1,5 => (-594227/150000,-594077/150000)
  | 2,1 => (61671/50000,61721/50000)
  | 2,4 => (122051/50000,122101/50000)
  | 2,5 => (293927/450000,294377/450000)
  | 3,1 => (59623/50000,59673/50000)
  | 3,2 => (32431/50000,32481/50000)
  | 3,5 => (-23467/150000,-23317/150000)
  | 4,1 => (70151/50000,70201/50000)
  | 4,2 => (367469/150000,367619/150000)
  | 4,3 => (5129599/450000,5130049/450000)
  | 5,2 => (33133/150000,33283/150000)
  | 5,3 => (-24120871/3150000,-24117721/3150000)
  | 5,4 => (2064737/350000,2065087/350000)
  | _,_ => fieldBox i j

end UniformDefinitions

def uniformBox (i j : Fin 6) : Rat × Rat := uniformFieldBox i j

def InUniformBox (M : Mat6) : Prop :=
  ∀ i j, (uniformBox i j).1 ≤ M i j ∧ M i j ≤ (uniformBox i j).2

theorem uniform_width_one_thousandth : ∀ i j : Fin 6,
    (uniformBox i j).2 - (uniformBox i j).1 = 1/1000 := by
  decide +kernel

theorem uniform_box_subset : ∀ i j : Fin 6,
    (box6 i j).1 ≤ (uniformBox i j).1 ∧
    (uniformBox i j).2 ≤ (box6 i j).2 := by
  decide +kernel

theorem uniform_membership_implies_original (M : Mat6)
    (hM : InUniformBox M) : InBox6 M := by
  intro i j
  have h := hM i j
  have hs := uniform_box_subset i j
  grind

theorem no_rational_rank_two_uniform_completion (M : Mat6)
    (hM : InUniformBox M) (hR : RankLE2Six M) : False :=
  no_rational_rank_two_completion M (uniform_membership_implies_original M hM) hR

section UniformOrderedFieldWitness
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def InUniformFieldBox (M : FieldMat6 K) : Prop :=
  ∀ i j, (uniformFieldBox i j).1 ≤ M i j ∧
    M i j ≤ (uniformFieldBox i j).2

theorem positive_sqrt_ten_fine_bounds (s : K)
    (hs : s*s=10) (hp : 0<s) :
    (316227/100000 : K)<s ∧ s<79057/25000 := by
  constructor
  · by_cases hl : (316227/100000 : K)<s
    · exact hl
    · have hleft : 0 ≤ (316227/100000 : K)-s := by grind
      have hright : 0 ≤ (316227/100000 : K)+s := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind
  · by_cases hu : s<(79057/25000 : K)
    · exact hu
    · have hleft : 0 ≤ s-(79057/25000 : K) := by grind
      have hright : 0 ≤ s+(79057/25000 : K) := by grind
      have hprod := OrderedRing.mul_nonneg hleft hright
      grind

set_option maxHeartbeats 0 in
theorem radicalWitness_in_uniform_box (s : K)
    (hl : (316227/100000 : K)<s) (hu : s<79057/25000) :
    InUniformFieldBox (radicalWitness s) := by
  intro i j
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [uniformFieldBox, fieldBox, radicalWitness] <;> grind

theorem positive_root_exact_rank_two_uniform_exists
    (s : K) (hs : s*s=10) (hp : 0<s) :
    ∃ M : FieldMat6 K, InUniformFieldBox M ∧ RankLE2Field M ∧
      M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0 := by
  have hb := positive_sqrt_ten_fine_bounds s hs hp
  have hcoarse := positive_sqrt_ten_bounds s hs hp
  exact ⟨radicalWitness s, radicalWitness_in_uniform_box s hb.1 hb.2,
    radicalWitness_all_three_minors_zero s hs hcoarse.2,
    radicalWitness_anchor s hcoarse.2⟩

end UniformOrderedFieldWitness

#print axioms uniform_width_one_thousandth
#print axioms uniform_box_subset
#print axioms uniform_membership_implies_original
#print axioms no_rational_rank_two_uniform_completion
#print axioms positive_sqrt_ten_fine_bounds
#print axioms radicalWitness_in_uniform_box
#print axioms positive_root_exact_rank_two_uniform_exists

end PositiveWidth6

import Std

namespace GreedyMargins32

-- Clearing the positive denominators in a conditional-share comparison.
theorem share_strict (p q p' q' : Rat) (hp : 0 ≤ p) (hq : 0 < q)
    (hup : p < p') (hdown : q' ≤ q) : p * (p' + q') < p' * (p + q) := by
  have h₁ : p * q' ≤ p * q := Rat.mul_le_mul_of_nonneg_left hdown hp
  have h₂ : p * q < p' * q := Rat.mul_lt_mul_of_pos_right hup hq
  grind

theorem share_nonstrict (p q p' q' : Rat) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hup : p ≤ p') (hdown : q' ≤ q) : p * (p' + q') ≤ p' * (p + q) := by
  have h₁ : p * q' ≤ p * q := Rat.mul_le_mul_of_nonneg_left hdown hp
  have h₂ : p * q ≤ p' * q := Rat.mul_le_mul_of_nonneg_right hup hq
  grind

structure Column where
  y : Rat
  y' : Rat
  p : Rat
  p' : Rat

def Good (c : Column) : Prop := 0 < c.y' ∧ 0 ≤ c.p ∧ c.p ≤ 1 ∧ c.p ≤ c.p'
def Loss (c : Column) : Rat := max (c.y - c.y') 0
def Gain (c : Column) : Rat := max (c.y' - c.y) 0
def Drift (c : Column) : Rat := c.y' * (c.p' - c.p)
def Reweight (c : Column) : Rat := (c.y' - c.y) * c.p

theorem column_bound (c : Column) (h : Good c) : - Loss c ≤ Reweight c := by
  unfold Good at h
  unfold Loss Reweight
  rcases h with ⟨hy, hp, hp1, hpp⟩
  by_cases hyy : c.y ≤ c.y'
  · have hd : 0 ≤ c.y' - c.y := by grind
    have hm := Rat.mul_nonneg hd hp
    grind
  · have hd : 0 ≤ c.y - c.y' := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left hp1 hd
    grind

theorem column_drift (c : Column) (h : Good c) : 0 ≤ Drift c := by
  unfold Good at h
  unfold Drift
  rcases h with ⟨hy, hp, hp1, hpp⟩
  exact Rat.mul_nonneg (Rat.le_of_lt hy) (by grind)

theorem column_drift_strict (c : Column) (h : Good c) (hs : c.p < c.p') : 0 < Drift c := by
  unfold Good at h
  unfold Drift
  exact Rat.mul_pos h.1 (by grind)

theorem sum_bound (cs : List Column) (h : ∀ c ∈ cs, Good c) :
    -(cs.map Loss).sum ≤ (cs.map Reweight).sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc := column_bound c (h c (by simp))
    have ht := ih (fun d hd => h d (by simp [hd]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem sum_drift_nonneg (cs : List Column) (h : ∀ c ∈ cs, Good c) :
    0 ≤ (cs.map Drift).sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc := column_drift c (h c (by simp))
    have ht := ih (fun d hd => h d (by simp [hd]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem sum_drift_strict (cs : List Column) (h : ∀ c ∈ cs, Good c)
    (hs : ∃ c ∈ cs, c.p < c.p') : 0 < (cs.map Drift).sum := by
  induction cs with
  | nil => simp at hs
  | cons c cs ih =>
    have hc := column_drift c (h c (by simp))
    have ht := sum_drift_nonneg cs (fun d hd => h d (by simp [hd]))
    rcases hs with ⟨d, hd, hds⟩
    simp only [List.mem_cons] at hd
    simp only [List.map_cons, List.sum_cons]
    rcases hd with he | hm
    · subst d
      have hs' := column_drift_strict c (h c (by simp)) hds
      grind
    · have hs' := ih (fun d hd => h d (by simp [hd])) ⟨d, hm, hds⟩
      grind

theorem transfer_strict (a : Rat) (cs : List Column) (h : ∀ c ∈ cs, Good c)
    (hs : ∃ c ∈ cs, c.p < c.p')
    (hm : a + (cs.map Drift).sum + (cs.map Reweight).sum = 0) :
    a < (cs.map Loss).sum := by
  have h₁ := sum_drift_strict cs h hs
  have h₂ := sum_bound cs h
  grind

theorem single_gain_loss (c : Column) : Gain c - Loss c = c.y' - c.y := by
  unfold Gain Loss
  by_cases h : c.y ≤ c.y' <;> grind

theorem gain_loss (cs : List Column) :
    (cs.map Gain).sum - (cs.map Loss).sum = (cs.map (fun c => c.y' - c.y)).sum := by
  induction cs with
  | nil => simp <;> grind
  | cons c cs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hc := single_gain_loss c
    grind

theorem fixed_mass_strict (a b : Rat) (cs : List Column) (h : ∀ c ∈ cs, Good c)
    (hs : ∃ c ∈ cs, c.p < c.p')
    (hm : a + (cs.map Drift).sum + (cs.map Reweight).sum = 0)
    (hg : b = (cs.map Gain).sum)
    (ht : (cs.map (fun c => c.y' - c.y)).sum = 0) : a < b := by
  have h₁ := transfer_strict a cs h hs hm
  have h₂ := gain_loss cs
  grind

#print axioms share_strict
#print axioms share_nonstrict
#print axioms column_bound
#print axioms column_drift
#print axioms column_drift_strict
#print axioms sum_bound
#print axioms sum_drift_nonneg
#print axioms sum_drift_strict
#print axioms transfer_strict
#print axioms single_gain_loss
#print axioms gain_loss
#print axioms fixed_mass_strict

-- An unweighted flat side has equal pendant multiplicities.
theorem leaf_equal (z l m : Rat) (hz : 0 < z)
    (h : l * (z + 1) = m * (z + 1)) : l = m := by
  have hp : 0 < z + 1 := by grind
  by_cases hn : l = m
  · exact hn
  · have hs : l < m ∨ m < l := by grind
    rcases hs with hl | hm
    · have hh := Rat.mul_lt_mul_of_pos_right hl hp
      grind
    · have hh := Rat.mul_lt_mul_of_pos_right hm hp
      grind

-- The exact rational example in the manuscript (unnormalized target weights).
def edgeLaw (x y sx sy : Rat) : Rat := x * y * (1/sx + 1/sy)

theorem isolated_example_rates :
    edgeLaw (21/8) (3/4) (21/8) (63/8) = 1 ∧
    edgeLaw (21/8) (7/8) (21/8) (147/8) = 1 ∧
    edgeLaw (21/4) (3/4) (21/8) (63/8) = 2 ∧
    edgeLaw (21/4) (7/8) (21/8) (147/8) = 2 ∧
    edgeLaw (21/8) 1 (21/8) (21/8) = 2 ∧
    edgeLaw (21/4) 1 (21/8) (21/4) = 3 ∧
    edgeLaw (7/8) (21/2) (147/8) (7/8) = 11 ∧
    (21/8 : Rat) + 21/4 + 3/4 + 7/8 + 1 + 1 + 21/2 = 22 := by grind [edgeLaw]

theorem isolated_example_z (z : Rat) (h : 2 * (z + 2) = 3 * (z + 1)) : z = 1 := by grind

#print axioms leaf_equal
#print axioms isolated_example_rates
#print axioms isolated_example_z

end GreedyMargins32

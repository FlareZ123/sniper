import Std

namespace ShortTargetCritic

-- The matrix packing step. All thresholds and entries are exact rationals.
-- The analytic manuscript supplies the time estimates and cardinality step.
theorem max_le_bound {a b c : Rat} (ha : a ≤ c) (hb : b ≤ c) : max a b ≤ c := by
  rw [Rat.max_def]
  split <;> assumption

theorem max_mono_bound {a b c d : Rat} (ha : a ≤ c) (hb : b ≤ d) : max a b ≤ max c d := by
  rw [Rat.max_def (n := c) (m := d)]
  split
  · rename_i h; exact max_le_bound (Rat.le_trans ha h) hb
  · rename_i h; exact max_le_bound ha (Rat.le_trans hb ((Rat.le_total (a := c) (b := d)).resolve_left h))

theorem near_uniform {I J : Type} (M : I → I → Rat) (h : I → Rat)
    (tau : J → I) (r : Rat)
    (ultra : ∀ i j k, M i j ≤ max (M i k) (M k j))
    (diam : ∀ j k, M (tau j) (tau k) ≤ r)
    (base : ∀ i, r ≤ h i) (i : I) (j k : J)
    (near : M i (tau j) ≤ h i) : M i (tau k) ≤ h i := by
  exact Rat.le_trans (ultra i (tau k) (tau j)) (max_le_bound near (Rat.le_trans (diam j k) (base i)))

theorem at_most_one_near {I J : Type} (M : I → I → Rat) (h : I → Rat)
    (tau : J → I) (r : Rat)
    (ultra : ∀ i j k, M i j ≤ max (M i k) (M k j))
    (symm : ∀ i j, M i j = M j i)
    (diam : ∀ j k, M (tau j) (tau k) ≤ r)
    (base : ∀ i, r ≤ h i) (i i' : I) (j k : J)
    (sep : max (h i) (h i') < M i i')
    (near : M i (tau j) ≤ h i) : h i' < M i' (tau k) := by
  apply Classical.byContradiction
  intro hn
  have near' : M i' (tau k) ≤ h i' := Rat.not_lt.mp hn
  have same : M i' (tau j) ≤ h i' := near_uniform M h tau r ultra diam base i' k j near'
  have reverse : M (tau j) i' ≤ h i' := by rw [symm (tau j) i']; exact same
  have upper : M i i' ≤ max (h i) (h i') :=
    Rat.le_trans (ultra i i' (tau j)) (max_mono_bound near reverse)
  exact (Rat.not_lt.mpr upper) sep

#print axioms near_uniform
#print axioms at_most_one_near
end ShortTargetCritic

import Std

namespace TwoLongJumps63

/-- A walk's radial coordinates, recording the two triangle inequalities for
    each step length. Distances are natural numbers, as in graph metrics. -/
inductive RadialWalk : Nat → List Nat → Nat → Prop where
  | nil (a : Nat) : RadialWalk a [] a
  | cons {a b c d : Nat} {ds : List Nat} :
      a ≤ b + d → b ≤ a + d → RadialWalk b ds c →
      RadialWalk a (d :: ds) c

/-- Triangle inequality along the entire finite walk, in both directions. -/
theorem radial_bounds {a b : Nat} {ds : List Nat}
    (h : RadialWalk a ds b) : a ≤ b + ds.sum ∧ b ≤ a + ds.sum := by
  induction h with
  | nil a => simp
  | @cons a b c d ds hab hba _ ih =>
    simp only [List.sum_cons]
    omega

def maxStep : List Nat → Nat
  | [] => 0
  | d :: ds => max d (maxStep ds)

theorem sum_le_len_max (ds : List Nat) :
    ds.sum ≤ ds.length * maxStep ds := by
  induction ds with
  | nil => simp [maxStep]
  | cons d ds ih =>
    simp only [List.sum_cons, List.length_cons, maxStep]
    have h₁ := Nat.le_max_left d (maxStep ds)
    have h₂ := Nat.mul_le_mul_left ds.length (Nat.le_max_right d (maxStep ds))
    rw [Nat.add_mul]
    omega

theorem maxStep_mem {ds : List Nat} (h : ds ≠ []) : maxStep ds ∈ ds := by
  induction ds with
  | nil => contradiction
  | cons d ds ih =>
    simp only [maxStep]
    by_cases h₁ : maxStep ds ≤ d
    · rw [Nat.max_eq_left h₁]
      simp
    · have h₂ : d ≤ maxStep ds := by omega
      rw [Nat.max_eq_right h₂]
      have hn : ds ≠ [] := by
        intro e
        subst ds
        simp [maxStep] at h₁
      exact List.mem_cons_of_mem _ (ih hn)

/-- A positive cumulative radial displacement forces a large step. -/
theorem exists_large_step {ds : List Nat} {D n : Nat}
    (hD : 0 < D) (hs : D ≤ ds.sum) (hn : ds.length ≤ n) :
    ∃ d ∈ ds, D ≤ n * d := by
  have hne : ds ≠ [] := by
    intro e
    subst ds
    simp at hs
    omega
  refine ⟨maxStep ds, maxStep_mem hne, ?_⟩
  exact Nat.le_trans hs (Nat.le_trans (sum_le_len_max ds) (Nat.mul_le_mul_right _ hn))

/-- Two distinct large edges in a walk that goes out beyond radius R and
    returns within r, where 2*r ≤ R. They lie in disjoint prefix/suffix lists.
    No independence or probabilistic hypothesis is involved. -/
theorem overshoot_two_large_steps {pre post : List Nat} {M e r R n : Nat}
    (hp : RadialWalk 0 pre M) (hq : RadialWalk M post e)
    (hR : 0 < R) (hM : R ≤ M) (he : e ≤ r) (hr : 2 * r ≤ R)
    (hn : pre.length + post.length ≤ n) :
    (∃ d ∈ pre, R ≤ n * d) ∧ (∃ d ∈ post, R ≤ 2 * (n * d)) := by
  have hpSum : R ≤ pre.sum := by
    have hb := (radial_bounds hp).2
    omega
  have hqSum : M ≤ e + post.sum := (radial_bounds hq).1
  have hpostPos : 0 < post.sum := by omega
  obtain ⟨d, hd, hlarge⟩ := exists_large_step hpostPos (Nat.le_refl post.sum)
    (show post.length ≤ n by omega)
  constructor
  · exact exists_large_step hR hpSum (by omega)
  · exact ⟨d, hd, by omega⟩

/-- The non-overshooting estimate needs only a single large edge. -/
theorem displacement_one_large_step {ds : List Nat} {e r n : Nat}
    (h : RadialWalk 0 ds e) (hr : 0 < r) (he : r ≤ e)
    (hn : ds.length ≤ n) : ∃ d ∈ ds, r ≤ n * d := by
  have hsum := (radial_bounds h).2
  exact exists_large_step hr (by omega) hn

/-- The threshold dichotomy used for the long-stem example: if a small ball
    reaches the finite bush at the end of a stem, the root is far from the
    attachment. This is the numerical part of the tree geometry. -/
theorem shield_distance {H D depth : Nat}
    (h : H ≤ depth + D) (hsmall : 4 * D < H) :
    3 * H < 4 * depth := by omega

#print axioms radial_bounds
#print axioms sum_le_len_max
#print axioms maxStep_mem
#print axioms exists_large_step
#print axioms overshoot_two_large_steps
#print axioms displacement_one_large_step
#print axioms shield_distance

end TwoLongJumps63

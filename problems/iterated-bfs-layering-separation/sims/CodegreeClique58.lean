import Std

/- Counting core for the growing nonadjacent-codegree clique extraction.
   Lists represent vertex sets without repetition in applications. -/
namespace CodegreeClique58

variable {V : Type}

theorem common_count_lower (xs : List V) (p q : V → Bool) :
    xs.length ≤ xs.countP (fun x => !p x) + xs.countP (fun x => !q x) +
      xs.countP (fun x => p x && q x) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;>
      simp [hp, hq] at * <;> omega

theorem count_mono_on (xs : List V) (p q : V → Bool)
    (h : ∀ x, x ∈ xs → p x = true → q x = true) : xs.countP p ≤ xs.countP q := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
    cases hp : p x <;> cases hq : q x
    · simp [hp, hq]; omega
    · simp [hp, hq]; omega
    · have hq' := h x (List.mem_cons_self) hp
      simp [hq] at hq'
    · simp [hp, hq]; omega

/-- Two vertices each missing fewer than a quarter of the test set cannot be
    a nonedge with common-neighbor count at most μ when |T| > 2μ. -/
theorem trimmed_pair_adjacent (E : V → V → Bool) (T : List V) (μ : Nat)
    (u v : V) (_hne : u ≠ v)
    (hcap : E u v = false → T.countP (fun w => E u w && E v w) ≤ μ)
    (hu : 4 * T.countP (fun w => !E u w) < T.length)
    (hv : 4 * T.countP (fun w => !E v w) < T.length)
    (hlarge : 2 * μ < T.length) : E u v = true := by
  cases h : E u v
  · have hc := hcap h
    have hb := common_count_lower T (E u) (E v)
    omega
  · rfl

/-- If z misses u in a clique K, every z-neighbor in K is a common neighbor
    of z,u. Thus the same nonedge cap bounds all outside touches. -/
theorem outside_touch_cap (E : V → V → Bool) (K : List V) (z u : V) (μ : Nat)
    (hzu : E z u = false)
    (hu : u ∈ K)
    (hclique : ∀ v w, v ∈ K → w ∈ K → v ≠ w → E v w = true)
    (hcap : K.countP (fun w => E z w && E u w) ≤ μ) :
    K.countP (E z) ≤ μ := by
  apply Nat.le_trans (count_mono_on K (E z) (fun w => E z w && E u w) ?_) hcap
  intro w hw hzw
  have hne : u ≠ w := by
    intro h; subst w; simp [hzu] at hzw
  simp [hzw, hclique u w hu hw hne]

/-- A list of shared clique vertices is entirely a common-neighbor list
    whenever it is known to exclude the two endpoints. -/
theorem shared_list_forces_edge (E : V → V → Bool) (S : List V)
    (u v : V) (μ : Nat)
    (hcap : E u v = false → S.countP (fun w => E u w && E v w) ≤ μ)
    (hshared : ∀ w, w ∈ S → E u w = true ∧ E v w = true)
    (hlarge : μ < S.length) : E u v = true := by
  cases h : E u v
  · have hc := hcap h
    have hall : S.countP (fun w => E u w && E v w) = S.length := by
      rw [List.countP_eq_length_filter]
      apply List.length_filter_eq_length_iff.mpr
      intro w hw; simp [(hshared w hw).1, (hshared w hw).2]
    omega
  · rfl

end CodegreeClique58

#print axioms CodegreeClique58.common_count_lower
#print axioms CodegreeClique58.count_mono_on
#print axioms CodegreeClique58.trimmed_pair_adjacent
#print axioms CodegreeClique58.outside_touch_cap
#print axioms CodegreeClique58.shared_list_forces_edge

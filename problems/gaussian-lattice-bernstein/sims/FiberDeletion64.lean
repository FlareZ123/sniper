import Std
namespace FiberDeletion64

/-- The union of the named fibers. -/
def UnionOf (F : Nat → Nat → Prop) (xs : List Nat) (u : Nat) : Prop :=
  ∃ i ∈ xs, F i u

/-- A private longitudinal node witnesses the necessity of a transverse fiber. -/
def Private (F : Nat → Nat → Prop) (xs : List Nat) (i : Nat) : Prop :=
  ∃ u, F i u ∧ ∀ j ∈ xs, j ≠ i → ¬ F j u

/-- An inessential fiber can be removed without changing the union. -/
theorem erase_preserves (F : Nat → Nat → Prop) (xs : List Nat) (i : Nat)
    (hi : ¬ Private F xs i) (u : Nat) :
    UnionOf F (xs.erase i) u ↔ UnionOf F xs u := by
  classical
  constructor
  · rintro ⟨j, hj, hju⟩
    exact ⟨j, List.mem_of_mem_erase hj, hju⟩
  · rintro ⟨j, hj, hju⟩
    by_cases hji : j = i
    · subst j
      apply Classical.byContradiction
      intro hn
      apply hi
      refine ⟨u, hju, ?_⟩
      intro k hk hki hku
      exact hn ⟨k, (List.mem_erase_of_ne hki).2 hk, hku⟩
    · exact ⟨j, (List.mem_erase_of_ne hji).2 hj, hju⟩

/-- Every finite family has an irredundant subcover, proved by actual deletion. -/
theorem irredundant_subcover (F : Nat → Nat → Prop) (xs : List Nat) :
    ∃ ys : List Nat, ys.Sublist xs ∧
      (∀ u, UnionOf F ys u ↔ UnionOf F xs u) ∧
      (∀ i ∈ ys, Private F ys i) := by
  classical
  by_cases h : ∀ i ∈ xs, Private F xs i
  · exact ⟨xs, List.Sublist.refl xs, fun _ => Iff.rfl, h⟩
  · obtain ⟨i, hbad⟩ := Classical.not_forall.mp h
    obtain ⟨hi, hni⟩ := Classical.not_imp.mp hbad
    obtain ⟨ys, hs, hu, hp⟩ := irredundant_subcover F (xs.erase i)
    exact ⟨ys, hs.trans List.erase_sublist,
      fun u => (hu u).trans (erase_preserves F xs i hni u), hp⟩
termination_by xs.length
decreasing_by
  have hpos : 0 < xs.length := List.length_pos_iff.mpr (by intro h; simp [h] at hi)
  rw [List.length_erase_of_mem hi]
  omega

/-- The breadth bound applies to each subfamily and hence to inactive fibers. -/
theorem breadth_subcover (F : Nat → Nat → Prop) (xs : List Nat) (b : Nat)
    (hbound : ∀ ys : List Nat, ys.Sublist xs →
       (∀ i ∈ ys, Private F ys i) → ys.length ≤ b)
    (inactive : List Nat) (his : inactive.Sublist xs) :
    ∃ ys : List Nat, ys.Sublist inactive ∧ ys.length ≤ b ∧
      ∀ u, UnionOf F ys u ↔ UnionOf F inactive u := by
  obtain ⟨ys, hs, hu, hp⟩ := irredundant_subcover F inactive
  exact ⟨ys, hs, hbound ys (hs.trans his) hp, hu⟩

/-- Private witnesses in an irredundant family give nonedges in both directions. -/
theorem private_nonedge (F : Nat → Nat → Prop) (xs : List Nat)
    (i j : Nat) (hi : Private F xs i) (hj : j ∈ xs) (hne : j ≠ i) :
    ∃ u, F i u ∧ ¬ F j u := by
  obtain ⟨u, hui, hu⟩ := hi
  exact ⟨u, hui, hu j hj hne⟩

/-- Restricting both sides of a relation retains each private witness in the original relation. -/
theorem restriction_private (F : Nat → Nat → Prop) (P : Nat → Prop)
    (xs : List Nat) (i : Nat)
    (h : Private (fun j u => F j u ∧ P u) xs i) : Private F xs i := by
  obtain ⟨u, ⟨hu, hP⟩, hpriv⟩ := h
  exact ⟨u, hu, fun j hj hji hF => hpriv j hj hji ⟨hF, hP⟩⟩

/-- A finite collection of fiber potential costs, each at most c, pays at most b*c. -/
theorem sum_le_count_mul (ms : List Nat) (c : Nat)
    (h : ∀ m ∈ ms, m ≤ c) : ms.sum ≤ ms.length * c := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := h m (by simp)
    have hs := ih (fun v hv => h v (by simp [hv]))
    simp [Nat.add_mul]
    omega

theorem budget_breadth (ms : List Nat) (b c : Nat)
    (hlen : ms.length ≤ b) (h : ∀ m ∈ ms, m ≤ c) : ms.sum ≤ b*c :=
  Nat.le_trans (sum_le_count_mul ms c h) (Nat.mul_le_mul_right c hlen)

/-- Weighted finite incidence count: selected fibers with cost >= threshold pay the deletion count. -/
theorem activated_count (ms : List Nat) (r : Nat) :
    (ms.filter (fun m => r ≤ m)).length * r ≤ ms.sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    by_cases h : r ≤ m
    · simp [h, Nat.add_mul]
      omega
    · simp [h]
      omega

/-- The geometric top-band budget has the stated monotone dependence. -/
theorem high_charge (n b R k : Nat) (h : R ≤ k) : n*b*R ≤ n*b*k :=
  Nat.mul_le_mul_left (n*b) h

#print axioms erase_preserves
#print axioms irredundant_subcover
#print axioms breadth_subcover
#print axioms private_nonedge
#print axioms restriction_private
#print axioms sum_le_count_mul
#print axioms budget_breadth
#print axioms activated_count
#print axioms high_charge
end FiberDeletion64

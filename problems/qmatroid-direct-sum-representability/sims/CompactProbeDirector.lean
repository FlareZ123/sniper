import Std

namespace CompactProbeDirector

/-- The extension degrees of one bad-plane witness per Frobenius orbit,
    after deleting the common factor s. -/
def witnessBudget : List (Nat × Nat) → Nat
  | [] => 0
  | (e,r)::xs => e*r + witnessBudget xs

def orbitBudget : List (Nat × Nat) → Nat
  | [] => 0
  | (e,_)::xs => e + orbitBudget xs

theorem witness_budget_le (D : Nat) (xs : List (Nat × Nat))
    (hr : ∀ x ∈ xs, x.2 ≤ D) : witnessBudget xs ≤ D * orbitBudget xs := by
  induction xs with
  | nil => simp [witnessBudget, orbitBudget]
  | cons x xs ih =>
    have hx : x.2 ≤ D := hr x (by simp)
    have ht : ∀ y ∈ xs, y.2 ≤ D := by
      intro y hy
      exact hr y (by simp [hy])
    have h1 : x.1*x.2 ≤ D*x.1 := by
      rw [Nat.mul_comm D x.1]
      exact Nat.mul_le_mul_left x.1 hx
    have h2 := ih ht
    simp only [witnessBudget, orbitBudget, Nat.mul_add]
    omega

theorem ground_dimension_bound (h s D : Nat) (xs : List (Nat × Nat))
    (hr : ∀ x ∈ xs, x.2 ≤ D) (he : orbitBudget xs ≤ D)
    (dimW : Nat) (hw : dimW ≤ s * witnessBudget xs) :
    h*dimW ≤ h*s*D*D := by
  have h0 := witness_budget_le D xs hr
  have h1 : witnessBudget xs ≤ D*D :=
    Nat.le_trans h0 (Nat.mul_le_mul_left D he)
  have h2 : dimW ≤ s*(D*D) := Nat.le_trans hw (Nat.mul_le_mul_left s h1)
  calc
    h*dimW ≤ h*(s*(D*D)) := Nat.mul_le_mul_left h h2
    _ = h*s*D*D := by simp [Nat.mul_assoc]

/-- A common partner with all probe restrictions excludes every component
    if each component has one bad probe. Abstract logical core only. -/
theorem simultaneous_exclusion {C P : Type} (ok : C → P → Prop)
    (bad : ∀ c, ∃ p, ¬ ok c p)
    (restriction : ∀ c, ∀ p, ok c p) (c : C) : False := by
  obtain ⟨p,hp⟩ := bad c
  exact hp (restriction c p)

/-- More directly: if one representation component works for all restrictions,
    its existence contradicts a bad restriction for every component. -/
theorem no_common_component {C P : Type} (ok : C → P → Prop)
    (bad : ∀ c, ∃ p, ¬ ok c p) : ¬ ∃ c, ∀ p, ok c p := by
  intro h
  obtain ⟨c,hc⟩ := h
  obtain ⟨p,hp⟩ := bad c
  exact hp (hc p)

#print axioms witness_budget_le
#print axioms ground_dimension_bound
#print axioms no_common_component
end CompactProbeDirector

import Std

/-! Agent 40: structural kernel checks for the private-leaf target-selector
    lemma.  The game-to-final-group correspondence and graph construction
    are proved analytically in the manuscript.  These checks independently
    verify the two logical/counting cores for arbitrary finite group data. -/
namespace CupGuard40

inductive Shape (V : Type) where
  | single (u : V)
  | pair (u v : V)
  | star (u v w : V)
  | chain (u v w : V)

def Shape.labels {V : Type} : Shape V → List V
  | .single u => [u]
  | .pair u v => [u, v]
  | .star u v w => [u, v, w]
  | .chain u v w => [u, v, w]

def Shape.legal {V : Type} (r : V) (E : V → V → Prop)
    (dist : V → V → Nat) : Shape V → Prop
  | .single u => u ≠ r ∧ dist u r = 1
  | .pair u v => u ≠ r ∧ v ≠ r ∧ E u v ∧ dist v r = 2
  | .star u v w => u ≠ r ∧ v ≠ r ∧ w ≠ r ∧ E u w ∧ E v w ∧ dist w r = 3
  | .chain u v w => u ≠ r ∧ v ≠ r ∧ w ≠ r ∧ E u v ∧ dist v w = 2 ∧ dist w r = 3

-- A private leaf has distance one to r and neither endpoint of any edge
-- between non-r vertices can be such a leaf.  In each complete shape of
-- order at most three, a non-singleton occurrence contradicts one of these.
theorem private_leaf_singleton {V : Type} (r : V) (E : V → V → Prop)
    (dist : V → V → Nat) (guard : V → Prop)
    (hd : ∀ u, guard u → dist u r = 1)
    (he : ∀ u v, u ≠ r → v ≠ r → E u v → ¬ guard u ∧ ¬ guard v)
    (s : Shape V) (hl : s.legal r E dist) (z : V)
    (hz : z ∈ s.labels) (hg : guard z) : s = .single z := by
  cases s with
  | single u =>
    simp [Shape.labels] at hz
    subst z
    rfl
  | pair u v =>
    rcases hl with ⟨hu, hv, huv, _⟩
    have h := he u v hu hv huv
    simp [Shape.labels] at hz
    rcases hz with hzu | hzv
    · subst z; exact False.elim (h.1 hg)
    · subst z; exact False.elim (h.2 hg)
  | star u v w =>
    rcases hl with ⟨hu, hv, hw, huw, hvw, _⟩
    have h₁ := he u w hu hw huw
    have h₂ := he v w hv hw hvw
    simp [Shape.labels] at hz
    rcases hz with hzu | hzv | hzw
    · subst z; exact False.elim (h₁.1 hg)
    · subst z; exact False.elim (h₂.1 hg)
    · subst z; exact False.elim (h₁.2 hg)
  | chain u v w =>
    rcases hl with ⟨hu, hv, _, huv, _, hwr⟩
    have h := he u v hu hv huv
    simp [Shape.labels] at hz
    rcases hz with hzu | hzv | hzw
    · subst z; exact False.elim (h.1 hg)
    · subst z; exact False.elim (h.2 hg)
    · subst z; have h1 := hd w hg; omega

-- A group in a legal final partition for an alternate target that uses
-- a guard label must use at least one original vertex.  Each pair here is
-- (number of guard labels, number of original labels).  Empty guard groups
-- are included and need no positive-original hypothesis.  All groups have
-- size at most D (the diameter).  The inequality is summed without any
-- cardinality approximation or restriction on the number of groups.
def guardTotal (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum

def origTotal (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum

theorem group_charge (D g o : Nat) (hs : g + o ≤ D)
    (hpos : 0 < g → 0 < o) : g ≤ (D - 1) * o := by
  by_cases hg : g = 0
  · simp [hg]
  have ho : 1 ≤ o := by apply hpos; omega
  have h₁ : g ≤ D - 1 := by omega
  have h₂ : (D - 1) * 1 ≤ (D - 1) * o := Nat.mul_le_mul_left _ ho
  simpa using Nat.le_trans h₁ (by simpa using h₂)

theorem total_guard_charge (D : Nat) (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 + p.2 ≤ D ∧ (0 < p.1 → 0 < p.2)) :
    guardTotal xs ≤ (D - 1) * origTotal xs := by
  induction xs with
  | nil => simp [guardTotal, origTotal]
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ xs, q.1 + q.2 ≤ D ∧ (0 < q.1 → 0 < q.2) := by
      intro q hq
      exact h q (by simp [hq])
    have h₁ := group_charge D p.1 p.2 hp.1 hp.2
    have h₂ := ih ht
    simp only [guardTotal, origTotal, List.map_cons, List.sum_cons] at *
    rw [Nat.mul_add]
    exact Nat.add_le_add h₁ h₂

theorem no_alternate_target (D n : Nat) (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 + p.2 ≤ D ∧ (0 < p.1 → 0 < p.2))
    (hn : origTotal xs ≤ n) (hg : (D - 1) * n + 1 ≤ guardTotal xs) : False := by
  have ht := total_guard_charge D xs h
  have hb := Nat.mul_le_mul_left (D - 1) hn
  omega

#print axioms private_leaf_singleton
#print axioms group_charge
#print axioms total_guard_charge
#print axioms no_alternate_target
end CupGuard40

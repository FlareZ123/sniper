import Std

namespace ChainEntropy15

-- A finite layer cake: for integer scaled masses the overlap equals min.
def layerCount (m a b : Nat) : Nat :=
  ((List.range m).filter (fun t => decide (t < a ∧ t < b))).length

theorem layerCount_eq (m a b : Nat) : layerCount m a b = min m (min a b) := by
  induction m with
  | zero => simp [layerCount]
  | succ m ih =>
    rw [layerCount, List.range_succ, List.filter_append, List.length_append]
    change layerCount m a b + (List.filter (fun t => decide (t < a ∧ t < b)) [m]).length = _
    rw [ih]
    by_cases h : m < a ∧ m < b
    · simp [h]
      omega
    · simp [h]
      omega

theorem scaled_overlap (m a b : Nat) (ha : a ≤ m) (hb : b ≤ m) :
    layerCount m a b = min a b := by
  rw [layerCount_eq]
  omega

-- Diagonal pivot rectangles are distinct for distinct diagonal cells.
theorem no_two_diagonal (i j : Nat) (cross1 : i ≤ j) (cross2 : j ≤ i) : i = j := by omega

-- At least 2-d units must be diagonal-anchored after spending one unit
-- on the diagonal, for a budget of d; all quantities are scaled integers.
theorem anchor_mass (unit d all anchored nonanchored covered target : Nat)
    (hrow : all ≤ d) (hsplit : all = anchored + nonanchored)
    (hdiag : unit ≤ anchored) (hcell : unit ≤ covered)
    (hcover : covered ≤ target + nonanchored) :
    2 * unit ≤ d + target := by omega

-- Cardinality sorting: strict reverse bits cannot occur on comparable supports.
theorem incomparable_if_reverse {α : Type} (a b : List α) (x : α)
    (ha : x ∈ a) (hb : x ∉ b) (hsize : a.length ≤ b.length)
    (hstrict : (∀ y, y ∈ b → y ∈ a) → (∃ y, y ∈ a ∧ y ∉ b) → b.length < a.length) :
    ¬ ((∀ y, y ∈ a → y ∈ b) ∨ (∀ y, y ∈ b → y ∈ a)) := by
  intro h
  cases h with
  | inl h => exact hb (h x ha)
  | inr h => have hlt := hstrict h ⟨x, ha, hb⟩; omega

-- Pivot splitting in an upper triangle: disjoint left/cross/right cases.
theorem triangle_split (i j p : Nat) (h : i ≤ j) :
    (j < p) ∨ (i ≤ p ∧ p ≤ j) ∨ (p < i) := by omega

theorem triangle_split_unique (i j p : Nat) :
    ¬ ((j < p ∧ i ≤ p ∧ p ≤ j) ∨ (j < p ∧ p < i ∧ i ≤ j) ∨ (i ≤ p ∧ p ≤ j ∧ p < i)) := by omega

#print axioms layerCount_eq
#print axioms scaled_overlap
#print axioms no_two_diagonal
#print axioms anchor_mass
#print axioms incomparable_if_reverse
#print axioms triangle_split
#print axioms triangle_split_unique

end ChainEntropy15

import Std.Tactic

namespace PQSignedBoundary50

-- A vertex at an anchor u reaches v when v <= endpoint u.
def edge (h e : Nat → Nat) (u v : Nat) : Prop :=
  (u < v ∧ v ≤ e u ∧ h u < h v) ∨
  (v < u ∧ u ≤ e v ∧ h v < h u)

-- The central geometric step: a between-anchors separator vertex reaching
-- the right endpoint cannot be nonadjacent to both endpoints of an edge.
theorem between_dominates (h e : Nat → Nat) (u z v : Nat)
    (huz : u < z) (hzv : z < v) (hev : v ≤ e u)
    (hheight : h u < h v) (hzreach : v ≤ e z) :
    edge h e u z ∨ edge h e z v := by
  by_cases hh : h u < h z
  · left; left; exact ⟨huz, by omega, hh⟩
  · right; left; exact ⟨hzv, hzreach, by omega⟩

-- Heights of components decrease from left to right. A neighbor of a
-- component further right then forces an intermediate neighbor.
theorem before_forces (h e : Nat → Nat) (w z x : Nat)
    (hwz : w < z) (hzx : z < x) (hreach : x ≤ e w)
    (hheight : h w < h x) (hrev : h x < h z) : edge h e w z := by
  left; exact ⟨hwz, by omega, by omega⟩

theorem after_forces (h e : Nat → Nat) (x z w : Nat)
    (hxz : x < z) (hzw : z < w) (hreach : w ≤ e z)
    (hheight : h x < h w) (hrev : h z < h x) : edge h e z w := by
  left; exact ⟨hzw, hreach, by omega⟩

-- The signed difference constraint is equivalent to neighbor-color equality.
theorem equal_neighbor (x y a b : Bool) :
    (xor x a = xor y b) ↔ (xor x y = xor a b) := by
  cases x <;> cases y <;> cases a <;> cases b <;> decide

theorem opposite_neighbor (x y a b : Bool) :
    (xor x a ≠ xor y b) ↔ (xor x y = !(xor a b)) := by
  cases x <;> cases y <;> cases a <;> cases b <;> decide

-- All active constraints at a single boundary can be satisfied by one bit
-- exactly when there is no pair with contradictory requirements.
theorem boundary_compatible {ι : Type} (active : ι → Prop) (bit : ι → Bool) :
    (∃ t : Bool, ∀ i, active i → bit i = t) ↔
    (∀ i j, active i → active j → bit i = bit j) := by
  constructor
  · rintro ⟨t, ht⟩ i j hi hj
    exact (ht i hi).trans (ht j hj).symm
  · intro H
    classical
    by_cases h : ∃ i, active i
    · obtain ⟨i, hi⟩ := h
      exact ⟨bit i, fun j hj => H j i hj hi⟩
    · exact ⟨false, fun i hi => False.elim (h ⟨i, hi⟩)⟩

-- Pairwise conflicts of demands with one or two antecedents become positive
-- clauses, and on a fixed boundary the remaining demands are only binary.
theorem unary_binary_conflict (a b c : Bool) :
    ¬ (a = false ∧ (b = false ∧ c = false)) ↔
    (a = true ∨ b = true ∨ c = true) := by
  cases a <;> cases b <;> cases c <;> decide

theorem binary_binary_conflict (a b c d : Bool) :
    ¬ ((a = false ∧ b = false) ∧ (c = false ∧ d = false)) ↔
    (a = true ∨ b = true ∨ c = true ∨ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- Every boundary-bit string extends to a sequence of orientations.
def orientations (t : Nat → Bool) : Nat → Bool
  | 0 => false
  | n+1 => xor (orientations t n) (t n)

theorem orientation_difference (t : Nat → Bool) (n : Nat) :
    xor (orientations t n) (orientations t (n+1)) = t n := by
  simp only [orientations]
  cases orientations t n <;> cases t n <;> decide

#print axioms between_dominates
#print axioms before_forces
#print axioms after_forces
#print axioms equal_neighbor
#print axioms opposite_neighbor
#print axioms boundary_compatible
#print axioms unary_binary_conflict
#print axioms binary_binary_conflict
#print axioms orientation_difference
end PQSignedBoundary50

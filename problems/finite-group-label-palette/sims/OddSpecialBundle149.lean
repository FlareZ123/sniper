import Std

namespace OddSpecialBundle149

/-- A two-pole, two-component cut in a 4-edge-connected Eulerian
suppressed core, when both poles have degree four and there is no edge
between them. -/
theorem two_component_split
    (a₀ b₀ a₁ b₁ : Nat)
    (ha : a₀ + a₁ = 4)
    (hb : b₀ + b₁ = 4)
    (hc₀ : a₀ + b₀ = 4)
    (hpos : 1 ≤ a₀ ∧ 1 ≤ b₀ ∧ 1 ≤ a₁ ∧ 1 ≤ b₁) :
    (a₀ = 2 ∧ b₀ = 2 ∧ a₁ = 2 ∧ b₁ = 2) ∨
    (a₀ = 1 ∧ b₀ = 3 ∧ a₁ = 3 ∧ b₁ = 1) ∨
    (a₀ = 3 ∧ b₀ = 1 ∧ a₁ = 1 ∧ b₁ = 3) := by
  omega

/-- Flipping the adverse side at a pole toggles a component's parity
charge exactly when the number of incidences from that pole is odd. -/
theorem odd_boundary_flip_toggles (q m : Nat) (hm : m % 2 = 1) :
    (q + m) % 2 = (q + 1) % 2 := by
  omega

theorem even_boundary_flip_preserves (q m : Nat) (hm : m % 2 = 0) :
    (q + m) % 2 = q % 2 := by
  omega

/-- In the balanced 2+2 profile, each pole has two incidences into
each component, so changing one pole's adverse side cannot normalize q. -/
theorem balanced_two_incidence_preserves (q : Nat) :
    (q + 2) % 2 = q % 2 := by
  omega

/-- Both poles have odd incidence into either component in a complementary
1+3 / 3+1 split. -/
theorem odd_split_has_odd_incidence
    (a₀ b₀ a₁ b₁ : Nat)
    (h : (a₀ = 1 ∧ b₀ = 3 ∧ a₁ = 3 ∧ b₁ = 1) ∨
         (a₀ = 3 ∧ b₀ = 1 ∧ a₁ = 1 ∧ b₁ = 3)) :
    a₀ % 2 = 1 ∧ b₀ % 2 = 1 ∧ a₁ % 2 = 1 ∧ b₁ % 2 = 1 := by
  rcases h with h | h <;> omega

/-- The odd split therefore admits an adverse-side choice that sets a
designated component charge to zero. -/
theorem odd_split_can_normalize_component_charge
    (q a₀ b₀ a₁ b₁ : Nat)
    (h : (a₀ = 1 ∧ b₀ = 3 ∧ a₁ = 3 ∧ b₁ = 1) ∨
         (a₀ = 3 ∧ b₀ = 1 ∧ a₁ = 1 ∧ b₁ = 3)) :
    ((q % 2 = 0) ∨ ((q + a₀) % 2 = 0)) := by
  have ho := odd_split_has_odd_incidence a₀ b₀ a₁ b₁ h
  omega

/-- For an 8-edge pin cut with at most one obstructed exterior component,
two expensive spins leave deficit at least -2. -/
theorem odd_split_two_pin_deficit (q : Nat) (hq : q ≤ 1) :
    (8 : Int) - 2 * (q : Int) - 8 ≥ -2 := by
  omega

/-- If the center is also pinned, the two genuine star edges add four
to the signed-factor correction. -/
theorem odd_split_three_pin_deficit (q : Nat) (hq : q ≤ 1) :
    (8 : Int) - 2 * (q : Int) + 4 - 12 + 8 ≥ 0 := by
  omega

#print axioms two_component_split
#print axioms odd_boundary_flip_toggles
#print axioms even_boundary_flip_preserves
#print axioms odd_split_can_normalize_component_charge
#print axioms odd_split_two_pin_deficit
#print axioms odd_split_three_pin_deficit

end OddSpecialBundle149

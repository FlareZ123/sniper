import Std

namespace BalancedSeparator149

/-- Boundary incidence counts for two components separated by two poles.
Each component has two incidences at each pole. qᵢ is its required parity
of selected boundary incidences. -/
theorem equal_component_parities_allow_two_pins
    (q₀ q₁ : Nat) (hq₀ : q₀ < 2) (_hq₁ : q₁ < 2) (heq : q₀ = q₁) :
    ∃ x₀ y₀ x₁ y₁ : Nat,
      x₀ ≤ 2 ∧ y₀ ≤ 2 ∧ x₁ ≤ 2 ∧ y₁ ≤ 2 ∧
      x₀ + x₁ = 2 ∧ y₀ + y₁ = 2 ∧
      (x₀ + y₀) % 2 = q₀ ∧ (x₁ + y₁) % 2 = q₁ := by
  by_cases h : q₀ = 0
  · refine ⟨1, 1, 1, 1, by omega, by omega, by omega, by omega,
      by omega, by omega, by omega, by omega⟩
  · refine ⟨1, 0, 1, 2, by omega, by omega, by omega, by omega,
      by omega, by omega, by omega, by omega⟩

/-- Unequal component parities can be met with total pole counts (2,3).
Thus the two poles can be given different low residues, leaving at most one
same-low comparison to repair at the special center. -/
theorem unequal_component_parities_allow_one_low_split
    (q₀ q₁ : Nat) (hq₀ : q₀ < 2) (hq₁ : q₁ < 2) (hne : q₀ ≠ q₁) :
    ∃ x₀ y₀ x₁ y₁ : Nat,
      x₀ ≤ 2 ∧ y₀ ≤ 2 ∧ x₁ ≤ 2 ∧ y₁ ≤ 2 ∧
      x₀ + x₁ = 2 ∧ y₀ + y₁ = 3 ∧
      (x₀ + y₀) % 2 = q₀ ∧ (x₁ + y₁) % 2 = q₁ := by
  by_cases h : q₀ = 0
  · refine ⟨1, 1, 1, 2, by omega, by omega, by omega, by omega,
      by omega, by omega, by omega, by omega⟩
  · refine ⟨2, 1, 0, 2, by omega, by omega, by omega, by omega,
      by omega, by omega, by omega, by omega⟩

/-- The selected equal-signature allocation uses exactly two incidences
at each pole and no more than two from either component. -/
/-- Equal component signatures can also be met with odd total boundary
incidence counts at both poles: three selected incidences at each pole.
This alternative allocation changes both pole low-bit parities together. -/
/-- For two components with m incidences to each pole, equal component
signatures always admit an allocation with odd total selected incidence
count 2m-1 at each pole. -/
theorem equal_component_parities_allow_odd_pole_totals_general
    (m q₀ q₁ : Nat) (hm : 1 ≤ m) (hq₀ : q₀ < 2) (_hq₁ : q₁ < 2) (heq : q₀ = q₁) :
    ∃ x₀ y₀ x₁ y₁ : Nat,
      x₀ ≤ m ∧ y₀ ≤ m ∧ x₁ ≤ m ∧ y₁ ≤ m ∧
      x₀ + x₁ = 2 * m - 1 ∧ y₀ + y₁ = 2 * m - 1 ∧
      (x₀ + y₀) % 2 = q₀ ∧ (x₁ + y₁) % 2 = q₁ := by
  by_cases h : q₀ = 0
  · refine ⟨m - 1, m - 1, m, m, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> omega
  · refine ⟨m - 1, m, m, m - 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

theorem equal_component_parities_allow_odd_pole_totals
    (q₀ q₁ : Nat) (hq₀ : q₀ < 2) (_hq₁ : q₁ < 2) (heq : q₀ = q₁) :
    ∃ x₀ y₀ x₁ y₁ : Nat,
      x₀ ≤ 2 ∧ y₀ ≤ 2 ∧ x₁ ≤ 2 ∧ y₁ ≤ 2 ∧
      x₀ + x₁ = 3 ∧ y₀ + y₁ = 3 ∧
      (x₀ + y₀) % 2 = q₀ ∧ (x₁ + y₁) % 2 = q₁ := by
  by_cases h : q₀ = 0
  · refine ⟨1, 1, 2, 2, by omega, by omega, by omega, by omega,
      by omega, by omega, by omega, by omega⟩
  · refine ⟨1, 2, 2, 1, by omega, by omega, by omega, by omega,
      by omega, by omega, by omega, by omega⟩

theorem equal_case_pole_counts
    (q₀ q₁ : Nat) (hq₀ : q₀ < 2) (hq₁ : q₁ < 2) (heq : q₀ = q₁) :
    ∃ x₀ y₀ x₁ y₁ : Nat,
      x₀ + x₁ = 2 ∧ y₀ + y₁ = 2 ∧
      x₀ ≤ 2 ∧ y₀ ≤ 2 ∧ x₁ ≤ 2 ∧ y₁ ≤ 2 := by
  obtain ⟨x₀,y₀,x₁,y₁,hx₀,hy₀,hx₁,hy₁,hx,hy,hq0,hq1⟩ :=
    equal_component_parities_allow_two_pins q₀ q₁ hq₀ hq₁ heq
  exact ⟨x₀,y₀,x₁,y₁,hx,hy,hx₀,hy₀,hx₁,hy₁⟩

#print axioms equal_component_parities_allow_two_pins
#print axioms unequal_component_parities_allow_one_low_split
#print axioms equal_component_parities_allow_odd_pole_totals

end BalancedSeparator149

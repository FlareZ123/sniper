import Lean

/-- Exact two-element subset count. -/
def choose2 (n : Nat) : Nat := n * (n - 1) / 2

/-- The largest possible inverse-description count using all pairs of edges
    on a v-vertex simple graph. -/
def componentFactor (v : Nat) : Nat := 1 + 2 * choose2 (choose2 v)

theorem componentFactor_three : componentFactor 3 = 7 := by decide
theorem componentFactor_four : componentFactor 4 = 31 := by decide
theorem componentFactor_five : componentFactor 5 = 91 := by decide
theorem componentFactor_six_unbalanced_cap : componentFactor 6 = 211 := by decide

/-- At six vertices balance forces at most 12 arcs. -/
theorem six_vertex_balanced_factor : 133 * 5^6 <= 12^6 := by decide

theorem seven_vertex_factor : 421 * 5^7 <= 12^7 := by decide

theorem ratio_seven_thirds_lt_twelve_fifths : 7 * 5 < 3 * 12 := by decide

/-- Polynomial positivity used to bound F(v+1)/F(v) by 7/3 for v >= 6. -/
theorem ratio_polynomial_positive (v : Nat) (hv : v >= 6) :
    v^3 * (v - 5) + 5*v + 4 > v^2 := by
  have hv5 : v - 5 >= 1 := by omega
  have hv1 : v >= 1 := by omega
  have h1 : v^3 <= v^3 * (v - 5) := by
    simpa using Nat.mul_le_mul_left (v^3) hv5
  have h2 : v^2 <= v^3 := by
    have h := Nat.mul_le_mul_left (v^2) hv1
    simpa [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using h
  omega

/-- Exact integer comparison proving the final C = 83/100 logarithmic bound. -/
theorem conjecture_constant_83_100 :
    166^83 > 160^50 * 3^83 * 11^33 := by decide

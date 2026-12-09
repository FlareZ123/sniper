import Std

-- Algebra underlying the two exterior-power sectors, with a sign suppressed.
theorem sector_difference (s z : Int) :
    (z-s+1)*(z-1) - (s-1) = z*(z-s) := by grind

theorem consecutive_factors (s l : Int) :
    ((s-1)-(l-1)*s*s) - ((s-1)-l*s*s) = s*s := by grind

theorem choose_unit_factor (p s l : Int) (hp : ¬ p ∣ s*s) :
    ¬ p ∣ (s-1)-l*s*s ∨ ¬ p ∣ (s-1)-(l-1)*s*s := by
  by_cases h : p ∣ (s-1)-l*s*s
  · right
    intro h2
    have hd := Int.dvd_sub h2 h
    rw [consecutive_factors] at hd
    exact hp hd
  · exact Or.inl h

theorem scaled_trace_derivative (s l : Int) :
    (s-1) - l*s*s = (s-1)-s*(l*s) := by grind

theorem residual_capacity (s r m e t : Int) :
    (s+r)*(s*m+e)-s*((s+r)*m+e+t) = r*e-s*t := by grind

theorem residual_assembly (s r a m e t : Int) :
    (a-m-1)*s + (s*(m+1)+e) = s*a+e ∧
    (a-m-1)*(s+r) + ((s+r)*(m+1)+e+t) = (s+r)*a+e+t := by
  constructor <;> grind

theorem cut_budget (s h k d : Nat) (_hs : 1 ≤ s) (hd : 1 ≤ d)
    (hh : d-1 ≤ h) (hk : s-d ≤ k) (hds : d ≤ s)
    (budget : h+k < s) : h=d-1 ∧ k=s-d := by omega

theorem duplicate_window_count (s x y n2 : Nat) (h : y=x+n2) (hy : x+s ≤ y) :
    s ≤ n2 := by omega

#print axioms sector_difference
#print axioms consecutive_factors
#print axioms choose_unit_factor
#print axioms scaled_trace_derivative
#print axioms residual_capacity
#print axioms residual_assembly
#print axioms cut_budget
#print axioms duplicate_window_count

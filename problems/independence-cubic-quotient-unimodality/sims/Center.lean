import Std

-- Algebra behind the central coefficient minimum; binomial counting is analytic.
theorem even_center (i k : Int) : (i+1)*(2*k-i+1) ≤ (k+1)^2 := by
  have h : 0 ≤ (i-k)*(i-k) := by
    by_cases h : i-k ≤ 0
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
    · exact Int.mul_nonneg (by omega) (by omega)
  grind

theorem even_center_eq (i k : Int) :
    (i+1)*(2*k-i+1) = (k+1)^2 ↔ i=k := by
  constructor
  · intro h
    have h' : (i-k)*(i-k)=0 := by grind
    have h'' : i-k=0 := by
      rcases Int.mul_eq_zero.mp h' with hz | hz <;> exact hz
    omega
  · intro h
    subst i
    grind

theorem consecutive_product (t : Int) : 0 ≤ t*(t-1) := by
  by_cases h : t ≤ 0
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h (by omega)
  · exact Int.mul_nonneg (by omega) (by omega)

theorem odd_center (i k : Int) : (i+1)*(2*k+2-i) ≤ (k+1)*(k+2) := by
  have h := consecutive_product (i-k)
  grind

theorem odd_center_eq (i k : Int) :
    (i+1)*(2*k+2-i) = (k+1)*(k+2) ↔ i=k ∨ i=k+1 := by
  constructor
  · intro h
    have h' : (i-k)*(i-k-1)=0 := by grind
    rcases Int.mul_eq_zero.mp h' with hz | hz
    · left; omega
    · right; omega
  · intro h
    rcases h with h | h <;> subst i <;> grind

#print axioms even_center
#print axioms even_center_eq
#print axioms odd_center
#print axioms odd_center_eq

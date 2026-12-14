import Std
/-! Exact scalar valuations, degrees 2 through 6; Lean 4.36.0-rc2. -/
namespace PolynomialValuation142
theorem degree_two (e r v : Nat) (h : v+r < (e+1)/2) :
    v+r < e ∧ 2*v+r < e := by omega
theorem degree_three (e r v : Nat) (h : v+r < (2*e+2)/3) :
    v+r < e ∧ 3*v+r < 2*e := by omega
theorem degree_four (e r v : Nat) (h : v+r < (3*e+3)/4) :
    v+r < e ∧ 4*v+r < 3*e := by omega
theorem degree_five (e r v : Nat) (h : v+r < (4*e+4)/5) :
    v+r < e ∧ 5*v+r < 4*e := by omega
theorem degree_six (e r v : Nat) (h : v+r < (5*e+5)/6) :
    v+r < e ∧ 6*v+r < 5*e := by omega
end PolynomialValuation142
#print axioms PolynomialValuation142.degree_two
#print axioms PolynomialValuation142.degree_three
#print axioms PolynomialValuation142.degree_four
#print axioms PolynomialValuation142.degree_five
#print axioms PolynomialValuation142.degree_six

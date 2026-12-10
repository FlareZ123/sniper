import Std
set_option autoImplicit false
set_option warningAsError true
namespace Q1Cut108
theorem cut_offdiag (p q r x y z : Rat)
    (hp : p+x+y=1) (hq : q+x+z=1) (hr : r+y+z=1) :
    x=(1-p-q+r)/2 := by grind
theorem cut_coefficients (a b c : Rat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c)
    (ha' : a ≤ 2) (hb' : b ≤ 2) (hc' : c ≤ 2) :
    a+b+c-6*a < 0 ∧ a+b+c-6*b < 0 ∧ a+b+c-6*c < 0 := by grind
theorem cut_quadratic (a b c x y z : Rat) (h : x+y+z=0) :
    -2*a*x*x-2*b*y*y-2*c*z*z +
      2*(a+b-c)*x*y + 2*(a+c-b)*x*z + 2*(b+c-a)*y*z =
      (a+b+c-6*a)*x*x + (a+b+c-6*b)*y*y + (a+b+c-6*c)*z*z := by
  have hz : z = -x-y := by grind
  subst z
  grind
theorem two_cut_eigenvalue (p : Rat) (hp : p < 2/3) : 2*p-1 < 1/3 := by grind
theorem min_cut_side_parity (n e : Nat) (h : 3*n = 2*e+3) (hn : n>1) : n≥3 ∧ n%2=1 := by omega
theorem removal_preserves_cycle_rank (n e : Nat) (h : 3*n = 2*e+3) (hn : n≥5) :
    e-3 ≥ n-2 := by omega
#print axioms cut_offdiag
#print axioms cut_coefficients
#print axioms cut_quadratic
#print axioms two_cut_eigenvalue
#print axioms min_cut_side_parity
#print axioms removal_preserves_cycle_rank
end Q1Cut108

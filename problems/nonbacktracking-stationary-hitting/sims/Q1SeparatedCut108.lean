import Std
set_option autoImplicit false
set_option warningAsError true
namespace Q1SeparatedCut108

theorem tree_recurrence_denominator (a p : Rat) :
    (a+1)*(a*p-1)-a*(p-1)=a*a*p-1 := by grind

theorem trace_margin_identity (d k p : Rat) :
    k*(d-2)*p+2*(k-1)*(p-1)-d*(k-1)*p = p*(d-2)-2*(k-1) := by grind

theorem trace_margin_nonnegative (d k p : Rat)
    (h : 2*(k-1) ≤ p*(d-2)) :
    d*(k-1)*p ≤ k*(d-2)*p+2*(k-1)*(p-1) := by
  have h' := trace_margin_identity d k p
  grind

theorem cubic_line_sum : (1:Rat)/3 + 2/27 + 6/243 + 20/2187 + 70/19683 = 8755/19683 := by grind

theorem cubic_small_cut (k : Rat) (_hk2 : 2 ≤ k) (hk6 : k ≤ 6) :
    (2*k-3)*(1-(8755:Rat)/19683) ≤ k-1 := by grind

#print axioms tree_recurrence_denominator
#print axioms trace_margin_identity
#print axioms trace_margin_nonnegative
#print axioms cubic_line_sum
#print axioms cubic_small_cut
end Q1SeparatedCut108

import Std
namespace WeakSidon107
-- Cross-multiplied strict first-moment bound, for n >= 11.
theorem triple_bound (m : Int) (hm : 0 ≤ m) :
  let n := m+11
  n*(n-1)*(n-2)*(n-3)+4*n*(n-6)*(n-3)+2*(n-2)*(n-3)+8 <
  2*(n-4)*(n-1)*(n-2)*(n-3) := by
  dsimp
  have h : 2*(m+11-4)*(m+11-1)*(m+11-2)*(m+11-3) -
      ((m+11)*(m+11-1)*(m+11-2)*(m+11-3)+4*(m+11)*(m+11-6)*(m+11-3)+2*(m+11-2)*(m+11-3)+8) =
      m^4+26*m^3+225*m^2+680*m+248 := by grind
  have h2 : 0 ≤ m^2 := Int.pow_nonneg hm
  have h3 : 0 ≤ m^3 := Int.pow_nonneg hm
  have h4 : 0 ≤ m^4 := Int.pow_nonneg hm
  omega
#print axioms triple_bound
end WeakSidon107

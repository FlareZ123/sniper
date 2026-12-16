import Std
set_option warningAsError true
namespace CubicBoundFive16
theorem order_lower (n k r : Nat) (he : n % 2 = 0)
    (hexcess : n+12 ≤ 3*k) (hgap : k<r) (hbound : 5*r ≤ 2*n) : 78≤n := by
  by_cases hn : n≤74
  · omega
  · by_cases h : n=76
    · omega
    · omega
#print axioms order_lower
end CubicBoundFive16

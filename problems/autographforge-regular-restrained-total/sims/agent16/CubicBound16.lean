import Std
set_option warningAsError true
namespace CubicBound16
/-- The arithmetic consequence of the four-isolate repair, cubic handshake,
and the established restrained upper bound. -/
theorem order_lower (n k r : Nat) (he : n % 2 = 0)
    (hexcess : n+10 ≤ 3*k) (hgap : k<r) (hbound : 5*r ≤ 2*n) : 68≤n := by
  by_cases hn : n≤64
  · omega
  · by_cases h : n=66
    · omega
    · omega
#print axioms order_lower
end CubicBound16

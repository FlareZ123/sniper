import Std

/-- The selected odd remainder count Q yields the reserve bound. -/
theorem reserve_bound (a k r p q m : Nat)
    (hr : k + p <= q + r) (hm : 2*m + q <= a+k) :
    2*m+p <= a+r := by omega

/-- One more unchosen reserve component than fixed centers saves a whole edge
from the proposed ceiling, for either parity. -/
theorem reserve_slack (a r p m : Nat)
    (hp : r < p) (hm : 2*m+p <= a+r) : m < (a+1)/2 := by omega

/-- After removal of a single-port center the sum of ceiling corrections is
at most d-1; the integer rounding absorbs the one-unit excess. -/
theorem single_port_bound (a d o m : Nat) (ho : o+1 <= d)
    (hm : 2*m <= a+o+2) : m <= (a+d+1)/2 := by omega

/-- Replacing a tree's edges by one star edge per tree vertex costs one. -/
theorem tree_cost (m v : Nat) (hv : 0 < v) (he : v-1 <= m) :
    m-(v-1)+v = m+1 := by omega

/-- A single hub for q>=4 exposes a strict gain over the conjectured ceiling. -/
theorem branch_slack (a q m : Nat) (hq : 4 <= q)
    (hm : 2*m+q = a+2) : m < (a+1)/2 := by omega

#print axioms reserve_bound
#print axioms reserve_slack
#print axioms single_port_bound
#print axioms tree_cost
#print axioms branch_slack

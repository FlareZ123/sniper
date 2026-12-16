import Std.Tactic

namespace VariableMotif32

-- The root-normalization and missing parent degrees contribute S*z;
-- the linear competitors contribute (S-k)*I.  Only k*I survives
-- at first order, with the displayed (z-I) remainder.
theorem first_order_cancellation (S k z I : Int) :
    S*z - (S-k)*I = k*I + S*(z-I) := by
  rw [Int.sub_mul, Int.mul_sub]
  omega

-- For triples, the total external degree of the two other endpoints
-- plus the restored parent deficits gives the homogeneous scale 2D.
theorem triple_parent_budget (D a b : Nat) (ha : a <= D) (hb : b <= D) :
    (D-a)+(D-b)+a+b = 2*D := by omega

-- An induced linear conflict path consumes at most two vertices of an
-- interior edge in the overlaps with its neighbors.
theorem private_vertices (k a b nprivate : Nat) (ha : a <= 1) (hb : b <= 1)
    (h : nprivate + a + b = k) : k-2 <= nprivate := by omega

-- The first edge needs an uncertain endpoint and k-2 other distinct
-- nprivate endpoints; the root edge may instead lose the root itself.
theorem private_first_or_last (k overlap distinguished nprivate : Nat)
    (ho : overlap <= 1) (hd : distinguished <= 1)
    (h : nprivate + overlap + distinguished = k) : k-2 <= nprivate := by omega

-- The constants in the uniform traveling-front estimate.
theorem front_integral_slack (p : Nat) (hp : 256 <= p) : 2*48 <= p := by omega
theorem front_extension_slack (p : Nat) (hp : 256 <= p) : 8*16 <= p := by omega

#print axioms first_order_cancellation
#print axioms triple_parent_budget
#print axioms private_vertices
#print axioms private_first_or_last
#print axioms front_integral_slack
#print axioms front_extension_slack

end VariableMotif32

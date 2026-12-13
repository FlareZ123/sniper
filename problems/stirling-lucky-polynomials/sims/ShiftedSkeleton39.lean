import Std

namespace ShiftedSkeleton39

/-- A strictly contained interval of special coordinates cannot have equal length. -/
theorem strict_containment_length (a b c d : Nat)
    (hac : a ≤ c) (hcd : c < d) (hdb : d ≤ b)
    (hs : a < c ∨ d < b) : d - c < b - a := by omega

theorem gap_parity (a k : Nat) : (a + 2*k) % 2 = a % 2 := by omega

theorem wide_gap_order (a b x y : Int) (hg : a+3 ≤ b)
    (hx : -1 ≤ x) (hx' : x ≤ 1) (hy : -1 ≤ y) (hy' : y ≤ 1) :
    a+x < b+y := by omega

theorem extend_chain (s a b L : Nat) (hsa : s ≤ a) (hab : a ≤ b)
    (hL : L = a-s) : L + (b-a) = b-s := by omega

theorem prune_weight (current remaining best extension : Nat)
    (he : extension ≤ remaining) (hb : current+remaining ≤ best) :
    current+extension ≤ best := by omega

theorem cap_424 (t : Nat) (ht : 11 ≤ t) : 424 ≤ 48*(t-2) := by omega
theorem cap_316 (t : Nat) (ht : 9 ≤ t) : 316 ≤ 48*(t-2) := by omega
theorem cap_288 (t : Nat) (ht : 8 ≤ t) : 288 ≤ 48*(t-2) := by omega

theorem weight_scale (d w : Nat) (h : d*w = 48) :
    d*w ≤ 48 := by omega

#print axioms strict_containment_length
#print axioms gap_parity
#print axioms wide_gap_order
#print axioms extend_chain
#print axioms prune_weight
#print axioms cap_424
#print axioms cap_316
#print axioms cap_288
#print axioms weight_scale
end ShiftedSkeleton39

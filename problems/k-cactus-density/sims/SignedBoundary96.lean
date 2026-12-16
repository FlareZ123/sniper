import Lean

/-! Scalar rounding and cancellation identities used by the signed-boundary theorem.
These are not a formalization of graph rigidity or the analytic error bounds. -/
namespace SignedBoundary96

theorem clique_round (h d : Nat) :
    21*h+40 < 18*d ↔ (7*h+19)/6 ≤ d := by omega
theorem clique_gap (h d : Nat) : 18*d ≠ 21*h+40 := by omega

theorem wedge_round (h d : Nat) :
    3*h+13 < 18*d ↔ (h+10)/6 ≤ d := by omega
theorem wedge_gap (h d : Nat) : 18*d ≠ 3*h+13 := by omega

theorem matching_round (h p d : Nat) :
    3*h+13 < 18*d+36*p ↔ (h+10)/6-2*p ≤ d := by omega
theorem matching_gap (h p d : Nat) : 18*d+36*p ≠ 3*h+13 := by omega

theorem rollover_round (h d : Nat) :
    21*(h+1)+40+36 < 18*d ↔ 2+(7*(h+1)+19)/6 ≤ d := by omega
theorem rollover_gap (h d : Nat) : 18*d ≠ 21*(h+1)+40+36 := by omega

theorem local_matching_one (x : Int) : 2*x*(1+x)-2*x=2*x*x := by grind
theorem local_matching_two (x : Int) :
    2*x*(1+x)*(1+x)-4*x*(1+x)+2*x=2*x*x*x := by grind

theorem wedge_difference (b0 b1 b2 : Int) :
    (b0-2*b2+b1)-(b0-b1) = -2*(b2-b1) := by grind
theorem signed_cancel (z a b both : Int) (h : a=b) :
    z-a+b-both=z-both := by omega

#print axioms clique_round
#print axioms clique_gap
#print axioms wedge_round
#print axioms wedge_gap
#print axioms matching_round
#print axioms matching_gap
#print axioms rollover_round
#print axioms rollover_gap
#print axioms local_matching_one
#print axioms local_matching_two
#print axioms wedge_difference
#print axioms signed_cancel
end SignedBoundary96

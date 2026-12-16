import Std

namespace C6FiniteCutoff121

-- All charges are multiplied by eight to avoid rounding.
-- An ordinary A-vertex starts with one weight-three high edge and
-- at least half a unit on every other edge.
theorem a_nonleaf (d extraAB extraOther n1 n2 : Int)
    (_hd : 3 <= d) (hn1 : 0 <= n1) (hn2 : 0 <= n2)
    (hAB : 8*n1 + 4*n2 <= extraAB)
    (hOther : 0 <= extraOther) :
    4*(d-3) + extraAB + extraOther - 5*n1 - n2 >= 4*(d-3) := by omega

theorem a_nonleaf_three_positive (n1 n2 other : Int)
    (_h1 : 0 <= n1) (_h2 : 0 <= n2) (ho : 0 <= other)
    (hpos : 1 <= n1+n2+other) :
    3*n1+3*n2+4*other >= 3 := by omega

theorem a_leaf_one_hub_three (q : Int) (hq : q <= 1) :
    8 - 5*q >= 3 := by omega

theorem a_leaf_two_hubs_three (q : Int) (hq : q <= 1) :
    20 - 5*q >= 3 := by omega

theorem a_leaf_large (d q : Int) (hd : 4 <= d) (hq : q <= d-1) :
    12*d-28-5*q >= 3 := by omega

theorem a_donor_large (d q : Int) (hd : 4 <= d) (hq : q <= d-1) :
    4*(d-3)-q >= 1 := by omega

theorem b_no_high_two (d : Int) (hd : 3 <= d) :
    8*d+4-32+4+1 >= 1 := by omega

theorem b_high_two (d : Int) (hd : 3 <= d) :
    8*d+8-32+1 >= 1 := by omega

-- A path between two distinct three-terminal components uses an exit
-- from each. The two selected terminals are private to the respective
-- attachment triples; hence exits that coincide cannot use either
-- selected terminal. Every nonselected exit costs at least three.
theorem private_exit_forced (p q r : Nat)
    (hp : 2 <= p) (hq : 2 <= q) (hr : 1 <= r)
    (h : p+q+r = 5) : p=2 ∧ q=2 ∧ r=1 := by omega

theorem common_exit_impossible (p q : Nat)
    (hp : 3 <= p) (hq : 3 <= q) : p+q ≠ 5 := by omega

theorem neutral_deletion (n e : Int) :
    3*((e-8)-(n-6)+1)-(n-6) = 3*(e-n+1)-n := by omega

-- T=820. The bound m <= 5b+76 and total high degree >= 820h
-- imply 82h <= b+16 (slightly weaker than the rational bound).
theorem high_budget (b m h : Int) (hm : m <= 5*b+76) (hh : 820*h <= 2*m) :
    82*h <= b+16 := by omega

theorem discharge_bound (b h k f : Int)
    (hm : 82*h <= b+16)
    (hd : b <= 41*h + 6601*k + 8*f + 60) :
    b <= 2*(6601*k+8*f+68) := by omega

theorem order_bound (n b k f : Int)
    (hn : n <= 12*b+230)
    (hb : b <= 2*(6601*k+8*f+68))
    (hk : k <= 6082357867539200146)
    (hf : f <= 741479686400000) :
    n <= 963591605171130032731766 := by omega

theorem final_constants :
    2*(820:Nat)^5 = 741479686400000 ∧
    2*(820:Nat)^3 = 1102736000 ∧
    3*741479686400000 + 146 + 5*1102736000^2 = (6082357867539200146:Nat) ∧
    24*(6601*6082357867539200146 + 8*741479686400000+68)+230 = (963591605171130032731766:Nat) := by decide

end C6FiniteCutoff121
#print axioms C6FiniteCutoff121.a_nonleaf
#print axioms C6FiniteCutoff121.a_nonleaf_three_positive
#print axioms C6FiniteCutoff121.a_leaf_one_hub_three
#print axioms C6FiniteCutoff121.a_leaf_two_hubs_three
#print axioms C6FiniteCutoff121.a_leaf_large
#print axioms C6FiniteCutoff121.a_donor_large
#print axioms C6FiniteCutoff121.b_no_high_two
#print axioms C6FiniteCutoff121.b_high_two
#print axioms C6FiniteCutoff121.private_exit_forced
#print axioms C6FiniteCutoff121.common_exit_impossible
#print axioms C6FiniteCutoff121.neutral_deletion
#print axioms C6FiniteCutoff121.high_budget
#print axioms C6FiniteCutoff121.discharge_bound
#print axioms C6FiniteCutoff121.order_bound
#print axioms C6FiniteCutoff121.final_constants

import Std.Tactic

namespace TwoConstantCore105

-- A first bad gap crossing the core boundary has nonnegative start.
theorem first_gap_start (t s x p : Int) (hs : t <= s)
    (hp : s+1 <= p) (hd : p-x <= t+1) : 0 <= x := by omega

-- Positive-label pair counts from two prefix cores.
theorem positive_core_pairs (t r sA sB a : Int)
    (hr : 2*t+2 <= r) (hsA : t <= sA) (hsB : t <= sB)
    (ha : 0 <= a) (har : a <= r) :
    r+sA+1 > 2*t ∧ r+sB+1 > 2*t ∧
    sA+sB+a+1 > 2*t ∧ 2*r-a+1 > 2*t := by omega

-- If the lower C endpoint is too small, the entire other prefix is
-- available as raw partners, exceeding the combined deletion budget.
theorem whole_prefix (t r x : Int) (hr : 2*t+2 <= r) (hx : 0 <= x) :
    r+x+1 > 2*t := by omega

-- The two windows using the B prefix cannot share a hole.
theorem disjoint_prefix_windows (H e p x v : Int)
    (he : 1 <= e) (hp : x < p) (hv : v <= H-e-p) :
    v < H-x := by omega

-- Each complete forbidden window may have zero raw candidates; its
-- algebraic length is still a valid lower bound, even if negative.
theorem three_window_charge (t r H e x y p q n1 n2 n3 : Int)
    (hr : 2*t+2 <= r) (hH : 0 < H)
    (h1 : x+y-H+1 <= n1)
    (h2 : r+H-e-p+1 <= n2)
    (h3 : r+H-e-q+1 <= n3)
    (hcover : n1+n2+n3 <= (t-(p-x)+1)+(t-(q-y)+1)+2*(t-e+1)) :
    False := by omega

-- At radius 2t+2 the opposite-sign pair-projection rectangles are
-- connected by the elementary two-cross-sumsets argument.
theorem rectangle_connected (t r n1 n2 : Int) (hr : 2*t+2 <= r)
    (h1 : r-t <= n1) (h2 : r-t <= n2) : n1+n2 > 2*t+2 := by omega

theorem bridge_candidates (t r a b : Int) (ht : 0 <= t) (hr : 2*t+2 <= r)
    (hab : a+b <= t+1) : (r-a+1)+(r-b) > 2*t := by omega

end TwoConstantCore105

#print axioms TwoConstantCore105.first_gap_start
#print axioms TwoConstantCore105.positive_core_pairs
#print axioms TwoConstantCore105.whole_prefix
#print axioms TwoConstantCore105.disjoint_prefix_windows
#print axioms TwoConstantCore105.three_window_charge
#print axioms TwoConstantCore105.rectangle_connected
#print axioms TwoConstantCore105.bridge_candidates

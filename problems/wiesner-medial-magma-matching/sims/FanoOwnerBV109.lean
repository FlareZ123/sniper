import Std.Tactic.BVDecide
namespace FanoOwnerBV109
abbrev H := BitVec 8
abbrev C := BitVec 3
def mn (x y : H) : H := if x ≤ y then x else y
def count (z w1 w2 w3 w5 w6 : C) : H :=
  (if w1 = z then 1 else 0) + (if w2 = z then 1 else 0) +
  (if w3 = z then 1 else 0) + (if w5 = z then 1 else 0) +
  (if w6 = z then 1 else 0) + (if z = 4 then 1 else 0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
/-- Bit-vector form of the complete low-owner exclusion. Every summand is
    at most 18, and every sum has at most seven terms, so 8 bits suffice. -/
theorem no_low_owner (a b c d e f : H) (w1 w2 w3 w5 w6 : C)
    (bounds : a ≤ 18 ∧ b ≤ 18 ∧ c ≤ 18 ∧ d ≤ 18 ∧ e ≤ 18 ∧ f ≤ 18)
    (mass : a+b+c+d+e+f = 18)
    (low : d < 9)
    (overlap0 : 1 + mn a 2 + mn b 2 ≤ 9)
    (overlap1 : 1 + mn a 8 + mn c 2 + mn e 2 ≤ 9)
    (overlap2 : 1 + mn b 8 + mn c 2 + mn f 2 ≤ 9)
    (overlap3 : 1 + mn c 8 + mn d 2 ≤ 9)
    (overlap4 : 1 + mn a 2 + mn d 8 + mn f 2 ≤ 9)
    (overlap5 : 1 + mn b 2 + mn d 2 + mn e 8 ≤ 9)
    (overlap6 : 1 + mn e 2 + mn f 8 ≤ 9)
    (overlap7 : 1 + mn a 7 + mn b 6 + mn d 3 + mn f 1 ≤ 9)
    (overlap8 : 1 + mn a 5 + mn d 1 + mn e 6 + mn f 5 ≤ 9)
    (overlap9 : 1 + mn a 3 + mn b 4 + mn c 6 + mn e 4 ≤ 9)
    (overlap10 : 1 + mn c 5 + mn d 5 + mn f 7 ≤ 9)
    (p1 : w1 = 1 ∨ w1 = 3 ∨ w1 = 5)
    (p2 : w2 = 2 ∨ w2 = 3 ∨ w2 = 6)
    (p3 : w3 = 3 ∨ w3 = 4)
    (p5 : w5 = 2 ∨ w5 = 4 ∨ w5 = 5)
    (p6 : w6 = 5 ∨ w6 = 6)
    (fit1 : count 1 w1 w2 w3 w5 w6 ≤ a)
    (fit2 : count 2 w1 w2 w3 w5 w6 ≤ b)
    (fit3 : count 3 w1 w2 w3 w5 w6 ≤ c)
    (fit4 : count 4 w1 w2 w3 w5 w6 ≤ d)
    (fit5 : count 5 w1 w2 w3 w5 w6 ≤ e)
    (fit6 : count 6 w1 w2 w3 w5 w6 ≤ f)
    : ¬ (count 3 w1 w2 w3 w5 w6 < c ∨
        count 4 w1 w2 w3 w5 w6 < d ∨
        count 6 w1 w2 w3 w5 w6 < f) := by
  unfold count mn at *
  bv_decide

#print axioms no_low_owner
end FanoOwnerBV109

import Std

/-! Arithmetic core of the rank-eight, <=32-direction classification in PG(1,256).
The dimension-count and field-stabilizer arguments are in the accompanying manuscript. -/
namespace SmallLinearSet45

-- A weight 5,6,7 point leaves all other point weights at most 3,2,1 respectively.
theorem weight5_excluded (n : Nat) (hn : n <= 32)
    (h : 255 <= 31 + (n-1)*7) : False := by omega

theorem weight6_excluded (n : Nat) (hn : n <= 32)
    (h : 255 <= 63 + (n-1)*3) : False := by omega

theorem weight7_excluded (n : Nat) (hn : n <= 32)
    (h : 255 <= 127 + (n-1)) : False := by omega

-- If all weights are <=4, there must be at least six weight-four points.
-- This includes the extremal 31-direction case; parity and the deficit of two matter.
theorem six_weight4 (a b c d : Nat)
    (hn : a+b+c+d <= 32) (hp : a+3*b+7*c+15*d = 255) : 6 <= d := by omega

-- Nontrivial multiplicative stabilizers of a four-dimensional binary space
-- inside F256 are subfields of orders 2,4,16; an extra four slopes forces F16.
theorem stabilizer_order (s : Nat) (hs : s = 1 ∨ s = 3 ∨ s = 15)
    (h : 4 <= s) : s = 15 := by omega

#print axioms weight5_excluded
#print axioms weight6_excluded
#print axioms weight7_excluded
#print axioms six_weight4
#print axioms stabilizer_order
end SmallLinearSet45

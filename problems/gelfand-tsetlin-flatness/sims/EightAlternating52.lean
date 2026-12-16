import Std

namespace EightAlternating52

-- A swap from like-sorted to oppositely-sorted increments strictly raises
-- the first changed value in the increasing multiset order.
theorem swap_balance (x y a b : Nat) (hxy : x < y) (hab : a < b) :
    x+a < y+b ∧ x+a < x+b ∧ x+a < y+a := by omega

-- The chosen base values are strictly increasing in each block when the
-- desired sorted target receives descending shifts.
theorem triple_bases (a b c : Nat) (ha : 3 <= a) (hab : a <= b) (hbc : b <= c) :
    a-3 < b-2 ∧ b-2 < c-1 := by omega

theorem pair_bases (a b : Nat) (s : Nat) (ha : s+1 <= a) (hab : a <= b) :
    a-(s+1) < b-s := by omega

#print axioms swap_balance
#print axioms triple_bases
#print axioms pair_bases
end EightAlternating52

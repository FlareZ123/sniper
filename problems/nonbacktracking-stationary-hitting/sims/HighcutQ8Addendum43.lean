import Std

def rootFreeRemainderLower (r : Nat) : Nat := r * (9-r)
def rootedRemainderLower (r : Nat) : Nat :=
  8 * (r-1) + 6 - 2 * (((r-1)*(r-2))/2 + (r-1))


def rootFreeCutLower (s : Nat) : Nat := s * (9-s)
def rootedCutLower (s : Nat) : Nat := 6 + 8*(s-1) - s*(s-1)

theorem rootFreeEightCutShoreSize (s : Nat) (h2 : 2 <= s) (h7 : s <= 7) :
    8 < rootFreeCutLower s := by
  interval_cases s <;> decide

theorem rootedEightCutShoreSize (s : Nat) (h2 : 2 <= s) (h7 : s <= 7) :
    8 < rootedCutLower s := by
  interval_cases s <;> decide


theorem no_three_disjoint_eight_shores (a b c : Nat)
    (ha : 8 <= a) (hb : 8 <= b) (hc : 8 <= c)
    (h : a+b+c <= 20) : False := by
  omega

theorem five_selected_shores_force_long_chains (a b : Nat)
    (ha : a <= 3) (hb : b <= 3) (h : 5 <= a+b) :
    (a = 3 ∧ 2 <= b) ∨ (b = 3 ∧ 2 <= a) := by
  omega

theorem three_chain_bottom_is_eight (x y z : Nat)
    (h8 : 8 <= x) (hxy : x < y) (hyz : y < z) (h10 : z <= 10) :
    x = 8 := by
  omega

theorem two_chain_bottom_is_eight_or_nine (x y : Nat)
    (h8 : 8 <= x) (hxy : x < y) (h10 : y <= 10) :
    x = 8 ∨ x = 9 := by
  omega

theorem bottom_shores_leave_four_or_five (x y : Nat)
    (hx : x = 8) (hy : y = 8 ∨ y = 9) :
    21-(x+y) = 5 ∨ 21-(x+y) = 4 := by
  rcases hy with h | h <;> subst y <;> subst x <;> decide

theorem rootFreeRemainderContradiction (r : Nat) (hr : r = 4 ∨ r = 5) :
    16 < rootFreeRemainderLower r := by
  rcases hr with h | h <;> subst r <;> decide

theorem rootedRemainderContradiction (r : Nat) (hr : r = 4 ∨ r = 5) :
    16 < rootedRemainderLower r := by
  rcases hr with h | h <;> subst r <;> decide

theorem q8_remainder_boundary_contradiction (rooted : Bool) (r : Nat)
    (hr : r = 4 ∨ r = 5) :
    16 < (if rooted then rootedRemainderLower r else rootFreeRemainderLower r) := by
  cases rooted <;> cases hr <;> decide

#print axioms rootFreeEightCutShoreSize
#print axioms rootedEightCutShoreSize
#print axioms no_three_disjoint_eight_shores
#print axioms five_selected_shores_force_long_chains
#print axioms three_chain_bottom_is_eight
#print axioms two_chain_bottom_is_eight_or_nine
#print axioms bottom_shores_leave_four_or_five
#print axioms rootFreeRemainderContradiction
#print axioms rootedRemainderContradiction
#print axioms q8_remainder_boundary_contradiction

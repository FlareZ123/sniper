import Std

theorem shortening_capacity (s n a1 : Int)
    (h : s*(7+n)-14 <= 2*(9*s+6-s*a1)) :
    s*(n+2*a1-11) <= 26 := by grind

theorem outside_capacity (s n : Int)
    (h : 120 <= 192-s*(3+n)) : s*(3+n) <= 72 := by omega

theorem top_rank_two_bound (n : Int) (hn : 0 <= n)
    (h : 16*(3+n) <= 72) : n <= 1 := by omega

theorem profile_zero (n k : Int) (hn : 7 <= n)
    (hk : 0 <= k) (h : n+2*k-11 <= 26) : n <= 37 ∧ k <= 15 := by omega

theorem profile_one (n k : Int) (hn : 0 <= n)
    (hk : 0 <= k) (h : 2*(n+2*k-11) <= 26) : n <= 24 ∧ k <= 12 := by omega

theorem profile_two (n k : Int) (hn : 0 <= n) (hk : 0 <= k)
    (h : 4*(3+n) <= 72) (row : 3*k <= 21) : n <= 15 ∧ k <= 7 := by omega

theorem profile_three (n k : Int) (hn : 0 <= n) (hk : 0 <= k)
    (h : 8*(3+n) <= 72) (row : 3*k <= 7) : n <= 6 ∧ k <= 2 := by omega

theorem exceptional_points (n z : Int) (hn : n = 0 ∨ n = 1)
    (h : 120+2*z = 192-16*(3+n)) : (n=0 ∧ z=12) ∨ (n=1 ∧ z=4) := by omega

theorem independent_blocks (n z m : Int) (hn : n = 0 ∨ n = 1)
    (h : 120+2*z = 192-16*(3+n)) (hm : 2*m <= z) :
    (n=0 ∧ m<=6) ∨ (n=1 ∧ m<=2) := by omega

theorem hyperplane_count_rank_three (s z : Int) (h : 4*(15-s+2*z)=48) :
    s = 3+2*z := by omega

theorem hyperplane_count_rank_two (s z : Int) (h : 4*(15-s+2*z)=32) :
    s = 7+2*z := by omega

#print axioms shortening_capacity
#print axioms outside_capacity
#print axioms top_rank_two_bound
#print axioms profile_zero
#print axioms profile_one
#print axioms profile_two
#print axioms profile_three
#print axioms exceptional_points
#print axioms independent_blocks
#print axioms hyperplane_count_rank_three
#print axioms hyperplane_count_rank_two

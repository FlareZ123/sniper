import Lean

/- Arithmetic only. The graph-theoretic forcing/discount criteria and
   probabilistic estimates are proved in the accompanying manuscript. -/
namespace RepairThreshold32

theorem general_undiscounted (f d : Nat) (hf : 1 <= f)
    (hdeg : 2 * (f + d) <= 3 * (f + 1))
    (h1 : f = 1 -> d = 0) (h2 : f = 2 -> d = 0)
    (h3 : f = 3 -> d <= 1) (h4 : f = 4 -> d <= 2)
    (h5 : f = 5 -> d <= 3) :
    6 * d <= 5 * (f - 1) := by omega

theorem general_discounted (f d : Nat) (hf : 1 <= f)
    (hsmall : f <= 5) (hd : d <= f)
    (hdeg : 2 * (f + d) <= 3 * (f + 1)) :
    6 * d <= 8 + 5 * (f - 1) := by omega

theorem triangle_free_undiscounted (f d : Nat) (hf : 1 <= f)
    (hdeg : 2 * (f + d) <= 3 * (f + 1))
    (h1 : f = 1 -> d = 0) (h2 : f = 2 -> d = 0)
    (h3 : f = 3 -> d = 0) (h4 : f = 4 -> d <= 1)
    (h5 : f = 5 -> d <= 2) (h6 : f = 6 -> d <= 3)
    (h7 : f = 7 -> d <= 4) :
    4 * d <= 3 * (f - 1) := by omega

theorem triangle_free_discounted (f d : Nat) (hf : 1 <= f)
    (hsmall : f <= 7) (hd : d <= f)
    (hdeg : 2 * (f + d) <= 3 * (f + 1))
    (_h1 : f = 1 -> d = 0) (h2 : f = 2 -> d <= 1)
    (h3 : f = 3 -> d <= 2) :
    4 * d <= 4 + 3 * (f - 1) := by omega

theorem triangle_free_forced_ratio (f d : Nat) (hf : 1 <= f)
    (hdeg : 2 * (f + d) <= 3 * (f + 1))
    (h1 : f = 1 -> d = 0) (h2 : f = 2 -> d <= 1)
    (h3 : f = 3 -> d <= 2) :
    5 * (f + d) <= 9 * f := by omega

theorem initial_hall (f d : Nat) (hall : f + d + 2 <= f + 2) : d = 0 := by omega

theorem third_seed_hall (f d : Nat) (hall : f + d + 3 <= f + 4) : d <= 1 := by omega

theorem fifth_block_pair_count (p j : Nat) (hrows : p + j = 7)
    (hdeg : 2*p + 3*j <= 15) : 6 <= p := by omega

theorem sixth_block_pair_count (p j : Nat) (hrows : p + j = 9)
    (hdeg : 2*p + 3*j <= 18) : p = 9 := by omega

theorem linear_sixth_block_pair_count (p j : Nat) (hrows : p + j = 8)
    (hdeg : 2*p + 3*j <= 18) : 6 <= p := by omega

theorem linear_seventh_block_pair_count (p j : Nat) (hrows : p + j = 10)
    (hdeg : 2*p + 3*j <= 21) : 9 <= p := by omega

theorem linear_eighth_block_pair_count (p j : Nat) (hrows : p + j = 12)
    (hdeg : 2*p + 3*j <= 24) : p = 12 := by omega

theorem root_tree_five_bound (s p q : Nat) (hs : 2 <= s) (hs' : s < 5)
    (hp : p <= s - 1) (hq : 2*q <= 3*(5-s)) : p+q <= 5 := by omega

theorem root_tree_seven_bound (s p q : Nat) (hs : 2 <= s) (hs' : s < 7)
    (hp : p <= s - 1) (hq : 2*q <= 3*(7-s)) : p+q <= 8 := by omega

-- The exact critical slopes at alpha=1/2.
theorem factor_slope_general (a h : Nat) (hh : 5*h <= 21*a) :
    11*a + 5*h <= 32*a := by omega

theorem triangle_free_large_gap (a h : Nat) (ha : 8 <= a)
    (hh : 5*h <= 21*a) :
    7*a + 3*h + 3 < 20*a := by omega

theorem triangle_free_small_gap (a h : Nat) (ha : 0 < a)
    (hh : 5*h <= 21*a) : 2*h < 9*a := by omega

#print axioms general_undiscounted
#print axioms general_discounted
#print axioms triangle_free_undiscounted
#print axioms triangle_free_discounted
#print axioms triangle_free_forced_ratio
#print axioms initial_hall
#print axioms third_seed_hall
#print axioms fifth_block_pair_count
#print axioms sixth_block_pair_count
#print axioms linear_sixth_block_pair_count
#print axioms linear_seventh_block_pair_count
#print axioms linear_eighth_block_pair_count
#print axioms root_tree_five_bound
#print axioms root_tree_seven_bound
#print axioms factor_slope_general
#print axioms triangle_free_large_gap
#print axioms triangle_free_small_gap
end RepairThreshold32

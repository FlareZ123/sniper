import Std

/-! Exact scalar/discrete obligations in the explicit sharp-order proof.
The Gaussian probability estimates, convex geometry and quantifier elimination
are proved separately; this file does not formalize those analytic inputs. -/
namespace ShadowExplicit7

-- Transfer the empirical L2 operator norm from a 1/4-net.
theorem coarse_net (T : Rat) (h : T ≤ 3 + T / 4) : T ≤ 4 := by
  grind

-- Transfer the empirical L1 lower bound from a 1/2048-net.
theorem fine_net (x y : Rat) (hy : 1/256 ≤ y) (hd : y - x ≤ 4/2048) : 1/512 ≤ x := by
  grind

-- Gaussian union bounds using only e > 8/3 and e < 3.
theorem coarse_probability_base : (72 : Rat)^2 < ((8 : Rat)/3)^9 := by grind

theorem fine_probability_base : (17 : Rat)*9/256 < 5/8 := by grind

theorem frobenius_probability_base : (2 : Rat)/(8/3) = 3/4 := by grind

theorem failure_budget_at_two : ((5 : Rat)/8)^2 + (1/4)^2 + (3/4)^4 < 1 := by grind

-- Actual rounding at n >= 60 and all quantities used for complementary pairing.
theorem interval_sizes (n : Nat) (hn : 60 ≤ n) :
    let N := (2*n)/3
    let ell := (N+1)/2
    let L := N-ell
    let lo := max (ell+1) (n-N)
    let hi := min N (n-ell-1)
    N = ell+L ∧ N ≤ 2*L+1 ∧ 20 ≤ L ∧ lo ≤ hi ∧
      hi-lo+1 ≥ L-1 ∧ lo+hi=n ∧ n ≤ 2*N := by
  dsimp
  omega

-- W_ell <= 2^(12*ell), W_N >= 1, every ratio >= 2^(-12),
-- and a bad ratio > 2^40. Clear denominators before comparing exponents.
theorem bad_count (N B : Nat) (h : 2^(52*B) ≤ 2^(12*N)) : 52*B ≤ 12*N := by
  by_cases hgood : 52*B ≤ 12*N
  · exact hgood
  · exfalso
    have hh : 12*N < 52*B := by omega
    have hp := Nat.pow_lt_pow_right (a := 2) (by decide : 1 < 2) hh
    omega

theorem complementary_room (N L B I : Nat) (hN : N ≤ 2*L+1) (hL : 20 ≤ L)
    (hB : 52*B ≤ 12*N) (hI : L-1 ≤ I) : 2*B < I := by omega

-- Two blocks, each with at most 2*m facets, m=2*N, N=floor(2*n/3).
theorem facet_bound (n : Nat) : 3*(8*((2*n)/3)) ≤ 16*n := by omega

-- Explicit lower constant alpha/(16Q) = 2^(-53).
theorem exact_constant : (1 : Rat) / 512 / (16 * (2 : Rat)^40) = 1 / (2 : Rat)^53 := by grind

theorem crude_ratio : (1 : Rat)/4096 ≤ 3/(16*512*(3/2)) := by grind

theorem crude_volume_radius : (8 : Nat)*512 = 2^12 := by decide

theorem cube_small (n : Nat) (h : n < 60) : n ≤ 2^53 := by omega

-- The facet-redundancy bound uses r=k, so (k+r)^2/r=4k
-- (without division, also valid at k=0 as an arithmetic identity).
theorem redundancy_square (k : Nat) : (k+k)^2 = 4*k*k := by grind

#print axioms coarse_net
#print axioms fine_net
#print axioms coarse_probability_base
#print axioms fine_probability_base
#print axioms frobenius_probability_base
#print axioms failure_budget_at_two
#print axioms interval_sizes
#print axioms bad_count
#print axioms complementary_room
#print axioms facet_bound
#print axioms exact_constant
#print axioms crude_ratio
#print axioms crude_volume_radius
#print axioms cube_small
#print axioms redundancy_square
end ShadowExplicit7

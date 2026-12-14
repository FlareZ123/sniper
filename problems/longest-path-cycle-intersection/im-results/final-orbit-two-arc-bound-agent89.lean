import Std.Tactic

/-
The two C-arcs between the F endpoints can each replace the red-core path
between those endpoints in P. Thus each arc has weight at most q, where
c=q+w_F, and consequently 2*w_F<=c. Combining this with the two endpoint
rotation bounds gives a uniform inequality involving c and the path gap.
-/
namespace FinalOrbitTwoArcBound

theorem formal_edge_half (c q wF arc1 arc2 : Nat)
    (hc : c = arc1 + arc2) (hred : c = q + wF)
    (h1 : arc1 <= q) (h2 : arc2 <= q) :
    2*wF <= c := by omega

theorem paired_tail_bound (alpha beta delta wF c X K : Nat)
    (ha : alpha + X >= K) (hb : beta + X >= K)
    (hsum : alpha + beta = wF + delta) (hhalf : 2*wF <= c) :
    c + 2*delta + 4*X >= 4*K := by omega

theorem F01 (alpha beta delta w01 w07 w12 c : Nat)
    (ha : alpha + 2*w07 + 2*w12 >= 17)
    (hb : beta + 2*w07 + 2*w12 >= 17)
    (hsum : alpha + beta = w01 + delta) (hhalf : 2*w01 <= c) :
    c + 2*delta + 8*w07 + 8*w12 >= 68 := by omega

theorem F12 (alpha beta delta w12 w23 c : Nat)
    (ha : alpha + 2*w23 >= 15) (hb : beta + 2*w23 >= 15)
    (hsum : alpha + beta = w12 + delta) (hhalf : 2*w12 <= c) :
    c + 2*delta + 8*w23 >= 60 := by omega

theorem F23 (alpha beta delta w23 w12 c : Nat)
    (ha : alpha + 2*w12 >= 15) (hb : beta + 2*w12 >= 15)
    (hsum : alpha + beta = w23 + delta) (hhalf : 2*w23 <= c) :
    c + 2*delta + 8*w12 >= 60 := by omega

theorem F34 (alpha beta delta w34 w23 w45 c : Nat)
    (ha : alpha + 2*w23 + 2*w45 >= 17)
    (hb : beta + 2*w23 + 2*w45 >= 17)
    (hsum : alpha + beta = w34 + delta) (hhalf : 2*w34 <= c) :
    c + 2*delta + 8*w23 + 8*w45 >= 68 := by omega

theorem F45 (alpha beta delta w45 w56 c : Nat)
    (ha : alpha + 2*w56 >= 15) (hb : beta + 2*w56 >= 15)
    (hsum : alpha + beta = w45 + delta) (hhalf : 2*w45 <= c) :
    c + 2*delta + 8*w56 >= 60 := by omega

theorem F56 (alpha beta delta w56 w45 c : Nat)
    (ha : alpha + 2*w45 >= 15) (hb : beta + 2*w45 >= 15)
    (hsum : alpha + beta = w56 + delta) (hhalf : 2*w56 <= c) :
    c + 2*delta + 8*w45 >= 60 := by omega

theorem F67 (alpha beta delta w67 w56 w07 c : Nat)
    (ha : alpha + 2*w56 + 2*w07 >= 17)
    (hb : beta + 2*w56 + 2*w07 >= 17)
    (hsum : alpha + beta = w67 + delta) (hhalf : 2*w67 <= c) :
    c + 2*delta + 8*w56 + 8*w07 >= 68 := by omega

theorem F07 (alpha beta delta w07 c : Nat)
    (ha : alpha >= 13) (hb : beta >= 13)
    (hsum : alpha + beta = w07 + delta) (hhalf : 2*w07 <= c) :
    c + 2*delta >= 52 := by omega

/-- Conditional all-F reduction: if the global c<=32 bound applies, then
    every F placement forces Delta>=10, using only positivity of the
    adjacent singleton track weights. -/
theorem F01_gap_ge10 (c delta w07 w12 : Nat)
    (h : c + 2*delta + 8*w07 + 8*w12 >= 68)
    (hc : c <= 32) (h07 : 1 <= w07) (h12 : 1 <= w12) :
    delta >= 10 := by omega

theorem F12_gap_ge10 (c delta w23 : Nat)
    (h : c + 2*delta + 8*w23 >= 60)
    (hc : c <= 32) (h23 : 1 <= w23) :
    delta >= 10 := by omega

theorem F23_gap_ge10 (c delta w12 : Nat)
    (h : c + 2*delta + 8*w12 >= 60)
    (hc : c <= 32) (h12 : 1 <= w12) :
    delta >= 10 := by omega

theorem F34_gap_ge10 (c delta w23 w45 : Nat)
    (h : c + 2*delta + 8*w23 + 8*w45 >= 68)
    (hc : c <= 32) (h23 : 1 <= w23) (h45 : 1 <= w45) :
    delta >= 10 := by omega

theorem F45_gap_ge10 (c delta w56 : Nat)
    (h : c + 2*delta + 8*w56 >= 60)
    (hc : c <= 32) (h56 : 1 <= w56) :
    delta >= 10 := by omega

theorem F56_gap_ge10 (c delta w45 : Nat)
    (h : c + 2*delta + 8*w45 >= 60)
    (hc : c <= 32) (h45 : 1 <= w45) :
    delta >= 10 := by omega

theorem F67_gap_ge10 (c delta w56 w07 : Nat)
    (h : c + 2*delta + 8*w56 + 8*w07 >= 68)
    (hc : c <= 32) (h56 : 1 <= w56) (h07 : 1 <= w07) :
    delta >= 10 := by omega

theorem F07_gap_ge10 (c delta : Nat)
    (h : c + 2*delta >= 52) (hc : c <= 32) :
    delta >= 10 := by omega


/-- Any path with interior outside C between two C vertices can be
    combined with either C-arc. Longest-cycle maximality bounds both
    resulting cycles, so the external path is at most half the circumference. -/
theorem external_path_half (c arc1 arc2 ell : Nat)
    (hc : c = arc1 + arc2)
    (h1 : ell + arc1 <= c) (h2 : ell + arc2 <= c) :
    2*ell <= c := by omega

/-- If c<=32 and a tail already has at least 13 edges, every further
    internally-C-avoiding exit path from its endpoint to another C vertex
    has at most three edges. -/
theorem tail_exit_at_most_three (c alpha exit : Nat)
    (hpath : 2*(alpha+exit) <= c)
    (hc : c <= 32) (ha : 13 <= alpha) :
    exit <= 3 := by omega


/-- Any F row with two adjacent singleton groups yields the uniform
    circumference-gap tradeoff once both group weights are positive. -/
theorem uniform_gap_from_two_singletons (c delta x y : Nat)
    (h : c + 2*delta + 8*x + 8*y >= 68)
    (hx : 1 <= x) (hy : 1 <= y) :
    c + 2*delta >= 52 := by omega

/-- Any F row with one adjacent singleton group yields the same tradeoff. -/
theorem uniform_gap_from_one_singleton (c delta x : Nat)
    (h : c + 2*delta + 8*x >= 60)
    (hx : 1 <= x) :
    c + 2*delta >= 52 := by omega


/-- Explicit path-length form: if both alternative concatenations consisting
    of tail A, a C-arc, and tail B are simple paths, longestness bounds their
    lengths by P. Cancelling the common tails bounds both arcs by q. -/
theorem two_arc_replacement (tailA tailB q wF c arc1 arc2 p : Nat)
    (hp : p = tailA + q + tailB)
    (hc : c = arc1 + arc2)
    (hpath1 : tailA + arc1 + tailB <= p)
    (hpath2 : tailA + arc2 + tailB <= p)
    (hred : c = q + wF) :
    2*wF <= c := by omega


end FinalOrbitTwoArcBound

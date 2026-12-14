import Std.Tactic

/-
Necessary arithmetic consequences of the endpoint-rotation separator for the
8-site orbit R=01234567, B=01675342. The graph-theoretic hypotheses are
recorded in problems/longest-path-cycle-intersection/im-results/endpoint-rotation-closure-agent147.md;
this file checks their exact integer consequences and the translation through
alpha+beta=w_F+Delta. It is not a proof of the complete orbit exclusion.
-/
namespace FinalOrbitEndpointBounds

theorem separator_arithmetic (alpha h delta k : Nat)
    (hcut : k + (delta - h + 1) <= h + alpha) (hle : h <= delta) :
    alpha + 2*h >= delta + k + 1 := by omega

theorem rotation_tail_bound (alpha A B : Nat)
    (hcut : 19 <= alpha + 2 * (3 + A + B)) :
    alpha + 2*A + 2*B >= 13 := by omega

theorem F01_tail (alpha w07 w12 : Nat)
    (hcut : 19 <= alpha + 2 * (3 + (w07-1) + (w12-1)))
    (h07 : 1 <= w07) (h12 : 1 <= w12) :
    alpha + 2*w07 + 2*w12 >= 17 := by omega

theorem F12_tail (alpha w23 : Nat)
    (hcut : 19 <= alpha + 2 * (3 + (w23-1))) (h23 : 1 <= w23) :
    alpha + 2*w23 >= 15 := by omega

theorem F23_tail (alpha w12 : Nat)
    (hcut : 19 <= alpha + 2 * (3 + (w12-1))) (h12 : 1 <= w12) :
    alpha + 2*w12 >= 15 := by omega

theorem F34_tail (alpha w23 w45 : Nat)
    (hcut : 19 <= alpha + 2 * (3 + (w23-1) + (w45-1)))
    (h23 : 1 <= w23) (h45 : 1 <= w45) :
    alpha + 2*w23 + 2*w45 >= 17 := by omega

theorem F45_tail (alpha w56 : Nat)
    (hcut : 19 <= alpha + 2 * (3 + (w56-1))) (h56 : 1 <= w56) :
    alpha + 2*w56 >= 15 := by omega

theorem F56_tail (alpha w45 : Nat)
    (hcut : 19 <= alpha + 2 * (3 + (w45-1))) (h45 : 1 <= w45) :
    alpha + 2*w45 >= 15 := by omega

theorem F67_tail (alpha w56 w07 : Nat)
    (hcut : 19 <= alpha + 2 * (3 + (w56-1) + (w07-1)))
    (h56 : 1 <= w56) (h07 : 1 <= w07) :
    alpha + 2*w56 + 2*w07 >= 17 := by omega

theorem F07_tail (alpha : Nat)
    (hcut : 19 <= alpha + 2 * 3) : alpha >= 13 := by omega

theorem F01_gap (alpha beta delta w01 w07 w12 : Nat)
    (ha : alpha + 2*w07 + 2*w12 >= 17)
    (hb : beta + 2*w07 + 2*w12 >= 17)
    (hsum : alpha + beta = w01 + delta) :
    delta + w01 + 4*w07 + 4*w12 >= 34 := by omega

theorem F12_gap (alpha beta delta w12 w23 : Nat)
    (ha : alpha + 2*w23 >= 15) (hb : beta + 2*w23 >= 15)
    (hsum : alpha + beta = w12 + delta) :
    delta + w12 + 4*w23 >= 30 := by omega

theorem F23_gap (alpha beta delta w23 w12 : Nat)
    (ha : alpha + 2*w12 >= 15) (hb : beta + 2*w12 >= 15)
    (hsum : alpha + beta = w23 + delta) :
    delta + w23 + 4*w12 >= 30 := by omega

theorem F34_gap (alpha beta delta w34 w23 w45 : Nat)
    (ha : alpha + 2*w23 + 2*w45 >= 17)
    (hb : beta + 2*w23 + 2*w45 >= 17)
    (hsum : alpha + beta = w34 + delta) :
    delta + w34 + 4*w23 + 4*w45 >= 34 := by omega

theorem F45_gap (alpha beta delta w45 w56 : Nat)
    (ha : alpha + 2*w56 >= 15) (hb : beta + 2*w56 >= 15)
    (hsum : alpha + beta = w45 + delta) :
    delta + w45 + 4*w56 >= 30 := by omega

theorem F56_gap (alpha beta delta w56 w45 : Nat)
    (ha : alpha + 2*w45 >= 15) (hb : beta + 2*w45 >= 15)
    (hsum : alpha + beta = w56 + delta) :
    delta + w56 + 4*w45 >= 30 := by omega

theorem F67_gap (alpha beta delta w67 w56 w07 : Nat)
    (ha : alpha + 2*w56 + 2*w07 >= 17)
    (hb : beta + 2*w56 + 2*w07 >= 17)
    (hsum : alpha + beta = w67 + delta) :
    delta + w67 + 4*w56 + 4*w07 >= 34 := by omega

theorem F07_gap (alpha beta delta w07 : Nat)
    (ha : alpha >= 13) (hb : beta >= 13)
    (hsum : alpha + beta = w07 + delta) :
    delta + w07 >= 26 := by omega

end FinalOrbitEndpointBounds

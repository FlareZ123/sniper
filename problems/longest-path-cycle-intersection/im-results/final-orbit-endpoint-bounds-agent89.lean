import Std.Data.Finset.Basic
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

/-- The two incident blue tracks at each F endpoint give a second,
    independent lower bound on each tail. -/
theorem incident_blue_gap
    (alpha beta delta wF a1 a2 b1 b2 : Nat)
    (ha1 : a1 <= alpha + 1) (ha2 : a2 <= alpha + 1)
    (hb1 : b1 <= beta + 1) (hb2 : b2 <= beta + 1)
    (hsum : alpha + beta = wF + delta) :
    max a1 a2 + max b1 b2 <= wF + delta + 2 := by
  have hA : max a1 a2 <= alpha + 1 := Nat.max_le.mpr ⟨ha1, ha2⟩
  have hB : max b1 b2 <= beta + 1 := Nat.max_le.mpr ⟨hb1, hb2⟩
  omega

theorem F01_blue_gap (alpha beta delta w01 w02 w16 : Nat)
    (h01 : w01 <= alpha + 1) (h02 : w02 <= alpha + 1)
    (h01' : w01 <= beta + 1) (h16 : w16 <= beta + 1)
    (hsum : alpha + beta = w01 + delta) :
    max w01 w02 + max w01 w16 <= w01 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w01 w01 w02 w01 w16 h01 h02 h01' h16 hsum

theorem F12_blue_gap (alpha beta delta w12 w01 w16 w02 w24 : Nat)
    (h01 : w01 <= alpha + 1) (h16 : w16 <= alpha + 1)
    (h02 : w02 <= beta + 1) (h24 : w24 <= beta + 1)
    (hsum : alpha + beta = w12 + delta) :
    max w01 w16 + max w02 w24 <= w12 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w12 w01 w16 w02 w24 h01 h16 h02 h24 hsum

theorem F23_blue_gap (alpha beta delta w23 w02 w24 w34 w35 : Nat)
    (h02 : w02 <= alpha + 1) (h24 : w24 <= alpha + 1)
    (h34 : w34 <= beta + 1) (h35 : w35 <= beta + 1)
    (hsum : alpha + beta = w23 + delta) :
    max w02 w24 + max w34 w35 <= w23 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w23 w02 w24 w34 w35 h02 h24 h34 h35 hsum

theorem F34_blue_gap (alpha beta delta w34 w24 w35 : Nat)
    (h34 : w34 <= alpha + 1) (h35 : w35 <= alpha + 1)
    (h24 : w24 <= beta + 1) (h34' : w34 <= beta + 1)
    (hsum : alpha + beta = w34 + delta) :
    max w34 w35 + max w24 w34 <= w34 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w34 w34 w35 w24 w34 h34 h35 h24 h34' hsum

theorem F45_blue_gap (alpha beta delta w45 w24 w34 w35 w57 : Nat)
    (h24 : w24 <= alpha + 1) (h34 : w34 <= alpha + 1)
    (h35 : w35 <= beta + 1) (h57 : w57 <= beta + 1)
    (hsum : alpha + beta = w45 + delta) :
    max w24 w34 + max w35 w57 <= w45 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w45 w24 w34 w35 w57 h24 h34 h35 h57 hsum

theorem F56_blue_gap (alpha beta delta w56 w35 w57 w16 w67 : Nat)
    (h35 : w35 <= alpha + 1) (h57 : w57 <= alpha + 1)
    (h16 : w16 <= beta + 1) (h67 : w67 <= beta + 1)
    (hsum : alpha + beta = w56 + delta) :
    max w35 w57 + max w16 w67 <= w56 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w56 w35 w57 w16 w67 h35 h57 h16 h67 hsum

theorem F67_blue_gap (alpha beta delta w67 w16 w57 : Nat)
    (h16 : w16 <= alpha + 1) (h67 : w67 <= alpha + 1)
    (h57 : w57 <= beta + 1) (h67' : w67 <= beta + 1)
    (hsum : alpha + beta = w67 + delta) :
    max w16 w67 + max w57 w67 <= w67 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w67 w16 w67 w57 w67 h16 h67 h57 h67' hsum

theorem F07_blue_gap (alpha beta delta w07 w01 w02 w57 w67 : Nat)
    (h01 : w01 <= alpha + 1) (h02 : w02 <= alpha + 1)
    (h57 : w57 <= beta + 1) (h67 : w67 <= beta + 1)
    (hsum : alpha + beta = w07 + delta) :
    max w01 w02 + max w57 w67 <= w07 + delta + 2 := by
  exact incident_blue_gap alpha beta delta w07 w01 w02 w57 w67 h01 h02 h57 h67 hsum

/-- Finite-set form of the endpoint-rotation separator count. Q and O are
    the allowed region for E and its external boundary B; B is disjoint from
    E. The rotation count gives |E|+h>=delta+1, and k-connectivity gives
    |B|>=k. The union-cardinality argument yields the tail lower bound. -/
theorem separator_finset {V : Type} [DecidableEq V]
    (Q O E B : Finset V) (alpha h delta k : Nat)
    (hQ : Q.card = alpha) (hO : O.card = h)
    (hQO : Disjoint Q O)
    (hE : E ⊆ Q ∪ O) (hB : B ⊆ Q ∪ O)
    (hBE : Disjoint B E)
    (hconn : k <= B.card)
    (hrot : delta + 1 <= E.card + h) :
    alpha + 2*h >= delta + k + 1 := by
  have hU : (Q ∪ O).card = alpha + h := by
    rw [Finset.card_union_of_disjoint hQO, hQ, hO]
  have hsub : B ∪ E ⊆ Q ∪ O := Finset.union_subset hB hE
  have hcard : (B ∪ E).card <= (Q ∪ O).card := Finset.card_le_card hsub
  have hdisj : (B ∪ E).card = B.card + E.card :=
    Finset.card_union_of_disjoint hBE
  rw [hdisj, hU] at hcard
  omega


/-- The k=delta=9 endpoint tail bound follows directly from the finite-set
    separator lemma when the allowed region O has size at most 3+A+B. -/
theorem rotation_tail_from_finsets {V : Type} [DecidableEq V]
    (Q O E boundary : Finset V) (alpha Acap Bcap : Nat)
    (hQ : Q.card = alpha)
    (hOsize : O.card <= 3 + Acap + Bcap)
    (hQO : Disjoint Q O)
    (hE : E ⊆ Q ∪ O) (hB : boundary ⊆ Q ∪ O)
    (hBE : Disjoint boundary E)
    (hconn : 9 <= boundary.card)
    (hrot : 10 <= E.card + O.card) :
    alpha + 2*Acap + 2*Bcap >= 13 := by
  have hsep := separator_finset Q O E boundary alpha O.card 9 9
    hQ rfl hQO hE hB hBE hconn hrot
  omega


/-- Endpoint counting: degree at least nine, all neighbors in Q∪O,
    at most |O| neighbors in O, and an injective predecessor rotation
    that adds the original endpoint imply |E|+|O|>=10. -/
theorem rotation_endpoint_count (nQ nO e h : Nat)
    (hdeg : 9 <= nQ + nO)
    (hNO : nO <= h)
    (hpred : nQ + 1 <= e) :
    10 <= e + h := by omega


end FinalOrbitEndpointBounds


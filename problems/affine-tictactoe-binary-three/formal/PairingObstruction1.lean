import Lean
import Lean.Elab.Tactic.Omega

/-!
Arithmetic kernel for the exact F_2^5 affine three-flat pairing bound.
The geometric incidence facts are proved in the accompanying manuscript and
independently checked by the finite exact enumerator. Here n_j counts flats
containing exactly j matching edges.
-/

theorem affine_three_flat_count : 4 * 155 = 620 := by decide

theorem point_pair_incidence_count : (15 * 7) / (3 * 1) = 35 := by decide

theorem total_matching_incidences : 16 * 35 = 560 := by decide

theorem uncovered_flats_from_multiplicities
    (n1 n2 n3 n4 : Nat)
    (hInc : n1 + 2*n2 + 3*n3 + 4*n4 = 560)
    (hPair : 120 ≤ n2 + 3*n3 + 6*n4) :
    120 ≤ 620 - (n1+n2+n3+n4) := by
  omega

theorem equality_forces_only_singletons_and_fourfolds
    (n1 n2 n3 n4 : Nat)
    (hInc : n1 + 2*n2 + 3*n3 + 4*n4 = 560)
    (hPair : 120 ≤ n2 + 3*n3 + 6*n4)
    (hCovered : n1+n2+n3+n4 = 500) :
    n2 = 0 ∧ n3 = 0 ∧ n4 = 20 := by
  omega

theorem partial_matching_uncovered_bound
    (k p n1 n2 n3 n4 : Nat)
    (hInc : n1 + 2*n2 + 3*n3 + 4*n4 = 35*k)
    (hPairs : p ≤ 2*(n2 + 3*n3 + 6*n4))
    (hCovered : n1+n2+n3+n4 ≤ 620) :
    4*(620 - (n1+n2+n3+n4)) + 140*k ≥ 2480 + p := by
  omega

import Lean

/-!
# Exact feasibility threshold for the six exponent inequalities

For the residue-trap construction, write w = k - 1. The six exponent
constraints are feasible exactly when w >= 11. The boundary case w = 11
(order k = 12) needs larger exponents than the generic w >= 13 family.
-/

namespace Erdos881ExponentFamily

def ExponentFeasible (w beta theta gamma : Nat) : Prop :=
  theta >= beta + 1 /\
  gamma >= 10 * theta + 1 /\
  beta * w >= gamma + 2 /\
  gamma >= beta * (w - 1) + 2 /\
  2 * gamma >= beta * (2 * w - 1) + 2 /\
  gamma >= 10 * beta + 1

theorem exponent_feasible_implies_w_ge_11
    (w beta theta gamma : Nat)
    (h : ExponentFeasible w beta theta gamma) : 11 <= w := by
  rcases h with ⟨hTheta, hGamma, hUpper, hLower, hDouble, hBeta⟩
  have hChain : 10 * beta + 13 <= beta * w := by omega
  by_contra hw
  have hw' : w <= 10 := by omega
  have hMul := Nat.mul_le_mul_left beta hw'
  omega

theorem exponent_feasible_exists_of_w_ge_11 (w : Nat) (hw : 11 <= w) :
    exists beta theta gamma, ExponentFeasible w beta theta gamma := by
  by_cases h11 : w = 11
  · refine ⟨13, 14, 141, ?_⟩
    unfold ExponentFeasible
    omega
  · by_cases h12 : w = 12
    · refine ⟨7, 8, 82, ?_⟩
      unfold ExponentFeasible
      omega
    · have h13 : 13 <= w := by omega
      refine ⟨6, 7, 6 * w - 2, ?_⟩
      unfold ExponentFeasible
      omega

theorem exponent_feasibility_iff (w : Nat) :
    (exists beta theta gamma, ExponentFeasible w beta theta gamma) <-> 11 <= w := by
  constructor
  · rintro ⟨beta, theta, gamma, h⟩
    exact exponent_feasible_implies_w_ge_11 w beta theta gamma h
  · exact exponent_feasible_exists_of_w_ge_11 w

theorem k12_minimal_beta (beta theta gamma : Nat)
    (h : ExponentFeasible 11 beta theta gamma) : 13 <= beta := by
  rcases h with ⟨hTheta, hGamma, hUpper, hLower, hDouble, hBeta⟩
  omega

theorem k12_coordinatewise_minimal (beta theta gamma : Nat)
    (h : ExponentFeasible 11 beta theta gamma) :
    13 <= beta /\ 14 <= theta /\ 141 <= gamma := by
  rcases h with ⟨hTheta, hGamma, hUpper, hLower, hDouble, hBeta⟩
  omega

theorem k12_boundary_tuple : ExponentFeasible 11 13 14 141 := by
  unfold ExponentFeasible
  omega

theorem generic_family_tuple (w : Nat) (hw : 13 <= w) :
    ExponentFeasible w 6 7 (6 * w - 2) := by
  unfold ExponentFeasible
  omega

end Erdos881ExponentFamily

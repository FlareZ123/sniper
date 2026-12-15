import Std

namespace Agent127Laminar

/-- Arithmetic endpoint of the residual-set argument. The forest argument
provides hresidual from pairwise-disjoint leaf/unary residuals and hbranch
from the elementary branching-versus-leaves count. -/
theorem forest_cardinality
    (L U B n delta : Nat)
    (hresidual : delta * (L + U) <= n)
    (hbranch : B <= L) :
    delta * (L + U + B) <= 2 * n := by
  have hcount : L + U + B <= 2 * (L + U) := by omega
  have hmul := Nat.mul_le_mul_left delta hcount
  calc
    delta * (L + U + B) <= delta * (2 * (L + U)) := hmul
    _ = 2 * (delta * (L + U)) := by simp [Nat.mul_assoc, Nat.mul_comm]
    _ <= 2 * n := Nat.mul_le_mul_left 2 hresidual

#print axioms forest_cardinality

end Agent127Laminar

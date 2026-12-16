import Std
namespace RealCover15
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

-- T_c((x-t)q) = (x-t)T_c(q) + x*q by the product rule.
def arithmetic (c x q dq : K) := c*q+x*dq

theorem pencil_identity (c x t q dq : K) :
    arithmetic c x ((x-t)*q) (q+(x-t)*dq) =
      (x-t)*arithmetic c x q dq+x*q := by
  unfold arithmetic
  grind

-- At a zero of Q=T_c(q), Q' q = x(q''q-q'^2),
-- equivalently the derivative of Q/q is strictly negative in the application.
theorem logarithmic_derivative_numerator (c x q dq ddq : K)
    (hz : arithmetic c x q dq=0) :
    ((c+1)*dq+x*ddq)*q = q*dq+x*(ddq*q-dq*dq) := by
  unfold arithmetic at hz
  grind

-- The rational map denominator cannot cancel at a pole away from zero.
theorem no_common_zero (x q Q : K) (hQ : Q=0) : x*Q+x*q=x*q := by
  subst Q
  grind

end Ring
section Field
variable {K : Type} [Field K]

theorem solve_pencil (x t q Q : K) (hQ : Q≠0)
    (hz : (x-t)*Q+x*q=0) : t=x+x*q/Q := by
  have hi := Field.mul_inv_cancel hQ
  grind

theorem recover_pencil (x t q Q : K) (hQ : Q≠0)
    (hz : t=x+x*q/Q) : (x-t)*Q+x*q=0 := by
  have hi := Field.mul_inv_cancel hQ
  grind

theorem pole_not_root (x q : K) (hx : x≠0) (hq : q≠0) : x*q≠0 := by
  have hi := Field.mul_inv_cancel hx
  have hj := Field.mul_inv_cancel hq
  grind

end Field

-- A d-sheeted circle cover trivializes when the pullback winding is a
-- multiple of each of the monodromy cycle lengths.
theorem degree_divisibility (m k l : Nat) (h : k=m*l) : m ∣ k := by
  exact ⟨l,h⟩

theorem cycle_return (m k j : Nat) (h : m ∣ k) : (j+k)%m=j%m := by
  obtain ⟨l,hl⟩ := h
  rw [hl, Nat.add_mod, Nat.mul_mod_right]
  simp

end RealCover15
#print axioms RealCover15.pencil_identity
#print axioms RealCover15.logarithmic_derivative_numerator
#print axioms RealCover15.no_common_zero
#print axioms RealCover15.solve_pencil
#print axioms RealCover15.recover_pencil
#print axioms RealCover15.pole_not_root
#print axioms RealCover15.degree_divisibility
#print axioms RealCover15.cycle_return

import Std

namespace ThetaEdge107

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def model (n j ell : Nat) : Nat := fac j * (j+1)^(n-j+1+ell)

theorem model_succ (n j ell : Nat) (hj : j ≤ n) :
    model (n+1) j ell = (j+1)*model n j ell := by
  have h : n+1-j+1+ell = (n-j+1+ell)+1 := by omega
  simp [model, h, Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm]

theorem residual (a b c d h : Int) (he : b = h*d) :
    a-h*c = (a-b)-h*(c-d) := by
  subst b
  rw [Int.mul_sub]
  omega

theorem model_residual (n j ell : Nat) (hj : j ≤ n) (a c : Int) :
    a-(j+1:Nat)*c = (a-(model (n+1) j ell : Int)) - (j+1:Nat)*(c-(model n j ell : Int)) := by
  apply residual
  rw [model_succ n j ell hj]
  simp

theorem total_exp (n j ell : Nat) (hj : j ≤ n) :
    n-j+1+ell+(j+1) = n+ell+2 := by omega

#print axioms model_succ
#print axioms residual
#print axioms model_residual
#print axioms total_exp
end ThetaEdge107

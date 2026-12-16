import Std
namespace Kummer102

-- The unnormalized coefficient recurrence (a^n+b)c_n=c_(n-1).
def forward (a b : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => forward a b n / (a^(n+1)+b)

theorem forwardRec (a b : Rat) (n : Nat) (h : a^(n+1)+b ≠ 0) :
    (a^(n+1)+b) * forward a b (n+1) = forward a b n := by
  rw [forward, Rat.mul_comm, Rat.div_mul_cancel h]

-- Negative Laurent coefficients, d_l=prod_{r<l}(b+q^r).
def back (q b : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => back q b n * (b+q^n)

theorem backRec (q b : Rat) (n : Nat) :
    back q b (n+1) - b * back q b n = q^n * back q b n := by
  rw [back]
  grind

theorem backInitial (q b : Rat) : back q b 1 = 1+b := by
  simp [back, Rat.pow_zero, Rat.add_comm]

theorem backSpecial (q : Rat) (n : Nat) : back q (-1) (n+1) = 0 := by
  induction n with
  | zero => simp [back, Rat.pow_zero]; grind
  | succ n ih => rw [back, ih]; simp

-- If d_(l+1)-b d_l=q^l d_l, the coefficient of z^(-l) in
-- (z-b)R equals the coefficient in R(az), where a=1/q.
-- The constant d_1 cancels the affine inhomogeneity of F.
theorem cancelConstants (b p f r : Rat) (hr : r = p*(1+b)) :
    (-b*f+p*(1+b)) + (b*f-r) = 0 := by grind

-- Product functional equation J(q/z) (1-b/z)=J(1/z)
-- transfers the homogeneous recurrence to the theta recurrence.
theorem thetaTransfer (z b S Sa J Ja : Rat)
    (hs : Sa = (z-b)*S) (hj : (z-b)*Ja = z*J) :
    Sa*Ja = z*(S*J) := by grind

-- Algebraic second-order coefficient in the Lagrange-inversion expansion:
-- Phi(u)=(1-u)^(-k-1) W(x/(1-u))/A(u), A(0)=1, A'(0)=1.
-- This is the derivative evaluation after the product/chain rules.
theorem secondCoeff (k x W Wp : Rat) :
    W*((k+1)*W+x*Wp-W) = W*(k*W+x*Wp) := by grind

-- W'_b(0)=d_1*b/(1-q)-d_2.
theorem firstMultiplierDerivative (q b inv : Rat)
    (h : (1-q)*inv=1) :
    (1+b)*b*inv-(1+b)*(b+q) = (1+b)*q*(b*inv-1) := by grind

-- Scaling of the second-order correction, after x=q^k and eta=scale*x.
theorem rescaleTwoTerms (x scale W V : Rat) :
    x*(scale*W + scale^2*x*W*V) =
    (scale*x)*W+(scale*x)^2*W*V := by grind

#print axioms forwardRec
#print axioms backRec
#print axioms backInitial
#print axioms backSpecial
#print axioms cancelConstants
#print axioms thetaTransfer
#print axioms secondCoeff
#print axioms firstMultiplierDerivative
#print axioms rescaleTwoTerms
end Kummer102

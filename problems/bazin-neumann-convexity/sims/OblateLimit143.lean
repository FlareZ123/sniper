import Std
set_option autoImplicit false

-- All identities are polynomial, hence also valid over the reals.
def limitNumerator (s b x : Int) : Int :=
  (1-s^2)*b^2*x*(x+b)*(s^2+b*x)*(1+b*x) -
  (b^2-s^2)^2*(1-x^2)*(1+b*x) -
  (1-b^2)^2*s^2*(x^2-s^2)*(s^2+b*x)

def a1 (s b : Int) : Int :=
  b^2*(2*s-b)+3*s*(b-s)*(b+s)+5*b^3*s^2+3*b^2*s^3+b*s^2

def a2 (s b : Int) : Int :=
  6*b^4*s+8*b^3*s^2+b^3+b*(b-s)*(b+s)+3*b^2*s^3+3*s*(b-s)*(b+s)

def a3 (s b : Int) : Int :=
  2*b^4+4*b^3*s+b^2*s^2+(b-s)*(b+s)

-- The displayed coefficients are a nonnegative-product certificate on
-- 0<s<=b<=min(1,2s), with bs-b+s>=0.
theorem limit_numerator_expansion (s b y : Int) :
  limitNumerator s b (s+y) = (1-s^2) * (
    (b+s)^2*(1+b*s)*(b*s-b+s)*(b*s+b-s) +
    b*(b+s)*a1 s b*y + b*a2 s b*y^2 + b*a3 s b*y^3 + b^4*y^4) := by
  unfold limitNumerator a1 a2 a3
  grind

theorem first_order_compatibility (theta r s : Int) :
    theta*(1-theta)*r+(1-2*theta)*s =
      (1-theta)^2*(theta*r+s)+theta^2*((1-theta)*r-s) := by grind

theorem boundary_compatibility (theta w : Int) :
    (1-theta)^2*theta+theta^2*w*(1-theta)=
      theta*(1-theta)*(1-theta+theta*w) := by grind

theorem physical_boundary_cross (z w p q P Q Pz Qz AA BB CC tr : Int)
    (hP : Pz=AA-w*BB) (hQ : Qz=BB-w*CC)
    (hT : tr=4*z*AA+4*w*(1-z)*CC+2*p*P+2*q*Q) :
    4*(1-z+w*z)*BB=tr-2*p*P-2*q*Q-4*z*Pz+4*(1-z)*Qz := by grind

theorem determinant_rank_one (P Q f x y : Int) :
    (2*P-4*f*x^2)*(2*Q-4*f*y^2)-(4*f*x*y)^2 =
    4*P*Q-8*f*(Q*x^2+P*y^2) := by grind

#print axioms limit_numerator_expansion
#print axioms first_order_compatibility
#print axioms boundary_compatibility
#print axioms physical_boundary_cross
#print axioms determinant_rank_one

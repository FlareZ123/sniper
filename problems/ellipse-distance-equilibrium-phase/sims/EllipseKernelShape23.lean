import Std

/- Exact rational scalar identities for the pointwise monotone folded
   ellipse kernel. The variables u,v,U,V are arbitrary nonzero roots in
   the algebra; the analytic argument substitutes the positive real
   roots. This file does not formalize differentiation/integration or
   the outward binary64 interval implementation. -/
namespace EllipseKernelShape23

-- Algebraic radicands (ell=a^-2).
def B1 (e q p : Rat) : Rat := e*(1+q*p)^2+(q-p)^2
def B2 (e q p : Rat) : Rat := e*(1-q*p)^2+(q+p)^2
def B3 (e q p : Rat) : Rat := e*(q-p)^2+(1+q*p)^2
def B4 (e q p : Rat) : Rat := e*(q+p)^2+(1-q*p)^2

theorem target_shift (e q p : Rat) :
    B4 e q p-B1 e q p = (1-e)*(1-q^2)*(1-p^2) ∧
    B3 e q p-B2 e q p = (1-e)*(1-q^2)*(1-p^2) := by
  unfold B1 B2 B3 B4
  constructor <;> grind

theorem source_shift (e q p : Rat) :
    B2 e q p-B1 e q p = 4*q*p*(1-e) ∧
    B3 e q p-B4 e q p = 4*q*p*(1-e) := by
  unfold B1 B2 B3 B4
  constructor <;> grind

-- Telescoping differences of inverse powers. Using abstract inverses
-- avoids requiring an unproved tactic identity for division by zero.
theorem inverse_linear (u U a A : Rat) (h : u*a=1) (hU : U*A=1) :
    (U-u)*(a*A)=a-A := by grind

theorem inverse_square (a A d D : Rat) (h : d*D=a-A) :
    d*(D*(a+A))=a^2-A^2 := by grind

theorem inverse_cube (a A d D : Rat) (h : d*D=a-A) :
    d*(D*(a^2+a*A+A^2))=a^3-A^3 := by grind

theorem squared_root_shift (u U a A c : Rat)
    (hu : u*a=1) (hU : U*A=1) (hc : (u+U)*c=1) :
    (U^2-u^2)*(a*A*c)=a-A := by grind

theorem common_sum_shift (u v U V d c1 c2 c C : Rat)
    (h1 : d*c1=U-u) (h2 : d*c2=V-v)
    (h3 : (u+v)*c=1) (h4 : (U+V)*C=1) :
    d*((c1+c2)*c*C)=c-C := by grind

-- d1root=(a*b^3+a^2*b^2+a^3*b)*c, where a=1/u,
-- b=1/v, c=1/(u+v). This is (u^2+uv+v^2)/(u^3v^3(u+v)).
def d1 (a b c : Rat) : Rat := (a*b^3+a^2*b^2+a^3*b)*c

theorem radical_divided_difference (u v a b c : Rat)
    (hu : u*a=1) (hv : v*b=1) (hc : (u+v)*c=1) :
    (v^2-u^2)*d1 a b c=a^3-b^3 := by
  unfold d1
  grind

theorem common_shift_product (d x X y Y dx dy : Rat)
    (hx : d*dx=x-X) (hy : d*dy=y-Y) :
    d*(dx*y+X*dy)=x*y-X*Y := by grind

theorem common_shift_sum (d a1 a2 a3 A1 A2 A3 z1 z2 z3 : Rat)
    (h1 : d*z1=a1-A1) (h2 : d*z2=a2-A2) (h3 : d*z3=a3-A3) :
    d*(z1+z2+z3)=a1+a2+a3-(A1+A2+A3) := by grind

-- The two separate differences of d1 in the normalized source formula.
-- h43 is f(B4)-f(B3)=4qp(1-e)d43.
-- hshift is d14-d23=4qp(1-e)d2, including coincident roots by continuity.
theorem source_pair_factor (e q p f3 f4 d14 d23 d43 d2 : Rat)
    (h43 : f4-f3=4*q*p*(1-e)*d43)
    (hs : d14-d23=4*q*p*(1-e)*d2) :
    -(1-p)*f4+(1+p)*f3 = p*(f3+f4-4*q*(1-e)*d43) ∧
    (q+p)*d14-(q-p)*d23 = p*(d14+d23+4*q^2*(1-e)*d2) := by
  constructor <;> grind

-- The initial target factorization before removal of p=0.
theorem target_pair_factor (e q p f1 f2 f3 f4 d14 d23 : Rat)
    (h14 : f1-f4=(1-e)*(1-q^2)*(1-p^2)*d14)
    (h23 : f2-f3=(1-e)*(1-q^2)*(1-p^2)*d23) :
    (q+p)*f1-(q-p)*f2+(1-q*p)*f3-(1+q*p)*f4 =
      (1-q)*(-(1-p)*f4+(1+p)*f3) +
      (1-q^2)*(1-e)*(1-p^2)*((q+p)*d14-(q-p)*d23) := by grind

-- Reciprocal reflection q -> Q=1/q of the signed branch. Multiply
-- radicands by q^2; no singular division is used at q=1.
theorem reflection_radicands (e q p Q : Rat) (h : q*Q=1) :
    q^2*B1 e Q p=B4 e q p ∧ q^2*B2 e Q p=B3 e q p ∧
    q^2*B3 e Q p=B2 e q p ∧ q^2*B4 e Q p=B1 e q p := by
  unfold B1 B2 B3 B4
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

theorem reflection_numerator (q p Q f1 f2 f3 f4 : Rat) (h : q*Q=1) :
    (Q+p)*(q^3*f4)-(Q-p)*(q^3*f3)+(1-Q*p)*(q^3*f2)-(1+Q*p)*(q^3*f1) =
      -q^2*((q+p)*f1-(q-p)*f2+(1-q*p)*f3-(1+q*p)*f4) := by grind

theorem reflection_forcing_polynomials (e q Q : Rat) (h : q*Q=1) :
    q^2*(e+Q^2)=1+e*q^2 ∧ q^2*(1+e*Q^2)=e+q^2 ∧
    q^3*(e+(2-e)*Q^2)=q*(e*q^2+2-e) ∧
    q^3*(Q*(e*Q^2+2-e))=e+(2-e)*q^2 := by
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

-- Derivative numerator of the opposite triangular branch:
-- Lminus=(1-p^2)*A(q,p)/(1-q^2).
-- Set d=1-q^2, t=1-p^2. The quotient derivative is
-- t*(d*Aq+2*q*A)/d^2, so the accepted positive numerator is enough.
theorem minus_derivative_positive (q p A Aq : Rat)
    (hq0 : 0<=q) (hq1 : q<1) (hp0 : 0<=p) (hp1 : p<1)
    (h : 0<(1-q^2)*Aq+2*q*A) :
    0 < (1-p^2)*((1-q^2)*Aq+2*q*A)/(1-q^2)^2 := by
  have hq2 : q^2 <= q := calc
    q^2 = q*q := by grind
    _ <= 1*q := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hq1) hq0
    _ = q := by grind
  have hp2 : p^2 <= p := calc
    p^2 = p*p := by grind
    _ <= 1*p := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hp1) hp0
    _ = p := by grind
  have hq : 0<1-q^2 := by grind
  have hp : 0<1-p^2 := by grind
  rw [Rat.div_def]
  exact Rat.mul_pos (Rat.mul_pos hp h) (Rat.inv_pos.mpr (Rat.pow_pos hq))

#print axioms target_shift
#print axioms source_shift
#print axioms inverse_linear
#print axioms inverse_square
#print axioms inverse_cube
#print axioms squared_root_shift
#print axioms common_sum_shift
#print axioms radical_divided_difference
#print axioms common_shift_product
#print axioms common_shift_sum
#print axioms source_pair_factor
#print axioms target_pair_factor
#print axioms reflection_radicands
#print axioms reflection_numerator
#print axioms reflection_forcing_polynomials
#print axioms minus_derivative_positive
end EllipseKernelShape23

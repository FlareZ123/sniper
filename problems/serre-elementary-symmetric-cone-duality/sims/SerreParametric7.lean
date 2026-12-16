import Std

namespace SerreParametric7

-- The excess coefficient beta contributes four separable terms.
theorem excess_objective (S0 S1 T0 T1 b t s e p H : Rat)
    (he : e=b*S0*T1) (hp : p*S0=S1)
    (hH : H=b*S0*T0) :
    b*(S0+S1*t)*(T0+T1*s)=H+b*S1*T0*t+e*s+p*e*t*s := by grind

-- Additional A-derivative is positive inside the feasible product-sum region.
theorem excess_sum_derivative (w A p : Rat)
    (_hw : 0 < w) (hA : 0 < A) (_hp : 0 <= p) (hp1 : 2*p < 1)
    (h : A <= 1+w) : 0 < 1+w-2*p*(1+w-A) := by
  have h0 := Rat.mul_nonneg (show 0 <= 1-2*p by grind) (show 0 <= 1+w-A by grind)
  grind

-- At a feasible asymmetric stationary point, the base product derivative
-- is bounded by the escape discriminant, and the extra derivative is negative.
theorem base_product_bound (L M D w A : Rat)
    (hD : 0 < D) (hw : 0 < w) (hL : 2*D < L)
    (hA : 2*D*(1-A) > (L-2*D)*w)
    (hG : 4*D*(L+M) <= L*L) :
    (M+D)*w*w < D*(1-A)*(1-A) := by
  have hpos := Rat.mul_pos (show 0 < L-2*D by grind) hw
  have h1 : 0 < 2*D*(1-A) := by grind
  have h2 := Rat.mul_lt_mul_of_pos_right hA h1
  have h3 := Rat.mul_lt_mul_of_pos_left hA hpos
  have h4 : 4*D*D*(1-A)*(1-A) > (L-2*D)*(L-2*D)*w*w := by grind
  have hww := Rat.mul_nonneg (show 0 <= w by grind) (show 0 <= w by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_right hG hww
  have h6 : 4*D*(D*(1-A)*(1-A)) > 4*D*((M+D)*w*w) := by grind
  apply Classical.byContradiction
  intro hn
  have hh := Rat.mul_le_mul_of_nonneg_left (show D*(1-A)*(1-A) <= (M+D)*w*w by grind) (show 0 <= 4*D by grind)
  grind

theorem excess_product_negative (w A p : Rat)
    (hw : 0 < w) (hw1 : w <= 1) (hA : w < A)
    (hp : 0 <= p) (hp1 : p < 1) :
    p*(w*w-(1-A)*(1-A)) < A := by
  have h0 := Rat.mul_nonneg (show 0 <= w by grind) (show 0 <= 1-w by grind)
  have h1 := Rat.mul_nonneg hp (show 0 <= w-w*w by grind)
  have h2 := Rat.mul_pos (show 0 < 1-p by grind) hw
  have hsq : 0 <= (1-A)*(1-A) := by
    by_cases h : 0 <= 1-A
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg (show 0 <= A-1 by grind) (show 0 <= A-1 by grind)
      grind
  have h3 := Rat.mul_nonneg hp hsq
  grind

-- Derivative numerator of the equal-degree symmetric objective.
theorem quartic_expand (L M d e z : Rat) :
    (L*z*z*z + M*z*z*z*z) + e*(z*z*z-z)
      + d*(z-1)*(z-1)*(z*z-1) =
    (M+d)*z*z*z*z+(L+e-2*d)*z*z*z+(2*d-e)*z-d := by grind

-- The base dimensionless bounds a=L/D and c=C/D.
theorem a_base_lower_identity (n k : Rat) :
    n*(n-2)-(n-k)*(n-1)=n*(k-1)-k := by grind

theorem c_base_upper_identity (n k l : Rat) :
    (n-k)*(l-1)-(l-k)*(n-1)=(k-1)*(n-l) := by grind

theorem l_mixed_min_identity (l : Rat) :
    l*(l+1)-6*(l-1)=(l-2)*(l-3) := by grind

theorem mixed_bound_combination (D d p e a0 c0 ci a c : Rat)
    (hd : d=D+p*e) (ha : d*a=D*a0) (hc : d*c=D*c0+p*e*ci) :
    d*(a+2*c-6)=D*(a0+2*c0-6)+p*e*(2*ci-6) := by grind

-- Hessian ratio calculation: after multiplication by positive denominators.
-- q=s*K/d, A=M*(N+s), (K+A)*t^2=K, f(t)=(1-t)^2/t.
theorem ratio_numerator (M d K A N s t q : Rat)
    (hq : d*q=s*K) (hA : A=M*(N+s)) (ht : A*t*t=K*(1-t*t)) :
    (M*t*t*s*s + d*(1-s*s)*(1-t*t))*(N+s) =
    d*(1-t)*(1+t)*((1-s*s)*(N+s)+s*q) := by grind

-- Endpoint discriminants for c=2+2/N and c=N+1.  The interpolation
-- between them is concave in q.
def hnum (N s q : Rat) : Rat := (1-s*s)*(N+s)+s*q
def delta (N s q : Rat) : Rat := (N+s)*(N+s)*q - hnum N s q*hnum N s q

theorem delta_low (N s q : Rat) (h : N*q=N+2*s+N*s*s) :
    N*N*delta N s q =
    s*s*(N*N-1)*(3*N*N+6*N*s-(N*N-4)*s*s) := by
  unfold delta hnum
  grind

theorem delta_high (N s : Rat) :
    delta N s ((1-s)*(1-s)+(N+1)*s) =
    s*(N+1)*(N*(N-2)+3*(N-1)*s+3*s*s) := by
  unfold delta hnum
  grind

theorem delta_interpolate (N s q0 q1 w : Rat) :
    delta N s ((1-w)*q0+w*q1) =
    (1-w)*delta N s q0+w*delta N s q1+w*(1-w)*s*s*(q1-q0)*(q1-q0) := by
  unfold delta hnum
  grind

-- Positive-polynomial certificate on c in [1,8/3], 0<s<1:
-- s=x/(1+x), c=(3+8*y)/(3*(1+y)), x>0,y>=0.
def S (x : Rat) := 1+x
def V (y : Rat) := 3*(1+y)
def Cn (y : Rat) := 3+8*y
def Qn (x y : Rat) := V y+Cn y*x*S x
def Pn (x y : Rat) := V y+(6*V y-Cn y)*x*S x
def Hn (x y : Rat) := (S x*S x-x*x)*(3*S x+x)*V y+x*Qn x y

def poly (x y : Rat) : Rat :=
  (3888+15552*y+23328*y^2+15552*y^3+3888*y^4)
  + x*(31104+202176*y+379404*y^2+276696*y^3+68364*y^4)
  + x^2*(154224+1327536*y+2576664*y^2+1841616*y^3+438264*y^4)
  + x^3*(670032+5088528*y+9334692*y^2+6380928*y^3+1464732*y^4)
  + x^4*(1859760+11443680*y+19500480*y^2+12762960*y^3+2846400*y^4)
  + x^5*(2759184+14622336*y+23478804*y^2+14871336*y^3+3253184*y^4)
  + x^6*(1959552+9635328*y+14972472*y^2+9327168*y^3+2025472*y^4)
  + x^7*(497664+2448576*y+3811644*y^2+2385216*y^3+521984*y^4)

set_option maxHeartbeats 4000000 in
theorem rectangle_identity (x y : Rat) :
    16*Pn x y*Pn x y*(3*S x+x)*(3*S x+x)*Qn x y*V y*S x*S x
      -(4*Pn x y-(6*V y-2*Cn y)*x*S x)^2*Hn x y*Hn x y =
    x*S x*S x*poly x y := by
  simp only [Pn, Hn, Qn, S, V, Cn, poly]
  grind

-- Scalar contradiction used for the stationary radical's sign.
theorem stat_sign_core (U W Vstat t X : Rat)
    (hU : 0 < U) (ht : 0 < t) (ht1 : t < 1)
    (hW : W=X-U) (hstat : Vstat*t+W*t*t=U)
    (hX : X <= 2*U) : 0 < Vstat := by
  have ht2 := Rat.mul_pos ht ht
  have ht3 := Rat.mul_pos (show 0 < 1-t by grind) (show 0 < 1+t by grind)
  have hWle : W <= U := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hWle (show 0 <= t*t by grind)
  have h2 := Rat.mul_pos hU (show 0 < 1-t*t by grind)
  have hvt : 0 < Vstat*t := by grind
  apply Classical.byContradiction
  intro hn
  have h3 := Rat.mul_nonneg (show 0 <= -Vstat by grind) (show 0 <= t by grind)
  grind

theorem V_sign_aux (N X U Vstat E : Rat)
    (hN : 0 < N) (hV : Vstat=N*X+2*U-E)
    (hE : E <= 2*(N+1)*U) (hn : Vstat <= 0) : X <= 2*U := by
  apply Classical.byContradiction
  intro h
  have h1 := Rat.mul_lt_mul_of_pos_left (show 2*U < X by grind) hN
  grind

-- At a supercritical mixed stationary point, Vstat cannot be nonpositive.
theorem stationary_V_positive (N L M d e s t U Vstat W : Rat)
    (hN : 0 < N) (_hM : 0 < M) (hd : 0 < d)
    (hs : 0 < s) (hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1)
    (hL : L=N*M) (hU : U=d*(1-s*s))
    (hV : Vstat=L*s*s+(2*d-e)*(1-s*s))
    (hW : W=M*s*s-U) (hstat : Vstat*t+W*t*t=U)
    (he : e <= 2*(N+1)*d) : 0 < Vstat := by
  have hs3 := Rat.mul_pos (show 0 < 1-s by grind) (show 0 < 1+s by grind)
  have hUpos : 0 < U := by
    have hp := Rat.mul_pos hd (show 0 < 1-s*s by grind)
    grind
  have hbound := Rat.mul_le_mul_of_nonneg_right he (show 0 <= 1-s*s by grind)
  have hE : e*(1-s*s) <= 2*(N+1)*U := by grind
  have hVe : Vstat=N*(M*s*s)+2*U-e*(1-s*s) := by grind
  apply Classical.byContradiction
  intro hn
  have hX := V_sign_aux N (M*s*s) U Vstat (e*(1-s*s)) hN hVe hE (show Vstat <= 0 by grind)
  exact hn (stat_sign_core U W Vstat t (M*s*s) hUpos ht ht1 hW hstat hX)

#print axioms excess_objective
#print axioms excess_sum_derivative
#print axioms base_product_bound
#print axioms excess_product_negative
#print axioms quartic_expand
#print axioms a_base_lower_identity
#print axioms c_base_upper_identity
#print axioms l_mixed_min_identity
#print axioms mixed_bound_combination
#print axioms ratio_numerator
#print axioms delta_low
#print axioms delta_high
#print axioms delta_interpolate
#print axioms rectangle_identity
#print axioms stationary_V_positive
end SerreParametric7

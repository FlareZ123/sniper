import Std
set_option warningAsError true
set_option maxHeartbeats 1500000

namespace Secant30

-- The exact difference of the two reciprocal-quadratic secant coefficients.
theorem secant_factor (l r J x A B : Rat)
    (ha : A=1+l*l) (hb : B=1+r*r) (hx : 2*x=J*B) :
    (l+r)*J*J*A*B*B+4*(l+r)*B-2*J*J*A*B*B*r-8*r*A
      =4*(r-l)*(2*l*r+r*r-1-x*x*A) := by
  have h := congrArg (fun t : Rat => t*t) hx
  grind

-- Positive factor of the strict secant comparison on 1<=l<r, x<1.
theorem secant_positive (l r x : Rat) (hl : 1<=l) (hr : l<r)
    (hx0 : 0<x) (hx1 : x<1) : 0<2*l*r+r*r-1-x*x*(1+l*l) := by
  have hlpos : 0<l := by grind
  have hrpos : 0<r := by grind
  have h1 := Rat.mul_lt_mul_of_pos_left hr hlpos
  have h2 := Rat.mul_lt_mul_of_pos_right hr hrpos
  have h3 := Rat.mul_nonneg (show 0<=l-1 by grind) (show 0<=l+1 by grind)
  have h4 := Rat.mul_lt_mul_of_pos_right hx1 hx0
  have h5 := Rat.mul_lt_mul_of_pos_right (show x*x<1 by grind) (show 0<1+l*l by grind)
  grind

-- Difference of K(r),K(l), after clearing the two positive denominators.
theorem K_difference (l r J h A B : Rat)
    (ha : A=1+l*l) (hb : B=1+r*r) :
    4*J*J*A*B*(r-l)+h*(4*A-4*B-J*J*A*B*(B-A))
      = (r-l)*(4*J*J*A*B-h*(l+r)*(4+J*J*A*B)) := by
  grind

-- Exact cubic elimination from the stationary contact chord.
theorem base_chord_elimination (B L D m Delta : Rat)
    (hB : B=1-m) (hL : L*D=B*B*(D-4*m))
    (hDelta : (B-Delta)*D=2*m*B*(1+m)) (hD : 0<D) :
    B*B*B-(L+2*Delta)*B+2*L=0 := by
  have hh : D*(B*B*B-(L+2*Delta)*B+2*L)=0 := by grind
  grind

theorem stable_base_gap (B L D m : Rat)
    (hB : B=1-m) (hL : L*D=B*B*(D-4*m))
    (hD : 0<D) (hD4 : D<4) (hm : 0<m) (hb : 0<B) : L<B*B*B := by
  have h1 := Rat.mul_pos hm (show 0<4-D by grind)
  have hB2 := Rat.mul_pos hb hb
  have h2 := Rat.mul_pos hB2 h1
  have h3 : 0<D*(B*B*B-L) := by grind
  by_cases hn : L<B*B*B
  · exact hn
  · have hneg := Rat.mul_nonneg (show 0<=D by grind) (show 0<=L-B*B*B by grind)
    grind

theorem cubic_product_cap (r : Rat) (_hr0 : 0<=r) (hr1 : r<=1) :
    27*r*(1-r)*(1-r)<=4 := by
  have hsq := Rat.mul_nonneg (show 0<=4-3*r by grind) (show 0<=(3*r-1)*(3*r-1) by
    by_cases h : 0<=3*r-1
    · exact Rat.mul_nonneg h h
    · have hneg : 0<=1-3*r := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind)
  grind

-- The cut-chord height difference cancels the shared factors exactly.
theorem cut_skew_identity (a b d1 d2 a0 b0 ell si p q : Rat)
    (ha : a0=a*(1-d1)) (hb : b0=b*(1-d2))
    (hp : p*ell=b*d2*a0*si) (hq : q*ell=a*d1*b0*si) :
    (q-p)*ell=a*b*(d1-d2)*si := by grind

theorem cut_product_identity (a b d1 d2 a0 b0 ell si p q : Rat)
    (ha : a0=a*(1-d1)) (hb : b0=b*(1-d2))
    (hp : p*ell=b*d2*a0*si) (hq : q*ell=a*d1*b0*si) :
    p*q*ell*ell=a*a*b*b*d1*d2*(1-d1)*(1-d2)*si*si := by
  have h1 := congrArg (fun t : Rat => t*(q*ell)) hp
  have h2 := congrArg (fun t : Rat => (b*d2*a0*si)*t) hq
  grind

-- Monotonicity of the normalized cubic in the deficit d at fixed r, ss.
theorem cubic_in_d (r ss d0 d1 : Rat) (hr0 : 0<=r) (hr1 : r<=1)
    (hs : 0<=ss) (hd : d0<=d1) :
    1+ss-(4-d0*(1+ss))*r+3*r*r-d0*r*r*r <=
    1+ss-(4-d1*(1+ss))*r+3*r*r-d1*r*r*r := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hr1 hr0
  have h2 := Rat.mul_nonneg (show 0<=d1-d0 by grind) hr0
  have h3 := Rat.mul_nonneg h2 (show 0<=1+ss-r*r by grind)
  grind

theorem cubic_in_ss (r ss0 ss1 d : Rat) (hr0 : 0<=r) (hd : 0<=d)
    (hs : ss0<=ss1) :
    1+ss0-(4-d*(1+ss0))*r+3*r*r-d*r*r*r <=
    1+ss1-(4-d*(1+ss1))*r+3*r*r-d*r*r*r := by
  have h1 := Rat.mul_nonneg hd hr0
  have h2 := Rat.mul_nonneg (show 0<=ss1-ss0 by grind) (show 0<=1+d*r by grind)
  grind

-- Finite monotonicity of the far-root equation, no differentiation.
theorem z_ratio (l r : Rat) (hl : 1<=l) (hr : l<r) :
    r*(1+l*l)<l*(1+r*r) := by
  have h1 := Rat.mul_lt_mul_of_pos_left hr (show 0<l by grind)
  have h2 := Rat.mul_nonneg (show 0<=l-1 by grind) (show 0<=l+1 by grind)
  have h3 := Rat.mul_pos (show 0<r-l by grind) (show 0<l*r-1 by grind)
  grind

theorem x_ratio (l r : Rat) (hl : 0<l) (hr : l<r) (hr1 : r<1) :
    l*(1+r*r)<r*(1+l*l) := by
  have h1 := Rat.mul_lt_mul_of_pos_right hr (show 0<r by grind)
  have h2 := Rat.mul_lt_mul_of_pos_left hr1 (show 0<r by grind)
  have h3 := Rat.mul_pos (show 0<r-l by grind) (show 0<1-l*r by grind)
  grind

theorem far_ratio_bound (t X : Rat) (ht0 : 0<t) (ht1 : t<1)
    (_hx0 : 0<=X) (hx1 : X<=1) :
    (1+t*X)*(1+t*t)<=(1+t)*(1+t*t*X) := by
  have h1 := Rat.mul_nonneg (show 0<=t by grind) (show 0<=1-t by grind)
  have h2 := Rat.mul_nonneg h1 (show 0<=1-X by grind)
  grind

theorem strict_amqm (t : Rat) (ht : t<1) : (1+t)*(1+t)<2*(1+t*t) := by
  have h := Rat.mul_pos (show 0<1-t by grind) (show 0<1-t by grind)
  grind

theorem cone_boundary_factor (x0 x1 C : Rat) (hC : 2*C*x1=1-x1*x1) :
    x1*(1-x0*x0-2*C*x0)=(x1-x0)*(1+x0*x1) := by grind

#print axioms secant_factor
#print axioms secant_positive
#print axioms K_difference
#print axioms base_chord_elimination
#print axioms stable_base_gap
#print axioms cubic_product_cap
#print axioms cut_skew_identity
#print axioms cut_product_identity
#print axioms cubic_in_d
#print axioms cubic_in_ss
#print axioms z_ratio
#print axioms x_ratio
#print axioms far_ratio_bound
#print axioms strict_amqm
#print axioms cone_boundary_factor
end Secant30

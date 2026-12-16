import Std
set_option warningAsError true
set_option maxHeartbeats 2000000

namespace FourTieBridge22

-- The semiperimeter-one chord equations imply the cubic and strict stable branch.
theorem cubic_and_stability (B m D x C : Rat)
    (hm : m = 1-B)
    (hx : x^2*D = B^2*(D-4*m))
    (hc : C*D = B*(D-2*m*(1+m))) :
    (B^3-(x^2+2*C)*B+2*x^2)*D = 0 ∧
    (B^3-x^2)*D = B^2*m*(4-D) := by grind

-- Numerator of E_B after differentiating the expanded quadratic in x.
theorem envelope_B_numerator (B x C W : Rat)
    (hcircle : C^2+W^2=x^2) :
    -B^3+(2*C+C^2+W^2)*B-2*(C^2+W^2) =
      -(B^3-(x^2+2*C)*B+2*x^2) := by grind

-- The positive-root derivative is precisely controlled by B^3-x^2.
theorem cubic_derivative (B x C : Rat)
    (hroot : B^3-(x^2+2*C)*B+2*x^2=0) :
    B*(3*B^2-(x^2+2*C))=2*(B^3-x^2) := by grind

-- E_BB at a root: the two cleared forms coincide.
theorem envelope_BB_numerator (B x C : Rat)
    (hroot : B^3-(x^2+2*C)*B+2*x^2=0) :
    -2*(2*C+x^2)*B+6*x^2 = -B*(3*B^2-x^2-2*C) := by grind

-- In the affine two-vector norm, h^3 h_xx equals the squared determinant.
theorem norm_curvature (A C W x : Rat) :
    ((A-C*x)^2+(W*x)^2)*(C^2+W^2) -
      (-C*(A-C*x)+W^2*x)^2 = A^2*W^2 := by grind

-- The derivative of the larger height, after clearing all denominators.
theorem upper_height_derivative (B u v m D T Q x g s : Rat)
    (hB : B=1-m) (hm : m=u*v) (hD : D=(1+u^2)*(1+v^2))
    (hT : B*T=u+v) (hQ : Q*D=4*m*B^2)
    (hg : 4*B*x*T*g=Q*(2+B*T^2))
    (hs : 2*B*x*s=(v-u)*Q) :
    (4*B*x*T*g-2*B*x*T*s)*B*(1+v^2) = 8*m*B^2 := by
  have hn : B*(2+B*T^2-(v-u)*T)=2*(1+u^2) := by grind
  have he : 4*B*x*T*g-2*B*x*T*s=Q*(2+B*T^2-(v-u)*T) := by grind
  calc
    (4*B*x*T*g-2*B*x*T*s)*B*(1+v^2) = Q*(B*(2+B*T^2-(v-u)*T))*(1+v^2) := by rw [he]; grind
    _ = 2*(Q*D) := by rw [hn, hD]; grind
    _ = 8*m*B^2 := by rw [hQ]; grind

-- Half-angle subtraction and positive side-order translate to reciprocal ratios.
theorem closure_differences (a b c d r q s t h0 h1 r0 r1 : Rat)
    (hr0 : r0=r+s*(q-r*h0)) (hr1 : r1=r+t*(q-r*h1))
    (hA : a*r=b*r0-c*t) (hD : d*r=c*r1-b*s) :
    (b-a)*r=c*t-b*s*(q-r*h0) ∧
    (c-d)*r=b*s-c*t*(q-r*h1) := by grind

-- If the short-side adjacent angle is acute, its strict support imposes this cap.
theorem strict_contact_cap (u v B T q : Rat)
    (hu : 0<u) (hv : u<v) (hB : 0<B) (_hq : 0<q)
    (hBdef : B=1-u*v) (hT : B*T=u+v)
    (hcos : q*(1+v^2)<1-v^2) : q*v*T<1-q := by
  have hvp : 0<v := by grind
  have hs := Rat.mul_lt_mul_of_pos_right hv hvp
  have he : B*(1-q)-B*(q*v*T) = 1-v^2-q*(1+v^2)+(v^2-u*v) := by grind
  have hp : B*(q*v*T)<B*(1-q) := by grind
  exact Rat.lt_of_mul_lt_mul_left hp (by grind)

-- Independent reciprocal contradiction written without division or AM-GM black boxes.
theorem no_two_ratios (X Y q r K K0 K1 h0 h1 I0 I1 : Rat)
    (hX : 0<X) (hY : 0<Y) (hr : 0<r) (hh0 : 0<h0) (hh1 : 0<h1)
    (hi0 : 2<I0) (hi1 : 2<I1) (hk : q+r*K=1)
    (hk0 : K0-K<2*h0) (hk1 : K1-K<2*h1)
    (hYcap : Y<X*(q+r*K1-r*h0*I1))
    (hXcap : X<Y*(q+r*K0-r*h1*I0)) : False := by
  have h0r := Rat.mul_lt_mul_of_pos_left hk0 hr
  have h1r := Rat.mul_lt_mul_of_pos_left hk1 hr
  have hp0 : 0<r*h0 := Rat.mul_pos hr hh0
  have hp1 : 0<r*h1 := Rat.mul_pos hr hh1
  have hc0 := Rat.mul_lt_mul_of_pos_left hi1 hp0
  have hc1 := Rat.mul_lt_mul_of_pos_left hi0 hp1
  have hsum : (q+r*K1-r*h0*I1)+(q+r*K0-r*h1*I0)<2 := by grind
  have hXY := Rat.mul_lt_mul_of_pos_right hYcap hY
  have hYX := Rat.mul_lt_mul_of_pos_right hXcap hX
  have hprod := Rat.mul_lt_mul_of_pos_left hsum (Rat.mul_pos hX hY)
  have hs : X*X+Y*Y<2*X*Y := by grind
  have hsq : 0<=(X-Y)*(X-Y) := by
    by_cases h : 0<=X-Y
    · exact Rat.mul_nonneg h h
    · have h' : 0<=Y-X := by grind
      have hp := Rat.mul_nonneg h' h'
      grind
  grind

#print axioms cubic_and_stability
#print axioms envelope_B_numerator
#print axioms cubic_derivative
#print axioms envelope_BB_numerator
#print axioms norm_curvature
#print axioms upper_height_derivative
#print axioms closure_differences
#print axioms strict_contact_cap
#print axioms no_two_ratios
end FourTieBridge22

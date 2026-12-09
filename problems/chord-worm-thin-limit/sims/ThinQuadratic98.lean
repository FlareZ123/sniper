import Std

namespace ThinQuadratic98

-- Exact rational algebra underlying the real-variable proof. The continuum
-- Helly, Hilbert-space, and endpoint-reduction steps are analytic, not Lean.

theorem sq_nonneg (a : Rat) : 0 <= a*a := by
  rcases (Rat.le_total : 0 <= a ∨ a <= 0) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -a := by grind
    have H := Rat.mul_nonneg hn hn
    grind

theorem bernTerm (c t : Rat) (i j : Nat) (hc : 0 <= c)
    (ht : 0 <= t) (ht1 : t <= 1) : 0 <= c*t^i*(1-t)^j := by
  have h : 0 <= 1-t := by grind
  exact Rat.mul_nonneg (Rat.mul_nonneg hc (Rat.pow_nonneg ht)) (Rat.pow_nonneg h)

def R (y : Rat) := 256*y^5-768*y^4+768*y^3-92*y^2-245*y+100

def D (q : Rat) := 82944*q^4-31104*q^3-53136*q^2+24200*q-625

theorem r_left_identity (t : Rat) : 10*R (t/2) =
    1000*(1-t)^5+3775*t*(1-t)^4+4870*t^2*(1-t)^3+
    2920*t^3*(1-t)^2+850*t^4*(1-t)+105*t^5 := by
  unfold R
  grind

theorem r_right_identity (t : Rat) : 10*R ((t+1)/2) =
    105*(1-t)^5+200*t*(1-t)^4+320*t^2*(1-t)^3+
    650*t^3*(1-t)^2+535*t^4*(1-t)+190*t^5 := by
  unfold R
  grind

theorem d_identity (t : Rat) : 1296*D ((9+23*t)/72) =
    1981908*(1-t)^4+12111516*t*(1-t)^3+16901676*t^2*(1-t)^2+
    5834448*t^3*(1-t)+181744*t^4 := by
  unfold D
  grind

theorem r_left_nonneg (t : Rat) (h0 : 0<=t) (h1 : t<=1) : 0 <= R (t/2) := by
  have hA := bernTerm 1000 t 0 5 (by decide) h0 h1
  have hB := bernTerm 3775 t 1 4 (by decide) h0 h1
  have hC := bernTerm 4870 t 2 3 (by decide) h0 h1
  have hE := bernTerm 2920 t 3 2 (by decide) h0 h1
  have hF := bernTerm 850 t 4 1 (by decide) h0 h1
  have hG := bernTerm 105 t 5 0 (by decide) h0 h1
  have he := r_left_identity t
  grind

theorem r_right_nonneg (t : Rat) (h0 : 0<=t) (h1 : t<=1) : 0 <= R ((t+1)/2) := by
  have hA := bernTerm 105 t 0 5 (by decide) h0 h1
  have hB := bernTerm 200 t 1 4 (by decide) h0 h1
  have hC := bernTerm 320 t 2 3 (by decide) h0 h1
  have hE := bernTerm 650 t 3 2 (by decide) h0 h1
  have hF := bernTerm 535 t 4 1 (by decide) h0 h1
  have hG := bernTerm 190 t 5 0 (by decide) h0 h1
  have he := r_right_identity t
  grind

theorem d_nonneg (t : Rat) (h0 : 0<=t) (h1 : t<=1) : 0 <= D ((9+23*t)/72) := by
  have hA := bernTerm 1981908 t 0 4 (by decide) h0 h1
  have hB := bernTerm 12111516 t 1 3 (by decide) h0 h1
  have hC := bernTerm 16901676 t 2 2 (by decide) h0 h1
  have hE := bernTerm 5834448 t 3 1 (by decide) h0 h1
  have hF := bernTerm 181744 t 4 0 (by decide) h0 h1
  have he := d_identity t
  grind

theorem nested_discriminant (y : Rat) :
    4*(64*(y*(1-y))^2+81*y)*(25-81*y*(1-y))-
    (80*y*(1-y)-81*y)^2 = 81*y*R y := by
  unfold R
  grind

theorem crossing_discriminant (q : Rat) :
    4*(160+256*q)*q*(81*q*q-81*q+25)-(164*q-25)^2 = D q := by
  unfold D
  grind

def P (q w : Rat) := (q+w)*(5+16*w)^2-81*q*(q*(1-q)+4*w)

theorem crossing_expansion (q w : Rat) : P q w =
    q*(81*q*q-81*q+25)+(25-164*q)*w+(160+256*q)*w^2+256*w^3 := by
  unfold P
  grind

theorem crossing_boundary (q : Rat) : P q ((1-q)^2/4) =
    (2*q-1)^2*(q^2*(2*q-1)^2+18*q+81)/4 := by
  unfold P
  grind

theorem crossing_derivative_boundary (q : Rat) :
    512*q*((1-q)^2/4)-164*q+768*((1-q)^2/4)^2+320*((1-q)^2/4)+25 =
    48*q^4-64*q^3+112*q^2-388*q+153 := by grind

theorem derivative_at_cut :
    48*(4/9:Rat)^4-64*(4/9:Rat)^3+112*(4/9:Rat)^2-388*(4/9:Rat)+153 = -2333/2187 := by grind

theorem square_completion (a b c t : Rat) :
    4*a*(a*t*t+b*t+c) = (2*a*t+b)^2+4*a*c-b*b := by grind

theorem sharp_area_identity (h v : Rat) : h+v/6 =
    (5/9)*(h+v/4)+(4/9)*(h+v/16) := by grind

theorem sharp_area (h v : Rat) (ht : 1/2<=h+v/4) (hs : 1/3<=h+v/16) :
    23/54 <= h+v/6 := by grind

theorem envelope_majorizes (r : Rat) (_h0 : 0<=r) (h1 : r<=1/2) :
    r <= 5/18+8/9*r*r := by
  have hA : 0 <= 1/2-r := by grind
  have hB : 0 <= 1-8/9*(1/2+r) := by grind
  have hp := Rat.mul_nonneg hA hB
  grind

#print axioms r_left_identity
#print axioms r_right_identity
#print axioms d_identity
#print axioms r_left_nonneg
#print axioms r_right_nonneg
#print axioms d_nonneg
#print axioms nested_discriminant
#print axioms crossing_discriminant
#print axioms crossing_expansion
#print axioms crossing_boundary
#print axioms crossing_derivative_boundary
#print axioms derivative_at_cut
#print axioms square_completion
#print axioms sharp_area_identity
#print axioms sharp_area
#print axioms envelope_majorizes
end ThinQuadratic98

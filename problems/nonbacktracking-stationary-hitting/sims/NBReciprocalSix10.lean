import Std
namespace NBReciprocalSix10
set_option maxHeartbeats 1500000

-- The root-independent two-forest identity is an analytic dependency.
theorem weighted_pivot (r w j : Rat) (hr : 2/3 <= r) (hj : w*w/2 <= j) :
    r*w*w/2 + r*w/6 + (1-3*r/2)*j <= (1/2-r/4)*w*w+r*w/6 := by
  have h := Rat.mul_le_mul_of_nonneg_left hj (by grind : 0 <= 3*r/2-1)
  grind

theorem short_floor (x y ell : Rat) (_hx : 0 <= x) (_hy : 0 <= y)
    (hx : x <= 1/5) (hy : y <= 1/5)
    (h : ell*(1-x*y)=x+y-2*x*y) (hd : 0 < 1-x*y) : ell <= 1/3 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx (by grind : 0 <= 1-5*y/3)
  have h2 : x+y-2*x*y <= (1-x*y)/3 := by grind
  by_cases hn : ell <= 1/3
  · exact hn
  · have h3 := Rat.mul_pos (by grind : 0 < ell-1/3) hd
    grind

theorem chord_slope (r ell : Rat) (hr : 2/3 <= r) (hr' : r <= 1) (he : ell <= 1/3) :
    (1/2-r/4)*(1+ell)+r/6 <= 5/9 := by
  have h := Rat.mul_le_mul_of_nonneg_left he (by grind : 0 <= 1/2-r/4)
  grind

theorem ratio_moment (r : Rat) (hl : 1 <= r) (hu : r <= 5/4) :
    (r+1)*(r+1) <= (81/20)*r := by
  have h := Rat.mul_nonneg (by grind : 0 <= 5/4-r) (by grind : 0 <= r-4/5)
  grind

-- Numerator after u=t^2*z/4. The Python certificate checks the Bernstein
-- coefficient signs for the two polynomials after affine rescaling.
theorem clear_small (t z u : Rat) (hu : u=t*t*z/4) :
    (4/5)*(t*t-2*u)*(1-u)^2-(1/2-(1-5*t/4)/4)*(t-2*u)^2
      -(5/9-(1-5*t/4)/6)*u*(2-t)*(1-u)+(4/15)*u*(1-u)^2 =
    -(t*t)*(120*t^4*z^3-213*t^4*z^2+440*t^3*z^2-880*t^2*z^2+
      204*t^2*z-1400*t*z+1800*t+3040*z-3168)/5760 := by
  rw [hu]
  clear hu
  grind

theorem clear_large (t z u : Rat) (hu : u=t*t*z/4) :
    (4/5)*(t*t-2*u)*(1-u)^2-(1/2-(2/3)/4)*(t-2*u)^2
      -(5/9-(2/3)/6)*u*(2-t)*(1-u)+(4/15)*u*(1-u)^2 =
    -(t*t)*(15*t^4*z^3-36*t^4*z^2+20*t^3*z^2-100*t^2*z^2+
      288*t^2*z-320*t*z+400*z-336)/720 := by
  rw [hu]
  clear hu
  grind

theorem reciprocal_tangent4 (m v : Rat) (hm : 3 <= m) (hv : (2*m+2)*v=1) :
    1/8-(m-3)/32 <= v := by
  have h : (0 : Rat) <= (m-3)*(m-3) := Rat.mul_nonneg (by grind) (by grind)
  by_cases hn : 1/8-(m-3)/32 <= v
  · exact hn
  · have h2 := Rat.mul_pos (by grind : 0 < 1/8-(m-3)/32-v) (by grind : 0 < 2*m+2)
    grind

theorem reciprocal_tangent5 (m v : Rat) (hm : 3 <= m) (hv : (3*m+2)*v=1) :
    1/11-3*(m-3)/121 <= v := by
  have h : (0 : Rat) <= (m-3)*(m-3) := Rat.mul_nonneg (by grind) (by grind)
  by_cases hn : 1/11-3*(m-3)/121 <= v
  · exact hn
  · have h2 := Rat.mul_pos (by grind : 0 < 1/11-3*(m-3)/121-v) (by grind : 0 < 3*m+2)
    grind

theorem run4 (A L B X S N : Rat) (hL : B+2 <= L) (hX : 0 <= X)
    (hS : S <= X+L+B-1) (hN : N+1=L+B+X+S)
    (hA : (31/32)*L+(5/32)*B+(18/19)*X+S/6+1/16 <= A) :
    (35/96)*N+23/16 <= A := by grind

theorem run5 (A L B X S N : Rat) (hL : B+2 <= L) (hX : 0 <= X)
    (hS : S <= 2*(X+L+B-1)) (hN : N+1=L+B+X+S)
    (hA : (118/121)*L+(14/121)*B+(5/6)*X+S/8+6/121 <= A) :
    (35/132)*N+16/11 <= A := by grind

theorem moment_cancel (q A S2 : Rat) (hm : S2 <= (81/80)*A) :
    (q-A)/6+(4/5)*S2-5/9-A <= q/6-5/9-(107/300)*A := by grind

theorem harmonic_charge (A N2 N3 N4 N5 : Rat)
    (h2 : (5/6)*N2 <= A-1) (h3 : (13/18)*N3 <= A-1)
    (h4 : (35/96)*N4 <= A-1) (h5 : (35/132)*N5 <= A-1) :
    N2/6+N3/12+N4/20+N5/30 <= (2631/4550)*(A-1) := by grind

theorem large_tail (q A : Rat) (hq : 14 <= q) (hA : A <= q/6) :
    q/6-5/9-(107/300)*A+(2631/4550)*(A-1)+1+19147/73260+1/42+1/6-(16651/73260)*q
      <= -45439/3333330 := by grind

#print axioms weighted_pivot
#print axioms short_floor
#print axioms chord_slope
#print axioms ratio_moment
#print axioms clear_small
#print axioms clear_large
#print axioms reciprocal_tangent4
#print axioms reciprocal_tangent5
#print axioms run4
#print axioms run5
#print axioms moment_cancel
#print axioms harmonic_charge
#print axioms large_tail
end NBReciprocalSix10

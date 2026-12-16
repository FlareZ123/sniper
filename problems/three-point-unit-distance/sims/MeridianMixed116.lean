import Lean
set_option maxHeartbeats 1500000

-- Polynomial identities for a meridian of T which is a parallel of T'.
-- A = rho+u; D=A-x; q is second major radius; h is axis midpoint offset.
def mixedF (r q h D y : Rat) : Rat :=
  (2*r*D-2*h*y+q*(1-2*q))^2+4*q*q*(y-h)^2-q*q

theorem parallel_height (q h : Rat) :
  (h*h-q*q)^2+4*q*q*h*h = (h*h+q*q)^2 := by grind

theorem mixed_expansion (r q h D y : Rat) (hh : h*h=q*(1-q)) :
  mixedF r q h D y = 4*((r*D-h*y)^2+q*q*y*y+q*(1-2*q)*r*D-q*h*y) := by
  unfold mixedF
  grind

theorem half_angle_factor (r q h A t y : Rat)
    (hy : y*(1+t*t)=2*A*t) :
  ((r*t*y-h*y)^2+q*q*y*y+q*(1-2*q)*r*t*y-q*h*y)*(1+t*t)^2 =
  2*A*t*(2*A*t*((r*t-h)^2+q*q)+(1+t*t)*(q*(1-2*q)*r*t-q*h)) := by
  grind

-- Real and imaginary parts of U'*(R-iq) = -2(a0+ih)*(R+iq).
theorem mobius_real (q h R y u a0 : Rat)
    (ha : a0=1/2-q) (hu : q*u=R*y+q*a0)
    (hy : y*(R*R+q*q)=q*(2*q*h-2*a0*R)) (hq : q != 0) :
  2*u*R+2*(y-h)*q = -2*a0*R+2*h*q := by
  grind

theorem mobius_imag (q h R y u a0 : Rat)
    (ha : a0=1/2-q) (hu : q*u=R*y+q*a0)
    :
  2*(y-h)*R-2*u*q = -2*h*R-2*a0*q := by
  grind

theorem phase_norm (q h a0 : Rat) (ha : a0=1/2-q) (hh : h*h=q*(1-q)) :
  4*(a0*a0+h*h)=1 := by grind

#print axioms parallel_height
#print axioms mixed_expansion
#print axioms half_angle_factor
#print axioms mobius_real
#print axioms mobius_imag
#print axioms phase_norm

-- Explicit physical sample: r=3/10, q=1/5, h=2/5, t=2, A=1/8.
theorem mixed_sample :
  (2*(1/8:Rat)*2*(((3/10:Rat)*2-2/5)^2+(1/5:Rat)^2)
   +(1+2^2)*((1/5:Rat)*(1-2*(1/5:Rat))*(3/10:Rat)*2-(1/5:Rat)*(2/5:Rat)))=0 := by grind

#print axioms mixed_sample

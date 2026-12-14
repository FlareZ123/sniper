import Std
namespace SharedOdd97

theorem common_factor_next (g x y z : Rat) :
    g*x+y*(g*z)=g*(x+y*z) := by grind

theorem isotropic_minor (t u q c : Rat) :
    0*(q*c-u*u)-0*(0*c-u*t)+t*(0*u-q*t) = -q*t*t := by grind

theorem nonzero_minor (t q : Rat) (ht : t ≠ 0) (hq : q ≠ 0) :
    -q*t*t ≠ 0 := by
  intro h
  have h1 : q*t=0 := by grind
  grind

theorem cross_completion (x y z a b : Rat) :
    x*x - y*y + 2*a*x*z + 2*b*y*z =
    (x+a*z)^2 - (y-b*z)^2 + (b*b-a*a)*z*z := by grind

theorem independent_tail_negative (l r X Y : Rat) (hl : 0 < l) (hr : 0 < r)
    (hX : 0 ≤ X) (hY : 0 ≤ Y) (h : 0 < X ∨ 0 < Y) :
    -l*X-r*Y < 0 := by
  rcases h with hx | hy
  · have h1 := Rat.mul_pos hl hx
    have h2 := Rat.mul_nonneg (show 0 ≤ r by grind) hY
    grind
  · have h1 := Rat.mul_nonneg (show 0 ≤ l by grind) hX
    have h2 := Rat.mul_pos hr hy
    grind

#print axioms common_factor_next
#print axioms isotropic_minor
#print axioms nonzero_minor
#print axioms cross_completion
#print axioms independent_tail_negative
end SharedOdd97

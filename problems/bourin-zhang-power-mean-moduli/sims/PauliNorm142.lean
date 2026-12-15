import Std

set_option maxHeartbeats 0

namespace PauliNorm142

-- Exact endpoint margin at a=q-1=1/3 after clearing denominators.
theorem endpoint_two_numerator (v : Rat) :
    let tnum := 3*v+v^3
    let tden := 1+3*v^2
    let rden := tden+tnum*v
    (tnum^2*rden*(1-v^2)*tden^2) -
      (2*v*tden^2*tnum*(1-v^2)*tden^2) -
      (3*v^2*(tden^2-tnum^2)^2*rden) =
    v^4*(1-v^2)^2*(37+233*v^2+170*v^4+90*v^6-15*v^8-3*v^10) := by
  dsimp
  grind

theorem endpoint_three_numerator (v : Rat) :
    let tnum := 3*v+v^3
    let tden := 1+3*v^2
    let rden := tden+tnum*v
    tnum*rden^2 - 2*v*tden^2*rden - v*(tden-tnum*v)*(tden^2-tnum^2) =
      16*v^3*(1-v^2)*tden := by
  dsimp
  grind

-- Three independent scalar square-completions.
theorem cross_rearrangement (s c delta x y b e g j E : Rat)
    (hxy : x^2+y^2=1) :
    let L := c*b+delta*y*e
    let G := s*b+g
    let W := x*E-s*y*e
    let Z := s*x*delta*e+c*j+y*delta*E
    c*(-c*b*g-delta*y*e*g+delta*x*e*j-delta*x*b*E) =
      s*c^2*b^2-s*delta^2*e^2-c*L*G-delta*L*W+delta*x*e*Z := by
  dsimp
  grind

theorem schur_affine (r a D w t c2 d2 : Rat)
    (hc : w*c2=t^2) (hd : c2+d2=1) (ha : a=1-2*t*r) :
    (t-2*r*w)*(1-D*c2)-t*D*d2 = t-2*r*w-t*a*D := by
  grind

def sqHalf (z : Rat) : Rat :=
  let s : Rat := 9/10
  let c : Rat := 20/101
  let delta : Rat := 99/101
  let j : Rat := -891/100
  let h2 := 1+z*z
  let d := (s+j*z)*(c+delta*z)
  h2 + d*d/h2

theorem pythagorean : (20/101 : Rat)^2 + (99/101 : Rat)^2 = 1 := by
  grind

theorem witness_singular_order : (0 : Rat) < 9/10 - (891/100)*(1/1000) ∧
  (9/10 + (891/100)*(1/1000) : Rat) < 1 := by
  grind

theorem strict_midpoint : sqHalf 0 > (sqHalf (1/1000)+sqHalf (-1/1000))/2 := by
  simp [sqHalf]
  grind

#print axioms endpoint_two_numerator
#print axioms endpoint_three_numerator
#print axioms cross_rearrangement
#print axioms schur_affine
#print axioms pythagorean
#print axioms witness_singular_order
#print axioms strict_midpoint
end PauliNorm142

import Std

namespace ChordGlobal38

theorem cubic_difference (u v : Rat) :
    4 * (u^3 + v^3) - (u+v)^3 = 3*(u+v)*(u-v)^2 := by grind

theorem diagonal_opp (u v k : Rat) (hk : k ≠ 0) (hs : u+v ≠ 0) :
    ((1-k/4)*u + u^2/2 + u^3/(3*k)) +
    ((1-k/4)*v + v^2/2 + v^3/(3*k)) -
    ((1-k/4)*(u+v) + u*v - k*(u-v)^2/(4*(u+v)) + (u+v)^3/(12*k)) =
    (1/2 + k/(4*(u+v)) + (u+v)/(4*k))*(u-v)^2 := by
  grind

theorem phi_derivative_factor (u k r : Rat) (hk : k ≠ 0) :
    u+u*u/k-k*r-k*r*r = (u-k*r)*(1+u/k+r) := by
  grind

theorem weighted_cycle_cross (a b x y z w : Rat) (h : x+y+z+w=0) :
    (a*x+b*w)^2+(a*y+b*x)^2+(a*z+b*y)^2+(a*w+b*z)^2 =
    (a*a+b*b)*(x*x+y*y+z*z+w*w)-2*a*b*(x+z)^2 := by
  grind

theorem spectral_margin (a b c : Rat)
    (h : 2*a*b-2*c*(a+b)+c*c>0) :
    (a+b-c)^2>a*a+b*b := by grind

theorem bin_refine (i j : Nat) (h : i/4=j) : 4*j ≤ i ∧ i < 4*j+4 := by omega

theorem distance_interval (l u r s x y : Rat)
    (hx : l ≤ x ∧ x ≤ u) (hy : r ≤ y ∧ y ≤ s) (h : u ≤ r) :
    (r-u)^2 ≤ (y-x)^2 := by
  have h1 : 0 ≤ r-u := by grind
  have h2 : r-u ≤ y-x := by grind
  have h3 := Rat.mul_nonneg (show 0 ≤ (y-x)-(r-u) by grind) (show 0 ≤ (y-x)+(r-u) by grind)
  grind

theorem pair_penalty_min (a b x y : Rat) (ha : 0 ≤ a) (hb : a ≤ b) (hx : 0 ≤ x) (hy : x ≤ y) :
    a*x*x ≤ b*y*y := by
  have h1 := Rat.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ y+x by grind)
  have h2 := Rat.mul_nonneg ha (show 0 ≤ y*y-x*x by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ b-a by grind) (Rat.mul_nonneg (show 0 ≤ y by grind) (show 0 ≤ y by grind))
  grind

#print axioms cubic_difference
#print axioms diagonal_opp
#print axioms phi_derivative_factor
#print axioms weighted_cycle_cross
#print axioms spectral_margin
#print axioms bin_refine
#print axioms distance_interval
#print axioms pair_penalty_min
end ChordGlobal38

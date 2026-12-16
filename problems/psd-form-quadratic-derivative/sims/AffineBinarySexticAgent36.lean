import Std

/-! Rational identities for the affine signed eight-variable sextic theorem.
The real cone-cover and group reduction are in the manuscript and exact Python checker. -/
namespace AffineBinarySexticAgent36

theorem lower_cut (r a b c : Rat) (h : 8*c=3*r^2-2*a+24*b) :
  40*(a+c-3/10*r^2)=3*(r^2+10*a+40*b) := by grind

theorem lap_plane (a b c : Rat) (h : 8*c=3-2*a+24*b) :
  24*b= -3+2*a+8*c ∧ 8*b= -1+2/3*a+8/3*c := by grind

def lapTarget (a c p q r s t : Rat) : Rat :=
  30*a*p+(12+2*a)*q+(6-6*a)*r+(-3+2*a+8*c)*s+(-1+2/3*a+8/3*c)*t

theorem axis_lift (p q r s t : Rat) :
  lapTarget 1 (1/8) p q r s t = 16*p+7*(2*p+2*q) := by
  unfold lapTarget
  grind

theorem lower_vertex_lift (p q r s t : Rat) :
  lapTarget (1/8) (7/40) p q r s t =
    p/20+(2*p+2*q)/20+(9/80)*(4*p+12*q+4*r+4*s)+
    (3/10)*(3*p+6*q+r)+(9/20)*(5*p+20*q+10*r-4*s-t) := by
  unfold lapTarget
  grind

-- The exact identity for splitting a cone into two new cones.
theorem split_first (u v a b : Rat) :
  a*u+b*v=(a-b)*u+b*(u+v) := by grind

theorem split_second (u v a b : Rat) :
  a*u+b*v=a*(u+v)+(b-a)*v := by grind

theorem split_nonnegative (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) :
  (0 ≤ a-b ∧ 0 ≤ b) ∨ (0 ≤ b-a ∧ 0 ≤ a) := by
  by_cases h : a ≤ b
  · right; grind
  · left; grind

-- Convex interpolation on the two-dimensional outer polygon, in
-- translated coordinates u=a-1/8, v=c-1/8 and s=u+v.
theorem radial_interpolation (s t : Rat)
    (h : (33/40)*t=s-1/20) :
  t*(7/8)+(1-t)*(1/20)=s := by grind

theorem radial_interval (s t : Rat) (h : (33/40)*t=s-1/20)
    (hlo : 1/20 ≤ s) (hhi : s ≤ 7/8) : 0 ≤ t ∧ t ≤ 1 := by grind

#print axioms lower_cut
#print axioms lap_plane
#print axioms axis_lift
#print axioms lower_vertex_lift
#print axioms split_first
#print axioms split_second
#print axioms split_nonnegative
#print axioms radial_interpolation
#print axioms radial_interval
end AffineBinarySexticAgent36

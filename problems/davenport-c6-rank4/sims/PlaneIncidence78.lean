import Lean
open Lean.Grind

/-! Scalar checks for the planar incidence graph and signed cross pencils. -/
namespace PlaneIncidence78

theorem two_incident_modes {K : Type} [Field K] (x y z : K)
    (h2 : (2:K) ≠ 0) (h1 : x=y+z) (h : y=x+z) : z=0 := by
  have hz : (2:K)*z=0 := by grind
  grind

theorem cycle_slope {K : Type} [Field K] (l m n : K)
    (h2 : (2:K) ≠ 0) (h : n*(1+m) = -1)
    (h' : n*m*l=1) : m*l = -(1+m) := by
  have hn : n ≠ 0 := by grind
  have h'' : n*(m*l+(1+m))=0 := by grind
  grind

theorem path_kernel {K : Type} [Field K] (a b x y z w : K)
    (ha : a≠0) (hb : b≠0)
    (h0 : x+a*z+b*w=0) (h1 : -b*z+a*w=0)
    (h2 : a*x+b*y=0) (h3 : -b*x+a*y=0)
    (hs : a*a+b*b=0) : x=0 ∧ y=0 := by
  have h' : a*(a*z+b*w)=0 := by grind
  have hx : x=0 := by grind
  grind

theorem cycle_common_relation {K : Type} [Field K] (a b c t u : K)
    (ha : a≠0) (hb : b≠0) (hu : u≠0) (h2 : (2:K)≠0)
    (h : t*c-u*b*a=0) (h' : t*c+u*b*a=0) : False := by
  have h'' : (2:K)*u*b*a=0 := by grind
  grind

theorem repeated_plane {K : Type} [Field K] (q r H J L : K)
    (h2 : (2:K)≠0) (hne : q≠r) (hs : q+r = -2)
    (h0 : 2*J+q*H=1) (h1 : 2*J+r*H=1)
    (h : 4*L+2*(q+r)*J+q*r*H=1) : H=0 ∧ 2*J=1 ∧ 4*L=3 := by
  have hh : (q-r)*H=0 := by grind
  have hz : H=0 := by grind
  grind

theorem mean_star_two_shifts {K : Type} [Field K] (a b x y s t : K)
    (ha : a≠0) (hb : b≠0) (hne : s≠t) (hn : x≠0 ∨ y≠0)
    (h : a*x+b*y=0) (h' : s*a*x+t*b*y=0) : False := by
  have h'' : (s-t)*a*x=0 := by grind
  have hx : x=0 := by grind
  grind

#print axioms two_incident_modes
#print axioms cycle_slope
#print axioms path_kernel
#print axioms cycle_common_relation
#print axioms repeated_plane
#print axioms mean_star_two_shifts

end PlaneIncidence78

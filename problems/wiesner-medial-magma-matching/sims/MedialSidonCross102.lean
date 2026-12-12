import Std
open Lean.Grind

namespace MedialSidonCross102
variable {K : Type} [Field K]

-- Nonzero slope-difference fibers of an additive map divided by the input
-- are contained in an additive-plus-quadratic equation.
theorem slope_fiber (a d r delta l ld : K)
    (ha : a ≠ 0) (hd : d ≠ 0) (hr : r ≠ 0) (hrd : r+d ≠ 0)
    (hs : -(l+ld)/(2*a*(r+d)) - (-l)/(2*a*r) = delta)
    (h2 : (2:K) ≠ 0) :
    d*l = r*ld + 2*a*delta*r*(r+d) := by
  have hn1 : 2*a*r ≠ 0 := by grind
  have hn2 : 2*a*(r+d) ≠ 0 := by grind
  have h1 : (-(l+ld)/(2*a*(r+d)))*(2*a*(r+d))= -(l+ld) := by grind
  have h2a : ((-l)/(2*a*r))*(2*a*r)= -l := by grind
  have h3 : (-(l+ld)/(2*a*(r+d)) - (-l)/(2*a*r))*(2*a*r*(r+d))=d*l-r*ld := by grind
  grind

-- A nonzero quadratic perturbation of an additive equation gives a
-- Sidon set: equal directed differences force equal endpoint sums.
theorem quadratic_fiber_sidon (a b x y u v : K)
    (ha : a ≠ 0) (h2 : (2:K) ≠ 0)
    (hd : x-y = u-v) (hne : x-y ≠ 0)
    (he : a*x*x+b*x-(a*y*y+b*y) = a*u*u+b*u-(a*v*v+b*v)) :
    x=u ∧ y=v := by
  have hsum : x+y=u+v := by
    have h : a*(x-y)*((x+y)-(u+v))=0 := by grind
    grind
  constructor <;> grind

-- Three-term-progression polarization for a generic homogeneous quadratic
-- (the two-variable bilinear expansion is supplied explicitly).
theorem cap_quadratic_identity (q0 qh cross p m : K)
    (h3 : (3:K)=0) (hp : p=q0+qh+cross) (hm : m=q0+qh-cross) :
    p+q0+m=2*qh := by grind

theorem cap_quadratic_contradiction (qh : K)
    (h2 : (2:K) ≠ 0) (hn : qh ≠ 0) (h : 2*qh=0) : False := by grind

-- At total density 7/6, the completion bound forces product >1/4.
-- Rational comparison for 1/sqrt(2)>7/10, used in the real proof.
theorem threshold_rational : 2*7*7 < 10*10 ∧ 4*(11*5+35)=72*5 := by decide +kernel

theorem general_density_budget (q n : Nat) (h : 4*n ≤ 5*q) : n*4 ≤ q*5 := by omega

#print axioms slope_fiber
#print axioms quadratic_fiber_sidon
#print axioms cap_quadratic_identity
#print axioms cap_quadratic_contradiction
#print axioms threshold_rational
#print axioms general_density_budget
end MedialSidonCross102

import Std

namespace Quartic46
open Lean.Grind

variable {R : Type} [CommRing R]

def a1 (b z : R) : R := z+b
def a2 (b c z : R) : R := z^2+2*b*z+c
def a3 (b c d z : R) : R := z^3+3*b*z^2+3*c*z+d
def a4 (b c d e z : R) : R := z^4+4*b*z^3+6*c*z^2+4*d*z+e

def heat3 (b c d z u : R) : R := a3 b c d z+3*u*a1 b z
def heat4 (b c d e z u : R) : R := a4 b c d e z+6*u*a2 b c z+3*u^2

def h1 (b s : R) : R := a1 b (-s)
def h2 (b c s u : R) : R := a2 b c (-s)+u

def model3 (p q s u : R) : R := s^3-3*s*u+3*p*(s^2-u)+3*q*s
def model4 (p q s u : R) : R := s^4-6*s^2*u+3*u^2+4*p*(s^3-3*s*u)+6*q*(s^2-u)

theorem centered_quartic (b c d e z : R) :
    a4 b c d e (z-b) =
      z^4-6*(b^2-c)*z^2+4*(2*b^3-3*b*c+d)*z+
      3*(b^2-c)^2-(6*b^4-12*b^2*c+3*c^2+4*b*d-e) := by
  simp [a4]; grind

theorem reconstruct3 (b c d s u : R) :
    d-model3 (h1 b s) (h2 b c s u) s u = heat3 b c d (-s) u := by
  simp [model3,h1,h2,heat3,a1,a2,a3]; grind

theorem reconstruct4 (b c d e s u : R) :
    e-model4 (h1 b s) (h2 b c s u) s u =
      heat4 b c d e (-s) u+4*s*heat3 b c d (-s) u := by
  simp [model4,h1,h2,heat4,heat3,a1,a2,a3,a4]; grind

theorem exact_jet (b c d e s u : R)
    (H3 : heat3 b c d (-s) u = 0) (H4 : heat4 b c d e (-s) u = 0) :
    model3 (h1 b s) (h2 b c s u) s u = d ∧
    model4 (h1 b s) (h2 b c s u) s u = e := by
  have E3 := reconstruct3 b c d s u
  have E4 := reconstruct4 b c d e s u
  grind

def cubicDiscr (b c d : R) : R := b^2*c^2-4*c^3-4*b^3*d-27*d^2+18*b*c*d

theorem heat_double_cubic_discr (u v : R) :
    cubicDiscr (3*u) (3*v) (3*u*v) = -108*v*(v^2-3*v*u^2+3*u^4) := by
  simp [cubicDiscr]; grind

theorem positive_discr_factor (u v : R) :
    4*(v^2-3*v*u^2+3*u^4) = (2*v-3*u^2)^2+3*u^4 := by grind

theorem small_scale_one (b delta c d y : R) :
    a4 b (2*b*delta) (6*b*delta^2*c) (24*b*delta^3*d) (delta*y) =
      delta^4*y^4+4*b*delta^3*(y^3+3*y^2+6*c*y+6*d) := by
  simp [a4]; grind

theorem small_scale_two (b a delta c y : R) :
    a4 b (2*a) (6*a*delta) (24*a*delta^2*c) (delta*y) =
      delta^4*y^4+4*b*delta^3*y^3+12*a*delta^2*(y^2+2*y+2*c) := by
  simp [a4]; grind

theorem two_location_gap (m n x y : R) :
    (m*x^2+n*y^2)*(m*x^4+n*y^4)-(m*x^3+n*y^3)^2 =
      m*n*x^2*y^2*(x-y)^2 := by grind

theorem signed_threshold_derivative (m t : R) :
    12*t^2*(m+t^4)-12*t^3*(m+t^3)=12*m*t^2*(1-t) := by grind

theorem opposite_threshold_derivative (t : R) :
    -3*t^2*(1+t^4)-3*t^3*(1-t^3) = -3*t^2*(1+t) := by grind

theorem stationary_hessian (x y b : R) :
    b*((-2*y-2*x)+4*b) = 2*b*(2*b-x-y) := by grind

theorem three_location_derivative (x y z : R) :
    ((y-x)*(z-x))*((x-y)*(z-y))*((x-z)*(y-z)) =
      -((x-y)*(x-z)*(y-z))^2 := by grind

#print axioms centered_quartic
#print axioms reconstruct3
#print axioms reconstruct4
#print axioms exact_jet
#print axioms heat_double_cubic_discr
#print axioms positive_discr_factor
#print axioms small_scale_one
#print axioms small_scale_two
#print axioms two_location_gap
#print axioms signed_threshold_derivative
#print axioms opposite_threshold_derivative
#print axioms stationary_hessian
#print axioms three_location_derivative
end Quartic46

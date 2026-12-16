import Lean
import Std

namespace RectangularBicone105

-- All quantities below use normalized volume and surface probabilities.
-- u is the absolute large-block coordinate in the scalar/scalar case.
def g (u : Rat) : Rat := 3 * (1-u*u) / 2
def gR (u : Rat) : Rat := 3*u*(1-u)
def gT (u : Rat) : Rat := 3*(1-u)^2 / 2
def hY (p u : Rat) : Rat := 2*p*u
def hZ (p u : Rat) : Rat := 2*(1-p)*(1-u)
def h (p u : Rat) : Rat := hY p u+hZ p u

theorem decomposition (u : Rat) : g u = gR u+gT u := by
  unfold g gR gT; grind

theorem critical_density (u : Rat) : h (1/8) u-g u = 1/4-3*u/2+3*u*u/2 := by
  unfold h hY hZ g; grind

theorem critical_R_target (u : Rat) : h (1/8) u-gT u = 1/4+3*u/2-3*u*u/2 := by
  unfold h hY hZ gT; grind

theorem critical_Z_clearance (u : Rat) : hZ (1/8) u-gT u = (1-u)*(1/4+3*u/2) := by
  unfold hZ gT; grind

theorem low_clearance (p u : Rat) : g u*hZ p u-gT u*h p u = 3*u*(1-u)^2*(2-3*p) := by
  unfold g h gT hY hZ; grind

-- The high-tail call ratio has denominator 8*(1+p+(2p-1)*t).
def N (t : Rat) : Rat := (1-t)*(t+3)
def B (p t : Rat) : Rat := 1+p+(2*p-1)*t
def D (p t : Rat) : Rat := 1-8*p-2*(1+p)*t+(1-2*p)*t*t

theorem derivative_numerator (p t : Rat) :
    (-2-2*t)*B p t-N t*(2*p-1) = D p t := by
  unfold B N D; grind

theorem derivative_root_endpoints (p : Rat) : D p 0 = 1-8*p ∧ D p 1 = -12*p := by
  unfold D; constructor <;> grind

theorem discriminant (p : Rat) :
    (1+p)^2-(1-2*p)*(1-8*p) = 3*p*(4-5*p) := by grind

-- Unnormalized mass and call tails, after factoring (1-t).
def a0 (t : Rat) : Rat := (1-t)^2*(t+2)/2
def b0 (p t : Rat) : Rat := (1-t)*(1+(2*p-1)*t)
def a1 (t : Rat) : Rat := (1-t)^3*(t+3)/8
def b1 (p t : Rat) : Rat := (1-t)^2*B p t/3

theorem tail_determinant (p t : Rat) :
    a1 t*b0 p t-a0 t*b1 p t = (1-t)^4*D p t/24 := by
  unfold a1 b0 a0 b1 B D; grind

theorem derivative_root_clearance (p t : Rat) :
    3*(1+t)*B p t-3*(1-2*p)*N t/2 = -3*D p t/2 := by
  unfold B N D; grind

-- Flatness failure with an explicit rational facet ratio p=1/10.
theorem nonflat_example : (3/8 : Rat) > (1+1/10)/3 := by grind

#print axioms decomposition
#print axioms critical_density
#print axioms critical_R_target
#print axioms critical_Z_clearance
#print axioms low_clearance
#print axioms derivative_numerator
#print axioms derivative_root_endpoints
#print axioms discriminant
#print axioms tail_determinant
#print axioms derivative_root_clearance
#print axioms nonflat_example

end RectangularBicone105

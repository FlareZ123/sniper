import Std

/-! Rational core for the explicit unequal-weight star obstruction.
The real support-reduction, global positivity, and apolarity arguments are
in the accompanying manuscript. All constants are exact rationals. -/
namespace WeightedStar97
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def B : Rat := 1601/200
def eta : Rat := 1/100
def theta : Rat := 1/10
def C : Rat := 10000
def gamma : Rat := 9/200
def eps : Rat := 1/1000000
def delta : Rat := 1/100000000

theorem square_completion (u z s : Rat) :
  C*u*(z-s)^2 - B*u^2*(z-s) + B^2/(4*C)*u^3 =
  C*u*(z-s-B/(2*C)*u)^2 := by
  simp [C, B]
  grind

theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  rcases (Rat.le_total (a:=0) (b:=x)) with h | h
  · exact Rat.pow_nonneg h
  · have h' : 0 ≤ -x := by grind
    have hh := Rat.pow_nonneg (n:=2) h'
    grind

theorem young21 (u s : Rat) (hu : 0 ≤ u) (hs : 0 ≤ s) :
  3*u^2*s ≤ 2*u^3+s^3 := by
  have h : 0 ≤ (s-u)^2*(s+2*u) := by
    apply Rat.mul_nonneg
    · exact sq_nonneg _
    · grind
  have e : (s-u)^2*(s+2*u) = 2*u^3+s^3-3*u^2*s := by grind
  grind

theorem young12 (u s : Rat) (hu : 0 ≤ u) (hs : 0 ≤ s) :
  3*u*s^2 ≤ u^3+2*s^3 := by
  have h := young21 s u hs hu
  grind

theorem young_mixed (u s : Rat) (hu : 0 ≤ u) :
  2*u^2*s ≤ u^3+u*s^2 := by
  have h : 0 ≤ u*(u-s)^2 := by
    apply Rat.mul_nonneg hu
    exact sq_nonneg _
  have e : u*(u-s)^2 = u^3+u*s^2-2*u^2*s := by grind
  grind

theorem constants :
  0 < gamma - B^2/(4*C) - (2*eta+theta)/3 ∧
  0 < (1:Rat)/2 - (eta+2*theta)/3 ∧
  0 < gamma-eta/2 ∧
  0 < C/4-theta-eta/2 ∧ 0 < eps ∧ 0 < B ∧ 0 < eta ∧ 0 < theta ∧
  0 < C := by decide +kernel

-- Finite-support positivity: zero u, with at most two other leaf energies.
theorem two_leaf (z y₁ y₂ : Rat) (hz : 0 ≤ z) :
  0 ≤ z*(2*(y₁^2+y₂^2)-(y₁+y₂)^2) := by
  have e : 2*(y₁^2+y₂^2)-(y₁+y₂)^2 = (y₁-y₂)^2 := by grind
  rw [e]
  exact Rat.mul_nonneg hz (sq_nonneg _)

-- Affine multiplier pairings (scaled by 15/6!) for the q0 and perturbation terms.
def baseA : Rat := 8 - B + 291*eps
def baseBs : Rat := -64 + 8*B - 8*eta + 984*eps
def baseD : Rat := -8*theta + 15*gamma + 111*eps
def linA : Rat := 6*(C + 3*eps)
def linBs : Rat := 8*(-2*C + 6*eps)
def linD : Rat := 6*(-B + 3*eps)
def sqA : Rat := 15*eps
def sqBs : Rat := 8*3*eps
def sqD : Rat := C+3*eps

theorem exact_base : baseA = -4709/1000000 ∧
  baseBs = -4877/125000 ∧ baseD = -124889/1000000 := by decide +kernel

theorem exact_perturbed_negative :
  baseA+delta*linA+delta^2*sqA < 0 ∧
  baseBs+delta*linBs+delta^2*sqBs < 0 ∧
  baseD+delta*linD+delta^2*sqD < 0 := by decide +kernel

-- Coefficient l1 bound and simplex Lipschitz/penalty constants.
def L1 : Rat := 2*8+8^2+B*(1+8)+eta*8+theta*8^2+C*(1+8)^2+gamma+eps*10^3
def r0 : Rat := eps/(12000000)
def K : Rat := 10^49

theorem norm_constants : L1 < 811000 ∧ 3*L1 < 3000000 ∧
  6000000*r0 = eps/2 ∧ 0 < r0 ∧
  K*(r0/7)^3 > 811001 := by decide +kernel

-- The exact zero functional of the limiting star plus axis.
theorem zero_relation (a b d : Rat) :
  8*d - 2*8*d + 8*d = 0 ∧ (8*(a+6*b) - 2*28*(2*b)) = 8*(a-8*b) := by grind

#print axioms square_completion
#print axioms sq_nonneg
#print axioms young21
#print axioms young12
#print axioms young_mixed
#print axioms constants
#print axioms two_leaf
#print axioms exact_base
#print axioms exact_perturbed_negative
#print axioms norm_constants
#print axioms zero_relation
end WeightedStar97

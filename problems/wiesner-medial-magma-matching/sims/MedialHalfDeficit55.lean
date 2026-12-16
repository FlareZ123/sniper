import Std

namespace MedialHalfDeficit55

def t : Rat := 167/500
def s : Rat := 3/16
def b : Rat := 3/250
def eps : Rat := 7/50000
def c : Rat := (1-2*t)/(2*t)
def delta : Rat := b*(1+1/(1-2*s))
def p0 : Rat := 1-delta
def lower : Rat := 2*p0^3-1+p0^4/2
def upper : Rat := 1+c*b+2*(2*p0*(1-p0)+b/s)

theorem threshold : (1:Rat)/3 < t ∧ t < 1/2 ∧ 0 < s ∧ s < 1/2 ∧ 0 < b ∧ 0 < c ∧ c < 1/2 := by decide +kernel

theorem energy_margin : eps < b^2 * (1-2*t)/t := by decide +kernel

theorem retention_margin : (1:Rat)/2 < p0 ∧ p0 < 1 := by decide +kernel

theorem affine_slope : 0 ≤ (1-c)/s-2*c := by decide +kernel

theorem derivative_margin : (1:Rat)/2 < 6*p0^2-4-4*c*b-2*b/s := by decide +kernel

theorem contradiction_margin : upper < lower := by decide +kernel

-- Algebraic interface of the feature-energy estimate.
theorem half_deficit_identity (X A beta B t : Rat)
    (hx : X = t*A+beta) (hb : 2*B = A-2*(1-beta)) :
    2*t*B = X-2*t-(1-2*t)*beta := by grind

-- A color class has at most d^2 ordered cells with both endpoints marked.
theorem half_deficit_transfer (d h C B miss : Rat)
    (hb : B=h*d-C) (hm : C-d^2<=miss) :
    d*(h-d)<=B+miss := by grind

-- Normalized unpopular color. C is its marked-cell mass.
theorem unpopular_deficit (d s C E : Rat)
    (hd : 0<=d) (hds : d<=s) (hs : s<=1/2)
    (hc : 2*C<=d) (he : d*(1/2-d)<=E) :
    (1-2*s)*C<=E := by
  have h0 : 0<=1-2*s := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hc h0
  have h2 := Rat.mul_nonneg hd (show 0<=s-d by grind)
  grind

-- Exact local weight cap, including k=0,1,2 via truncated Nat subtraction.
theorem row_weight_numerator (k : Nat) : (k-2)^2 <= (k-1)*(k-2) := by
  have h : k-2 <= k-1 := by omega
  simpa [Nat.pow_two] using Nat.mul_le_mul_right (k-2) h

-- Pointwise weighted coverage for the two transposed marked-cell indicators.
theorem weighted_coverage (u v : Rat) (hu : u<=1) (hv : v<=1) :
    u+v-1<=u*v := by
  have hp := Rat.mul_nonneg (show 0<=1-u by grind) (show 0<=1-v by grind)
  grind

-- Weighting by a nondecreasing function of row degree increases its mean:
-- this is the exact pairwise summand used in the covariance double count.
theorem covariance_summand (k l u v : Rat) (hkl : l<=k) (huv : v<=u) :
    0 <= u*k+v*l-u*l-v*k := by
  have hp := Rat.mul_nonneg (show 0<=k-l by grind) (show 0<=u-v by grind)
  grind

-- Coupled effective-image comparison; denominator-cleared form.
-- u=4p^2, v=M, a=2p+2B+L/s. h=v-u, r=3u-4a-1.
theorem coupled_image_polynomial (u h r : Rat)
    (hu : 0<=u) (hh : 0<=h) (hr : 0<=r) :
    0 <= (u+h)^2 * (u^2*(3*u-1-r-2*u)-u^2 -
      (u+h)^2*(3*u-1-r-2*(u+h))) + u^4 := by
  let P := 2*h^4 + h^3*(r+7*u+1) + h^2*(4*r*u+8*u^2+4*u) +
    h*(5*r*u^2+3*u^3+4*u^2)+2*r*u^3
  have hsq : 0<=h^2 := by
    have H := Rat.mul_nonneg hh hh
    grind
  have hcube : 0<=h^3 := by
    have H := Rat.mul_nonneg hsq hh
    grind
  have hfour : 0<=h^4 := by
    have H := Rat.mul_nonneg hsq hsq
    grind
  have usq : 0<=u^2 := by
    have H := Rat.mul_nonneg hu hu
    grind
  have ucube : 0<=u^3 := by
    have H := Rat.mul_nonneg usq hu
    grind
  have hru := Rat.mul_nonneg hr hu
  have hrusq := Rat.mul_nonneg hr usq
  have hrucube := Rat.mul_nonneg hr ucube
  have h1 := Rat.mul_nonneg hcube (show 0<=r+7*u+1 by grind)
  have h2 := Rat.mul_nonneg hsq (show 0<=4*r*u+8*u^2+4*u by grind)
  have h3 := Rat.mul_nonneg hh (show 0<=5*r*u^2+3*u^3+4*u^2 by grind)
  have hP : 0<=P := by dsimp [P]; grind
  have hHP := Rat.mul_nonneg hh hP
  dsimp [P] at hHP
  grind

#print axioms half_deficit_identity
#print axioms half_deficit_transfer
#print axioms unpopular_deficit
#print axioms row_weight_numerator
#print axioms weighted_coverage
#print axioms covariance_summand
#print axioms coupled_image_polynomial
#print axioms threshold
#print axioms energy_margin
#print axioms retention_margin
#print axioms affine_slope
#print axioms derivative_margin
#print axioms contradiction_margin

end MedialHalfDeficit55

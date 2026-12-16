import Std
open Lean.Grind

namespace MedialAffineOrbit27

variable {K : Type} [Field K] [IsCharP K 3]

def eval (c u v w x : K) : K := u + v*x + c*w*x*x*x

theorem affine_eval (c u v w x alpha beta : K) :
    eval c (alpha*u+beta) (alpha*v) (alpha*w) x =
      alpha*eval c u v w x + beta := by
  unfold eval
  grind

theorem affine_difference (c u v w u' v' w' x alpha beta : K) :
    eval c u v w x - (alpha*eval c u' v' w' x+beta) =
      eval c (u-alpha*u'-beta) (v-alpha*v') (w-alpha*w') x := by
  unfold eval
  grind

theorem affine_action_free (u v w alpha beta : K) (hw : w ≠ 0)
    (h0 : alpha*u+beta=u) (h2 : alpha*w=w) : alpha=1 ∧ beta=0 := by
  have iw := Field.mul_inv_cancel hw
  grind

theorem kernel_factor (v w r t : K) (hr : v = -w*r*r) :
    v*(r*t)+w*(r*t)*(r*t)*(r*t) = w*r*r*r*(t*t*t-t) := by
  grind

/-- The trace coefficient for a singular cubic satisfies lambda^2*v^3 = -w. -/
theorem trace_coefficient (v w r lam : K) (hr : v = -w*r*r)
    (hl : lam*w*r*r*r=1) : lam*lam*v*v*v = -w := by
  grind

theorem affine_square_roots_distinct (a alpha beta : K) (ha : a ≠ 0)
    (halpha : alpha ≠ 0) (hbeta : beta ≠ 0) (hne : alpha ≠ beta) :
    a/alpha ≠ a/beta := by
  have ia := Field.mul_inv_cancel ha
  have i1 := Field.mul_inv_cancel halpha
  have i2 := Field.mul_inv_cancel hbeta
  grind

/-- Two distinct slopes give an invertible linear change in the two row variables. -/
theorem two_slope_injective (a b a' b' alpha beta : K) (hne : alpha ≠ beta)
    (h1 : a-alpha*b=a'-alpha*b') (h2 : a-beta*b=a'-beta*b') : a=a' ∧ b=b' := by
  have h : alpha-beta ≠ 0 := by grind
  have hi := Field.mul_inv_cancel h
  grind

/-- Any two of the h^2 ordered row pairs left after owner thinning
    consume one distinct common quotient label. The cardinality comparison
    below is the numeric core of the occupancy obstruction. -/
theorem occupancy_deficit (h k : Nat) (hk : h < k*k) : h+1 ≤ k*k := by omega

theorem three_missing_deficit (h k : Nat) (hk : 3 ≤ k) :
    3*h + 6 ≤ h*k + 2*k := by
  have hh : h*3 ≤ h*k := Nat.mul_le_mul_left h hk
  omega

theorem owner_discard_pair (x y : Nat) (h : x ≤ y) :
    x+y-y = min x y := by omega

theorem two_owner_loss (x y z : Nat) (hx : x ≤ z) (hy : y ≤ z) :
    x+y+z-z ≤ min x y + min x z + min y z := by omega

theorem small_orbit_gap : (1/30000 : Rat) < 2/(100*17*17) := by decide +kernel

theorem large_orbit_gap : (1/30000 : Rat) < 1/4-3/18 := by decide +kernel

#print axioms affine_eval
#print axioms affine_difference
#print axioms affine_action_free
#print axioms kernel_factor
#print axioms trace_coefficient
#print axioms affine_square_roots_distinct
#print axioms two_slope_injective
#print axioms occupancy_deficit
#print axioms three_missing_deficit
#print axioms owner_discard_pair
#print axioms two_owner_loss
#print axioms small_orbit_gap
#print axioms large_orbit_gap
end MedialAffineOrbit27

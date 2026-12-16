import Std
/-! Exact algebraic identities for the unrestricted-radius circular theorem.
    These are rational scalar identities, not formalizations of its analytic estimates. -/
namespace CircularRational109

theorem discriminant_factors (R r Y : Rat) :
    let A := 1 + r^2 + R^2 + Y
    A - 2*R*r = 1 + (r-R)^2 + Y ∧
    A + 2*R*r = 1 + (r+R)^2 + Y ∧
    A^2 - 4*R^2*r^2 = (1+(r-R)^2+Y)*(1+(r+R)^2+Y) := by
  dsimp
  constructor
  · grind
  constructor <;> grind

theorem ring_gap (R r h Y : Rat) (hh : h^2 = R^2 + 1) :
    1+r^2+R^2+Y - 2*r*h = (r-h)^2 + Y := by
  grind

theorem circle_gap_cleared (R r h Y c c0 : Rat)
    (hh : h^2 = R^2 + 1) (hc : 2*R*r*c = 1+r^2+R^2+Y)
    (hc0 : R*c0 = h) :
    2*R*r*(c-c0) = (r-h)^2+Y := by
  have hscale : 2*r*(R*c0) = 2*r*h := congrArg (fun x => 2*r*x) hc0
  have hg := ring_gap R r h Y hh
  grind

theorem discriminant_ratio (A D z : Rat)
    (hAz : (A+D)*z^2 = A-D) :
    (1-z^2)*(A+D) = 2*D := by
  grind

theorem discriminant_ratio_cleared (A D R r z : Rat)
    (hD : A^2-D^2=4*R^2*r^2)
    (hz : z*(A+D)=2*R*r) (hAD : A+D ≠ 0) :
    (A+D)*z^2 = A-D := by
  have h1 := congrArg (fun x : Rat => x*x) hz
  have h2 : (A+D)*((A+D)*z^2-(A-D)) = 0 := by grind
  have hc : (A+D)⁻¹*(A+D) = 1 := by
    rw [Rat.mul_comm]
    exact Rat.mul_inv_cancel _ hAD
  have h3 := congrArg (fun x : Rat => (A+D)⁻¹*x) h2
  grind

theorem blaschke_gap (x y a b : Rat) :
    (1-a*x-b*y)^2 + (a*y-b*x)^2 - ((x-a)^2+(y-b)^2)
      = (1-x^2-y^2)*(1-a^2-b^2) := by
  grind

theorem kernel_laurent_cleared (R r A u z zinv : Rat)
    (hzu : z*zinv=1) (hA : A = R*r*(z+zinv)) :
    u*A-R*r*(u^2+1) = -R*r*(u-z)*(u-zinv) := by
  grind

theorem exponent_cancellation (d s sigma invp invtau : Rat)
    (hcrit : invtau=invp+sigma) (hs : s=d*sigma) :
    s-sigma-(d-1)*(invtau-invp)/2 = (d-1)*sigma/2 := by
  have htwo : (2:Rat) ≠ 0 := by decide
  have hc : (2:Rat)*(2:Rat)⁻¹ = 1 := Rat.mul_inv_cancel _ htwo
  simp only [Rat.div_def]
  grind

theorem modulation_index (m k j : Int) (h : j=m+k) : j-k=m := by omega

theorem angular_generator_gain (T R : Nat) (hT : 1 ≤ T) (hR : 1 ≤ R)
    (L j : Nat) (hj : j ≤ L) :
    (T*R)^j ≤ (T*R)^L := by
  exact Nat.pow_le_pow_right (by exact Nat.mul_pos (by omega) (by omega)) hj

#print axioms discriminant_factors
#print axioms ring_gap
#print axioms circle_gap_cleared
#print axioms discriminant_ratio
#print axioms discriminant_ratio_cleared
#print axioms blaschke_gap
#print axioms kernel_laurent_cleared
#print axioms exponent_cancellation
#print axioms modulation_index
#print axioms angular_generator_gain
end CircularRational109

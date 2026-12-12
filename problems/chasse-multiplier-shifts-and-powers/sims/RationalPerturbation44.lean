import Std

/-! Exact rational identities supporting the canonical-product and half-plane
    argument. These are not a formalization of entire functions or Blaschke. -/
namespace RationalPerturbation44

-- The genus-two logarithmic derivative, after multiplying denominators.
theorem genus_two_numerator (z r : Rat) :
    r^2 + r*(z-r) + z*(z-r) = z^2 := by
  grind

-- The genus-one logarithmic derivative, after multiplying denominators.
theorem genus_one_numerator (z r : Rat) :
    r + (z-r) = z := by
  grind

-- Squared moduli in the Cayley map from the shifted upper half-plane.
def cayleyNum (x y Y : Rat) : Rat := x^2 + (y-Y-1)^2
def cayleyDen (x y Y : Rat) : Rat := x^2 + (y-Y+1)^2

theorem cayley_gap (x y Y : Rat) :
    cayleyDen x y Y - cayleyNum x y Y = 4*(y-Y) := by
  unfold cayleyDen cayleyNum
  grind

theorem cayley_positive_gap (x y Y : Rat) (h : Y < y) :
    cayleyNum x y Y < cayleyDen x y Y := by
  have hgap := cayley_gap x y Y
  grind

-- The real part of (x+i*y)^2 is negative in the narrow strip.
theorem square_realpart_negative (x y : Rat) (hy : 0 < y)
    (hx : -y < x) (hx' : x < y) : x^2-y^2 < 0 := by
  have h : 0 < (y-x)*(y+x) := by
    apply Rat.mul_pos <;> grind
  grind

-- A quantitative strip bound used for the quadratic exponential factor.
theorem square_realpart_quarter (x y : Rat) (hy : 0 < y)
    (hx : -y/2 ≤ x) (hx' : x ≤ y/2) : x^2-y^2 ≤ -(3*y^2)/4 := by
  have h : 0 ≤ (y/2-x)*(y/2+x) := by
    apply Rat.mul_nonneg <;> grind
  grind

#print axioms genus_two_numerator
#print axioms genus_one_numerator
#print axioms cayley_gap
#print axioms cayley_positive_gap
#print axioms square_realpart_negative
#print axioms square_realpart_quarter
end RationalPerturbation44

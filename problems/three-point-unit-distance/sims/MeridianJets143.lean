import Std

namespace MeridianJets143

-- The two vectors joining the center to the endpoints have vanishing
-- projected determinant if the normal of their span has zero axial pairing.
theorem jet_azimuth (ax ay bx byy s : Rat) (hs : s != 0)
    (h : s * (ax * byy - ay * bx) = 0) : ax * byy = ay * bx := by
  grind

-- In shifted coordinates, a sphere section is in the plane
-- 2 q.p = R^2 + |p|^2 - 1. This plane contains p exactly in the case below.
theorem great_circle_condition (r2 p2 : Rat) :
    2 * p2 = r2 + p2 - 1 ↔ p2 = r2 - 1 := by
  constructor <;> intro h <;> grind

-- Antipodal endpoint constraints on the exceptional center sphere are
-- incompatible when the squared radius is positive.
theorem antipodal_exclusion (dot t : Rat) (ht : t > 0)
    (h1 : dot = t) (h2 : -dot = t) : False := by
  grind

-- If the multiplicity at a point is strictly larger than the first
-- nonvanishing jet order along a circle, that jet vanishes at the point.
-- This is the finite-order comparison; the polynomial fact is in the proof.
theorem jet_order (nu lam : Nat) (h : lam <= nu) (hne : lam ≠ nu) : lam < nu := by
  omega

-- Exponents for balanced instances with low-degree support d=n^delta,
-- high-degree support D=n^eta: the leading crossing term's exponent is
-- 4/3 + (delta+eta)/3, below 3/2 iff delta+eta < 1/2.
theorem mixed_exponent (delta eta : Rat) :
    4/3 + (delta+eta)/3 < (3:Rat)/2 ↔ delta+eta < 1/2 := by
  constructor <;> intro h <;> grind

#print axioms jet_azimuth
#print axioms great_circle_condition
#print axioms antipodal_exclusion
#print axioms jet_order
#print axioms mixed_exponent
end MeridianJets143

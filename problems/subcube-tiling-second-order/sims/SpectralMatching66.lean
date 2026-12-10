import Std

namespace SpectralMatching66

-- All identities are over exact rational numbers. The analytic estimates and
-- graph counting argument are in the manuscript, not asserted as Lean axioms.
theorem reciprocal_remainder (r q R : Rat) :
    r - r*r*q + r*r*q*q*R - R = (r - R*(1+r*q))*(1-r*q) := by
  grind

theorem cavity_difference (z R c S T : Rat) :
    R-c+z*R*c*(S-T) = R*(1-c*(1+z*T))-c*(1-R*(1+z*S)) := by
  grind

-- Cleared-denominator Hermite interpolation remainder for (t-a)/(1+x*t).
theorem hermite_remainder (t a x : Rat) :
    ((t-a)*(1+x)-x*(t-a)^2)*(1+x*t) -
      (t-a)*(1+x*a)*(1+x) = x*x*(t-a)^2*(1-t) := by
  grind

theorem deficit_moment (m1 m2 m3 a : Rat) (h1 : m1 = 0) (h2 : m2 = a) :
    (m2-m3) + 2*a*(m1-m2) + a*a*(1-m1) = a*(1-a)-m3 := by
  grind

theorem clique_moment (d : Rat) (hd : d != 0) :
    1 + d * (-1/d) = 0 := by
  grind

#print axioms reciprocal_remainder
#print axioms cavity_difference
#print axioms hermite_remainder
#print axioms deficit_moment
#print axioms clique_moment

end SpectralMatching66

import Std

namespace ForestReverseTie75

-- Two disjoint tied suffixes cannot both exceed 242 in the five-block
-- all-121 case: each then requires more than 121 mass in zero blocks.
theorem tied_all121 (A z1 z2 : Int)
    (hz : z1 + z2 ≤ 242) (h1 : A ≤ 121+z1) (h2 : A ≤ 121+z2) :
    A ≤ 242 := by omega

-- When both large tied suffixes meet the unique doubled block, its
-- mass cannot pay both their excesses above the separate 121 sources.
theorem tied_doubled (A x1 x2 : Int)
    (hx : x1+x2 ≤ 242) (h1 : A ≤ 121+x1) (h2 : A ≤ 121+x2) :
    A ≤ 242 := by omega

-- With a strictly interior doubled block, both the source and the
-- interior lie completely inside the suffix; v0 adds positive mass.
theorem interior_gap (A extra : Int)
    (he : 0 < extra) (h : A = 121+242+extra) : 363 < A := by omega

-- The alternative at A>242 has a separate source of mass 121 and
-- either zeros, or a terminal block with strictly less than 242 suffix mass.
theorem no_interior_gap (A rest : Int)
    (hr : rest < 242) (h : A = 121+rest) : A < 363 := by omega

-- Five minimal suffixes at the same attachment exhaust the core, so
-- the central vertex has mass 726-5A. A central 121-block cannot
-- contain it and both maximum suffixes.
theorem five_sibling_mass (A c : Int)
    (hc : 0 < c) (h : c+5*A=726) (hm : c+2*A≤121) : False := by omega

-- Normalization of the one-reverse-edge exterior contribution.
theorem short_fork_numerator {R : Type} [Lean.Grind.CommRing R] (b c u : R) :
    (1-b*c)*(1-b*u)-b*(1-u)*(1-c)=(1-b)*(1-b*c*u) := by grind

-- Three proper prefix masses, after clearing unit monomials and
-- dividing the common factor d-1, where d=2*X^w.
theorem four_internal_fork {R : Type} [Lean.Grind.CommRing R] (C d U V W : R) :
    (C*d-1)*(U-1)*(V-1)*(W-1) - (C-1)*(U-d)*(V-d)*(W-d) =
    (d-1)*(C*U*V*W-(U*V+U*W+V*W)+(1+d-C*d)*(U+V+W)
       + C*d*(d+1)-(d*d+d+1)) := by grind

-- Four proper prefix masses, using elementary symmetric polynomials.
theorem five_internal_fork {R : Type} [Lean.Grind.CommRing R]
    (C d U V W Z : R) :
    (C*d-1)*(U-1)*(V-1)*(W-1)*(Z-1) - (C-1)*(U-d)*(V-d)*(W-d)*(Z-d) =
    (d-1)*(C*U*V*W*Z-(U*V*W+U*V*Z+U*W*Z+V*W*Z)
      +(1+(1-C)*d)*(U*V+U*W+U*Z+V*W+V*Z+W*Z)
      -(1+(1-C)*(d+d*d))*(U+V+W+Z)
      +1+(1-C)*(d+d*d+d*d*d)) := by grind

end ForestReverseTie75

#print axioms ForestReverseTie75.tied_all121
#print axioms ForestReverseTie75.tied_doubled
#print axioms ForestReverseTie75.interior_gap
#print axioms ForestReverseTie75.no_interior_gap
#print axioms ForestReverseTie75.five_sibling_mass
#print axioms ForestReverseTie75.short_fork_numerator
#print axioms ForestReverseTie75.four_internal_fork
#print axioms ForestReverseTie75.five_internal_fork

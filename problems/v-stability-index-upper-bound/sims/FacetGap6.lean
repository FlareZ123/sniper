import Std
namespace FacetGap6

-- Forced ordinary slack points adjacent to the x-facet.
theorem facetPoints (E c z w : Int)
    (hc1 : E ≤ c) (hc2 : c ≤ 2*E-3) (hz : 0 ≤ z) (hw : 0 ≤ w)
    (hfacet : z+2*w = c-E) :
    0 ≤ E-1-c+(z+1)+2*w ∧ 0 ≤ c-2*(z+1)-3*w ∧
    0 ≤ E-1-c+z+2*(w+1) ∧ 0 ≤ c-2*z-3*(w+1) := by omega

-- In the difficult count corner, the w-facet wraps only the t coordinate.
theorem oppositeFacet (E d c z w Z s : Int)
    (hd : 3*E-1 ≤ d) (he : 3 ≤ E) (hc1 : E ≤ c) (hc2 : c ≤ 2*E-3)
    (hz : 0 ≤ z) (hw : 0 ≤ w) (hfacet : z+2*w=c-E)
    (hZ1 : c-E+3 ≤ Z) (hZ2 : 2*Z ≤ c+3)
    (hs : 0 ≤ s) (hs1 : s ≤ 1) :
    0 ≤ s+Z+2-z+2*w ∧ s+Z+2-z+2*w < d ∧
    -d < -Z-1+z-w ∧ -Z-1+z-w < 0 := by omega

-- Algebraic cancellation in the first, third and fourth coordinates;
-- changing (z,w) without a wrap affects only the second coordinate.
theorem cancelX (z w : Int) : 3*(z-2*w)+4*(-z+w)+z+2*w=0 := by omega
theorem cancelY (d z w : Int) :
    (d-5)*(z-2*w)+(d-7)*(-z+w)-2*z-3*w = -d*w := by grind
theorem cancelZ (z w : Int) : (z-2*w)+2*(-z+w)+z=0 := by omega
theorem cancelW (z w : Int) : (z-2*w)+(-z+w)+w=0 := by omega

-- The z,w coordinate map of the mixed counts is unimodular.
theorem inverseCounts (s t : Int) : 2*(s+t)-(s+2*t)=s ∧ (s+2*t)-(s+t)=t := by omega

-- Weight-class exclusion before the actual minimum. No division needed:
-- the two alternative lifts of a congruence are expressed as disjunctions.
theorem lowClass (d E c : Int)
    (hd : 3*E+2 ≤ d) (he : 0 ≤ E) (hc : 0 ≤ c) (hcd : c < d)
    (hx : E ≤ c ∧ c ≤ 3*E)
    (hy : c+1 ≤ 3*E ∨ d ≤ c+1)
    (hz : c+2 ≤ 3*E ∨ d ≤ c+2)
    (hw : c+3 ≤ 2*E ∨ d ≤ c+3) :
    E ≤ c ∧ c ≤ 2*E-3 := by omega

-- At d=3m+delta, a low class or one of five endpoint classes exhausts
-- the diagonal-free candidates (using just the first and fourth facets).
theorem onsetClasses (d E c : Int)
    (he : 4 ≤ E) (hd1 : 3*E-1 ≤ d) (hd2 : d ≤ 3*E+1)
    (hc : 0 ≤ c) (hcd : c < d)
    (hx : (E ≤ c ∧ c ≤ 3*E) ∨ (E ≤ c+d ∧ c+d ≤ 3*E))
    (hw : c+3 ≤ 2*E ∨ d ≤ c+3) :
    (E ≤ c ∧ c ≤ 2*E-3) ∨ c=0 ∨ c=1 ∨ c=d-3 ∨ c=d-2 ∨ c=d-1 := by omega

-- The first genuinely obstructed class has no ordinary slack of degree m-1.
theorem missingWeight (d m W : Int)
    (hm : 4 ≤ m) (hd1 : 3*m-1 ≤ d) (hd2 : d ≤ 3*m+1)
    (hW1 : 0 ≤ W) (hW2 : W ≤ 3*(m-1)) :
    W < 3*m-2 ∧ 3*m-2 < d := by omega

#print axioms facetPoints
#print axioms oppositeFacet
#print axioms cancelX
#print axioms cancelY
#print axioms cancelZ
#print axioms cancelW
#print axioms inverseCounts
#print axioms lowClass
#print axioms onsetClasses
#print axioms missingWeight
end FacetGap6

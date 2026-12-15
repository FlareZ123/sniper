import Std

namespace MSTDRoots118

-- If the symmetric core classification fails, the unique b=3 sum
-- has no diagonal and all other classes have b<=2.  With z isolated
-- three-term-AP sum classes the energy excess is exactly 2-z.
theorem one_singleton_cases (p E S z : Int) (hz : 0 ≤ z)
    (low2 : 91 - 3*p ≤ E) (low3 : 138 - 6*p ≤ E)
    (deficit : S ≤ 53 - 2*p) (delta : E - 2*S = 2-z) :
    (p = 15 ∧ E = 48 ∧ S = 23 ∧ z = 0) ∨
    (p = 16 ∧ S = 21 ∧ ((E = 43 ∧ z = 1) ∨ (E = 44 ∧ z = 0))) ∨
    (p = 17 ∧ E = 40 ∧ S = 19 ∧ z = 0) := by omega

theorem two_singletons_impossible (p E S z : Int) (hz : 0 ≤ z)
    (low2 : 92 - 3*p ≤ E) (low3 : 141 - 6*p ≤ E)
    (deficit : S ≤ 53 - 2*p) (delta : E - 2*S = 2-z) : False := by omega

-- In the p=16, E=43 equality case all non-singletons are size 2 or 3.
theorem sixteen_multiplicity (x y : Nat) (classes : x+y=15)
    (pairs : 2*x+3*y=44) : x=1 ∧ y=14 := by omega

-- A second-largest difference represented only by the two endpoint gaps
-- has multiplicity two if the gaps agree, otherwise multiplicity one.
theorem extreme_offset (g h x y : Nat) (hg : 0 < g) (_hh : 0 < h)
    (hx : g ≤ x) (hy : h ≤ y) : min g h < x+y := by omega

-- Once both second gaps agree and lie below 2g, all cross pairs of
-- positive offsets lie at least 2g from the diameter.
theorem no_small_cross (g x y r : Nat) (hx : g ≤ x) (hy : g ≤ y)
    (hr : r < 2*g) : x+y ≠ r := by omega

#print axioms one_singleton_cases
#print axioms two_singletons_impossible
#print axioms sixteen_multiplicity
#print axioms extreme_offset
#print axioms no_small_cross
end MSTDRoots118

import Lean

-- The short-side numerical exclusion in the initial missing-run case.
theorem missingInitialRunBound (e L n x y t : Nat)
    (hn : e <= n) (hx : x < e) (hxy : n <= x+y)
    (hmax : x+y <= e+L) (hmiss : L < n-x)
    (hres : n+t <= e+L) : x+t < e ∧ x+y-n <= L := by
  omega

-- The first-defect pressure thresholds. Cross multiplied exact fractions.
theorem representedThreshold : 763 * 3^17 >= 729 * 972 * 2^17 := by decide
theorem missingThreshold : 7507 * 3^14 >= 6561 * 324 * 2^14 := by decide
theorem noDoubleRepresentedThreshold : 233 * 3^12 >= 243 * 108 * 2^12 := by decide
theorem noDoubleMissingThreshold : 233 * 3^9 >= 243 * 36 * 2^9 := by decide

#print axioms missingInitialRunBound
#print axioms representedThreshold
#print axioms missingThreshold
#print axioms noDoubleRepresentedThreshold
#print axioms noDoubleMissingThreshold

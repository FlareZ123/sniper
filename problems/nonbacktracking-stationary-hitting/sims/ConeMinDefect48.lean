import Std

/- Integer obstruction in the equal-neighbor-group case. -/
theorem coneEqualGroupsIntegralObstruction (k p : Nat) (hk : 3 <= k)
    (h : 4*k*p+2 = 3*k*k+3*k) : False := by
  have h1 : k ∣ 4*k*p := by
    have he : 4*k*p = k*(4*p) := by ac_rfl
    rw [he]
    exact Nat.dvd_mul_right k (4*p)
  have h2 : k ∣ 3*k*k+3*k := Nat.dvd_add
    (Nat.dvd_mul_left k (3*k)) (Nat.dvd_mul_left k 3)
  have h3 : k ∣ 4*k*p+2 := h ▸ h2
  have h4 : k ∣ 2 := (Nat.dvd_add_iff_right h1).mpr h3
  have h5 : k <= 2 := Nat.le_of_dvd (by decide) h4
  omega

/- Exact denominator-cleared constants used in the unbounded k >= 500 proof. -/
theorem coarseProductConstant : 241*49*500 < 1000*12*494 := by decide
theorem coarseDifferenceConstant : 44*100*100 < 1000*21*21 := by decide
theorem coarseXConstant : 501*1000*1000 < 9*500*241*500 := by decide
theorem coarseDegreeDifference : 2*501*21*1000*1000*1000 < 2*500*100*241*991*991 := by decide
theorem meanRefinement : 200 < 243 := by decide
theorem refinedProductConstant : 249*500*(7*377-3*500) < 1000*377*377 := by decide
theorem refinedProductLower : 246*500 < 494*249 := by decide
theorem refinedDifferenceConstant : 24*1000*1000 < 1000*155*155 := by decide
theorem refinedXConstant : 377*1000*1000 < 7*500*246*500 := by decide
theorem refinedDegreeDifference : 2*377*155*1000*1000*1000 < 500*1000*246*993*993 := by decide

theorem cycleFiveResidual : (57-3*7)*569*900*588 = 3*97*7*6300*588+83*7*6300*900 := by decide

#print axioms coneEqualGroupsIntegralObstruction
#print axioms coarseDegreeDifference
#print axioms refinedDegreeDifference
#print axioms cycleFiveResidual

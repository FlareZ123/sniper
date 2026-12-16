import Std

/-! Arithmetic in the vertex-link normalization obstruction. The geometric
    normalization, chain isomorphism, and link incidence counts are proved in
    the accompanying note. -/
namespace LerayDimension10

theorem noClosedPureThree
    (n e t q : Int)
    (hn : 4 ≤ n)
    (hEuler : n - e + t - q ≤ 1)
    (hLinks : 2*e - 3*t + 4*q ≤ n)
    (hRidges : 2*t ≤ 4*q) : False := by
  omega

theorem componentBound
    (n e t q b : Int)
    (hEuler : n - e + t - q ≤ 1)
    (hLinks : 2*e - 3*t + 4*q ≤ n)
    (hRidges : 2*t - b ≤ 4*q) : b ≥ 2*n - 4 := by
  omega

theorem atLeastFourBoundaryTriangles
    (n e t q b : Int)
    (hn : 4 ≤ n)
    (hEuler : n - e + t - q ≤ 1)
    (hLinks : 2*e - 3*t + 4*q ≤ n)
    (hRidges : 2*t - b ≤ 4*q) : 4 ≤ b := by
  have h := componentBound n e t q b hEuler hLinks hRidges
  omega

end LerayDimension10

#print axioms LerayDimension10.noClosedPureThree
#print axioms LerayDimension10.componentBound
#print axioms LerayDimension10.atLeastFourBoundaryTriangles

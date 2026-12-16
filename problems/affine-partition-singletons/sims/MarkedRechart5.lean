import Std

/- Scalar consequences of the marked-incidence certificates (not a formalization
of the projective geometry or the external blocking-set classification). -/
namespace MarkedRechart5

theorem singletonPlaneSupport (q : Nat) (h : 28 <= 30 - q) : q <= 2 := by omega

theorem residualBudget (v j : Nat) (hj : j <= 5)
    (hc : v <= 1 ∨ (v = 2 ∧ j = 0)) : v+j <= 6 := by omega

theorem matchingDegree (d c : Nat) (hd : d <= 6) (hd3 : 3 <= d)
    (hcd : c <= d) (h : d-c <= 5 → (c <= 1 ∨ (c = 2 ∧ d-c = 0))) : c <= 1 := by
  by_cases hn : c <= 1
  · exact hn
  · have hbudget : d-c <= 5 := by omega
    have hh := h hbudget
    omega

theorem markCount (d : Nat) (hd : 1 <= d) (hc : d <= 6) : d-1 <= 5 := by omega

theorem arcPairBudget (d h : Nat) (hd : d <= 6) (h1 : d-2 <= h) (h2 : 4 <= h) : 4 <= h ∧ d-2 <= h := by omega

end MarkedRechart5

#print axioms MarkedRechart5.singletonPlaneSupport
#print axioms MarkedRechart5.residualBudget
#print axioms MarkedRechart5.matchingDegree
#print axioms MarkedRechart5.markCount
#print axioms MarkedRechart5.arcPairBudget

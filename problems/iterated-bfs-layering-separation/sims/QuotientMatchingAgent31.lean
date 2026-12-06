import Std

theorem rootParity (d e : Nat) (h₁ : d ≤ e+1) (h₂ : e ≤ d+1) :
    min (2*d) (1+2*e) = 2*d ∨ min (2*d) (1+2*e) + 1 = 2*d := by
  omega

theorem edgeRootMin (d e : Nat) :
    min (min (2*d) (1+2*e)) (min (2*e) (1+2*d)) = 2*min d e := by
  omega

theorem equalMinLayer (d₁ d₂ h : Nat)
    (h₁ : h = 2*d₁ ∨ h+1 = 2*d₁)
    (h₂ : h = 2*d₂ ∨ h+1 = 2*d₂) : d₁ = d₂ := by
  omega

theorem vertexFarThreshold (j q : Nat) (hj : 11 ≤ j) (hq : 2*j ≤ q+10) : j < q := by
  omega

theorem edgeFarThreshold (j q : Int) (hj : 13 ≤ j)
    (hq : j^2-7*j-20 ≤ 2*q) : 2*(j-1) < q := by
  have h : 0 ≤ (j-13)*(j+2) := Int.mul_nonneg (by omega) (by omega)
  have he : (j-13)*(j+2) = j^2-11*j-26 := by grind
  omega

theorem qRecurrence (j : Int) :
    j^2-5*j-26 - ((j-1)^2-5*(j-1)-26) = 2*(j-3) := by grind

theorem eRecurrence (j : Int) :
    j^3-6*j^2-91*j+510 - ((j-1)^3-6*(j-1)^2-91*(j-1)+510) =
      3*(j^2-5*j-28) := by grind

theorem pairAttrition (d : Int) :
    (d+1)*d - d*(d-1) = 2*d := by grind

#print axioms rootParity
#print axioms edgeRootMin
#print axioms equalMinLayer
#print axioms vertexFarThreshold
#print axioms edgeFarThreshold
#print axioms qRecurrence
#print axioms eRecurrence
#print axioms pairAttrition

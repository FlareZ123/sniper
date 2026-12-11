import Lean

namespace TriangularResidual96

-- The degree charge on the four virtual endpoints.
theorem endpointBudget (a z pC pO : Nat)
    (hc : a ≤ pC) (ho : a + 2*z ≤ pO) (hp : pC + pO = 4) :
    a + z ≤ 2 := by omega

theorem positiveSignedMargin (a z pC pO : Nat)
    (hr : 3 ≤ a+z) (hp : pC+pO=4) :
    pC < a ∨ pO < a+2*z := by omega

-- Algebra behind the small-S centered estimate, prior to dividing by N.
theorem centeredMoment (N b g k a z : Int) :
    N*(g+k) - (2*b*(g-1)+2*k*a+2*(k-g)*z) =
    N - (2*b-N)*(g-1) + k*(N-2*a) + 2*(g-k)*z := by
  grind

-- All numbers use the doubled triangular budget.  No floor or real cast.
theorem triangularGap (b h0 g : Nat)
    (hl : (h0+1)*h0 ≤ 2*(b-1))
    (hu : 2*(b-1) < (h0+2)*(h0+1))
    (hb : 1 ≤ b) (hg : g*(g+1) ≤ 2*b) (hgt : h0 < g) :
    g=h0+1 ∧ 2*b=g*(g+1) := by
  have h1 : h0+1 ≤ g := by omega
  have h2 : (h0+1)*(h0+2) ≤ g*(g+1) := Nat.mul_le_mul h1 (by omega)
  have he : (h0+1)*(h0+2)=2*b := by
    have hh : (h0+1)*(h0+2)=(h0+2)*(h0+1) := Nat.mul_comm _ _
    have heven : ∃ t : Nat, (h0+1)*(h0+2)=2*t := by
      have hm : h0%2=0 ∨ h0%2=1 := by omega
      rcases hm with he | ho
      · have hk : h0=2*(h0/2) := by omega
        refine ⟨(h0+1)*(h0/2+1), ?_⟩
        calc
          (h0+1)*(h0+2) = (h0+1)*(2*(h0/2+1)) := by rw [show h0+2=2*(h0/2+1) by omega]
          _ = 2*((h0+1)*(h0/2+1)) := by grind
      · have hk : h0+1=2*((h0+1)/2) := by omega
        exact ⟨((h0+1)/2)*(h0+2), by calc
          (h0+1)*(h0+2) = (2*((h0+1)/2))*(h0+2) := congrArg (fun x : Nat => x*(h0+2)) hk
          _ = 2*(((h0+1)/2)*(h0+2)) := by grind⟩
    obtain ⟨t, ht⟩ := heven
    omega
  have hgg : g*(g+1)=(h0+1)*(h0+2) := by omega
  have hnot : ¬ h0+2 ≤ g := by
    intro hx
    have hy : (h0+2)*(h0+3) ≤ g*(g+1) := Nat.mul_le_mul hx (by omega)
    have hz : (h0+2)*(h0+3)=(h0+1)*(h0+2)+2*(h0+2) := by grind
    omega
  exact ⟨by omega, by omega⟩

-- A safe anchor in the complete word has strictly fewer internal OO than CO
-- pair incidences, after cross-multiplication of the two denominators.
theorem fullWordGap (h L : Int) :
    h*(2*L-1)*(L-1)-2*h*(L-1)*(L-h) = h*(L-1)*(2*h-1) := by grind

-- Coefficients in the third-order logarithmic comparison (constant terms
-- in the quadratic and lower-order terms in the cubic are discarded in prose).
theorem conversionQuadratic (h : Int) :
    2*(h*h+h-2)-(2*h-1)^2 = -2*h*h+6*h-5 := by grind

theorem pendantQuadratic (J : Int) :
    2*J*J+5*J-2*(J+1)^2 = J-2 := by grind

theorem leadingCubic (h : Int) :
    3*(2*h)*(h*h)-(2*h)^3 = -2*h^3 := by grind

theorem pendantCubic (J : Int) :
    -4*J^3+3*(2*J)*(2*J^2)-(2*J)^3=0 := by grind

theorem boundaryGap (A h : Int) (hh : 1 ≤ h) (ha : A ≤ h*h-3) :
    A-h*h-2*h ≤ -5 := by omega

#print axioms endpointBudget
#print axioms positiveSignedMargin
#print axioms centeredMoment
#print axioms triangularGap
#print axioms fullWordGap
#print axioms conversionQuadratic
#print axioms pendantQuadratic
#print axioms leadingCubic
#print axioms pendantCubic
#print axioms boundaryGap

end TriangularResidual96

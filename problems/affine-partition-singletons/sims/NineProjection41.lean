import Std

namespace NineProjection41

-- N=45. The selected-point bad-direction argument charges at most
-- 44 collision directions and (44*43)/8 directions creating a full line.
theorem forbiddenBudget (B : Nat) (h : 8*B ≤ 8*44+44*43) : B ≤ 280 := by omega

theorem dimensionFourCollisionBudget (B G : Nat) (hB : B ≤ 280)
    (hG : G+B = 820) : 2*G > 990 := by omega

theorem higherCollisionFreeBudget (B G D : Nat) (hB : B ≤ 280)
    (hD : D ≥ 7381) (hG : G+B = D) : G > 990 := by omega

-- Weighted pencil second moment at m=5.  J counts ordered collisions.
theorem weightedExcess (J e W D : Int) (hJ : J = 0 ∨ J = 2)
    (hD : D ≥ 0) (hW : W = 50+9*e)
    (hdef : D = 380+9*J-4*W) : e ≤ 5 := by omega

theorem defectAtFive (J e W D : Int) (hJ : J = 0 ∨ J = 2)
    (he : e = 5) (hW : W = 50+9*e)
    (hdef : D = 380+9*J-4*W) : W = 95 ∧ (D = 0 ∨ D = 18) := by omega

-- When D=18 and there is no k(k-1) defect, the exact normal profiles
-- are forced.  a_i counts intermediate normal weights i; F counts 5s.
theorem exceptionalProfiles (a1 a2 a3 a4 F : Int)
    (h1 : a1 ≥ 0) (h2 : a2 ≥ 0) (h3 : a3 ≥ 0) (h4 : a4 ≥ 0)
    (hd : 4*(a1+a4)+6*(a2+a3)=18)
    (hw : a1+2*a2+3*a3+4*a4+5*F=95) :
    (a1=3 ∧ a2=1 ∧ a3=0 ∧ a4=0 ∧ F=18) ∨
    (a1=0 ∧ a2=0 ∧ a3=1 ∧ a4=3 ∧ F=16) := by
  have hcase : (a1+a4=0 ∧ a2+a3=3) ∨ (a1+a4=3 ∧ a2+a3=1) := by omega
  rcases hcase with ⟨h14,h23⟩ | ⟨h14,h23⟩
  · have ha4 : a4=0 := by omega
    have ha1 : a1=0 := by omega
    omega
  · have ha4 : a4=0 ∨ a4=1 ∨ a4=2 ∨ a4=3 := by omega
    rcases ha4 with ha | ha | ha | ha <;> omega

theorem isolatedWeightOne (n t : Int) (hn0 : n ≥ 0) (hn9 : n ≤ 9)
    (h : 5*n+1=5+9*t) : n=8 := by omega

theorem isolatedWeightThree (n t : Int) (hn0 : n ≥ 0) (hn9 : n ≤ 9)
    (h : 5*n+3=5+9*t) : n=4 := by omega

theorem isolatedLineCapacity (G F n : Int)
    (hG : G ≥ 7) (hF : F = 18 ∨ F = 16)
    (hn : n = 8 ∨ n = 4) (hcost : F ≥ n*G) : False := by
  rcases hn with h | h <;> subst n <;> omega

-- With a full line removed, m≤4, J≤2.  State the actual m=4 case
-- used in the proof, with a tighter excess than the strict theorem needs.
theorem residualFourExcess (J e : Int) (hJ : J ≤ 2)
    (h : 5*e ≤ 12+J) : e ≤ 2 := by omega

theorem residualFourBudget (e T : Int) (he : e ≤ 2)
    (hT : T=4+10*e) : T+36<91 := by omega

theorem residualFourDegree (a n : Nat) (ha : a ≤ 3) (hn : n ≤ 8) :
    3+max a ((n+1)/2) ≤ 7 := by omega

theorem weightedPartnersImpossible (J e n2 n3 D : Int)
    (hJ : J ≤ 2) (he : e ≤ 4) (h2 : n2 ≥ 7-e) (h3 : n3 ≥ 8-e)
    (hD : D=180+9*J-36*e) (hcost : D ≥ 24*n2 + 60*n3) : False := by omega

theorem oneDoubleCannotFillFour (b0 b1 b2 b3 : Nat)
    (h0 : b0 ≥ 1) (h1 : b1 ≥ 1) (h2 : b2 ≥ 1) (h3 : b3 ≥ 1)
    (h : b0+b1+b2+b3 ≤ 1) : False := by omega

theorem weightNonzero (w : Nat) (h : w=1 ∨ w=2) : w%3 ≠ 0 := by omega

theorem signedWeightNonzero (w : Int) (hl : -2 ≤ w) (hu : w ≤ 2)
    (hn : w ≠ 0) : w%3 ≠ 0 := by omega

#print axioms forbiddenBudget
#print axioms dimensionFourCollisionBudget
#print axioms higherCollisionFreeBudget
#print axioms weightedExcess
#print axioms defectAtFive
#print axioms exceptionalProfiles
#print axioms isolatedWeightOne
#print axioms isolatedWeightThree
#print axioms isolatedLineCapacity
#print axioms residualFourExcess
#print axioms residualFourBudget
#print axioms residualFourDegree
#print axioms weightedPartnersImpossible
#print axioms oneDoubleCannotFillFour
#print axioms weightNonzero
#print axioms signedWeightNonzero
end NineProjection41

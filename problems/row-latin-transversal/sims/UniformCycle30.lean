import Std

namespace UniformCycle30

-- Use total size n as a separate variable to avoid unnecessary nonlinear
-- arithmetic in scalar budget checks.

theorem boundTwoReservoir (n L a b : Int) (h : a+b=n-3)
    (hb : b ≤ a) (hn : 3*L ≤ n) (hL : 2 ≤ L) : b ≤ n-L-2 := by omega

theorem boundThirdReservoir (n L a b : Int) (h : a+b=n-3)
    (hb : b ≤ a) (hn : 4*L ≤ n) : b ≤ n-2*L-1 := by omega

theorem residueInterval (L t u : Int) (hL : 2 ≤ L)
    (ht : 0 ≤ t ∧ t < L) (hu : 0 ≤ u ∧ u ≤ L-2) :
    if u ≤ t then 0 ≤ t-u ∧ t-u ≤ L-1
    else 0 ≤ L+t-u ∧ L+t-u ≤ L-1 := by split <;> omega

theorem missingResidue (L t u : Int) (hL : 2 ≤ L)
    (ht : 0 ≤ t ∧ t < L) (hu : 0 ≤ u ∧ u < L) :
    (if u ≤ t then t-u=L-1 else L+t-u=L-1) ↔
    (if t=L-1 then u=0 else u=t+1) := by split <;> split <;> omega

theorem thirdDeficiencyLow (L s t : Int) (hs : L ≤ s) (ht : 0 ≤ t ∧ t ≤ L-2) :
    0 ≤ s+t-2*(t+1) := by omega

theorem thirdDeficiencyThree (L t : Int) (hL : 2 ≤ L) (ht : 0 ≤ t ∧ t ≤ L-2) :
    0 ≤ L+t-2*(t+1) ∧ L+t-2*(t+1) ≤ L-1 := by omega

theorem threeHighResidueImpossible (L a b : Int) (hL : 2 ≤ L)
    (ha : b ≤ a) (h : a+b=3*L-3) : b < 2*L-1 := by omega

theorem thirdDeficiencyOutside (L b d : Int) (hb : L ≤ b)
    (hd : 0 ≤ d ∧ d < L) : 0 ≤ b-d := by omega

theorem crossLocal (L beta k : Int) (h : 1 ≤ beta ∧ beta ≤ L-2)
    (hk : k=0 ∨ k=1) :
    0 ≤ beta-k ∧ beta-k ≤ L-2 ∧ 0 ≤ beta+1-k ∧ beta+1-k ≤ L-1 := by omega

theorem crossLocalSymmetry (L beta : Int) (hL : 3 ≤ L)
    (hb : 1 ≤ beta ∧ beta ≤ 2*L-4) :
    (1 ≤ beta ∧ beta ≤ L-2) ∨ (1 ≤ 2*L-3-beta ∧ 2*L-3-beta ≤ L-2) := by omega

theorem threeResidueCross (k : Int) (hk : k=0 ∨ k=2) :
    0 ≤ 3-k ∧ 3-k ≤ 4 := by omega

theorem twoResidueCross (k : Int) (hk : k=0 ∨ k=1) :
    0 ≤ 2-k ∧ 2-k ≤ 2 := by omega

theorem lowQuotaTriangle (L b d k h : Int) (hb : 1 ≤ b ∧ b ≤ L-2)
    (hd : d=b+1) (hk : 0 ≤ k ∧ k < d) (hh : k < h ∧ h ≤ d) :
    0 ≤ d-(h-k) ∧ d-(h-k) ≤ b ∧ 0 ≤ b-(d-(h-k)) ∧ b-(d-(h-k)) ≤ L-1 := by omega

theorem lowQuotaCompensation (L b : Int) (hb : 1 ≤ b ∧ b ≤ L-2) :
    0 ≤ b ∧ b ≤ L-2 := by omega

theorem absorptionStep (L s k : Int) (hL : 1 ≤ L) (hs : 0 ≤ s) (hk : 0 ≤ k ∧ k ≤ s+L) (hc : L ≤ s+1) :
    (0 ≤ k ∧ k ≤ s) ∨ (0 ≤ k-L ∧ k-L ≤ s) := by omega

theorem halfCount (n L : Int) (hn : 3*L ≤ n) (hL : 2 ≤ L) : n-L ≥ (n+1)/2 := by omega

#print axioms boundTwoReservoir
#print axioms boundThirdReservoir
#print axioms residueInterval
#print axioms missingResidue
#print axioms thirdDeficiencyLow
#print axioms thirdDeficiencyThree
#print axioms threeHighResidueImpossible
#print axioms thirdDeficiencyOutside
#print axioms crossLocal
#print axioms crossLocalSymmetry
#print axioms threeResidueCross
#print axioms twoResidueCross
#print axioms lowQuotaTriangle
#print axioms lowQuotaCompensation
#print axioms absorptionStep
#print axioms halfCount

end UniformCycle30

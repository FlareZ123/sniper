import Std
namespace NoDirectFan145
theorem twinResidual (k : Nat) (h : 1 + k + 1 = 4) : k = 2 := by omega
theorem longFarResidual (L k : Nat) (hL : 3 <= L)
    (h : 1 + k + (L - 1) = 4) : (L = 3 ∧ k = 1) ∨ (L = 4 ∧ k = 0) := by omega
theorem noLongFarResidual (L k : Nat) (hL : 3 <= L)
    (h : 1 + k + (L - 1) = 4)
    (h3 : L = 3 → k ≠ 1) (h4 : L = 4 → k ≠ 0) : False := by
  rcases longFarResidual L k hL h with h | h
  · exact h3 h.1 h.2
  · exact h4 h.1 h.2
theorem fanThreeResidual (k : Nat) (h : 2 + k = 3) : k = 1 := by omega
theorem fanFourResidual (k : Nat) (h : 2 + k = 4) : k = 2 := by omega
theorem fanDegree (d k m : Nat) (hd : d = 1 + 2*k)
    (hmatch : k + 1 = 2*m) : d % 4 = 3 := by omega
theorem fanDegreeExact (d k m : Nat) (hd : d = 1 + 2*k)
    (hmatch : k + 1 = 2*m) : d + 1 = 4*m := by omega
theorem fanRemoval (n e k : Int) :
    3*(e - (4*k+3)) - 4*(n-(2*k+3)) + 3 = (3*e-4*n+3) + 3-4*k := by omega
theorem fanRemovalImproves (D k : Int) (hk : k >= 1) : D + 3 - 4*k <= D-1 := by omega
theorem splitEleven (m : Nat) (hlower : 55 <= m) (hupper : m <= 52) : False := by omega
theorem badThirdImpossible {α : Type} (a b u v w : α)
    (hu : u = a ∨ u = b) (hv : v = a ∨ v = b)
    (hw : w = a ∨ w = b) (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w) : False := by
  rcases hu with hu | hu <;> rcases hv with hv | hv <;> rcases hw with hw | hw <;> simp_all
end NoDirectFan145
#print axioms NoDirectFan145.twinResidual
#print axioms NoDirectFan145.longFarResidual
#print axioms NoDirectFan145.noLongFarResidual
#print axioms NoDirectFan145.fanThreeResidual
#print axioms NoDirectFan145.fanFourResidual
#print axioms NoDirectFan145.fanDegree
#print axioms NoDirectFan145.fanDegreeExact
#print axioms NoDirectFan145.fanRemoval
#print axioms NoDirectFan145.fanRemovalImproves
#print axioms NoDirectFan145.splitEleven
#print axioms NoDirectFan145.badThirdImpossible

import Std
namespace TripleExcess89

theorem triplePlane (P U E : Nat) (hP : 51 <= 13+P)
    (hU : U <= 17) (hE : E <= 21) (h : P <= U+E) :
    P = 38 ∧ U = 17 ∧ E = 21 := by omega

theorem otherDirectionSum : 276-38+17*3 = 17*17 := by decide

theorem triangleCapacity (D M duplicate : Nat)
    (hD : 254 <= D) (hM : D+M = 255) (hdu : D+duplicate=273) :
    (M=0 ∧ duplicate=18) ∨ (M=1 ∧ duplicate=19) := by omega

theorem familyLower (c δ parallel : Nat) (hδ : δ<=1) (hp : parallel<=1)
    (h : 19+3+parallel <= c+17+δ+1) : 4+parallel <= c+δ := by omega

theorem atMostFiveFamilies (h : Nat) (hc : 3<=h) (hs : 9+4*(h-3)<=19) : h<=5 := by omega

theorem exactCaseCount : 15*1420+35*2733 = 116955 := by decide

#print axioms triplePlane
#print axioms otherDirectionSum
#print axioms triangleCapacity
#print axioms familyLower
#print axioms atMostFiveFamilies
#print axioms exactCaseCount
end TripleExcess89

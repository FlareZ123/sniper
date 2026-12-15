import Std

namespace NoPureCap121

theorem lowerMass (L s a : Int) (hL : 0 <= L) (_hs : 0 <= s)
    (ha : -2*s <= a) (hn : a < 0 -> s <= L) : 0 <= 2*L+a := by
  by_cases h : a < 0
  · have := hn h
    omega
  · omega

theorem topExcessImpossible (S L u c a eval : Int)
    (hS : 3 <= S) (hL : S <= L) (hu : u <= L-S+1)
    (hc : c <= 6*u) (ha : -2*S <= a)
    (he : eval <= -21*L-6*a+2*c+6) (hpos : 0 <= eval) : False := by omega

theorem r0Entry (a b c : Int)
    (ha : -2 <= a) (hc1 : 3 <= c) (hc2 : c <= 4) (hodd : c % 2 = 1)
    (hm : 8+4*a+2*b+c=1) (he : 0 <= -21-6*a+2*c+6) :
    c=3 ∧ a= -2 ∧ b= -1 := by omega

theorem r0Plateau (a b c : Int)
    (ha : -2 <= a) (hc1 : 3 <= c) (hc2 : c <= 6) (hodd : c % 2 = 1)
    (h5 : c=5 -> -1 <= a)
    (hm : 8+4*a+2*b+c=1) (he : 0 <= -21-6*a+2*c+6) :
    (c=3 ∧ a= -2 ∧ b= -1) ∨ (c=5 ∧ a= -1 ∧ b= -4) := by omega

theorem exceptionalThree : (81 : Int) - 54 - 3*36 + 2*24 + 2*16 = -1 := by decide
theorem exceptionalFive : (81 : Int) - 5*36 + 24 + 4*16 = -11 := by decide

end NoPureCap121
#print axioms NoPureCap121.lowerMass
#print axioms NoPureCap121.topExcessImpossible
#print axioms NoPureCap121.r0Entry
#print axioms NoPureCap121.r0Plateau
#print axioms NoPureCap121.exceptionalThree
#print axioms NoPureCap121.exceptionalFive

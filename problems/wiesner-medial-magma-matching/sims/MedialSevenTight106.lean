import Std

namespace MedialSevenTight106

-- A three-row coordinate, ordered increasingly.
theorem tripleMinBound (x y z : Nat) (hz : z <= 5) :
    x+y+z <= 2*x+y+5 := by omega

theorem tripleMinEquality (x y z : Nat) (hz : z <= 5)
    (he : x+y+z = 2*x+y+5) : x=0 ∧ z=5 := by omega

theorem quadrupleMinEquality (w x y z : Nat) (hz : z <= 5)
    (he : w+x+y+z = 3*w+2*x+y+5) : w=0 ∧ x=0 ∧ z=5 := by omega

-- All possible high-six count multiplicities if every nonstar count is positive.
theorem sixTypes (n1 n2 n3 : Nat) (hn : n1+n2+n3=6)
    (hm : n1+2*n2+3*n3=13) :
    (n1=0 ∧ n2=5 ∧ n3=1) ∨ (n1=1 ∧ n2=3 ∧ n3=2) ∨
    (n1=2 ∧ n2=1 ∧ n3=3) := by omega

-- The three-unordered-pair cost for the high-star cases.
theorem omittedCostCases (d d2 S : Nat)
    (h : 4+d+d2<=S ∨ 4+d+d2<=S ∨ 3+d<=S ∨ 3+d+d2<=S)
    (hs : S<=3) : S=3 ∧ d=0 := by omega

theorem twoLowReciprocal (a b : Nat) (ha : a>=2) (hb : b>=2) : a+b>2 := by omega

def heavyCost (e : Nat) := (12-e)*(11-e)/2

theorem heavyExcess (e : Nat) (he : e<=9) :
    heavyCost e + 10*e >= 65 ∧ (e>=7 → heavyCost e+10*e>=80) := by
  have h : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 ∨ e=6 ∨ e=7 ∨ e=8 ∨ e=9 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h <;> subst e <;> decide

theorem mass12AllHeavy (E M heavyExcessSum : Nat) (hE : E=12)
    (hM : M+10*E>=455+heavyExcessSum) (hX : heavyExcessSum>=15) : M>347 := by omega

theorem oneLowCost (M D : Nat) (h : M=2*heavyCost 0+4*heavyCost 2+heavyCost 4+D)
    (hd : D>=6) : M>=346 := by simp [heavyCost] at h; omega

theorem twoLowCost (M D : Nat) (h : M=3*heavyCost 0+heavyCost 3+2*heavyCost 2+heavyCost 5+D) :
    M>=345 := by simp [heavyCost] at h; omega

#print axioms tripleMinBound
#print axioms tripleMinEquality
#print axioms quadrupleMinEquality
#print axioms sixTypes
#print axioms omittedCostCases
#print axioms twoLowReciprocal
#print axioms heavyExcess
#print axioms mass12AllHeavy
#print axioms oneLowCost
#print axioms twoLowCost
end MedialSevenTight106

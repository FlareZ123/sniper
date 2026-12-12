import Std

namespace ForestResonance54

-- All numbers are the exact M=1089, w=121 resonant parameters.
theorem parameters : 1089 = 9 * 121 ∧ 1210 = 1089 + 121 ∧
    2420 = 20 * 121 ∧ 726 = 6 * 121 ∧ 3630 = 3 * 1210 := by decide

theorem primitive41 : 2^20 % 41 = 1 ∧ 2^10 % 41 ≠ 1 ∧ 2^4 % 41 ≠ 1 := by decide
theorem beta_fiber : 2^9 % 41 = 20 ∧ 20^9 % 41 = 2 := by decide
theorem primaryOrder : 41^110 % 121 = 1 ∧ 41^55 % 121 ≠ 1 ∧
    41^22 % 121 ≠ 1 ∧ 41^10 % 121 ≠ 1 := by decide
theorem betaPeriod : 20^20 % 41 = 1 ∧ 20^10 % 41 = 40 ∧ 20^4 % 41 ≠ 1 := by decide
theorem oddCenter (x y : Int) (h : (2*x-y)%121 = 0) : (x-61*y)%121 = 0 := by omega
theorem plusCut (m l : Int) : -(m-1089*l) = 1089*l-m := by omega
theorem reverseCut (m l : Int) : (-(726-m-1089*(5-l)) - (1210 - (1089*(l-1)-m))) % 2420 = 0 := by omega
theorem pairLift (s t : Int) (h1 : (s-t)%121 = 0) (h2 : (s-t-1210)%20 = 0) :
    (s-t-1210)%2420 = 0 := by omega
theorem pairLiftSum (s t : Int) (h1 : (s+t)%121 = 0) (h2 : (s+t-1210)%20 = 0) :
    (s+t-1210)%2420 = 0 := by omega
theorem scalarSector (m1 m2 m3 : Int) (h1 : m1%121=0) (h2 : m2%121=0)
    (h3 : m3%121=0) (h4 : 0<m1) (h5 : m1<m2) (h6 : m2<m3) (h7 : m3<726) :
    m1>=121 ∧ m2-m1>=121 ∧ m3-m2>=121 ∧ 726-m3>=121 := by omega
theorem maxScalarPrefixes (a : Int) (h : a%121=0) (hp : a>0) (ht : a<726) :
    a=121 ∨ a=242 ∨ a=363 ∨ a=484 ∨ a=605 := by omega

end ForestResonance54
#print axioms ForestResonance54.parameters
#print axioms ForestResonance54.primitive41
#print axioms ForestResonance54.beta_fiber
#print axioms ForestResonance54.primaryOrder
#print axioms ForestResonance54.betaPeriod
#print axioms ForestResonance54.oddCenter
#print axioms ForestResonance54.plusCut
#print axioms ForestResonance54.reverseCut
#print axioms ForestResonance54.pairLift
#print axioms ForestResonance54.pairLiftSum
#print axioms ForestResonance54.scalarSector
#print axioms ForestResonance54.maxScalarPrefixes

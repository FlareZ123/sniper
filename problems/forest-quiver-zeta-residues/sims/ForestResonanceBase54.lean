import Std

namespace ForestResonanceBase54

-- Exact scalar consequences of the analytic good-face and cut-count lemmas.
theorem baseSaturation (d726 d242 : Int) (a : d726 <= 1) (b : d242 <= 5)
    (v : 6 <= 2*d726+d242) : d726=1 ∧ (d242=4 ∨ d242=5) := by omega
theorem maxInternal (g b i : Int) (hb : 0<=b ∧ b<=121) (hi : 0<=i)
    (hm : 121*g <= 726-i+b) : g<=7 := by omega
theorem sevenAll (b i : Int) (hb : 0<=b ∧ b<=121) (hi : 0<=i)
    (hm : 121*7 <= 726-i+b) : b=121 ∧ i=0 := by omega
theorem fineSix (m b i : Int) (_hb : 0<=b ∧ b<=121) (_hi : 0<=i)
    (hm : m=726-i+b) (hmul : m%121=0) (hlo : m>=726) (hhi : m<847) :
    m=726 ∧ i=b := by omega
theorem fineFive (m b i : Int) (_hb : 0<=b ∧ b<=121) (_hi : 0<=i)
    (hm : m=726-i+b) (hmul : m%121=0) (hlo : m>=605) (hhi : m<847) :
    (m=605 ∧ i=b+121) ∨ (m=726 ∧ i=b) := by omega
theorem fineCounts (p a d e D : Int) (hp : p<=6) (ha : 0<=a ∧ a<=2)
    (hd : d<=p+a-1) (he : e>=2) (hD : D=d-e) (h : D>=4) :
    5<=p ∧ 1<=a ∧ e<=3 ∧ 6<=d ∧ d<=7 := by omega
theorem fineMax (p a d e : Int) (hp : p<=6) (ha : a<=2)
    (hd : d<=p+a-1) (he : e>=2) (h : d-e=5) :
    p=6 ∧ a=2 ∧ d=7 ∧ e=2 := by omega
theorem coarseMass (a b : Int) (ha : 0<a ∧ a%363=0) (hb : 0<b ∧ b%363=0)
    (h : a+b<1089) : a=363 ∧ b=363 := by omega
theorem coarseZeros (d1 d2 z : Int) (h1 : d1=2 ∨ d1=4) (h2 : d2=2 ∨ d2=4)
    (hz : z=d1+d2-1) (h : z<=6) : z=3 ∨ z=5 := by omega
theorem maxLeafCut : (1089-121)%242=0 ∧ (1089+121)%242=0 := by decide
theorem witnessPair : (1089*2-362 + (1089*2-364))%2420=1210 := by decide

end ForestResonanceBase54
#print axioms ForestResonanceBase54.baseSaturation
#print axioms ForestResonanceBase54.maxInternal
#print axioms ForestResonanceBase54.sevenAll
#print axioms ForestResonanceBase54.fineSix
#print axioms ForestResonanceBase54.fineFive
#print axioms ForestResonanceBase54.fineCounts
#print axioms ForestResonanceBase54.fineMax
#print axioms ForestResonanceBase54.coarseMass
#print axioms ForestResonanceBase54.coarseZeros
#print axioms ForestResonanceBase54.maxLeafCut
#print axioms ForestResonanceBase54.witnessPair

import Std

-- Only integer consequences of the geometric cell-decomposition lemma.
theorem threeImpossible (s v e t : Nat)
    (hs : 3 ≤ s) (he : v + 3 = e + 2)
    (hd : 3*v ≤ 2*e) (hc : 3*s+t = 2*e) : False := by omega

theorem fiveCases (s v e t : Nat)
    (hs : 3 ≤ s) (he : v + 5 = e + 2)
    (hd : 3*v ≤ 2*e) (hc : 5*s+t = 2*e) :
    s = 3 ∧ ((e = 8 ∧ t = 1 ∧ v = 5) ∨
             (e = 9 ∧ t = 3 ∧ v = 6)) := by omega

theorem sevenCases (s v e t : Nat)
    (hs : 3 ≤ s) (he : v + 7 = e + 2)
    (hd : 3*v ≤ 2*e) (hc : 7*s+t = 2*e) (ht : 0 < t) :
    s = 3 ∨ (s = 4 ∧ e = 15 ∧ t = 2 ∧ v = 10 ∧ 3*v=2*e) := by omega

theorem tAngleTypes (a b c d : Nat) (hc : a+b+c+d=2)
    (ha : 3*a+4*b+5*c+6*d=7) : a=1 ∧ b=1 ∧ c=0 ∧ d=0 := by omega

theorem ordinaryAngleTypes (a b c d : Nat) (hc : a+b+c+d=3)
    (ha : 3*a+4*b+5*c+6*d=14) :
    (a=0 ∧ b=1 ∧ c=2 ∧ d=0) ∨ (a=0 ∧ b=2 ∧ c=0 ∧ d=1) ∨
    (a=1 ∧ b=0 ∧ c=1 ∧ d=1) := by omega

theorem ordinaryMultiplicities (u v w : Nat)
    (ha : 2+w=7) (hb : 2+u+2*v=7) (hc : 2*u+w=7) :
    u=1 ∧ v=2 ∧ w=5 := by omega

theorem fiveNeedsOneClean (bad : Nat) (h : bad ≤ 2*2) : bad < 5 := by omega

theorem twoSeamCounts (a b c : Nat) (ht : a+b+c=6)
    (ha : 2≤a) (hae : a%2=0) (hbo : b%2=1) (hco : c%2=1) :
    (a=4 ∧ b=1 ∧ c=1) ∨ (a=2 ∧ ((b=1 ∧ c=3) ∨ (b=3 ∧ c=1))) := by omega

theorem oneSeamCounts (a b c : Nat) (ht : a+b+c=4)
    (ha : 2≤a) (hae : a%2=0) (hbo : b%2=1) (hco : c%2=1) :
    a=2 ∧ b=1 ∧ c=1 := by omega

#print axioms threeImpossible
#print axioms fiveCases
#print axioms sevenCases
#print axioms tAngleTypes
#print axioms ordinaryAngleTypes
#print axioms ordinaryMultiplicities
#print axioms fiveNeedsOneClean
#print axioms twoSeamCounts
#print axioms oneSeamCounts

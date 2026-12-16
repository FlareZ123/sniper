import Std

namespace SevenRank3Terminal13

theorem lowCapacity (m M : Nat) (hm : m ≤ 3) (hM : M ≤ 2*m+1) :
    (M-(m+1))-1 ≤ 2 := by omega

theorem highCapacity (m M : Nat) (hm : 4 ≤ m) (hM : M ≤ 8) :
    (M-(m+1))-1 ≤ 2 := by omega

theorem lowEquality (m M : Nat) (hm : m ≤ 3)
    (hM : M ≤ 2*m+1) (he : 3 ≤ M-(m+1)) :
    m = 3 ∧ M = 7 := by omega

theorem highEquality (m M : Nat) (hm : 4 ≤ m)
    (hM : M ≤ 8) (he : 3 ≤ M-(m+1)) :
    m = 4 ∧ M = 8 := by omega

theorem capacitySaturation (c d : Nat) (hc : c ≤ 2)
    (hd : d ≤ 2) (hs : 4 ≤ c+d) :
    c = 2 ∧ d = 2 := by omega

theorem mass552Impossible (a b c d e r : Nat)
    (ha : a ≤ 1) (hb : b ≤ 1) (hc : c ≤ 1)
    (hd : d ≤ 1) (he : e ≤ 1) (hr : r ≤ 7)
    (hs : a+b+c+d+e+r = 13) : False := by omega

theorem uniqueConstantProfile (a b c d e : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2)
    (hd : d ≤ 2) (he : e ≤ 1)
    (hm : a+b+c+d+e = 6)
    (hx : (2*(a+d+2)) % 5 = 0)
    (hy : (2*(b+d+e+3)) % 5 = 2)
    (hz : (2*(c+d+e+3)) % 5 = 0) :
    a = 2 ∧ b = 2 ∧ c = 1 ∧ d = 1 ∧ e = 0 := by omega

theorem twentyOddZero :
    (6+4) % 5 = 0 ∧ (4+4+2) % 5 = 0 ∧
    (4+4+2) % 5 = 0 ∧ 6+4+4+4+2 = 20 ∧ 20 < 38 := by decide

theorem fourFullPoolsBinaryZero :
    [4,5,8,9,10,11,14,15].foldl Nat.xor 0 = 0 := by decide

theorem evenFourAvailable (a b : Nat) (hm : a+b = 2) :
    ∃ u v : Nat, u ≤ 2*a+1 ∧ v ≤ 2*b+1 ∧ u % 2 = 0 ∧ v % 2 = 0 ∧ u+v = 4 := by
  by_cases h0 : a = 0
  · refine ⟨0,4,?_,?_,by decide,by decide,by decide⟩ <;> omega
  by_cases h1 : a = 1
  · refine ⟨2,2,?_,?_,by decide,by decide,by decide⟩ <;> omega
  · refine ⟨4,0,?_,?_,by decide,by decide,by decide⟩ <;> omega

theorem soleExteriorBudget (m M : Nat) (hm : m ≤ 5)
    (hM : M ≤ 2*m+1) (hl : m+6 ≤ M) :
    m = 5 ∧ M = 11 := by omega

theorem elevenNonzero (t : Nat) (hpos : 1 ≤ t) (hsmall : t ≤ 4) :
    (11*t) % 5 ≠ 0 := by omega

#print axioms lowCapacity
#print axioms highCapacity
#print axioms lowEquality
#print axioms highEquality
#print axioms capacitySaturation
#print axioms mass552Impossible
#print axioms uniqueConstantProfile
#print axioms twentyOddZero
#print axioms fourFullPoolsBinaryZero
#print axioms evenFourAvailable
#print axioms soleExteriorBudget
#print axioms elevenNonzero

end SevenRank3Terminal13

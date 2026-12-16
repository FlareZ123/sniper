import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace OlsonWidth148

/-- The projective-direction labels, and horizontal/transverse coordinates, are residues modulo 5. -/
abbrev R := Fin 5

def Good (i j k l : R) : Prop :=
  i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l ∧
  (j-i = 1 ∨ j-i = 4) ∧ (2*(l-k) = 1 ∨ 2*(l-k) = 4)

instance (i j k l : R) : Decidable (Good i j k l) := by unfold Good; infer_instance

/-- Explicit subset sums of a block: counts a,b,c,d are selected from
    a scalar-1 pair i,j and a scalar-2 pair k,l, respectively. -/
def Covers (i j k l : R) (a b c d : Nat) : Prop :=
  ∀ x y : R, ∃ A : Fin (a+1), ∃ B : Fin (b+1), ∃ C : Fin (c+1), ∃ D : Fin (d+1),
    (Fin.ofNat 5 A.val)*i + (Fin.ofNat 5 B.val)*j + 2*(Fin.ofNat 5 C.val)*k + 2*(Fin.ofNat 5 D.val)*l = x ∧
    Fin.ofNat 5 A.val + Fin.ofNat 5 B.val + 2*(Fin.ofNat 5 C.val) + 2*(Fin.ofNat 5 D.val) = y

instance (i j k l : R) (a b c d : Nat) : Decidable (Covers i j k l a b c d) := by unfold Covers; infer_instance

/-- Four disjoint two-element blocks, two of each scalar, cover F5^2. -/
theorem base2222 : ∀ i j k l : R, Good i j k l → Covers i j k l 2 2 2 2 := by decide

/-- The four possible exceptional count-one leaves; all five checks use kernel decide. -/
theorem base1422 : ∀ i j k l : R, Good i j k l → Covers i j k l 1 4 2 2 := by decide
theorem base4122 : ∀ i j k l : R, Good i j k l → Covers i j k l 4 1 2 2 := by decide
theorem base2214 : ∀ i j k l : R, Good i j k l → Covers i j k l 2 2 1 4 := by decide
theorem base2241 : ∀ i j k l : R, Good i j k l → Covers i j k l 2 2 4 1 := by decide

/-- Three distinct directions cannot avoid distance two for either scalar. -/
theorem heavyTriple : ∀ (c i j k : R), (c = 1 ∨ c = 2) → i ≠ j → i ≠ k → j ≠ k →
  (c*(j-i) = 2 ∨ c*(j-i) = 3) ∨ (c*(k-i) = 2 ∨ c*(k-i) = 3) ∨
    (c*(k-j) = 2 ∨ c*(k-j) = 3) := by decide

/-- Arithmetic for the no-heavy case, allowing a zero count for a missing direction. -/
theorem enoughPairs (a b c d : Nat) (ha : a ≤ 4) (hb : b ≤ 4) (hc : c ≤ 4) (hd : d ≤ 4) :
  a+b+c+d ≤ 8 + min a b + min c d := by omega

theorem enoughPairsAfterReserve (a b c d : Nat) (ha : a ≤ 4) (hb : b ≤ 4) (hc : c ≤ 4) (hd : d ≤ 4)
    (ha' : 2 ≤ a) (hb' : 2 ≤ b) (hc' : 2 ≤ c) (hd' : 2 ≤ d) :
  a+b+c+d ≤ 12 + min (a-2) (b-2) + min (c-2) (d-2) := by omega

theorem exceptionalCounts (a b c d : Nat) (ha : a ≤ 4) (hb : b ≤ 4) (hc : c ≤ 4) (hd : d ≤ 4)
    (h : 13 ≤ a+b+c+d) (h' : a < 2 ∨ b < 2 ∨ c < 2 ∨ d < 2) :
  (a=1 ∧ b=4 ∧ c=4 ∧ d=4) ∨ (a=4 ∧ b=1 ∧ c=4 ∧ d=4) ∨
    (a=4 ∧ b=4 ∧ c=1 ∧ d=4) ∨ (a=4 ∧ b=4 ∧ c=4 ∧ d=1) := by omega

/-- At the critical length 251, the explicit sequence e^243 f^8 misses (4,3). -/
theorem lowerMiss (a b : Nat) (ha : a ≤ 243) (hb : b ≤ 8) (h : b % 5 = 4) :
    (a+b) % 245 ≠ 3 := by omega

end OlsonWidth148
#print axioms OlsonWidth148.base2222

#print axioms OlsonWidth148.base1422
#print axioms OlsonWidth148.base4122
#print axioms OlsonWidth148.base2214
#print axioms OlsonWidth148.base2241
#print axioms OlsonWidth148.heavyTriple
#print axioms OlsonWidth148.enoughPairs
#print axioms OlsonWidth148.enoughPairsAfterReserve
#print axioms OlsonWidth148.exceptionalCounts
#print axioms OlsonWidth148.lowerMiss

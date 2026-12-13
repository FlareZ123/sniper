import Std

namespace ZhaoGap6

-- The exact trace recurrence from the cubic rank-one connector.
def tr : Nat → Nat
  | 0 => 2
  | 1 => 99
  | n+2 => 99 * tr (n+1) + 6633 * tr n

theorem lowerStep (n : Nat)
    (h0 : 144^n ≤ tr n) (h1 : 144^(n+1) ≤ tr (n+1)) :
    144^(n+2) ≤ tr (n+2) := by
  calc
    144^(n+2) = 144^n * 20736 := by rw [Nat.pow_add]
    _ ≤ 144^n * 20889 := Nat.mul_le_mul_left _ (by decide)
    _ = 99 * 144^(n+1) + 6633 * 144^n := by
      rw [Nat.pow_succ, Nat.mul_comm 99, Nat.mul_assoc, Nat.mul_comm 6633, ← Nat.mul_add]
    _ ≤ 99 * tr (n+1) + 6633 * tr n :=
      Nat.add_le_add (Nat.mul_le_mul_left _ h1) (Nat.mul_le_mul_left _ h0)
    _ = tr (n+2) := rfl

theorem upperStep (n : Nat)
    (h0 : tr n ≤ 152^n) (h1 : tr (n+1) ≤ 152^(n+1)) :
    tr (n+2) ≤ 152^(n+2) := by
  calc
    tr (n+2) = 99 * tr (n+1) + 6633 * tr n := rfl
    _ ≤ 99 * 152^(n+1) + 6633 * 152^n :=
      Nat.add_le_add (Nat.mul_le_mul_left _ h1) (Nat.mul_le_mul_left _ h0)
    _ = 152^n * 21681 := by
      rw [Nat.pow_succ, Nat.mul_comm 99, Nat.mul_assoc, Nat.mul_comm 6633, ← Nat.mul_add]
    _ ≤ 152^n * 23104 := Nat.mul_le_mul_left _ (by decide)
    _ = 152^(n+2) := by rw [Nat.pow_add]

theorem lowerPair (k : Nat) :
    144^(k+4) ≤ tr (k+4) ∧ 144^(k+5) ≤ tr (k+5) := by
  induction k with
  | zero => decide
  | succ k ih =>
    exact ⟨ih.2, lowerStep (k+4) ih.1 ih.2⟩

theorem upperPair (k : Nat) :
    tr (k+1) ≤ 152^(k+1) ∧ tr (k+2) ≤ 152^(k+2) := by
  induction k with
  | zero => decide
  | succ k ih =>
    exact ⟨ih.2, upperStep (k+1) ih.1 ih.2⟩

theorem traceBounds (q : Nat) (hq : 4 ≤ q) :
    144^q ≤ tr q ∧ tr q ≤ 152^q := by
  have h4 : q - 4 + 4 = q := by omega
  have h1 : q - 1 + 1 = q := by omega
  exact ⟨h4 ▸ (lowerPair (q-4)).1, h1 ▸ (upperPair (q-1)).1⟩

theorem sqrtBracket : 26^2 < 703 ∧ 703 < 27^2 := by decide
-- K4 < 1.50; all tile components > 1.54 and < 1.55;
-- K3,3 > 1.57.  Integer inequalities certify comparisons after roots.
theorem cliqueLow : 5 * 2^4 < 3^4 := by decide
theorem tileHigh : 77^19 < (26*144) * 50^19 := by decide
theorem tileLow : (27*152) * 20^19 < 31^19 := by decide
theorem bicliqueHigh : 157^6 < 15 * 100^6 := by decide

#print axioms lowerStep
#print axioms upperStep
#print axioms lowerPair
#print axioms upperPair
#print axioms traceBounds
#print axioms sqrtBracket
#print axioms cliqueLow
#print axioms tileHigh
#print axioms tileLow
#print axioms bicliqueHigh
end ZhaoGap6

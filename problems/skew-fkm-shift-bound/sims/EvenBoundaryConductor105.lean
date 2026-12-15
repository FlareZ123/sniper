import Std
namespace EvenBoundaryConductor105

def kappa (D : Nat) : Nat := (D - 1) / 2
def chosenSum (A d : Nat) : Nat := if (A - d) % 2 = 0 then A else A - 1
def chosenR1 (A d : Nat) : Nat := (chosenSum A d + d) / 2
def chosenR2 (A d : Nat) : Nat := (chosenSum A d - d) / 2

theorem exponent_bounds (D : Nat) (hD : 2 ≤ D) :
    kappa D + 1 ≤ D / 2 + 1 ∧ D - 1 - kappa D ≤ D / 2 + 1 := by
  simp [kappa]
  omega

theorem power_bounds (A D : Nat) (hA : 2 ≤ A) (hD : 2 ≤ D) :
    (A - 1) ^ (kappa D + 1) ≤ (A - 1) ^ (D / 2 + 1) ∧
    (A - 1) ^ (D - 1 - kappa D) ≤ (A - 1) ^ (D / 2 + 1) := by
  have he := exponent_bounds D hD
  constructor
  · exact Nat.pow_le_pow_right (by omega : 0 < A - 1) he.1
  · exact Nat.pow_le_pow_right (by omega : 0 < A - 1) he.2

theorem positive_digit_pair_bounds (A d : Nat)
    (hA : 3 ≤ A) (hd : 1 ≤ d) (hdA : d ≤ A - 2) :
    1 ≤ chosenR1 A d ∧ chosenR1 A d ≤ A - 1 ∧
    1 ≤ chosenR2 A d ∧ chosenR2 A d ≤ A - 1 ∧
    chosenR1 A d + chosenR2 A d = chosenSum A d ∧
    chosenR1 A d - chosenR2 A d = d := by
  unfold chosenR1 chosenR2 chosenSum
  split <;> omega

theorem exceptional_odd_pair_bounds (A : Nat)
    (hA : 3 ≤ A) (hOdd : A % 2 = 1) :
    1 ≤ (A - 1) / 2 ∧ (A - 1) / 2 ≤ A - 1 ∧
    1 ≤ (A + 1) / 2 ∧ (A + 1) / 2 ≤ A - 1 ∧
    (A - 1) / 2 + (A + 1) / 2 = A := by
  omega

theorem exceptional_even_pair_bounds (A : Nat)
    (hA : 4 ≤ A) (hEven : A % 2 = 0) :
    1 ≤ (A - 2) / 2 ∧ (A - 2) / 2 ≤ A - 1 ∧
    1 ≤ A / 2 ∧ A / 2 ≤ A - 1 ∧
    (A - 2) / 2 + A / 2 = A - 1 := by
  omega

theorem quotient_remainder_bounds (A m t : Nat)
    (hA : 2 ≤ A) (hm : 1 ≤ m) (hmA : m ≤ A - 1)
    (ht : t ≤ A - 1) :
    t / m ≤ (A - 1) / m ∧ t % m < m ∧
    t / m ≤ A - 1 ∧ t % m ≤ A - 2 ∧
    1 ≤ A - m ∧ A - m ≤ A ∧
    1 ≤ A - (t % m) ∧ A - (t % m) ≤ A := by
  have hq := Nat.div_le_div_right (c := m) ht
  have hr := Nat.mod_lt t (by omega : 0 < m)
  have hqA : (A - 1) / m ≤ A - 1 := Nat.div_le_self (A - 1) m
  omega

#print axioms exponent_bounds
#print axioms positive_digit_pair_bounds
#print axioms exceptional_odd_pair_bounds
#print axioms exceptional_even_pair_bounds
#print axioms quotient_remainder_bounds
end EvenBoundaryConductor105

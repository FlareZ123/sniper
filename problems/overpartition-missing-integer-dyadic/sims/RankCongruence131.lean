import Std

namespace RankCongruence131

/-- The odd representative of either sign modulo an odd modulus. -/
def signResidue (m : Nat) (negative : Bool) : Nat :=
  if negative then m - 1 else 1

/-- If an odd integer is congruent to plus or minus one modulo odd m,
its residue modulo 2m is the corresponding odd representative. -/
theorem odd_modulus_sign_lift (m q : Nat) (negative : Bool)
    (hm : 0 < m) (hmOdd : m % 2 = 1)
    (hqOdd : q % 2 = 1)
    (hmod : q % m = signResidue m negative) :
    q % (2 * m) = signResidue (2 * m) negative := by
  have hdecomp : q % m + m * (q / m) = q := Nat.mod_add_div q m
  have hprod : (m * (q / m)) % 2 = (q / m) % 2 := by
    rw [Nat.mul_mod, hmOdd]
    simp
  cases negative with
  | false =>
      have hr : q % m = 1 := by simpa [signResidue] using hmod
      have hk : (q / m) % 2 = 0 := by
        have hs : (q % m + m * (q / m)) % 2 = q % 2 := by rw [hdecomp]
        rw [hr, Nat.add_mod, hprod, hqOdd] at hs
        omega
      obtain ⟨k, hk'⟩ : ∃ k, q / m = 2 * k := by
        exact ⟨q / m / 2, by omega⟩
      have hqeq : q = (2 * m) * k + 1 := by
        calc
          q = q % m + m * (q / m) := by omega
          _ = 1 + m * (2 * k) := by rw [hr, hk']
          _ = (2 * m) * k + 1 := by simp [Nat.mul_comm, Nat.mul_left_comm, Nat.add_comm]
      rw [hqeq]
      have hlt : 1 < 2 * m := by omega
      simp [signResidue, Nat.add_mod, Nat.mod_eq_of_lt hlt]
  | true =>
      have hr : q % m = m - 1 := by simpa [signResidue] using hmod
      have hrem : (m - 1) % 2 = 0 := by omega
      have hk : (q / m) % 2 = 1 := by
        have hs : (q % m + m * (q / m)) % 2 = q % 2 := by rw [hdecomp]
        rw [hr, Nat.add_mod, hrem, hprod, hqOdd] at hs
        omega
      obtain ⟨k, hk'⟩ : ∃ k, q / m = 2 * k + 1 := by
        exact ⟨q / m / 2, by omega⟩
      have hmul : m * (2 * k + 1) = 2 * m * k + m := by
        rw [Nat.mul_add, Nat.mul_one]
        simp [Nat.mul_comm, Nat.mul_left_comm]
      have hqeq : q = (2 * m) * k + (2 * m - 1) := by
        rw [← hdecomp, hr, hk', hmul]
        omega
      rw [hqeq]
      have hlt : 2 * m - 1 < 2 * m := by omega
      simp [signResidue, Nat.add_mod, Nat.mod_eq_of_lt hlt]

/-- Total Liouville parity of a list of primitive prime-power factors. -/
def totalBit : List (Bool × Nat) → Bool
  | [] => false
  | (_, e) :: xs => Bool.xor (decide (e % 2 = 1)) (totalBit xs)

/-- Jacobi-negative parity: the first component records (D/q) = -1. -/
def jacobiBit : List (Bool × Nat) → Bool
  | [] => false
  | (negative, e) :: xs =>
      Bool.xor (negative && decide (e % 2 = 1)) (jacobiBit xs)

/-- Positive-increment parity: the first component records (D/q) = -1. -/
def positiveIncrementBit : List (Bool × Nat) → Bool
  | [] => false
  | (negative, e) :: xs =>
      Bool.xor ((!negative) && decide (e % 2 = 1)) (positiveIncrementBit xs)

theorem total_xor_jacobi_is_positive_increment (xs : List (Bool × Nat)) :
    Bool.xor (totalBit xs) (jacobiBit xs) = positiveIncrementBit xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      rcases x with ⟨negative, e⟩
      have ih' : Bool.xor (jacobiBit xs) (totalBit xs) = positiveIncrementBit xs := by
        rw [Bool.xor_comm]
        exact ih
      cases negative <;> cases h : decide (e % 2 = 1) <;>
        simp [totalBit, jacobiBit, positiveIncrementBit, h, ih, ih', Bool.xor_comm]

def jacobiStripBit (base e3 e5 d7 mixed bOdd : Bool) : Bool :=
  Bool.xor (Bool.xor base (Bool.xor (e3 && bOdd) (if mixed then e5 else false))) d7

theorem exponent_parity_step_two (a j : Nat) :
    (a + 2 * j + 1) % 2 = (a + 1) % 2 := by omega

theorem jacobi_bit_constant_on_step_two (base e3 e5 d7 mixed : Bool)
    (a j : Nat) :
    jacobiStripBit base e3 e5 d7 mixed (decide ((a + 2 * j + 1) % 2 = 1)) =
      jacobiStripBit base e3 e5 d7 mixed (decide ((a + 1) % 2 = 1)) := by
  have h := exponent_parity_step_two a j
  simp [jacobiStripBit, h]

theorem fourfold_xor_same_bit (x : Bool) :
    Bool.xor x (Bool.xor x (Bool.xor x x)) = false := by
  cases x <;> rfl

theorem fourfold_jacobi_strip_cancels (base e3 e5 d7 mixed : Bool) (a : Nat) :
    Bool.xor
      (jacobiStripBit base e3 e5 d7 mixed (decide ((a + 1) % 2 = 1)))
      (Bool.xor
        (jacobiStripBit base e3 e5 d7 mixed (decide ((a + 3) % 2 = 1)))
        (Bool.xor
          (jacobiStripBit base e3 e5 d7 mixed (decide ((a + 5) % 2 = 1)))
          (jacobiStripBit base e3 e5 d7 mixed (decide ((a + 7) % 2 = 1)))) = false := by
  have h1 := jacobi_bit_constant_on_step_two base e3 e5 d7 mixed a 1
  have h2 := jacobi_bit_constant_on_step_two base e3 e5 d7 mixed a 2
  have h3 := jacobi_bit_constant_on_step_two base e3 e5 d7 mixed a 3
  rw [h1, h2, h3]
  exact fourfold_xor_same_bit _

end RankCongruence131

#print axioms RankCongruence131.odd_modulus_sign_lift
#print axioms RankCongruence131.total_xor_jacobi_is_positive_increment

#print axioms RankCongruence131.jacobi_bit_constant_on_step_two
#print axioms RankCongruence131.fourfold_jacobi_strip_cancels

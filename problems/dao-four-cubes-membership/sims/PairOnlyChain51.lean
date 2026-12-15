import Std

namespace PairOnlyChain51

theorem chain_parameter_bound (a k : Nat) (_ha : 1 <= a)
    (hchain : 3 * a <= k) (hbezout : k <= 16) : a <= 5 := by omega

def correction (j : Nat) : Int :=
  if j % 3 = 0 then 0 else -1

theorem third_correction_zero : correction 3 = 0 := by
  simp [correction]

theorem correction_nonpositive (j : Nat) : correction j <= 0 := by
  by_cases h : j % 3 = 0 <;> simp [correction, h]

theorem exceptional_contact_options (a m : Nat) (ha : 1 <= a)
    (hm : 1 <= m) (hupper : m <= 3 * a - 2)
    (hnot1 : m = 1 -> False) (hnot2 : m = 3 * a - 2 -> False) :
    2 <= m /\ m <= 3 * a - 3 := by omega

theorem high_contact_forces_small_a (a m k : Nat)
    (_ha : 1 <= a) (hm : 3 * a - 2 <= m)
    (hfactor : m + 2 * a <= k) (hbezout : k <= 16) : a <= 3 := by omega

def excessNumerator (a : Nat) : Nat :=
  if a % 3 = 0 then 6 * a else 2 * (a - 1)

theorem excess_positive (a : Nat) (ha : 2 <= a) : 0 < excessNumerator a := by
  by_cases h : a % 3 = 0 <;> simp [excessNumerator, h] <;> omega

theorem excess_one_zero : excessNumerator 1 = 0 := by
  simp [excessNumerator]

def mu (a j : Nat) : Nat := 3 * min j a - j

def residual (a j : Nat) : Nat :=
  if j % 3 = 0 then 3 * mu a j else mu a j - 2

theorem residual_zero_iff (a j : Nat) (ha : 1 <= a) (hj : 1 <= j)
    (hupper : j <= 3 * a - 2) :
    residual a j = 0 <-> j = 1 \/ j = 3 * a - 2 := by
  by_cases hja : j <= a
  . simp [residual, mu, hja]
    omega
  . have haj : a < j := by omega
    simp [residual, mu, Nat.min_eq_right (le_of_lt haj)]
    omega

end PairOnlyChain51

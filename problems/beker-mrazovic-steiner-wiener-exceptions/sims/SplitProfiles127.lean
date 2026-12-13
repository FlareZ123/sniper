import Std

namespace SplitProfiles127

/- Exact integer tangent to the concave function log(c+1).
   This proof does not assume real logarithms or AM-GM. -/
theorem oneBin (c : Nat) : 3 * (c + 1) * 2^c ≤ 4 * 3^c := by
  cases c with
  | zero => decide
  | succ c =>
    induction c with
    | zero => decide
    | succ c ih =>
      have hc : 2 * (c + 2 + 1) ≤ 3 * (c + 1 + 1) := by omega
      calc
        3 * (c + 1 + 1 + 1) * 2^(c+1+1)
            = (3 * 2^(c+1)) * (2 * (c + 3)) := by
                rw [Nat.pow_succ 2 (c+1)]
                change 3 * (c+3) * (2^(c+1)*2) = _
                ac_rfl
        _ ≤ (3 * 2^(c+1)) * (3 * (c+2)) := by
              exact Nat.mul_le_mul_left _ hc
        _ = 3 * (3 * (c+2) * 2^(c+1)) := by ac_rfl
        _ ≤ 3 * (4 * 3^(c+1)) := Nat.mul_le_mul_left _ ih
        _ = 4 * 3^(c+1+1) := by
              rw [Nat.pow_succ 3 (c+1)]
              ac_rfl

def profileProduct : List Nat → Nat
  | [] => 1
  | a :: xs => (a+1) * profileProduct xs

theorem multiBin (xs : List Nat) :
    3^xs.length * 2^xs.sum * profileProduct xs ≤ 4^xs.length * 3^xs.sum := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    simp only [List.length_cons, List.sum_cons, profileProduct, Nat.pow_succ, Nat.pow_add]
    calc
      3^xs.length * 3 * (2^a * 2^xs.sum) * ((a+1) * profileProduct xs)
          = (3 * (a+1) * 2^a) * (3^xs.length * 2^xs.sum * profileProduct xs) := by ac_rfl
      _ ≤ (4 * 3^a) * (4^xs.length * 3^xs.sum) := Nat.mul_le_mul (oneBin a) ih
      _ = 4^xs.length * 4 * (3^a * 3^xs.sum) := by ac_rfl

theorem twoPowerLeThree (d : Nat) : 2^d ≤ 3^d := by
  induction d with
  | zero => decide
  | succ d ih =>
    simp only [Nat.pow_succ]
    exact Nat.mul_le_mul ih (by decide)

/-- The budget sum<=2N implies that the Cartesian product of the bin choices
    has size at most 3^N. -/
theorem profileProductBound (xs : List Nat) (h : xs.sum ≤ 2*xs.length) :
    profileProduct xs ≤ 3^xs.length := by
  let d := 2*xs.length-xs.sum
  have hd : xs.sum + d = 2*xs.length := by omega
  have hw : 3^xs.length * 2^xs.sum * profileProduct xs * 2^d
      ≤ 4^xs.length * 3^xs.sum * 3^d := by
    exact Nat.mul_le_mul (multiBin xs) (twoPowerLeThree d)
  have hh : 3^xs.length * 4^xs.length * profileProduct xs
      ≤ 4^xs.length * 3^xs.length * 3^xs.length := by
    calc
      3^xs.length * 4^xs.length * profileProduct xs
          = 3^xs.length * 2^xs.sum * profileProduct xs * 2^d := by
            have he : 4^xs.length = 2^xs.sum * 2^d := by
              rw [← Nat.pow_add, hd, Nat.pow_mul]
            rw [he]
            ac_rfl
      _ ≤ 4^xs.length * 3^xs.sum * 3^d := hw
      _ = 4^xs.length * 3^xs.length * 3^xs.length := by
            rw [Nat.mul_assoc, ← Nat.pow_add, hd, Nat.two_mul, Nat.pow_add]
            ac_rfl
  have hp : 0 < 3^xs.length * 4^xs.length := Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  apply Nat.le_of_mul_le_mul_left (c := 3^xs.length * 4^xs.length) _ hp
  calc
    (3^xs.length * 4^xs.length) * profileProduct xs
        ≤ 4^xs.length * 3^xs.length * 3^xs.length := hh
    _ = (3^xs.length * 4^xs.length) * 3^xs.length := by ac_rfl

-- At n=2N or n=2N+1 the total covered integer-length is at most 2N.
theorem centroidBudget (n : Nat) : n - 1 ≤ 2 * (n / 2) := by omega

-- Rational c=88/21 gives an elementary exact base strictly above ten,
-- while the split-profile entropy is strictly smaller than the index entropy.
theorem entropyAboveTen : 10^21 * 21^21 * 67^67 < (88:Nat)^88 := by decide

theorem entropyBelowProfile : 3^88 * (21:Nat)^42 * 67^134 < (88:Nat)^176 := by decide

#print axioms oneBin
#print axioms multiBin
#print axioms profileProductBound
#print axioms centroidBudget
#print axioms entropyAboveTen
#print axioms entropyBelowProfile

end SplitProfiles127

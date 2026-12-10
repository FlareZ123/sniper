import Std

namespace SnakeTail46

/-- Integer binomial coefficients, including the zero convention outside the range. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

/-- The two shifts with opposite offsets annihilate odd powers and preserve
    nonnegativity of even powers. No assumption on the sign of the offset. -/
theorem pair_power_nonneg (x : Int) (i : Nat) : 0 ≤ x ^ i + (-x) ^ i := by
  rw [Int.neg_pow]
  by_cases he : i % 2 = 0
  · rw [he]
    simp only [Int.pow_zero, Int.one_mul]
    have h : i = 2 * (i / 2) := by omega
    rw [h, Int.pow_mul]
    have hs : 0 ≤ x ^ 2 := by
      rw [Int.pow_succ, Int.pow_one]
      by_cases hx : 0 ≤ x
      · exact Int.mul_nonneg hx hx
      · have hn : 0 ≤ -x := by omega
        have hnn := Int.mul_nonneg hn hn
        simpa [Int.neg_mul, Int.mul_neg] using hnn
    exact Int.add_nonneg (Int.pow_nonneg hs) (Int.pow_nonneg hs)
  · have ho : i % 2 = 1 := by omega
    rw [ho]
    simp
    omega

/-- A finite sum of paired Taylor contributions is nonnegative if all
    coefficients above the requested degree are nonnegative. -/
def shiftedTerm (a : Nat → Int) (j : Nat) (x : Int) (i : Nat) : Int :=
  (choose (j + i) j : Int) * a (j + i) * x ^ i

def shiftedSum (a : Nat → Int) (j : Nat) (x : Int) (l : List Nat) : Int :=
  (l.map (shiftedTerm a j x)).sum

theorem paired_shift_nonneg (a : Nat → Int) (j : Nat) (x : Int)
    (l : List Nat) (h : ∀ i ∈ l, 0 ≤ a (j + i)) :
    0 ≤ shiftedSum a j x l + shiftedSum a j (-x) l := by
  induction l with
  | nil => simp [shiftedSum]
  | cons i l ih =>
    have hi : 0 ≤ a (j + i) := h i (by simp)
    have ht : ∀ k ∈ l, 0 ≤ a (j + k) := fun k hk => h k (by simp [hk])
    have hh := ih ht
    have hp := Int.mul_nonneg (Int.mul_nonneg (Int.natCast_nonneg (choose (j + i) j)) hi)
      (pair_power_nonneg x i)
    rw [Int.mul_add] at hp
    simp only [shiftedSum, List.map_cons, List.sum_cons, shiftedTerm] at hh ⊢
    omega

/-- Actual coefficient of the binomial shift of a polynomial represented by
    its coefficients around the center (finite Taylor expansion). -/
def shiftCoeff (a : Nat → Int) (d j : Nat) (x : Int) : Int :=
  shiftedSum a j x (List.range (d + 1 - j))

theorem tail_pair_coeff (a : Nat → Int) (d q j : Nat) (x : Int)
    (hq : q ≤ j) (h : ∀ k, q ≤ k → 0 ≤ a k) :
    0 ≤ shiftCoeff a d j x + shiftCoeff a d j (-x) := by
  apply paired_shift_nonneg
  intro i _
  exact h (j+i) (by omega)

/-- Rational bound used to choose the explicit tail: the seventh partial
    sum of exp(161/100) exceeds 5. All denominators multiplied by 7! 100^7. -/
theorem exp_partial_gt_five :
    5 * 5040 * 100^7 <
      5040 * 100^7 + 5040 * 161 * 100^6 + 2520 * 161^2 * 100^5 +
      840 * 161^3 * 100^4 + 210 * 161^4 * 100^3 +
      42 * 161^5 * 100^2 + 7 * 161^6 * 100 + 161^7 := by decide

/-- Exact rational conversion: q >= 161(d-2)/200 suffices for the
    barrier displacement 100q/161 >= d/2-1. -/
theorem tail_threshold (d q : Nat) (h : 161 * (d - 2) ≤ 200 * q) :
    161 * d ≤ 200 * q + 322 := by omega

#print axioms pair_power_nonneg
#print axioms paired_shift_nonneg
#print axioms tail_pair_coeff
#print axioms exp_partial_gt_five
#print axioms tail_threshold
end SnakeTail46

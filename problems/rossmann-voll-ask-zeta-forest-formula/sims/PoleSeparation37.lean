import Std

namespace PoleSeparation37

-- A finite collection of remainder terms is bounded by the sum of its
-- termwise absolute-value bounds.
theorem abs_sum_le (xs : List Int) : xs.sum.natAbs ≤ (xs.map Int.natAbs).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons]
    exact Nat.le_trans (Int.natAbs_add_le x xs.sum) (Nat.add_le_add_left ih _)

-- If the leading coefficient dominates the entire remaining absolute mass,
-- the integer polynomial cannot vanish.
theorem leadingDominates (a : Int) (xs : List Int)
    (h : (xs.map Int.natAbs).sum < a.natAbs) : a + xs.sum ≠ 0 := by
  intro hz
  have hn : xs.sum = -a := by omega
  have hb := abs_sum_le xs
  rw [hn, Int.natAbs_neg] at hb
  omega

-- Signed-radix encoding: a digit strictly smaller in absolute value than
-- the positive base cannot vanish modulo the base unless it is zero.
theorem smallDigit (d b : Int) (hb : 0 < b) (hd : -b < d ∧ d < b)
    (h : d % b = 0) : d = 0 := by
  have he := Int.emod_add_mul_ediv d b
  have hq : 0 ≤ d / b ∨ d / b ≤ -1 := by omega
  rcases hq with hq | hq
  · by_cases h0 : d / b = 0
    · simp [h, h0] at he; omega
    · have hp : 1 ≤ d / b := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hp (Int.le_of_lt hb)
      simp at hm
      omega
  · have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hb)
    simp at hm
    omega

def radix (b : Int) : List Int → Int
  | [] => 0
  | d :: ds => d + b * radix b ds

theorem radix_zero (b : Int) (hb : 0 < b) (ds : List Int)
    (h : ∀ d ∈ ds, -b < d ∧ d < b) (hz : radix b ds = 0) :
    ∀ d ∈ ds, d = 0 := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    have he : d + b * radix b ds = 0 := hz
    have hm := congrArg (fun x : Int => x % b) he
    have hdmod : d % b = 0 := by
      simpa [Int.add_emod, Int.mul_emod, Int.emod_self] using hm
    have hd := smallDigit d b hb (h d (by simp)) hdmod
    have hr : radix b ds = 0 := by
      rw [hd, Int.zero_add] at he
      exact (Int.mul_eq_zero.mp he).resolve_left (by omega)
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using hd
    · exact ih (by intro a ha; exact h a (by simp [ha])) hr x hx

#print axioms leadingDominates
#print axioms radix_zero

end PoleSeparation37

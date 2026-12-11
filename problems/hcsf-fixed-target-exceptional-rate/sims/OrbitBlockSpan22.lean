import Std

namespace OrbitBlockSpan22

-- The degree, factor length, and number of nonunit parts imply enough ones
-- to peel an entire orbit block while spending only the chosen excess.
theorem peel_budget (r e k h o K a : Nat)
    (hr : r ≤ k) (hweight : k + h ≤ r + e)
    (hh : h ≤ k) (hK : e < K) (hblock : K + o ≤ r + 1)
    (ha : 2 ≤ a) (hex : a ≤ e + 1) :
    o - 1 ≤ k - h ∧ e - (a - 1) < K - 1 ∧ a - 1 ≤ e := by omega

-- The smallest positive block excess can be removed without exhausting
-- the remaining capacities.  The product bound is derived, not assumed.
theorem peel_capacity (M r e q T a : Nat)
    (he : 1 ≤ e) (hq : e ≤ q) (hT : 1 ≤ T)
    (hM : r + q*T ≤ M) (ha : 2 ≤ a) :
    r + e + T ≤ M + (a-1) := by
  have hqt : e*T ≤ q*T := Nat.mul_le_mul_right T hq
  have hprod : e + T ≤ e*T + 1 := by
    obtain ⟨i, hi⟩ : ∃ i, e = i+1 := ⟨e-1, by omega⟩
    obtain ⟨j, hj⟩ : ∃ j, T = j+1 := ⟨T-1, by omega⟩
    rw [hi, hj, Nat.add_mul, Nat.mul_add]
    simp
    omega
  omega

-- If one block provides a 0/1 choice, any excess up to the number of
-- nonsingleton blocks is obtainable from independent 0/1 and 0/2 choices.
theorem increments_coverage (l j e : Nat) (hl : 1 ≤ l)
    (he : e ≤ l + 2*j) : ∃ a b : Nat, a ≤ l ∧ b ≤ j ∧ e = a+2*b := by
  by_cases h : e ≤ 2*j
  · exact ⟨e%2, e/2, by omega, by omega, by omega⟩
  · exact ⟨e-2*j, j, by omega, by omega, by omega⟩

-- Ordered distinct-pair moment, using integer-scaled centered deviations.
def sqSum : List Int → Int
  | [] => 0
  | x::xs => x*x + sqSum xs

def crossSum : List Int → Int
  | [] => 0
  | x::xs => 2*x*xs.sum + crossSum xs

theorem moment_identity (xs : List Int) :
    crossSum xs + sqSum xs = xs.sum * xs.sum := by
  induction xs with
  | nil => simp [crossSum, sqSum]
  | cons x xs ih =>
    simp only [crossSum, sqSum, List.sum_cons, Int.add_mul, Int.mul_add]
    have h : 2*x*xs.sum = x*xs.sum + xs.sum*x := by
      rw [show (2:Int) = 1+1 by decide, Int.add_mul, Int.one_mul, Int.add_mul,
        Int.mul_comm x xs.sum]
    omega

theorem sqSum_nonneg (xs : List Int) : 0 ≤ sqSum xs := by
  induction xs with
  | nil => simp [sqSum]
  | cons x xs ih =>
    simp only [sqSum]
    have h : 0 ≤ x*x := by
      by_cases hx : 0 ≤ x
      · exact Int.mul_nonneg hx hx
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    omega

theorem sqSum_pos (xs : List Int) (h : ∃ x ∈ xs, x ≠ 0) : 0 < sqSum xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [sqSum]
    by_cases hz : x = 0
    · have htail : ∃ y ∈ xs, y ≠ 0 := by
        obtain ⟨y, hy, hn⟩ := h
        simp only [List.mem_cons] at hy
        rcases hy with he | ht
        · exact False.elim (hn (he.trans hz))
        · exact ⟨y, ht, hn⟩
      have hp := ih htail
      simp [hz, hp]
    · have hp : 0 < x*x := by
        by_cases hx : 0 < x
        · exact Int.mul_pos hx hx
        · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)
      have hn := sqSum_nonneg xs
      omega

theorem centered_cross_negative (xs : List Int) (hs : xs.sum = 0)
    (hn : ∃ x ∈ xs, x ≠ 0) : crossSum xs < 0 := by
  have h := moment_identity xs
  have hp := sqSum_pos xs hn
  rw [hs] at h
  omega

#print axioms peel_budget
#print axioms peel_capacity
#print axioms increments_coverage
#print axioms centered_cross_negative

end OrbitBlockSpan22

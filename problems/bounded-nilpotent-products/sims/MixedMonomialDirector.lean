import Std
set_option maxHeartbeats 0

namespace MixedMonomialDirector

/-- All entries are nonnegative; if each has q times its exponent
strictly greater than total, fewer than q entries are possible. -/
theorem sumScaledBound (q total : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, total + 1 ≤ q * x) :
    (total + 1) * xs.length ≤ q * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : total + 1 ≤ q * x := h x (by simp)
    have ht : ∀ y ∈ xs, total + 1 ≤ q * y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.mul_succ, Nat.mul_add]
    omega

theorem dimensionPigeonhole (q total : Nat) (xs : List Nat)
    (hq : 0 < q) (hs : xs.sum ≤ total)
    (h : ∀ x ∈ xs, total < q * x) : xs.length < q := by
  have hb : (total + 1) * xs.length ≤ q * xs.sum :=
    sumScaledBound q total xs (by
      intro x hx
      have hh := h x hx
      omega)
  by_cases hlen : q ≤ xs.length
  · have h1 : (total + 1) * q ≤ (total + 1) * xs.length :=
      Nat.mul_le_mul_left _ hlen
    have h2 : q * xs.sum ≤ q * total := Nat.mul_le_mul_left _ hs
    have h3 : q * (total + 1) ≤ q * total := by
      rw [Nat.mul_comm q (total + 1)]
      exact Nat.le_trans h1 (Nat.le_trans hb h2)
    rw [Nat.mul_succ] at h3
    omega
  · omega

/-- In a surviving central term, q positive shifts consume all q
factors unless there is no positive shift at all. -/
theorem centralCounts (q minus plus z : Nat)
    (hq : 0 < q) (hm : minus + plus + z = q)
    (hb : minus = (q - 1) * plus) :
    (minus = 0 ∧ plus = 0 ∧ z = q) ∨
    (minus = q - 1 ∧ plus = 1 ∧ z = 0) := by
  have hq1 : q - 1 + 1 = q := by omega
  have hprod : q * plus = minus + plus := by
    calc
      q * plus = (q - 1 + 1) * plus := by rw [hq1]
      _ = (q - 1) * plus + plus := by simp [Nat.add_mul]
      _ = minus + plus := by rw [hb]
  have hle : q * plus ≤ q := by omega
  have hp : plus ≤ 1 := by
    exact Nat.le_of_mul_le_mul_left (by simpa using hle) hq
  have hp0 : plus = 0 ∨ plus = 1 := by omega
  rcases hp0 with hp0 | hp1
  · subst plus
    simp at hb
    omega
  · subst plus
    simp at hb
    omega

/-- Every noncentral Laurent exponent hits one truncation. -/
theorem shiftExclusion (q b t : Int) (hq : 0 ≤ q) (ht : t ≠ 0) :
    q * (b + 1) ≤ q * (b + t) ∨
    q * (b + 1) ≤ q * (b - t) := by
  by_cases h : 0 < t
  · exact Or.inl (Int.mul_le_mul_of_nonneg_left (by omega) hq)
  · exact Or.inr (Int.mul_le_mul_of_nonneg_left (by omega) hq)

/-- The coefficient cancellation is integral. -/
theorem centralCancellation (p : Int) (q h : Nat) (hh : h ≤ q) :
    p ^ q - p ^ h * p ^ (q - h) = 0 := by
  rw [← Int.pow_add]
  rw [Nat.add_sub_of_le hh]
  omega

/-- Sparse Laurent power after multiplying the base by T.
The three exponents are 0,1,q; the desired central exponent is q. -/
def coeff (q : Nat) (p b : Int) : Nat → Nat → Int
  | 0, j => if j = 0 then 1 else 0
  | n+1, j =>
      coeff q p b n j
      + (if 1 ≤ j then p * coeff q p b n (j-1) else 0)
      + (if q ≤ j then b * coeff q p b n (j-q) else 0)

theorem central2 : coeff 2 2 (-2) 2 2 = 0 := by decide
theorem central3 : coeff 3 3 (-9) 3 3 = 0 := by decide
theorem central4 : coeff 4 2 (-4) 4 4 = 0 := by decide
theorem central5 : coeff 5 5 (-625) 5 5 = 0 := by decide
theorem central8 : coeff 8 2 (-32) 8 8 = 0 := by decide
theorem central9 : coeff 9 3 (-2187) 9 9 = 0 := by decide

#print axioms dimensionPigeonhole
#print axioms centralCounts
#print axioms shiftExclusion
#print axioms centralCancellation
#print axioms central2
#print axioms central3
#print axioms central4
#print axioms central5
#print axioms central8
#print axioms central9

end MixedMonomialDirector

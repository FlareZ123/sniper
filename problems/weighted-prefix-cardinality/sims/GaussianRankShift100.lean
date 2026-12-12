import Std

namespace GaussianRankShift100

-- A higher-demand type may exchange upward with a lower-demand type:
-- if the higher type could use r, and the lower type uses s >= r,
-- then the lower type can use r instead. This is the ordered-window
-- exchange that makes descending rank selection preserve feasibility.
theorem window_exchange (A B d r s : Nat)
    (hBA : B ≤ A) (hr : A ≤ r + d) (hrs : r ≤ s)
    (hs : s ≤ B) : B ≤ r + d ∧ r ≤ B := by omega

-- Greedy selection at rank r uses an integer number of dyadic coins.
-- At every smaller rank the residual remains divisible by its weight.
theorem residual_dvd (T n r s : Nat) (hs : s ≤ r)
    (hT : 2^r ∣ T) (hn : n * 2^r ≤ T) : 2^s ∣ T - n * 2^r := by
  obtain ⟨m, hm⟩ := hT
  have hpow : 2^s ∣ 2^r := by
    refine ⟨2^(r-s), ?_⟩
    rw [← Nat.pow_add]
    congr 1
    omega
  have hprod : 2^r ∣ T - n * 2^r := by
    refine ⟨m-n, ?_⟩
    rw [hm, Nat.mul_comm n, Nat.mul_sub_left_distrib]
  exact Nat.dvd_trans hpow hprod

-- A finite collection of selected coins, each weighing at least u,
-- uses at most M coins whenever its total weight is at most M*u.
theorem min_weight_sum (xs : List Nat) (u : Nat)
    (h : ∀ x ∈ xs, u ≤ x) : xs.length * u ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : u ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, u ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hh := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.add_mul]
    omega

theorem bounded_split_count (xs : List Nat) (A d n : Nat)
    (hd : d ≤ A) (h : ∀ x ∈ xs, 2^(A-d) ≤ x)
    (hsum : xs.sum = n * 2^A) : xs.length ≤ n * 2^d := by
  have h1 := min_weight_sum xs (2^(A-d)) h
  rw [hsum] at h1
  have hp : 2^A = 2^d * 2^(A-d) := by
    rw [← Nat.pow_add]
    congr 1
    omega
  rw [hp, ← Nat.mul_assoc] at h1
  exact Nat.le_of_mul_le_mul_right h1 (Nat.pow_pos (by decide))

-- If the broadened left interval adds at least the sum of the two
-- approximation errors, exact discrete capacity follows.
theorem interval_margin (idealDemand idealStock extra errD errS
    demand stock : Nat) (hDS : idealDemand ≤ idealStock)
    (hD : demand ≤ idealDemand + errD)
    (hS : idealStock + extra ≤ stock + errS)
    (hE : errD + errS ≤ extra) : demand ≤ stock := by omega

#print axioms window_exchange
#print axioms residual_dvd
#print axioms min_weight_sum
#print axioms bounded_split_count
#print axioms interval_margin
end GaussianRankShift100

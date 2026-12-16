import Std

namespace SparseLevelPacking35

/-- A descending chain of divisible coin denominations has no subset-sum gaps
    at multiples of its largest denomination, up to its total stock. -/
theorem chain_subset_sum (l : List Nat) (N : Nat)
    (hc : l.Pairwise (fun a b => b ∣ a))
    (hd : ∀ a ∈ l, a ∣ N)
    (hs : N ≤ l.sum) : ∃ s : List Nat, s.Sublist l ∧ s.sum = N := by
  induction l generalizing N with
  | nil =>
    simp at hs
    subst N
    exact ⟨[], List.Sublist.slnil, rfl⟩
  | cons a l ih =>
    by_cases h : N = 0
    · subst N
      exact ⟨[], List.nil_sublist _, rfl⟩
    · have hpos : 0 < N := Nat.pos_of_ne_zero h
      have ha : a ≤ N := Nat.le_of_dvd hpos (hd a (by simp))
      obtain ⟨hab, hcl⟩ := List.pairwise_cons.mp hc
      have hdl : ∀ b ∈ l, b ∣ N - a := fun b hb =>
        Nat.dvd_sub (hd b (by simp [hb])) (hab b hb)
      simp only [List.sum_cons] at hs
      have hsl : N - a ≤ l.sum := by omega
      obtain ⟨s, hsub, hsum⟩ := ih (N - a) hcl hdl hsl
      exact ⟨a :: s, hsub.cons_cons a, by simp [hsum, Nat.add_sub_of_le ha]⟩

/-- The arithmetic inequality supporting the two-position-per-deficit-bit block. -/
theorem padding_capacity (d : Nat) : 2 ^ (3 * d) ≤ 3 ^ (2 * d) := by
  rw [Nat.pow_mul, Nat.pow_mul]
  exact Nat.pow_le_pow_left (by decide : 2 ^ 3 ≤ 3 ^ 2) d

theorem padded_capacity (rank d u : Nat) (hu : 2 * d ≤ u) :
    2 ^ (rank + u + d) ≤ 2 ^ (rank + (u - 2 * d)) * 3 ^ (2 * d) := by
  have he : rank + u + d = rank + (u - 2 * d) + 3 * d := by omega
  rw [he, Nat.pow_add]
  exact Nat.mul_le_mul_left _ (padding_capacity d)

/-- Each suffix coin in the all-binary-block construction divides the requested
    power of two, even when the requested rank exceeds the maximum literal rank. -/
theorem padding_coin_divides (rank u d j : Nat) (hj : j ≤ 2 * d) (hu : 2 * d ≤ u) :
    2 ^ (rank + (u - 2*d) + j) ∣ 2 ^ (rank + u + d) :=
  Nat.pow_dvd_pow _ (by omega)

/-- The gap recurrence, using a factor of three rather than five. -/
theorem sufficient_gap (L r h k : Nat) (hr : r ≤ L)
    (hk : 3 * L + 4 * h < k) :
    2 * (L - r + h) ≤ k - L - 2 * h := by omega

/-- The sparse-gap recurrence has exact closed form after adding 2h. -/
def cuts (h : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 3 * cuts h n + 4*h

theorem cuts_closed (h n : Nat) : cuts h n + 2*h = 2*h * 3^n := by
  induction n with
  | zero => simp [cuts]
  | succ n ih =>
    simp only [cuts, Nat.pow_succ]
    have he : 2*h*3^n*3 = 3*(2*h*3^n) := by
      rw [Nat.mul_comm _ 3]
    have he2 : 2 * h * (3 ^ n * 3) = 3*(2*h*3^n) := by
      rw [← Nat.mul_assoc, he]
    rw [he2]
    omega

/-- Residue stock containing weights at least 2^r and with total below 2^(r+h)
    has fewer than 2^h coins. -/
theorem low_residue_count (m r h stock : Nat)
    (hl : m * 2^r ≤ stock) (hu : stock < 2^(r+h)) : m < 2^h := by
  rw [Nat.pow_add] at hu
  apply Nat.lt_of_not_ge
  intro hge
  have hprod := Nat.mul_le_mul_right (2^r) hge
  rw [Nat.mul_comm (2^h) (2^r)] at hprod
  omega

#print axioms chain_subset_sum
#print axioms padding_capacity
#print axioms padded_capacity
#print axioms padding_coin_divides
#print axioms sufficient_gap
#print axioms cuts_closed
#print axioms low_residue_count

end SparseLevelPacking35

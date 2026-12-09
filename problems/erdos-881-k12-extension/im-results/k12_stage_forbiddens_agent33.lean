import Lean

namespace K12BEL

/-- A list of terms bounded by L has sum at most its length times L. -/
theorem list_sum_le_length_mul (xs : List Nat) (L : Nat)
    (hbound : ∀ x, x ∈ xs → x ≤ L) :
    xs.sum ≤ xs.length * L := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx := hbound x List.mem_cons_self
      have ht : ∀ y, y ∈ xs → y ≤ L := by
        intro y hy
        exact hbound y (List.mem_cons_of_mem x hy)
      have htail := ih ht
      simp only [List.sum_cons, List.length_cons]
      rw [Nat.add_mul, Nat.one_mul]
      omega

/-- Eleven terms from [0,L] cannot equal a pair-completion target above 11L. -/
theorem eleven_sum_not_in_H (xs : List Nat) (L h : Nat)
    (hlen : xs.length = 11)
    (hbound : ∀ x, x ∈ xs → x ≤ L)
    (hlarge : 11 * L < h) : xs.sum ≠ h := by
  have hs := list_sum_le_length_mul xs L hbound
  rw [hlen] at hs
  omega

/-- A sum of at most ten terms from [0,L] cannot equal a target above 10L. -/
theorem small_sum_not_in_Ta (xs : List Nat) (L t : Nat)
    (hlen : xs.length ≤ 10)
    (hbound : ∀ x, x ∈ xs → x ≤ L)
    (hlarge : 10 * L < t) : xs.sum ≠ t := by
  have hs := list_sum_le_length_mul xs L hbound
  have hm := Nat.mul_le_mul_right L hlen
  omega

/-- Pair-completion quotients are larger than 11L. -/
theorem pair_completion_gt_11L
    (Q L v b h c1 c2 : Nat)
    (hQL : v < Q * L)
    (hc1 : c1 ≤ v) (hc2 : c2 ≤ v)
    (hn : 64 * (Q * L) + b = Q * h + c1 + c2) :
    11 * L < h := by
  apply Nat.lt_of_not_ge
  intro hh
  have hmul : Q * h ≤ Q * (11 * L) := Nat.mul_le_mul_left Q hh
  have hq : Q * h ≤ 11 * (Q * L) := by
    calc
      Q * h ≤ Q * (11 * L) := hmul
      _ = 11 * (Q * L) := by simp [Nat.mul_assoc, Nat.mul_comm]
  have hbound : 64 * (Q * L) + b ≤ 11 * (Q * L) + 2 * v := by
    rw [hn]
    omega
  omega

/-- Thirteen-old-term completion quotients are larger than 10L. -/
theorem thirteen_completion_gt_10L
    (Q L v b t t0 : Nat)
    (hQL : v < Q * L)
    (ht0 : t0 ≤ 13 * v)
    (hn : 64 * (Q * L) + b = Q * t + t0) :
    10 * L < t := by
  apply Nat.lt_of_not_ge
  intro ht
  have hmul : Q * t ≤ Q * (10 * L) := Nat.mul_le_mul_left Q ht
  have hq : Q * t ≤ 10 * (Q * L) := by
    calc
      Q * t ≤ Q * (10 * L) := hmul
      _ = 10 * (Q * L) := by simp [Nat.mul_assoc, Nat.mul_comm]
  have hbound : 64 * (Q * L) + b ≤ 10 * (Q * L) + 13 * v := by
    rw [hn]
    omega
  omega


/-- The old-set half-budget survives 142 phases when each adds at most 11K labels. -/
theorem half_budget_after_142 (nu old K : Nat)
    (hnu : 3126 ≤ nu) (hK : K = nu^13) (hOld : old ≤ K) :
    2 * (old + 142 * 11 * K) ≤ nu^14 := by
  have hsum : old + 142 * 11 * K ≤ 1563 * K := by omega
  have hmul : 3126 * K ≤ nu * K := Nat.mul_le_mul_right K hnu
  calc
    2 * (old + 142 * 11 * K) ≤ 2 * (1563 * K) := Nat.mul_le_mul_left 2 hsum
    _ = 3126 * K := by omega
    _ ≤ nu * K := hmul
    _ = nu^14 := by
      rw [hK]
      exact (Nat.mul_comm nu (nu^13)).trans (Nat.pow_succ nu 13).symm

end K12BEL

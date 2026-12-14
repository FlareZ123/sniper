import Std
import ExactReserve76

namespace Agent4ReserveExchange

def coinMass (ranks : List Nat) : Nat :=
  (ranks.map (fun r => 2^r)).sum

theorem sum_le_length_mul (xs : List Nat) (B : Nat)
    (h : ∀ x ∈ xs, x ≤ B) : xs.sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x ≤ B := h x (by simp)
      have ht : ∀ y ∈ xs, y ≤ B := by
        intro y hy
        exact h y (by simp [hy])
      have hi := ih ht
      rw [List.sum_cons, List.length_cons, Nat.add_mul]
      omega

theorem bounded_refund_token_count (a n : Nat) (coins : List Nat)
    (ha : 1 ≤ a)
    (h : ∀ x ∈ coins, x ≤ 2^(a-1))
    (hs : n * 2^a ≤ coins.sum) : 2*n ≤ coins.length := by
  have hsum := sum_le_length_mul coins (2^(a-1)) h
  have htot : n * 2^a ≤ coins.length * 2^(a-1) := Nat.le_trans hs hsum
  have hp : 2^a = 2^(a-1) * 2 := by
    calc
      2^a = 2^((a-1)+1) := by congr 1 <;> omega
      _ = 2^(a-1) * 2 := by rw [Nat.pow_succ]
  rw [hp] at htot
  have hrew : n * (2^(a-1) * 2) = (2*n) * 2^(a-1) := by
    simp [Nat.mul_assoc, Nat.mul_comm]
  rw [hrew] at htot
  exact Nat.le_of_mul_le_mul_right htot (Nat.pow_pos (by decide : 0 < 2))

/-- If d threshold-sized units are extracted from coins of strictly lower
    rank, the extracted group contains at least 2d individual tokens. -/
theorem refund_has_two_tokens_per_unit (a n : Nat) (ranks : List Nat)
    (h : ∀ r ∈ ranks, r < a)
    (hs : n * 2^a ≤ coinMass ranks) :
    ∃ U V : List Nat,
      (ranks.map (fun r => 2^r)).Perm (U ++ V) ∧
      U.sum = n * 2^a ∧ 2*n ≤ U.length := by
  obtain ⟨U,V,hp,hu⟩ :=
    ExactReserve76.extract_multiple a n (ranks.map (fun r => 2^r)) (by
      intro x hx
      rcases List.mem_map.mp hx with ⟨r, hr, rfl⟩
      exact ⟨r, Nat.le_of_lt (h r hr), rfl⟩) (by simpa [coinMass] using hs)
  by_cases ha : a = 0
  · subst a
    have hranks : ranks = [] := by
      cases ranks with
      | nil => rfl
      | cons r rs =>
          have hzero := h r (by simp)
          omega
    subst ranks
    have hlen := hp.length_eq
    simp at hlen
    have hUlen : U.length = 0 := by omega
    have hUempty : U = [] := List.eq_nil_of_length_eq_zero hUlen
    subst U
    have hn : n = 0 := by simp at hu; omega
    subst n
    exact ⟨[],V,hp,by simp,by simp⟩
  · have ha1 : 1 ≤ a := by omega
    have hU : ∀ x ∈ U, x ≤ 2^(a-1) := by
      intro x hx
      have hx' : x ∈ U ++ V := by simp [hx]
      have hsource : x ∈ ranks.map (fun r => 2^r) := hp.mem_iff.mpr hx'
      rcases List.mem_map.mp hsource with ⟨r, hr, rfl⟩
      have hrlt : r < a := h r hr
      have hrle : r ≤ a-1 := by omega
      exact Nat.pow_le_pow_right (by omega) hrle
    exact ⟨U,V,hp,hu,bounded_refund_token_count a n U ha1 hU (by omega)⟩

/-- Complete a prescribed top block to an exact dyadic refund by extracting
    the remaining multiple from coins bounded by 2^a. -/
theorem complete_top_refund (a n target : Nat) (top rest : List Nat)
    (hbound : ExactReserve76.BoundedDyadic a rest)
    (hs : n * 2^a ≤ rest.sum)
    (htarget : top.sum + n * 2^a = target) :
    ∃ U V : List Nat,
      rest.Perm (U ++ V) ∧ U.sum = n * 2^a ∧ (top ++ U).sum = target := by
  obtain ⟨U,V,hp,hu⟩ := ExactReserve76.extract_multiple a n rest hbound hs
  refine ⟨U,V,hp,hu,?_⟩
  simp [List.sum_append, hu, htarget]

#print axioms refund_has_two_tokens_per_unit
#print axioms complete_top_refund

end Agent4ReserveExchange

import Lean

/-!
The finite pigeonhole kernel used by the bounded-complement saturation proof.

A vertex outside a forbidden edge belongs to one block of the matching: either
an unmatched singleton or one of the other matched pairs. blockOf records that
block index. The graph-theoretic argument supplies a distinct-neighbour list
of length at most r, and the hypotheses say there are r+1 or more blocks.
This file formalizes the counting step only; the polynomial Garnir identities
and graph-to-block encoding are stated and proved in the accompanying paper.
-/

namespace MatchingSaturation24

def removeNat (xs : List Nat) (b : Nat) : List Nat :=
  xs.filter (fun x => x != b)

theorem mem_remove_of_ne {a b : Nat} {xs : List Nat}
    (hne : a ≠ b) (h : a ∈ xs) : a ∈ removeNat xs b := by
  simp [removeNat, h, hne]

theorem removeNat_length_le_sub_one {b : Nat} {xs : List Nat}
    (h : b ∈ xs) : (removeNat xs b).length ≤ xs.length - 1 := by
  induction xs with
  | nil => cases h
  | cons x xs ih =>
    by_cases hxb : x = b
    · subst x
      have hlen : (removeNat (b :: xs) b).length = (removeNat xs b).length := by
        simp [removeNat]
      rw [hlen]
      have hle : (removeNat xs b).length ≤ xs.length := List.length_filter_le _ _
      simpa using hle
    · have htail : b ∈ xs := by
        simp only [List.mem_cons] at h
        rcases h with h | h
        · exact False.elim (hxb h.symm)
        · exact h
      have ih' := ih htail
      have hpos : 1 ≤ xs.length := Nat.succ_le_iff.mpr (List.length_pos_of_mem htail)
      have hA : (removeNat xs b).length + 1 ≤ xs.length := by
        calc
          (removeNat xs b).length + 1 ≤ (xs.length - 1) + 1 := Nat.add_le_add_right ih' 1
          _ = xs.length := Nat.sub_add_cancel hpos
      have hlen : (removeNat (x :: xs) b).length = (removeNat xs b).length + 1 := by
        simp [removeNat, hxb]
      rw [hlen]
      calc
        (removeNat xs b).length + 1 ≤ xs.length := hA
        _ = (xs.length + 1) - 1 := (Nat.add_sub_cancel xs.length 1).symm

theorem range_subset_length_le (n : Nat) (xs : List Nat)
    (h : ∀ i, i < n → i ∈ xs) : n ≤ xs.length := by
  induction n generalizing xs with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    have hn : n ∈ xs := h n (Nat.lt_succ_self n)
    have hsmall : ∀ i, i < n → i ∈ removeNat xs n := by
      intro i hi
      have himem : i ∈ xs := h i (Nat.lt_trans hi (Nat.lt_succ_self n))
      exact mem_remove_of_ne (Nat.ne_of_lt hi) himem
    have ih' := ih (xs := removeNat xs n) hsmall
    have hlen := removeNat_length_le_sub_one hn
    have hle : n ≤ xs.length - 1 := Nat.le_trans ih' hlen
    have hpos : 1 ≤ xs.length := Nat.succ_le_iff.mpr (List.length_pos_of_mem hn)
    exact (Nat.le_sub_iff_add_le hpos).mp hle

theorem exists_unhit_block (n : Nat) (xs : List Nat) (blockOf : Nat → Nat)
    (hsmall : xs.length < n) :
    ∃ i, i < n ∧ i ∉ xs.map blockOf := by
  by_cases hex : ∃ i, i < n ∧ i ∉ xs.map blockOf
  · exact hex
  · have hall : ∀ i, i < n → i ∈ xs.map blockOf := by
      intro i hi
      by_cases hmem : i ∈ xs.map blockOf
      · exact hmem
      · exact False.elim (hex ⟨i, hi, hmem⟩)
    have hle : n ≤ (xs.map blockOf).length := range_subset_length_le n (xs.map blockOf) hall
    have hle' : n ≤ xs.length := by simpa using hle
    exact False.elim ((Nat.not_lt_of_ge hle') hsmall)

theorem block_index_bound (n k r : Nat) (h : r + 2 ≤ n - k) :
    r < n - k - 1 := by
  have hpos : 1 ≤ n - k := Nat.le_trans (Nat.le_add_left 1 (r + 1)) h
  have hr : r + 1 ≤ n - k - 1 :=
    (Nat.le_sub_iff_add_le hpos).mpr (by simpa [Nat.add_assoc] using h)
  exact Nat.succ_le_iff.mp hr

theorem clean_block_from_bound (n k r : Nat) (neighbors : List Nat)
    (blockOf : Nat → Nat) (hcount : neighbors.length ≤ r)
    (hbound : r + 2 ≤ n - k) :
    ∃ i, i < n - k - 1 ∧ i ∉ neighbors.map blockOf := by
  have hblocks : r < n - k - 1 := block_index_bound n k r hbound
  have hsmall : neighbors.length < n - k - 1 := Nat.lt_of_le_of_lt hcount hblocks
  exact exists_unhit_block (n - k - 1) neighbors blockOf hsmall

#print axioms clean_block_from_bound

end MatchingSaturation24

import Std

namespace ProperBlockRepair18

-- The chain edge into the next block is the parity of the current
-- block plus the incoming edge.  All arithmetic is on integers so
-- no truncated subtraction can affect the statement.
theorem chain_parity (s x : Int) :
    let y := (s + x) % 2
    0 <= y ∧ y <= 1 ∧ (s - x - y) % 2 = 0 := by
  dsimp
  omega

theorem chain_prefix (p s : Int) :
    (s + p % 2) % 2 = (p + s) % 2 := by omega

theorem chain_terminal (p : Int) (hp : p % 2 = 0) :
    p % 2 = 0 := hp

-- After choosing edge-count residues locally, the difference between
-- their total and the prescribed global total lies in ker(2 mod 6).
theorem aggregate_gap (target total : Int)
    (h : (2 * target) % 6 = (2 * total) % 6) :
    (target - total) % 6 = 0 ∨ (target - total) % 6 = 3 := by omega

theorem aggregate_adjust (target total e : Int)
    (h : (2 * target) % 6 = (2 * total) % 6) :
    let e' := (e + target - total) % 6
    (2 * e') % 6 = (2 * e) % 6 ∧
      (total - e + e') % 6 = target % 6 := by
  dsimp
  omega

-- Modulus six: every even local degree sum has an edge-count residue.
theorem even_sum_edge_residue (s : Int) (hs : s % 2 = 0) :
    ∃ e : Int, 0 <= e ∧ e < 6 ∧ (2 * e) % 6 = s % 6 := by
  refine ⟨(s / 2) % 6, ?_, ?_, ?_⟩ <;> omega

-- Local degree lift: the adjustment by six preserves the degree residue
-- and corrects the desired total-degree congruence modulo twelve.
theorem lift_sum (S e : Int) (h : S % 6 = (2 * e) % 6) :
    ∃ x : Int, (x = 0 ∨ x = 6) ∧ (S + x) % 12 = (2 * e) % 12 := by
  by_cases hh : S % 12 = (2 * e) % 12
  · exact ⟨0, Or.inl rfl, by simpa using hh⟩
  · exact ⟨6, Or.inr rfl, by omega⟩

#print axioms chain_parity
#print axioms chain_prefix
#print axioms chain_terminal
#print axioms aggregate_gap
#print axioms aggregate_adjust
#print axioms even_sum_edge_residue
#print axioms lift_sum
end ProperBlockRepair18

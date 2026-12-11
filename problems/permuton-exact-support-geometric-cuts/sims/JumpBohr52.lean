import Std

namespace JumpBohr52

-- The exact cut inequality: one prescribed outgoing edge and d possible
-- incoming source cells, each with a prescribed outgoing demand of c.
theorem sharp_cut (d c u : Nat) (hc : c ≤ u) (h : c ≤ d * (u-c)) :
    (d+1)*c ≤ d*u := by
  have he : d*c + d*(u-c) = d*u := by
    rw [← Nat.mul_add]
    have hsum : c+(u-c)=u := by omega
    rw [hsum]
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem sharp_cut_exact (d : Nat) : (d+1)*d = d*(d+1) := Nat.mul_comm _ _

theorem cut_two_labels (c u : Nat) (h : c ≤ u-c) : 2*c ≤ u := by omega

-- Combining a partial transport and its exact reverse is stationary
-- and is bounded by twice the original cap.
theorem reverse_balance (a b : Nat) : a+b=b+a := Nat.add_comm _ _
theorem reverse_cap (a b u : Nat) (ha : a ≤ u) (hb : b ≤ u) : a+b ≤ 2*u := by omega

theorem residual_cap (a b u : Nat) (ha : a ≤ u) (hb : b ≤ u) :
    a+b+(2*u-(a+b))=2*u := by omega

-- Full single-label chain lower construction, expressed with integer
-- scaling: L cells, each cap L, prescribed L-1 on each chain edge.
theorem chain_source_count (d : Nat) : (d+1)*d + (d+1) = (d+1)*(d+1) := by
  rw [Nat.mul_add, Nat.mul_one]

theorem chain_target_count (d : Nat) : d*(d+1)+(d+1) = (d+1)*(d+1) := by
  rw [Nat.add_mul, Nat.one_mul]

-- Changing the global sign of a block preserves its internal transitions.
def change (a b : Bool) : Int := if a=b then 0 else 1

theorem flip_internal (a b : Bool) : change (!a) (!b) = change a b := by
  cases a <;> cases b <;> decide

-- Both neighbors have fixed positive high sign / common low sign. Flipping
-- one positive interior block changes exactly two boundary transitions.
theorem flip_boundary (s : Bool) :
    change true (!s) + change false s - (change true s + change true s) =
      (if s then 2 else -2) := by cases s <;> decide

-- Partitioning a signed block into prefix and high digits cannot modify
-- the low residue when the high part is divisible by the radix power.
theorem fixed_low_residue (Q m a b : Int) (_hQ : 0 < Q) :
    (m+Q*a+Q*b) % Q = m % Q := by
  rw [Int.add_emod, Int.mul_emod]
  simp

-- Adding integer offsets preserves the strict excluded gap in a
-- metric approximation when the center separation has a 2-radius margin.
theorem separated_offsets (d eps r a b : Int) (hd : eps+2*r < d)
    (ha : -r ≤ a ∧ a ≤ r) (hb : -r ≤ b ∧ b ≤ r) : eps < d+a-b := by omega

theorem permitted_offsets (d eps r a b : Int) (hd : d+2*r < eps)
    (ha : -r ≤ a ∧ a ≤ r) (hb : -r ≤ b ∧ b ≤ r) : d+a-b < eps := by omega

#print axioms sharp_cut
#print axioms sharp_cut_exact
#print axioms cut_two_labels
#print axioms reverse_balance
#print axioms reverse_cap
#print axioms residual_cap
#print axioms chain_source_count
#print axioms chain_target_count
#print axioms flip_internal
#print axioms flip_boundary
#print axioms fixed_low_residue
#print axioms separated_offsets
#print axioms permitted_offsets

end JumpBohr52

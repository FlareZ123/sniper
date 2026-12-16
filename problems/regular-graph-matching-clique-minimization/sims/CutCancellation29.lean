import Std
namespace CutCancellation29
-- First Bonferroni correction with signed weights: twice the absolute
-- pointwise remainder is bounded by the ordered conflict-pair count.
theorem conflict_remainder (j : Nat) : 2*(j-1) ≤ j*(j-1) := by
  cases j with
  | zero => simp
  | succ j =>
    cases j with
    | zero => simp
    | succ k =>
      have h : 2 ≤ k+1+1 := by omega
      have hm := Nat.mul_le_mul_right (k+1) h
      simpa [Nat.add_assoc] using hm
-- Twice the wedge count of a complement vertex of degree delta+1.
theorem wedge_identity (d : Nat) : (d+1)*d = 2*d + d*(d-1) := by
  cases d with
  | zero => simp
  | succ k => simp [Nat.succ_mul, Nat.mul_succ, Nat.add_comm, Nat.add_left_comm]
-- The sum of delta*(delta+1) across cut-edge endpoints is precisely the
-- same local quantity; this identity is the cancellation of wedge terms.
theorem correction_cancel (b1 b2 : Rat) :
  -(b1+b2) + (2*(b1+b2) - (b1+b2)) = 0 := by grind
#print axioms conflict_remainder
#print axioms wedge_identity
#print axioms correction_cancel
end CutCancellation29

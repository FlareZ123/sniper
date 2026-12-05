import Std

namespace AllBudgetsAgent3

-- Pure arithmetic certificate for the analytic marked-vertex/leaf argument.
-- No graph or covering construction is represented in these lemmas.
def cap (p W C H : Nat) : Nat :=
  C + min (p / 2) (H + (2*p-W)/4)

theorem capacity_iff (p W C H m : Nat) (hw : W ≤ 2*p) :
    m ≤ cap p W C H ↔
    4*m ≤ (2*p-W)+4*C+4*H ∧ 2*m ≤ p+2*C := by
  unfold cap
  by_cases h : p/2 ≤ H+(2*p-W)/4
  · rw [Nat.min_eq_left h]
    omega
  · rw [Nat.min_eq_right (by omega : H+(2*p-W)/4 ≤ p/2)]
    omega

theorem large_excess_leaf_dominates (p W H : Nat) (hw : W ≤ 2*p)
    (hh : W ≤ 4*H) : min (p/2) (H+(2*p-W)/4) = p/2 := by
  apply Nat.min_eq_left
  omega

theorem repair_positions (W H : Nat) (hh : W ≤ 4*H) :
    (W+1)/2 ≤ 2*H := by omega

theorem small_excess_mark_dominates (p W H : Nat) (hw : W ≤ 2*p)
    (hh : 4*H < W) : min (p/2) (H+(2*p-W)/4) = H+(2*p-W)/4 := by
  apply Nat.min_eq_right
  omega

theorem small_excess_triples (p W H : Nat) (hp : 2*W ≤ p)
    (hh : 4*H < W) : 3*H ≤ cap p W H H := by
  rw [cap, small_excess_mark_dominates p W H (by omega) hh]
  omega

theorem residual_special_slots (p W H M : Nat)
    (hp : 2*W ≤ p) (hh : 4*H < W)
    (hm : 4*(M+3*H) ≤ 2*p-W+8*H) :
    let x := 2*M-(p-W)
    x ≤ M ∧ 2*x+4*H ≤ W ∧ x ≤ p-W ∧
      2*(M-x) ≤ p-W-x := by
  dsimp
  omega

theorem residual_parity (p W M : Nat) (hp : W ≤ p)
    (hx : p-W < 2*M) :
    (p-W) % 2 = (2*M-(p-W)) % 2 := by omega

def oddSum : Nat → Nat
  | 0 => 0
  | n+1 => oddSum n + (2*n+1)

theorem oddSum_square (n : Nat) : oddSum n = n*n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [oddSum, ih, Nat.succ_eq_add_one, Nat.add_mul, Nat.mul_add]
    omega

#print axioms capacity_iff
#print axioms residual_special_slots
#print axioms oddSum_square
end AllBudgetsAgent3

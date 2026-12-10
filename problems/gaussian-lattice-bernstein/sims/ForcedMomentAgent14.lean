import Std

namespace ForcedMomentAgent14

def backward (a : Rat) : List Rat → Rat
  | [] => 0
  | e::es => (backward a es-e)/a

theorem backward_step (a e : Rat) (es : List Rat) (ha : a ≠ 0) :
    a*backward a (e::es)+e=backward a es := by
  rw [backward, Rat.mul_comm a, Rat.div_mul_cancel ha]
  grind

theorem subtract_forced (a e z0 z1 u0 u1 : Rat)
    (hz : z1=a*z0+e) (hu : u1=a*u0+e) :
    z1-u1=a*(z0-u0) := by grind

theorem homogeneous_steps (a : Rat) (h : Nat → Rat)
    (hs : ∀ l, h (l+1)=a*h l) (i j : Nat) :
    h (i+j)=a^j*h i := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.add_succ, hs, ih, Rat.pow_succ]
    grind

theorem rat_pow_add (a : Rat) (m n : Nat) : a^(m+n)=a^m*a^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih, Rat.mul_assoc]

theorem block_decay (a : Rat) (ha : 0 ≤ a) (L : Nat)
    (hL : a^L ≤ (1/2 : Rat)) (j : Nat) :
    a^(L*j) ≤ (1/2 : Rat)^j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.mul_succ, rat_pow_add, Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih (Rat.pow_nonneg ha))
      (Rat.mul_le_mul_of_nonneg_left hL (Rat.pow_nonneg (by grind)))

#print axioms backward_step
#print axioms subtract_forced
#print axioms homogeneous_steps
#print axioms block_decay
end ForcedMomentAgent14

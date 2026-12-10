import Std
open Lean.Grind
namespace YuTwoRatio53
attribute [local instance] Semiring.natCast
set_option warningAsError true

-- G_n = sum_{j=0}^n q^j; L_n = sum (n+1-j)q^j;
-- H_n = sum (j+1)q^j, written recursively to avoid finset imports.
def geom {R : Type u} [CommRing R] (q : R) : Nat → R
| 0 => 1
| n+1 => 1 + q * geom q n

def low {R : Type u} [CommRing R] (q : R) : Nat → R
| 0 => 1
| n+1 => (Nat.cast (R := R) (n+2)) + q * low q n

def high {R : Type u} [CommRing R] (q : R) : Nat → R
| 0 => 1
| n+1 => geom q (n+1) + q * high q n

theorem geom_step {R : Type u} [CommRing R] (q : R) (n : Nat) :
  geom q (n+1) = 1 + q * geom q n := rfl

theorem low_high {R : Type u} [CommRing R] (q : R) (n : Nat) :
  low q n + high q n = (Nat.cast (R := R) (n+2)) * geom q n := by
  induction n with
  | zero => simp [low, high, geom]; grind
  | succ n ih =>
    simp only [low, high, geom_step]
    rw [Semiring.natCast_succ (α := R) (n+2)]
    grind

theorem low_diff {R : Type u} [CommRing R] (q : R) (n : Nat) :
  (q-1) * low q n = geom q (n+1) - (Nat.cast (R := R) (n+2)) := by
  induction n with
  | zero => simp [low, geom]; grind
  | succ n ih =>
    simp only [low, geom_step] at *
    rw [Semiring.natCast_succ (α := R) (n+2)]
    grind

theorem low_high_no_common_zero {R : Type u} [Field R] (q : R) (n : Nat)
    (hn1 : (Nat.cast (R := R) (n+1)) ≠ 0) (hn2 : (Nat.cast (R := R) (n+2)) ≠ 0) :
    ¬ (low q n = 0 ∧ high q n = 0) := by
  intro h
  have hsum := low_high q n
  have hdiff := low_diff q n
  rw [h.1, h.2] at hsum
  have hgeom : geom q n = 0 := by grind
  rw [geom_step, hgeom, h.1] at hdiff
  rw [Semiring.natCast_succ (α := R) (n+1)] at hdiff
  grind

-- The coefficient recurrence in the balanced two-string module
-- B = F[X,Y]/(X^(n+1),Y^(n+2)), with u=X+Y,v=qX+Y.
-- For f_i=(-1)^i G_i we need G_{i+1}=(1+q)G_i-qG_{i-1}.
theorem balanced_recurrence {R : Type u} [CommRing R] (q : R) (n : Nat) :
    geom q (n+2) = (1+q)*geom q (n+1) - q*geom q n := by
  simp only [geom_step]
  grind

-- L_n is also the sum of the initial geometric sums; this directly
-- verifies the evaluation at X=-Y after the alternating signs cancel.
theorem low_sum_step {R : Type u} [CommRing R] (q : R) (n : Nat) :
    low q (n+1) = low q n + geom q (n+1) := by
  induction n with
  | zero => simp [low, geom]; grind
  | succ n ih =>
    simp only [low, geom_step] at *
    rw [Semiring.natCast_succ (α := R) (n+2)]
    grind

-- Reverse geometric sums and the V-divisibility evaluation.
theorem geom_append {R : Type u} [CommRing R] (q : R) (n : Nat) :
    geom q (n+1) = geom q n + q^(n+1) := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih =>
    have hg := geom_step q n
    rw [geom_step q (n+1), ih, Semiring.pow_succ (q) (n+1)]
    grind

theorem geom_reverse {R : Type u} [Field R] (q : R) (hq : q ≠ 0) (n : Nat) :
    q^n * geom q⁻¹ n = geom q n := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih =>
    rw [geom_step, Semiring.pow_succ]
    have hc := Field.mul_inv_cancel hq
    have hs := geom_append q n
    grind

theorem high_reverse_low {R : Type u} [Field R] (q : R) (hq : q ≠ 0) (n : Nat) :
    q^n * low q⁻¹ n = high q n := by
  induction n with
  | zero => simp [low, high]; grind
  | succ n ih =>
    rw [low_sum_step, high, Semiring.pow_succ]
    have hG := geom_reverse q hq (n+1)
    rw [Semiring.pow_succ] at hG
    grind

theorem no_simultaneous_divisibility {R : Type u} [Field R] (q : R) (hq : q ≠ 0) (n : Nat)
    (hn1 : (Nat.cast (R := R) (n+1)) ≠ 0) (hn2 : (Nat.cast (R := R) (n+2)) ≠ 0) :
    ¬ (low q n = 0 ∧ low q⁻¹ n = 0) := by
  intro h
  have hrev := high_reverse_low q hq n
  rw [h.2] at hrev
  have hz : high q n = 0 := by grind
  exact low_high_no_common_zero q n hn1 hn2 ⟨h.1, hz⟩

#print axioms geom_step
#print axioms low_high
#print axioms low_diff
#print axioms low_high_no_common_zero
#print axioms balanced_recurrence
#print axioms low_sum_step
#print axioms geom_append
#print axioms geom_reverse
#print axioms high_reverse_low
#print axioms no_simultaneous_divisibility
end YuTwoRatio53

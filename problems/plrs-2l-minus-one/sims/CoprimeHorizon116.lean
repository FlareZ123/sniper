import Std

namespace CoprimeHorizon116

def diff (f : Nat → Int) (h : Nat) : Nat → Nat → Int
  | 0, n => f n
  | s+1, n => diff f h s (n+h) - diff f h s n

theorem diff_step (f : Nat → Int) (h s n : Nat) :
    diff f h (s+1) n = diff f h s (n+h) - diff f h s n := rfl

theorem diff_commute (f : Nat → Int) (a b s n : Nat) :
    diff (fun n => f (n+a)-f n) b s n =
      diff f b s (n+a) - diff f b s n := by
  induction s generalizing n with
  | zero => rfl
  | succ s ih =>
    simp only [diff_step, ih, Nat.add_assoc]
    rw [Nat.add_comm b a]
    omega

theorem diff_const (c : Int) (h s n : Nat) (hs : 0 < s) :
    diff (fun _ => c) h s n = 0 := by
  cases s with
  | zero => omega
  | succ s =>
    induction s generalizing n with
    | zero => simp [diff]
    | succ s ih =>
      rw [diff_step, ih (n+h) (by omega), ih n (by omega)]
      decide

-- A constant first unit difference is a constant h-step difference times h.
theorem telescope_const (f : Nat → Int) (c : Int)
    (hf : ∀ n, f (n+1)-f n = c) (h n : Nat) :
    f (n+h)-f n = (h : Int)*c := by
  induction h with
  | zero => simp
  | succ h ih =>
    have he : f (n+h+1)-f (n+h) = c := hf (n+h)
    rw [Nat.add_succ, Int.natCast_succ, Int.add_mul, Int.one_mul]
    change f (n+h+1)-f n = (h:Int)*c+c
    omega

-- Constant nonzero s-th unit difference scales exactly as h^s.
theorem diff_scale (f : Nat → Int) (c : Int) (s : Nat)
    (hf : ∀ n, diff f 1 s n = c) (h n : Nat) :
    diff f h s n = (h : Int)^s*c := by
  induction s generalizing f c n with
  | zero => simpa [diff] using hf n
  | succ s ih =>
    have hunit : ∀ j, diff (fun j => f (j+1)-f j) 1 s j = c := by
      intro j
      rw [diff_commute]
      exact hf j
    have H : ∀ j, diff f h s (j+1)-diff f h s j = (h : Int)^s*c := by
      intro j
      rw [← diff_commute]
      exact ih _ _ hunit j
    rw [diff_step, telescope_const _ _ H h n, Int.pow_succ]
    ac_rfl

theorem diff_bound (f : Nat → Int) (h s n : Nat) (A : Int)
    (hf : ∀ j ≤ s, -A ≤ f (n+j*h) ∧ f (n+j*h) ≤ A) :
    -(2:Int)^s*A ≤ diff f h s n ∧ diff f h s n ≤ (2:Int)^s*A := by
  induction s generalizing n with
  | zero => simpa [diff] using hf 0 (Nat.zero_le _)
  | succ s ih =>
    have H0 := ih n (fun j hj => hf j (by omega))
    have H1 := ih (n+h) (fun j hj => by
      have H := hf (j+1) (by omega)
      simpa only [Nat.succ_mul, Nat.add_assoc, Nat.add_comm h (j*h)] using H)
    simp only [Int.neg_mul] at H0 H1 ⊢
    rw [diff_step, Int.pow_succ, show (2:Int)^s * 2 * A = (2:Int)^s*A + (2:Int)^s*A by
      rw [show (2:Int)^s * 2 = (2:Int)^s + (2:Int)^s by omega, Int.add_mul]]
    omega

-- In positive order, finite differences are invariant under a constant shift.
theorem diff_shift (f : Nat → Int) (a : Int) (h s n : Nat) (hs : 0 < s) :
    diff (fun j => f j-a) h s n = diff f h s n := by
  cases s with
  | zero => omega
  | succ s =>
    induction s generalizing n with
    | zero => simp [diff]; omega
    | succ s ih =>
      rw [diff_step (fun j => f j-a) h (s+1) n, diff_step f h (s+1) n, ih (n+h) (by omega), ih n (by omega)]

theorem pow_dominates (h A s : Nat) (hs : 0 < s) (hA : 2*A < h) (hh : 2 < h) :
    2^s*A < h^s := by
  cases s with
  | zero => omega
  | succ s =>
    induction s with
    | zero => simpa using hA
    | succ s ih =>
      have H := Nat.mul_lt_mul_of_pos_right (ih (by omega)) (show 0 < h by omega)
      have H' := Nat.mul_le_mul_left (2^(s+1)*A) (show 2 ≤ h by omega)
      rw [Nat.pow_succ, Nat.pow_succ]
      calc
        2^(s+1)*2*A = (2^(s+1)*A)*2 := by ac_rfl
        _ ≤ (2^(s+1)*A)*h := H'
        _ < h^(s+1)*h := H

-- A nonzero constant s-th difference forbids a sufficiently spaced bounded sample.
theorem nonconstant_obstruction (f : Nat → Int) (c a : Int) (s h A : Nat)
    (hc : c ≠ 0) (hs : 0 < s) (hA : 2*A < h) (hh : 2 < h)
    (hf : ∀ n, diff f 1 s n = c) :
    ¬ (∀ j ≤ s, -(A:Int) ≤ f (j*h)-a ∧ f (j*h)-a ≤ (A:Int)) := by
  intro H
  have HB := diff_bound (fun j => f j-a) h s 0 (A:Int) (by simpa using H)
  rw [diff_shift f a h s 0 hs, diff_scale f c s hf h 0] at HB
  simp only [Int.neg_mul] at HB
  have HP : (2:Int)^s * (A:Int) < (h:Int)^s := by
    have H' := pow_dominates h A s hs hA hh
    exact_mod_cast H'
  have HQ : 0 ≤ (h:Int)^s := Int.le_of_lt (Int.pow_pos (by omega))
  rcases Int.lt_trichotomy c 0 with hn | hz | hp
  · have Hneg := Int.mul_le_mul_of_nonneg_left (show c ≤ -1 by omega) HQ
    simp only [Int.mul_neg, Int.mul_one] at Hneg
    omega
  · exact hc hz
  · have Hpos := Int.mul_le_mul_of_nonneg_left (show 1 ≤ c by omega) HQ
    rw [Int.mul_one] at Hpos
    omega

-- Exact constants in the low-total-mean Bonferroni and moment arguments.
theorem bonferroni_margin : (3:Nat)^12*128 < 479001600 := by decide

theorem bonferroni_empirical_margin : (3:Nat)^12*256 < 3*479001600 := by decide

theorem moment_threshold : (74:Nat)*(300-1) > 220*100 := by decide

#print axioms diff_scale
#print axioms diff_bound
#print axioms nonconstant_obstruction
#print axioms bonferroni_margin
#print axioms bonferroni_empirical_margin
#print axioms moment_threshold

end CoprimeHorizon116

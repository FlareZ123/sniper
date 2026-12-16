import Std

/-! Supporting exact algebra for Agent 85's sum-radius exterior observation.
The analytic Hardy and beta-integral estimates are NOT formalized here. -/
namespace SumRadius85

/-- Rising factorial. -/
def rise (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise x n * (x + (n : Rat))

theorem rise_pos (x : Rat) (hx : 0 < x) (n : Nat) : 0 < rise x n := by
  induction n with
  | zero => simp [rise]; decide
  | succ n ih =>
    rw [rise]
    apply Rat.mul_pos ih
    have h : 0 ≤ (n : Rat) := Rat.natCast_nonneg
    grind

theorem rise_nonzero (x : Rat) (hx : 0 < x) (n : Nat) : rise x n ≠ 0 := by
  have h := rise_pos x hx n
  grind

theorem two_pow_nonneg (n : Nat) : 0 ≤ (2 : Rat)^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Rat.pow_succ]
    exact Rat.mul_nonneg ih (by decide)

/-- The diagonal transfer from M to M+a grows at most exponentially,
with a base independent of multipole order. -/
theorem rise_transfer_bound (M a : Rat) (hM : 1 ≤ M) (ha : 0 ≤ a)
    (ha1 : a ≤ 1) (n : Nat) : rise (M+a) n ≤ (2 : Rat)^n * rise M n := by
  have hMp : 0 < M := by grind
  have hNp : 0 < M+a := by grind
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    have hn : 0 ≤ (n : Rat) := Rat.natCast_nonneg
    have hfactor : M+a+(n : Rat) ≤ 2*(M+(n : Rat)) := by grind
    have hfactor0 : 0 ≤ M+a+(n : Rat) := by grind
    have hp := two_pow_nonneg n
    have hr : 0 ≤ rise M n := Rat.le_of_lt (rise_pos M hMp n)
    have step1 := Rat.mul_le_mul_of_nonneg_right ih hfactor0
    have step2 := Rat.mul_le_mul_of_nonneg_left hfactor (Rat.mul_nonneg hp hr)
    rw [rise, rise, Rat.pow_succ]
    calc
      _ ≤ ((2 : Rat)^n * rise M n) * (M+a+(n : Rat)) := step1
      _ ≤ ((2 : Rat)^n * rise M n) * (2*(M+(n : Rat))) := step2
      _ = _ := by
        simp only [Rat.mul_assoc]
        rw [← Rat.mul_assoc (rise M n) 2, Rat.mul_comm (rise M n) 2, Rat.mul_assoc]

/-- The coefficient of the l-th exterior multipole has weighted degree l
when its trace variable T has weight two. -/
theorem weighted_degree (l j : Nat) (h : 2*j ≤ l) : (l-2*j)+2*j=l := by omega

/-- Substitution t=T-u^2 followed by T=t+u^2 recovers t. -/
theorem trace_shift_inverse (T U : Rat) : T-U+U=T := Rat.sub_add_cancel

/-- The triangular trace substitution recovers each weighted monomial,
including all powers of the normal square. -/
theorem trace_monomial_inverse (c T U : Rat) (j : Nat) :
    c * (T-U+U)^j = c*T^j := by rw [trace_shift_inverse]

/-- Beta transfer preserves a positive dilation-integrability margin.
Here k is normal dimension, D-d is extra weight, and a is N-M;
the formula is cleared of the positive denominator 2q. -/
theorem beta_margin (k D d a q : Rat) (hk : 0 < k) (hD : d ≤ D) :
    2*a*q < k+D-d+2*a*q := by grind

#print axioms rise_pos
#print axioms rise_nonzero
#print axioms two_pow_nonneg
#print axioms rise_transfer_bound
#print axioms weighted_degree
#print axioms trace_shift_inverse
#print axioms trace_monomial_inverse
#print axioms beta_margin
end SumRadius85

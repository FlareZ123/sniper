import Std

def p (d : Nat) : Nat := d^3 + 6*d^2 + 5*d + 6

theorem step_poly (n : Nat) :
  3*p (n+6)*(n+8) = 2*p (n+7)*(n+7) + n^4 + 28*n^3 + 281*n^2 + 1184*n + 1740 := by
  unfold p
  grind


theorem step_ratio (n : Nat) : 2*p (n+7)*(n+7) < 3*p (n+6)*(n+8) := by
  rw [step_poly n]
  omega

theorem corank_two_step (n : Nat) : p (n+6)*2^(n+6) < 6*(n+7)*3^(n+6) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h1 := Nat.mul_lt_mul_of_pos_right (step_ratio n) (show 0 < 2^(n+6) by exact Nat.pow_pos (by decide))
    have h2 := Nat.mul_lt_mul_of_pos_right ih (show 0 < 3*(n+8) by omega)
    apply Nat.lt_of_mul_lt_mul_left (a := n+7)
    calc
      (n+7) * (p (n+1+6)*2^(n+1+6)) = 2*p (n+7)*(n+7)*2^(n+6) := by
        rw [show n+1+6 = n+6+1 by omega, Nat.pow_succ, show n+6+1 = n+7 by omega]
        ac_rfl
      _ < 3*p (n+6)*(n+8)*2^(n+6) := h1
      _ = p (n+6)*2^(n+6)*(3*(n+8)) := by ac_rfl
      _ < (6*(n+7)*3^(n+6))*(3*(n+8)) := h2
      _ = (n+7)*(6*(n+1+7)*3^(n+1+6)) := by
        rw [show n+1+7 = n+8 by omega, show n+1+6 = n+6+1 by omega, Nat.pow_succ 3 (n+6)]
        ac_rfl

-- Polynomial formula for the numerator of the t = 3 complement.
theorem complement3_num (d : Nat) :
  (d+1)*(d+2)*(d+3) = p d + 6*d := by
  unfold p
  grind

-- The rational bounds in the logarithmic derivative comparison.
theorem derivative_constant : (60:Int) + 105 + 140 - 210 - 84 = 11 := by decide

theorem quotient_bound (n : Nat) : 30*(n+6) < (n+7)*(n+8)*(n+9) := by
  have h : (n+7)*(n+8)*(n+9) = 30*(n+6) + n^3 + 24*n^2 + 161*n + 324 := by grind
  omega

set_option maxRecDepth 8192
set_option maxHeartbeats 1000000
def countQ4 (t : Nat) : Nat :=
  ((List.range t).flatMap fun a => (List.range t).flatMap fun b =>
    (List.range t).flatMap fun c => (List.range t).filter fun d =>
      a+b+c+d <= 3*(t-1)).length

theorem q4_counts : countQ4 2 = 15 ∧ countQ4 3 = 76 ∧ countQ4 4 = 241 := by decide

theorem q4_consecutive : countQ4 2 * 3^4 < countQ4 3 * 2^4 := by decide

theorem q4_multiplicative : countQ4 2 * 4^4 < countQ4 4 * 2^4 := by decide

#print axioms step_poly
#print axioms step_ratio
#print axioms corank_two_step
#print axioms complement3_num
#print axioms derivative_constant
#print axioms quotient_bound
#print axioms q4_counts
#print axioms q4_consecutive
#print axioms q4_multiplicative

import Init

/-!
Exact algebraic and integer-arithmetic support for the Qi--Li Problem 2.2 proof.
The real-variable inequalities involving log are proved analytically in the
problem manuscript; this file checks the polynomial identity in the
parameter derivative and the rational constants in the tau=1000 comparison.
-/

theorem qi_li_sub_cancel3 (a b c : Int) : (a - b) + (b - c) = a - c := by
  calc
    (a - b) + (b - c) = (a + -b) + (b + -c) := by
      rw [Int.sub_eq_add_neg, Int.sub_eq_add_neg]
    _ = a + (-b + (b + -c)) := by rw [Int.add_assoc]
    _ = a + ((-b + b) + -c) := by
      exact congrArg (fun z : Int => a + z) (Int.add_assoc (-b) b (-c)).symm
    _ = a + (0 + -c) := by rw [Int.add_left_neg]
    _ = a + -c := by rw [Int.zero_add]
    _ = a - c := by rw [← Int.sub_eq_add_neg]

theorem qi_li_mul_sub_test (a b : Int) : a*a - a*b = a*(a-b) := by
  calc
    a*a - a*b = a*a + -(a*b) := by rw [Int.sub_eq_add_neg]
    _ = a*a + a*(-b) := by rw [← Int.mul_neg]
    _ = a*(a + -b) := by rw [← Int.mul_add]
    _ = a*(a-b) := by rw [← Int.sub_eq_add_neg]

theorem qi_li_cross_derivative_numerator (x tau : Int) :
    let A : Int := x * x + tau
    let B : Int := x + tau
    (A * A - 2 * x * B * B) + (2 * x * B - A) * B = A * (A - B) := by
  dsimp
  have h1 : (2*x*(x+tau) - (x*x+tau))*(x+tau) =
      2*x*(x+tau)*(x+tau) - (x*x+tau)*(x+tau) := by
    calc
      (2*x*(x+tau) - (x*x+tau))*(x+tau)
          = (2*x*(x+tau) + -(x*x+tau))*(x+tau) := by rw [Int.sub_eq_add_neg]
      _ = (2*x*(x+tau))*(x+tau) + (-(x*x+tau))*(x+tau) := by rw [Int.add_mul]
      _ = (2*x*(x+tau))*(x+tau) - (x*x+tau)*(x+tau) := by
        rw [Int.neg_mul, Int.sub_eq_add_neg]
      _ = 2*x*(x+tau)*(x+tau) - (x*x+tau)*(x+tau) := by rfl
  calc
    _ = ((x*x+tau)*(x*x+tau) - 2*x*(x+tau)*(x+tau)) +
        (2*x*(x+tau)*(x+tau) - (x*x+tau)*(x+tau)) := by rw [h1]
    _ = (x*x+tau)*(x*x+tau) - (x*x+tau)*(x+tau) := by
      exact qi_li_sub_cancel3 _ _ _
    _ = (x*x+tau)*((x*x+tau)-(x+tau)) := by exact qi_li_mul_sub_test _ _

/- Exact integer cross-multiplications in the tau=1000 comparison. -/
theorem factorial_ratio_exact : 362880 * 32 = 35 * 24 ^ 4 := by decide

theorem factorial_ratio_below_eleven_tenths : 35 * 10 < 11 * 32 := by decide

theorem eleven_tenths_tenth_power_below_24 : 11 ^ 10 < 24 * 10 ^ 10 := by decide

theorem upper_bound_comparison : 110 * 41 * 20 < 1005 * 9 * 10 := by decide

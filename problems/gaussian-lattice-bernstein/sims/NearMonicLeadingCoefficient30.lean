import Std

namespace NearMonicLeadingCoefficient30

/-- Coefficients of the remainder of powers modulo the quadratic
relation y^2 = a + b*y. -/
def reduction (a b : Int) : Nat → Int × Int
  | 0 => (1, 0)
  | n + 1 =>
      let p := reduction a b n
      (p.2 * a, p.1 + p.2 * b)

/-- Exact quadratic companion recurrence, checked by Lean's kernel. -/
theorem power_reduction (a b y : Int)
    (h : y * y = a + b * y) (n : Nat) :
    y ^ n = (reduction a b n).1 + (reduction a b n).2 * y := by
  induction n with
  | zero => simp [reduction]
  | succ n ih =>
    rw [Int.pow_succ, ih]
    change ((reduction a b n).1 + (reduction a b n).2 * y) * y =
      (reduction a b n).2 * a +
        ((reduction a b n).1 + (reduction a b n).2 * b) * y
    calc
      ((reduction a b n).1 + (reduction a b n).2 * y) * y =
          (reduction a b n).1 * y +
            (reduction a b n).2 * (y * y) := by
              simp [Int.add_mul, Int.mul_assoc]
      _ = (reduction a b n).1 * y +
            (reduction a b n).2 * (a + b * y) := by rw [h]
      _ = (reduction a b n).2 * a +
            ((reduction a b n).1 + (reduction a b n).2 * b) * y := by
              simp [Int.mul_add, Int.add_mul, Int.mul_assoc,
                Int.mul_comm, Int.mul_left_comm, Int.add_left_comm]

/-- Partial geometric sum used by the Neumann inverse argument. -/
def geometric (x : Int) : Nat → Int
  | 0 => 1
  | n + 1 => geometric x n + x ^ (n + 1)

/-- Exact finite Neumann identity; the analytic convergence estimate is
proved in the accompanying research note. -/
theorem geometric_left_identity (x : Int) (n : Nat) :
    (1 - x) * geometric x n = 1 - x ^ (n + 1) := by
  induction n with
  | zero => simp [geometric, Int.pow_one]
  | succ n ih =>
      simp only [geometric, Int.mul_add]
      calc
        (1 - x) * geometric x n + (1 - x) * x ^ (n + 1) =
            (1 - x ^ (n + 1)) + (1 - x) * x ^ (n + 1) := by rw [ih]
        _ = 1 - x ^ (n + 2) := by
          have hp : x ^ (n + 2) = x ^ (n + 1) * x := by
            simpa using (Int.pow_succ x (n + 1))
          rw [Int.sub_mul, hp]
          rw [Int.mul_comm x (x ^ (n + 1))]
          omega

end NearMonicLeadingCoefficient30

import Std

theorem one_sub_mul_one_add (x : Int) :
    (1 - x) * (1 + x) = 1 - x * x := by
  calc
    (1 - x) * (1 + x) = (1 - x) * 1 + (1 - x) * x := by
      rw [Int.mul_add, Int.mul_one]
    _ = (1 - x) + (x - x * x) := by
      simp only [Int.sub_mul, Int.mul_one, Int.one_mul]
    _ = ((1 - x) + x) - x * x := by
      rw [← Int.add_sub_assoc]
    _ = 1 - x * x := by
      rw [Int.sub_add_cancel]

theorem add_sub_right_comm_int (a b c : Int) :
    a + b - c = a - c + b := by
  calc
    a + b - c = a + (b - c) := by rw [Int.add_sub_assoc]
    _ = b + (a - c) := by
      change a + (b + -c) = b + (a + -c)
      exact Int.add_left_comm a b (-c)
    _ = a - c + b := by rw [Int.add_comm]

theorem phi_threshold_polynomial (x : Int) :
    (1 - x) * (1 + x)^2 - 1 = x - x^2 - x^3 := by
  calc
    (1 - x) * (1 + x)^2 - 1 = ((1 - x) * (1 + x)) * (1 + x) - 1 := by
      rw [Int.pow_succ, Int.pow_one, ← Int.mul_assoc]
    _ = (1 - x * x) * (1 + x) - 1 := by
      rw [one_sub_mul_one_add]
    _ = (1 - x * x) + (x - x * x * x) - 1 := by
      rw [Int.mul_add, Int.mul_one]
      simp only [Int.sub_mul, Int.one_mul]
    _ = (1 - x * x - 1) + (x - x * x * x) := by
      rw [add_sub_right_comm_int]
    _ = x - x^2 - x^3 := by
      simp [Int.pow_succ, Int.sub_eq_add_neg, Int.add_assoc,
        Int.add_comm, Int.add_left_comm, Int.mul_assoc]

theorem phi_threshold_factorization (x : Int) :
    (1 - x) * (1 + x)^2 - 1 = x * (1 - x - x^2) := by
  rw [phi_threshold_polynomial]
  simp [Int.mul_sub, Int.mul_one, Int.mul_assoc]

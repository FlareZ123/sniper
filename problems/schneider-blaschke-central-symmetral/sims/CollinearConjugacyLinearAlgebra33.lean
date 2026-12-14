import Lean

/-- The determinant of the real-linear map `b ↦ λ b - conj b` in coordinates. -/
theorem collinear_conjugacy_det_shift (alpha tau : Int) :
    alpha * (alpha + 2) + tau * tau =
      (alpha + 1) * (alpha + 1) + tau * tau - 1 := by
  simp [Int.mul_add, Int.add_mul, Int.sub_eq_add_neg]
  omega

/-- First Cramer numerator for the real B0-conjugacy system. -/
theorem collinear_conjugacy_cramer_m
    (alpha tau r i m n : Int)
    (h1 : alpha * m - tau * n + r = 0)
    (h2 : tau * m + (alpha + 2) * n + i = 0) :
    (alpha * (alpha + 2) + tau * tau) * m
      + (alpha + 2) * r + tau * i = 0 := by
  have h1' := congrArg (fun z : Int => (alpha + 2) * z) h1
  have h2' := congrArg (fun z : Int => tau * z) h2
  simp [Int.mul_add, Int.add_mul, Int.sub_eq_add_neg] at h1' h2'
  simp [Int.mul_add, Int.add_mul, Int.sub_eq_add_neg]
  omega

/-- Second Cramer numerator for the real B0-conjugacy system. -/
theorem collinear_conjugacy_cramer_n
    (alpha tau r i m n : Int)
    (h1 : alpha * m - tau * n + r = 0)
    (h2 : tau * m + (alpha + 2) * n + i = 0) :
    (alpha * (alpha + 2) + tau * tau) * n
      - tau * r + alpha * i = 0 := by
  have h1' := congrArg (fun z : Int => (-tau) * z) h1
  have h2' := congrArg (fun z : Int => alpha * z) h2
  simp [Int.mul_add, Int.add_mul, Int.sub_eq_add_neg] at h1' h2'
  simp [Int.mul_add, Int.add_mul, Int.sub_eq_add_neg]
  omega

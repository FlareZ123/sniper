import Std

/-- Denominator-cleared bound on total exclusion from a squared potential. -/
theorem sum_square_bound (xs : List Nat) :
    xs.sum * xs.sum <= xs.length * (xs.map (fun x => x * x)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons, List.map_cons]
    have h : 2 * x * xs.sum <= xs.length * (x * x) + (xs.map (fun y => y * y)).sum := by
      clear ih
      induction xs with
      | nil => simp
      | cons y ys ih =>
        simp only [List.sum_cons, List.length_cons, List.map_cons]
        have hy : 2 * x * y <= x*x + y*y := by
          by_cases hxy : x <= y
          · have h1 : y = x + (y - x) := by omega
            rw [h1]
            simp only [Nat.mul_add, Nat.add_mul]
            simp only [show (2:Nat)=1+1 by decide, Nat.add_mul, Nat.one_mul, Nat.mul_comm (y-x) x]
            omega
          · have h1 : x = y + (x - y) := by omega
            rw [h1]
            simp only [Nat.mul_add, Nat.add_mul]
            simp only [show (2:Nat)=1+1 by decide, Nat.add_mul, Nat.one_mul, Nat.mul_comm (x-y) y]
            omega
        simp only [Nat.mul_add, Nat.add_mul]
        omega
    simp only [Nat.mul_add, Nat.add_mul]
    have hcomm : xs.sum * x = x * xs.sum := Nat.mul_comm _ _
    rw [hcomm]
    have htwo : 2*x*xs.sum = x*xs.sum + x*xs.sum := by
      rw [show (2:Nat)=1+1 by decide]
      simp only [Nat.add_mul, Nat.one_mul]
    rw [htwo] at h
    omega

#print axioms sum_square_bound

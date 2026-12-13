import Lean

-- Exact scalar identity behind the degree-t boundary term, after clearing
-- denominators. The orthogonality argument itself is in the manuscript.
theorem tilt_boundary (v a u delta : Int) :
    (1 - delta) * u + a * v =
      (1 - delta) * (u + a * v) + delta * (a * v) := by
  simp [Int.mul_add, Int.sub_mul, Int.one_mul]
  omega

theorem expectation_regroup (b total reduction f correction : Int) :
    -b * f + (total - reduction) * f + correction =
      (total - b - reduction) * f + correction := by
  simp [Int.sub_mul, Int.neg_mul]
  omega

-- Clearing denominators in 1-a^2 <= 2 v, given 0<=a<=1, 1-a<=v.
theorem affinity_gate (a d v : Int) (ha : 0 <= a) (had : a <= d)
    (hv : d - a <= v) : d*d-a*a <= 2*v*d := by
  have hd : 0 <= d := by omega
  have hv0 : 0 <= v := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hv (show 0 <= d+a by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show d+a <= 2*d by omega) hv0
  have h3 : (d-a)*(d+a)=d*d-a*a := by
    rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm d a]
    omega
  have h4 : v*(2*d)=2*v*d := by
    simp [Int.mul_assoc, Int.mul_comm 2 v]
  omega

-- Constants in the low-degree witness: the tilted mean is <= -1.
theorem full_tilt_gate (A B M : Int) (hM : 0 <= M)
    (hmean : A - B <= M) : A - B - 2 * (M+1) <= -1 := by omega
theorem all_zero_gate (A B : Int) (hB : 1 <= B) : A-B-A <= -1 := by omega

-- Exact cleared-denominator margin: -F+correction <= -1/2 if
-- F >= 1-2^(-t-1) and correction <= (t/16)*2^(-t).
theorem power_ge_succ (t : Nat) : t+1 <= 2^t := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [Nat.pow_succ]
    omega

theorem tail_gate (t : Nat) : 16+2*t <= 8*2^(t+1) := by
  have h := power_ge_succ (t+1)
  omega

#print axioms tilt_boundary
#print axioms expectation_regroup
#print axioms affinity_gate
#print axioms full_tilt_gate
#print axioms all_zero_gate
#print axioms power_ge_succ
#print axioms tail_gate

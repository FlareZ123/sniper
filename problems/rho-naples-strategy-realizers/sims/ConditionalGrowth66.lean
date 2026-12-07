import Std

namespace ConditionalGrowth66

-- Contraction of eligible-only components: the remaining total root mass
-- is A + ordinary mass. The special-root mixture has these exact numerators.
theorem tilted_mark_identity (A W o h : Nat) (hw : o + h = W) :
    (A + W) * o + A * h = W * (A + o) := by
  calc
    (A + W) * o + A * h = A * (o + h) + W * o := by
      simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
    _ = W * (A + o) := by rw [hw, Nat.mul_add, Nat.mul_comm A W]

-- Determinant factor for rows which can and cannot point to the contracted core.
theorem boundary_normalizer (A O E H : Nat) :
    (O+E+H) * (O+E+H+A) =
      E * (O+E+H+A) + H * (O+E+H) + O * (O+E+H+A) + A*H := by
  simp [Nat.mul_add, Nat.mul_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

-- Cross multiplication for the two terms in the affine size tilt.
theorem cross_affine (x y b c : Nat) (hxy : x <= y) (hbc : b <= c) :
    x*(b+y) <= y*(c+x) := by
  have h := Nat.mul_le_mul hxy hbc
  simp only [Nat.mul_add]
  rw [Nat.mul_comm x y]
  exact Nat.add_le_add_right h _

theorem size_bias_weight_step (Q K A M : Nat) :
    (Q*M) * (K*A + Q*(M+1)) <= (Q*(M+1)) * (K*(A+1) + Q*M) := by
  exact cross_affine _ _ _ _ (Nat.mul_le_mul_left _ (by omega))
    (Nat.mul_le_mul_left _ (by omega))

-- Transferring a nonnegative amount of mixture weight from the smaller
-- expectation to the larger expectation preserves the inequality.
theorem mixture_transfer (p q u v d : Nat) (h : p <= q) :
    (u+d)*p + v*q <= u*p + (v+d)*q := by
  have hd : d*p <= d*q := Nat.mul_le_mul_left d h
  simp only [Nat.add_mul]
  omega

-- Elementary Bernoulli bound without division, useful for the endpoint
-- comparison of Borel--Tanner coefficient ratios.
theorem bernoulli_nat (c r : Nat) :
    (c+1)^(r+1) <= (c+1)*c^r + r*(c+1)^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hp : c^r <= (c+1)^r := Nat.pow_le_pow_left (by omega) r
    have hb : (c+1)*c^r <= (c+1)*(c+1)^r := Nat.mul_le_mul_left _ hp
    calc
      (c+1)^(r+1+1) = (c+1)^(r+1)*(c+1) := by rw [Nat.pow_succ]
      _ <= ((c+1)*c^r + r*(c+1)^r)*(c+1) := Nat.mul_le_mul_right _ ih
      _ = (c+1)*c^(r+1) + (c+1)*c^r + r*(c+1)^(r+1) := by
        simp only [Nat.add_mul, Nat.pow_succ, Nat.mul_add, Nat.mul_one]
        ac_rfl
      _ <= (c+1)*c^(r+1) + (c+1)^(r+1) + r*(c+1)^(r+1) := by
        have he : (c+1)*(c+1)^r = (c+1)^(r+1) := by rw [Nat.pow_succ, Nat.mul_comm]
        rw [he] at hb
        omega
      _ = (c+1)*c^(r+1) + (r+1)*(c+1)^(r+1) := by
        simp only [Nat.add_mul, Nat.one_mul]
        ac_rfl

-- Monotonicity of the integral integrand in the log-ratio derivative.
theorem integrand_cross (t s u : Nat) (hts : t <= s) :
    t*(s+u) <= s*(t+u) := by
  simp only [Nat.mul_add]
  rw [Nat.mul_comm t s]
  exact Nat.add_le_add_left (Nat.mul_le_mul_right u hts) _

-- Odds a/(N-a) increase when one eligible vertex joins the core.
theorem boundary_odds (a m : Nat) (hm : 0 < m) :
    a*m < (a+1)*(m+1) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega

#print axioms tilted_mark_identity
#print axioms boundary_normalizer
#print axioms size_bias_weight_step
#print axioms mixture_transfer
#print axioms bernoulli_nat
#print axioms integrand_cross
#print axioms boundary_odds

end ConditionalGrowth66

import Std

/-! Exact scalar certificates for the contour-dominance theorem.
    No analytic contour or complex-polynomial theorem is formalized here. -/

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

-- Upper bound on exp(a/b), with Taylor terms 0..12 and a geometric tail.
def upperNum (a b : Nat) : Nat :=
  ((List.range 13).map (fun k => a^k * b^(13-k) * (fac 13 / fac k))).foldl (· + ·) 0 * (14*b-a) +
  14*b*a^13

def upperDen (a b : Nat) : Nat := fac 13 * b^13 * (14*b-a)

theorem endpoint_left : upperNum 7 5 * (99*5^2) < upperDen 7 5 * (10*(9*5^2+16*7^2)) := by decide

theorem endpoint_right : upperNum 39 20 * (99*20^2) < upperDen 39 20 * (10*(9*20^2+16*39^2)) := by decide

theorem exp_two_upper : upperNum 2 1 < 8 * upperDen 2 1 := by decide

theorem evaluation_radius : 67^2 + 30^2 < 77^2 := by decide

theorem real_prefactor : 3*9*40*20 < 9*(2*16*7*11) := by decide

theorem imag_prefactor : 3*3*8*20 < 17*(2*4*11) := by decide

theorem four_real_threshold : 9 * 4^2 * 225^3 * 10^223 < 11^223 := by decide

theorem four_quadrant_threshold : 17 * 4^2 * 225^3 * 10^230 < 11^230 := by decide

theorem step_ratio : 900 * 10^72 < 11^72 := by decide

theorem initial_ratio : 17 * 10^71 < 11^71 := by decide

theorem extend_exponent (C k t : Nat) (h : C * 10^k < 11^k) :
    C * 10^(k+t) < 11^(k+t) := by
  induction t with
  | zero => simpa using h
  | succ t ih =>
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ, ← Nat.mul_assoc]
    apply Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right ih (by decide))
    apply Nat.mul_le_mul_left
    decide

theorem uniform_quadrant_threshold (d : Nat) :
    17 * (d+1)^2 * 225^d * 10^(71+72*d) < 11^(71+72*d) := by
  induction d with
  | zero => simpa using initial_ratio
  | succ d ih =>
    have hs : (d+2)^2 ≤ 4*(d+1)^2 := by
      rw [Nat.pow_succ, Nat.pow_succ]
      have h : d+2 ≤ 2*(d+1) := by omega
      have hh := Nat.mul_le_mul h h
      simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh
    have he : 71+72*(d+1) = 71+72*d+72 := by omega
    change 17 * (d+2)^2 * 225^(d+1) * 10^(71+72*(d+1)) < 11^(71+72*(d+1))
    rw [he, Nat.pow_add 10, Nat.pow_add 11, Nat.pow_succ 225]
    calc
      17 * (d+2)^2 * (225^d * 225) * (10^(71+72*d)*10^72)
        ≤ 17 * (4*(d+1)^2) * (225^d * 225) * (10^(71+72*d)*10^72) :=
          Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs))
      _ = (17*(d+1)^2*225^d*10^(71+72*d))*(900*10^72) := by
          rw [show 900 = 4*225 by decide]
          ac_rfl
      _ < 11^(71+72*d)*11^72 := by
          exact Nat.mul_lt_mul_of_lt_of_lt ih step_ratio

theorem uniform_quadrant_region (m n : Nat) (hn : 1 ≤ n) (hm : 72*n ≤ m) :
    17 * n^2 * 225^(n-1) * 10^(m-1) < 11^(m-1) := by
  obtain ⟨d, rfl⟩ : ∃ d, n = d+1 := ⟨n-1, by omega⟩
  have he : m-1 = 71+72*d+(m-72*(d+1)) := by omega
  rw [he]
  simpa using extend_exponent (17*(d+1)^2*225^d) (71+72*d) (m-72*(d+1)) (uniform_quadrant_threshold d)

#print axioms endpoint_left
#print axioms endpoint_right
#print axioms exp_two_upper
#print axioms evaluation_radius
#print axioms real_prefactor
#print axioms imag_prefactor
#print axioms four_real_threshold
#print axioms four_quadrant_threshold
#print axioms uniform_quadrant_region

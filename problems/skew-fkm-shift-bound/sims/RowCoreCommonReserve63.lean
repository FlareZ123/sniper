import Lean

namespace RowCoreCommonReserve63

/-- The two empty-pole words have enough capacity once their coefficients
    dominate 84 K^4.  The bound M <= 7(K+1) is the sparse-term count. -/
theorem reserve_bound_of_core (K M a0 b0 : Nat)
    (hK : 33 <= K) (hM : M <= 7*(K+1))
    (ha : 84*K^4 <= a0) (hb : 84*K^4 <= b0) :
    2*M+4*M*K^3 <= a0 /\ 2*M+4*M*K^3 <= b0 := by
  have hk : K+1 <= 2*K := by omega
  have hm : M <= 14*K := by
    calc
      M <= 7*(K+1) := hM
      _ <= 7*(2*K) := Nat.mul_le_mul_left 7 hk
      _ = 14*K := by omega
  have hK3 : 1 <= K^3 := Nat.one_le_pow 3 K (by omega)
  have hsmall : 28*K <= 28*K^4 := by
    have h := Nat.mul_le_mul_right K (Nat.mul_le_mul_left 28 hK3)
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have hlarge : 4*M*K^3 <= 56*K^4 := by
    calc
      4*M*K^3 <= 4*(14*K)*K^3 := Nat.mul_le_mul_right (K^3) (Nat.mul_le_mul_left 4 hm)
      _ = 56*K^4 := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have h2 : 2*M <= 28*K := by
    calc
      2*M <= 2*(14*K) := Nat.mul_le_mul_left 2 hm
      _ = 28*K := by omega
  have htotal : 2*M+4*M*K^3 <= 84*K^4 := by
    calc
      2*M+4*M*K^3 <= 28*K+56*K^4 := Nat.add_le_add h2 hlarge
      _ <= 84*K^4 := by
        calc
          28*K+56*K^4 <= 28*K^4+56*K^4 := Nat.add_le_add_right hsmall _
          _ = 84*K^4 := by rw [← Nat.add_mul]
  exact ⟨Nat.le_trans htotal ha, Nat.le_trans htotal hb⟩

/-- The numerical margin used for the r>=s branch, after the 17-factor
    binomial lower bound.  17! is expanded to keep this file core-only. -/
theorem small_arm_margin_a (r : Nat) (hr : 34 <= r) :
    84*355687428096000*r^8 <= 1122*r^17 := by
  have hp : 34^9 <= r^9 := Nat.pow_le_pow_left hr 9
  have hc : 84*355687428096000 <= 1122*34^9 := by decide
  calc
    84*355687428096000*r^8 <= 1122*34^9*r^8 := Nat.mul_le_mul_right (r^8) hc
    _ <= 1122*r^9*r^8 := Nat.mul_le_mul_right (r^8) (Nat.mul_le_mul_left 1122 hp)
    _ = 1122*r^17 := by
      calc
        1122*r^9*r^8 = 1122*(r^9*r^8) := by simp [Nat.mul_assoc]
        _ = 1122*r^(9+8) := by rw [← Nat.pow_add]
        _ = 1122*r^17 := by rfl

/-- The second numerical margin in the r>=s branch. -/
theorem small_arm_margin_b (r : Nat) (hr : 34 <= r) :
    84*355687428096000*r^6 <= 561*r^16 := by
  have hp : 34^10 <= r^10 := Nat.pow_le_pow_left hr 10
  have hc : 84*355687428096000 <= 561*34^10 := by decide
  calc
    84*355687428096000*r^6 <= 561*34^10*r^6 := Nat.mul_le_mul_right (r^6) hc
    _ <= 561*r^10*r^6 := Nat.mul_le_mul_right (r^6) (Nat.mul_le_mul_left 561 hp)
    _ = 561*r^16 := by
      calc
        561*r^10*r^6 = 561*(r^10*r^6) := by simp [Nat.mul_assoc]
        _ = 561*r^(10+6) := by rw [← Nat.pow_add]
        _ = 561*r^16 := by rfl

/-- The numerical margin in the s>r branch, after retaining 34 binomial
    factors. -/
theorem large_arm_margin (s : Nat) (hs : 35 <= s) :
    168*295232799039604140847618609643520000000*s^5 <= s^34 := by
  have hc : 168*295232799039604140847618609643520000000 <= 35^29 := by decide
  have hsPow : 35^29 <= s^29 := Nat.pow_le_pow_left (by omega) 29
  calc
    168*295232799039604140847618609643520000000*s^5 <= 35^29*s^5 := Nat.mul_le_mul_right (s^5) hc
    _ <= s^29*s^5 := Nat.mul_le_mul_right (s^5) hsPow
    _ = s^34 := by
      calc
        s^29*s^5 = s^(29+5) := by rw [← Nat.pow_add]
        _ = s^34 := by rfl

end RowCoreCommonReserve63

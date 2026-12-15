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


/-- Capacity for the final affine remainder after flooring and repairing
    nonempty residues. Tplus/Tminus bound the positive/negative fractional
    constants, R is residual pole mass, and Z is the repair constant cost. -/
theorem affine_completion_capacity (K M a0 b0 R Tp Tm Z F : Nat)
    (hK : 2 <= K)
    (hA : 2*M+4*M*K^3 <= a0)
    (hB : 2*M+4*M*K^3 <= b0)
    (hR : R <= 2*M*K^3)
    (hTp : Tp <= 3*K*M)
    (hTm : Tm <= 3*K*M)
    (hZ : Z <= (K+1)*R) :
    R <= a0+b0+F /\ Tm+Z <= K*b0 /\ K*R+Tp <= K*a0 := by
  let x := M*K^3
  let y := M*K
  let z := K*x
  have hKsq : 1 <= K^2 := Nat.one_le_pow 2 K (by omega)
  have h2pow : 2*K^2 <= K^3 := by
    calc
      2*K^2 <= K*K^2 := Nat.mul_le_mul_right (K^2) hK
      _ = K^3 := by simp [Nat.pow_succ, Nat.mul_assoc]
  have hKpow : 1+2*K^2 <= 2*K^3 := by
    have h1 : 1+2*K^2 <= 3*K^2 := by omega
    have h2 : 3*K^2 <= 4*K^2 := by omega
    have h3 : 4*K^2 <= 2*K^3 := by
      calc
        4*K^2 = 2*(2*K^2) := by omega
        _ <= 2*K^3 := Nat.mul_le_mul_left 2 h2pow
    omega
  have hfactor : y+2*x <= 2*z := by
    have h := Nat.mul_le_mul_left (M*K) hKpow
    dsimp [x,y,z]
    simpa [Nat.mul_add, Nat.add_mul, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have hZbound : Z <= 2*z+2*x := by
    have h := Nat.mul_le_mul_left (K+1) hR
    dsimp [x,z] at h ⊢
    calc
      Z <= (K+1)*(2*M*K^3) := Nat.le_trans hZ h
      _ = 2*(K*(M*K^3))+2*(M*K^3) := by simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have hBmul : 2*y+4*z <= K*b0 := by
    have h := Nat.mul_le_mul_left K hB
    dsimp [x,y,z]
    calc
      2*(M*K)+4*(K*(M*K^3)) <= K*(2*M+4*M*K^3) := by simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ <= K*b0 := h
  have hconst : Tm+Z <= K*b0 := by
    have hsum : Tm+Z <= 3*y+2*z+2*x := by
      calc
        Tm+Z <= 3*K*M+(2*z+2*x) := Nat.add_le_add hTm hZbound
        _ = 3*y+2*z+2*x := by simp [y, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_assoc]
    have htarget : 3*y+2*z+2*x <= 2*y+4*z := by omega
    exact Nat.le_trans (Nat.le_trans hsum htarget) hBmul
  have hA4 : 4*x <= a0 := by
    have h : 4*(M*K^3) <= 2*M+4*M*K^3 := by
      calc
        4*(M*K^3) = 4*M*K^3 := by simp [Nat.mul_assoc]
        _ <= 2*M+4*M*K^3 := by omega
    dsimp [x]
    exact Nat.le_trans h hA
  have hR4 : R <= 4*x := by
    have h : 2*M*K^3 <= 4*(M*K^3) := by
      calc
        2*M*K^3 = 2*(M*K^3) := by simp [Nat.mul_assoc]
        _ <= 4*(M*K^3) := by omega
    dsimp [x]
    exact Nat.le_trans hR h
  have hA4mul : 2*y+4*z <= K*a0 := by
    have h := Nat.mul_le_mul_left K hA
    dsimp [x,y,z]
    calc
      2*(M*K)+4*(K*(M*K^3)) = K*(2*M+4*M*K^3) := by simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ <= K*a0 := h
  have hlead : K*R+Tp <= K*a0 := by
    have hsum : K*R+Tp <= 2*z+3*y := by
      calc
        K*R+Tp <= K*(2*M*K^3)+3*K*M := Nat.add_le_add (Nat.mul_le_mul_left K hR) hTp
        _ = 2*z+3*y := by simp [x,y,z, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have htarget : 2*z+3*y <= 2*y+4*z := by omega
    exact Nat.le_trans (Nat.le_trans hsum htarget) hA4mul
  have hRle : R <= a0 := Nat.le_trans hR4 hA4
  have h1 : a0 <= a0+b0 := Nat.le_add_right a0 b0
  have h2 : a0+b0 <= (a0+b0)+F := Nat.le_add_right (a0+b0) F
  exact ⟨Nat.le_trans hRle (Nat.le_trans h1 h2), hconst, hlead⟩

end RowCoreCommonReserve63

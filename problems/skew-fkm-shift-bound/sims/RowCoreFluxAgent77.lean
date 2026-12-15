import Lean

namespace RowCoreFluxAgent77

/-- Generic endpoint budget: the two local endpoint allocations have total mass at most one. -/
theorem generic_singleton_budget (c s k K : Nat)
    (hkC : k <= c) (hkS : k + 1 <= s)
    (hKS : s - 1 <= K) :
    (c-k)*(s-1-k)+k*k <= c*K := by
  have hc : c-k+k = c := by omega
  have hs : s-1-k+k = s-1 := by omega
  have h1 : (c-k)*(s-1-k)+k*k <= (c-k)*(s-1-k)+(c-k)*k+k*(s-1-k)+k*k := by omega
  have h2 : (c-k)*(s-1-k)+(c-k)*k+k*(s-1-k)+k*k = c*(s-1) := by
    calc
      _ = (c-k+k)*(s-1-k+k) := by simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
      _ = c*(s-1) := by rw [hc, hs]
  have h3 : c*(s-1) <= c*K := Nat.mul_le_mul_left c hKS
  exact Nat.le_trans h1 (Nat.le_trans (by omega) h3)

/-- Exceptional K=c-1, s<c: the endpoint allocation is bounded by the
    smaller of its two adjacent denominators. -/
theorem exceptional_singleton_budget (c s k : Nat)
    (hc : 33 <= c) (hsc : s < c) (hk : k + 1 <= s) :
    (c-k)*(s-1-k)+k*k <= c*(c-1)-2*k-2 := by
  let x := c-k-2
  have hx : c = k+x+2 := by dsimp [x]; omega
  have hkx : k + 1 <= s := hk
  have hbx : s-1-k <= x := by dsimp [x]; omega
  have hAx : (c-k)*(s-1-k) <= (x+2)*x := by
    have h1 : c-k = x+2 := by dsimp [x]; omega
    rw [h1]
    exact Nat.mul_le_mul_left (x+2) hbx
  have hbase : (x+2)*x+k*k <= c*(c-1)-2*k-2 := by
    rw [hx]
    grind
  omega

/-- Cross-multiplied form of the exceptional singleton budget. -/
theorem exceptional_cross_budget (c s k : Nat)
    (hc : 33 <= c) (hsc : s < c) (hk : k + 1 <= s) :
    (c-k)*(s-1-k) * (c*(c-1)-2*k+2) + k*k * (c*(c-1)-2*k-2)
      <= (c*(c-1)-2*k-2) * (c*(c-1)-2*k+2) := by
  have hsum := exceptional_singleton_budget c s k hc hsc hk
  have hL : c*(c-1)-2*k-2 <= c*(c-1)-2*k+2 := by omega
  have hmul := Nat.mul_le_mul_right (c*(c-1)-2*k+2) hsum
  have hv := Nat.mul_le_mul_left (k*k) hL
  have hmove1 : (c-k)*(s-1-k) * (c*(c-1)-2*k+2) + k*k * (c*(c-1)-2*k-2)
      <= (c-k)*(s-1-k) * (c*(c-1)-2*k+2) + k*k * (c*(c-1)-2*k+2) := by
    exact Nat.add_le_add_left hv _
  have hmove2 : (c-k)*(s-1-k) * (c*(c-1)-2*k+2) + k*k * (c*(c-1)-2*k+2)
      = ((c-k)*(s-1-k)+k*k) * (c*(c-1)-2*k+2) := by grind
  omega

/-- A reusable denominator comparison: if A+k^2 is at most L-2,
    then the exceptional adjacent-denominator sum is at most one. -/
theorem cross_budget_of_sum (A k L : Nat)
    (hsum : A+k*k <= L-2) :
    A*(L+2)+k*k*(L-2) <= (L-2)*(L+2) := by
  have hL : L-2 <= L+2 := by omega
  have hv := Nat.mul_le_mul_left (k*k) hL
  have hmove1 : A*(L+2)+k*k*(L-2) <= A*(L+2)+k*k*(L+2) := by exact Nat.add_le_add_left hv _
  have hmove2 : A*(L+2)+k*k*(L+2) = (A+k*k)*(L+2) := by grind
  have hmul := Nat.mul_le_mul_right (L+2) hsum
  omega

/-- For the s=c exceptional branch, all unpatched interior indices
    2 <= k <= c-3 satisfy the same adjacent-denominator budget. -/
theorem exceptional_s_eq_c_interior_budget (c k : Nat)
    (hc : 33 <= c) (hk0 : 2 <= k) (hk1 : k+3 <= c) :
    (c-k)*(c-1-k)*(c*(c-1)-2*k+2) + k*k*(c*(c-1)-2*k-2)
      <= (c*(c-1)-2*k-2)*(c*(c-1)-2*k+2) := by
  let x := c-k-3
  have hx : c = k+x+3 := by dsimp [x]; omega
  have hck : c-k=x+3 := by omega
  have hck1 : c-1-k=x+2 := by omega
  have hcm1 : c-1=k+x+2 := by omega
  have hsum : (c-k)*(c-1-k)+k*k <= c*(c-1)-2*k-2 := by
    have hprod : 2 <= k*(2*x+3) := by
      have hk1' : 1 <= k := by omega
      have hfactor : 2 <= 2*x+3 := by omega
      exact Nat.mul_le_mul hk1' hfactor
    have hineq : (x+3)*(x+2)+k*k+2*k+2 <= (k+x+3)*(k+x+2) := by grind
    have hsum' : (x+3)*(x+2)+k*k <= (k+x+3)*(k+x+2)-2*k-2 := by omega
    calc
      (c-k)*(c-1-k)+k*k = (x+3)*(x+2)+k*k := by rw [hck,hck1]
      _ <= (k+x+3)*(k+x+2)-2*k-2 := hsum'
      _ = c*(c-1)-2*k-2 := by rw [← hx, ← hcm1]
  exact cross_budget_of_sum _ _ _ hsum

/-- Cross-multiplied budget at the left exceptional patch (k=1). -/
theorem exceptional_s_eq_c_left_patch_budget (c : Nat) (hc : 33 <= c) :
    (c-1)*(c-2)*(c*(c-1))^2 + (c*(c-1)-4)*(c*(c-1)) + 2*(c*(c-1)-4)
      <= (c*(c-1)-4)*(c*(c-1))^2 := by
  let K := c-1
  let M := c*K
  let A := (c-1)*(c-2)
  have hK : 3 <= K := by dsimp [K]; omega
  have hcm1 : 1 <= c-1 := by omega
  have hM : 2 <= M := by
    change 2 <= c*(c-1)
    have hc2 : 2 <= c := by omega
    have hmul : 2*1 <= c*(c-1) := Nat.mul_le_mul hc2 hcm1
    omega
  have hA : A+2*K=M := by
    dsimp [A,M,K]
    calc
      (c-1)*(c-2)+2*(c-1) = (c-1)*(c-2+2) := by rw [Nat.mul_comm 2 (c-1), ← Nat.mul_add]
      _ = (c-1)*c := by rw [show c-2+2=c by omega]
      _ = c*(c-1) := Nat.mul_comm _ _
  have h2K : 6 <= 2*K := Nat.mul_le_mul_left 2 hK
  have hAplus : A+6 <= M := by
    calc
      A+6 <= A+2*K := Nat.add_le_add_left h2K _
      _ = M := hA
  have hA' : A+2 <= M-4 := by omega
  have hmul : (A+2)*M*M <= (M-4)*M*M := by
    have h := Nat.mul_le_mul_right (M*M) hA'
    simpa [Nat.mul_assoc] using h
  have h1 : M-4 <= M := by omega
  have h2 : M+2 <= 2*M := by omega
  have hprod : (M-4)*(M+2) <= 2*M*M := by
    have h := Nat.mul_le_mul h1 h2
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have hmain : A*M*M+2*M*M <= (M-4)*M*M := by
    have heq : A*M*M+2*M*M=(A+2)*M*M := by grind
    rw [heq]
    exact hmul
  have hsum : A*M*M+(M-4)*(M+2) <= (M-4)*M*M := by
    calc
      A*M*M+(M-4)*(M+2) <= A*M*M+2*M*M := Nat.add_le_add_left hprod _
      _ <= (M-4)*M*M := hmain
  have hsplit : (M-4)*M+2*(M-4)=(M-4)*(M+2) := by grind
  rw [← hsplit] at hsum
  simpa [A,M,K,Nat.pow_succ,Nat.pow_zero,Nat.mul_assoc,Nat.mul_add,Nat.add_mul,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hsum

/-- Cross-multiplied budget at the right exceptional patch (k=K-1). -/
theorem exceptional_s_eq_c_right_patch_budget (K : Nat) (hK : 32 <= K) :
    2*(K*K+K-2)*(K*K-K+4) + (K-1)*(K-1)*(K*K*K*(K-1))
      <= (K*K*K*(K-1))*(K*K-K+4) := by
  let x := K-2
  let Du := K*K*K*(K-1)
  let Mv := K*K-K+4
  let un := 2*(K*K+K-2)
  let vn := (K-1)*(K-1)
  have hx : K=x+2 := by dsimp [x]; omega
  have hK1 : 1 <= K := by omega
  have hKsq : K <= K*K := by
    calc
      K = K*1 := by omega
      _ <= K*K := Nat.mul_le_mul_left K hK1
  have hsumK : K*K+K <= K*K+K*K := Nat.add_le_add_left hKsq _
  have hU' : K*K+K-2 <= K*K+K*K := Nat.le_trans (Nat.sub_le _ _) hsumK
  have hU : un <= 4*K*K := by
    dsimp [un]
    have h := Nat.mul_le_mul_left 2 hU'
    calc
      2*(K*K+K-2) <= 2*(K*K+K*K) := h
      _ = 2*(K*K)+2*(K*K) := by rw [Nat.mul_add]
      _ = 4*K*K := by grind
  have hKsub : K-1=x+1 := by omega
  have hMv : Mv=x*x+3*x+6 := by
    dsimp [Mv]
    rw [hx]
    grind
  have hxx : 4 <= x*x := by
    have h := Nat.mul_le_mul (show 2 <= x by omega) (show 2 <= x by omega)
    simpa using h
  have hterm : 16 <= 4*(x*x) := Nat.mul_le_mul_left 4 hxx
  have hpoly : 14 <= x*x*x+4*x*x+5*x := by omega
  have hfactor : 4*(x*x+3*x+6)+(x*x*x+4*x*x+5*x)
      = (x+2)*(x+1)*(x+5)+14 := by grind
  have hbaseX : 4*(x*x+3*x+6) <= (x+2)*(x+1)*(x+5) := by
    have htmp : 4*(x*x+3*x+6)+14 <= 4*(x*x+3*x+6)+(x*x*x+4*x*x+5*x) := Nat.add_le_add_left hpoly _
    rw [hfactor] at htmp
    omega
  have hbase : 4*Mv <= K*(K-1)*(K+3) := by
    calc
      4*Mv = 4*(x*x+3*x+6) := by rw [hMv]
      _ <= (x+2)*(x+1)*(x+5) := hbaseX
      _ = K*(K-1)*(K+3) := by rw [hx]; grind
  have hbase' : un*Mv <= Du*(K+3) := by
    calc
      un*Mv <= (4*K*K)*Mv := Nat.mul_le_mul_right Mv hU
      _ <= Du*(K+3) := by
        have h := Nat.mul_le_mul_left (K*K) hbase
        dsimp [Du]
        simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h
  have hsplit : Mv=vn+(K+3) := by
    dsimp [Mv,vn]
    rw [hKsub]
    grind
  have hfinal : un*Mv+vn*Du <= Du*Mv := by
    calc
      un*Mv+vn*Du <= Du*(K+3)+vn*Du := Nat.add_le_add_right hbase' _
      _ = Du*Mv := by rw [hsplit]; grind
  simpa [Du,Mv,un,vn,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hfinal


/-- Cleared-denominator middle cancellation at the left s=c patch edge. -/
theorem left_patch_middle_numerator (c : Nat) (hc : 3 <= c) :
    (c*(c-1)-2) + (c*(c-1)+2) = 2*c*(c-1) := by omega

/-- Cleared-denominator middle cancellation at the right s=c patch edge. -/
theorem right_patch_middle_numerator (K : Nat) (hK : 2 <= K) :
    K*K+(K-2)+(K*K-K+2) = 2*K*K := by omega

/-- Scalar inequality used after the singleton mass-ratio estimate. -/
theorem singleton_ratio_scalar_bound (K : Nat) (hK : 32 <= K) :
    2*(K+1)*(K+1) <= 3*K*(K-1) := by
  have hK7 : 1 <= K-7 := by omega
  have hmul : K <= K*(K-7) := by
    calc
      K = K*1 := by omega
      _ <= K*(K-7) := Nat.mul_le_mul_left K hK7
  have hprod : 2 <= K*(K-7) := by omega
  have hiden : 2*(K+1)*(K+1)+K*(K-7) = 3*K*(K-1)+2 := by grind
  omega

/-- Scalar inequality used after the adjacent-pair constant-coefficient estimate. -/
theorem pair_ratio_scalar_bound (K : Nat) (hK : 32 <= K) :
    4*(K+1)*(K+1) <= 3*(2*K+1)*(K-1) := by
  have hK6 : 1 <= K-6 := by omega
  have h2K : 1 <= 2*K+1 := by omega
  have hprod : 1 <= (K-6)*(2*K+1) := by
    have h := Nat.mul_le_mul hK6 h2K
    simpa using h
  have hiden : 4*(K+1)*(K+1)+(K-6)*(2*K+1)
      = 3*(2*K+1)*(K-1)+1 := by grind
  omega

/-- Scalar inequality used for the adjacent-pair quadratic coefficient. -/
theorem pair_quadratic_scalar_bound (K : Nat) (hK : 32 <= K) :
    4*(K+1) <= 3*(2*K+1) := by omega

/-- The mass-ratio denominator dominates the factor needed for the singleton comparison. -/
theorem singleton_mass_ratio_denominator_bound (K x k m : Nat)
    (hK : 32 <= K) (hkx : k+x=K) (hk : 1 <= k) (hm : m <= x) :
    2*K*K*(K-1) <= (x+1)*(K*K-K+2*x+2)*(2*K-x-m) := by
  have hKsub : K*(K-1)=K*K-K := by
    rw [Nat.mul_sub_left_distrib]
    simp
  have hM : K*(K-1) <= K*K-K+2*x+2 := by
    rw [← hKsub]
    omega
  have hA : 2*k <= 2*K-x-m := by
    rw [← hkx]
    omega
  have hxle : x <= x*k := by
    calc
      x = x*1 := by omega
      _ <= x*k := Nat.mul_le_mul_left x hk
  have hprod : K <= k*(x+1) := by
    rw [← hkx, Nat.mul_add]
    have hxle' : x <= k*x := by simpa [Nat.mul_comm] using hxle
    omega
  have hbig := Nat.mul_le_mul_left (2*K*(K-1)) hprod
  have hbig' : 2*K*K*(K-1) <= (x+1)*(K*(K-1))*(2*k) := by
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hbig
  have hprod2 := Nat.mul_le_mul hM hA
  have hprod3 := Nat.mul_le_mul_left (x+1) hprod2
  have hprod4 : (x+1)*(K*(K-1))*(2*k)
      <= (x+1)*(K*K-K+2*x+2)*(2*K-x-m) := by
    simpa [Nat.mul_assoc] using hprod3
  exact Nat.le_trans hbig' hprod4

/-- Lower bound on the pair-edge denominator in the common-support regime. -/
theorem pair_weight_denominator_bound (K k s : Nat)
    (hk : k+2 <= K) (hs : k+2 <= s) :
    2*K+1 <= (K+s+1)*(K-k) := by
  have hden : K+k+2 <= K+s+1 := by omega
  have hmul := Nat.mul_le_mul_right (K-k) hden
  have hfactor : (K+k+2)*(K-k)
      = 2*K+1+(K-k-1)*(K+k+1) := by grind
  have hbase : 2*K+1 <= (K+k+2)*(K-k) := by omega
  exact Nat.le_trans hbase (by simpa using hmul)

end RowCoreFluxAgent77

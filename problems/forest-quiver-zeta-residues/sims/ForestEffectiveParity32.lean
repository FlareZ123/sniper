import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

-- The arbitrary odd-inner real transfer is proved in the preceding note.
-- Here are the exact scalar inequalities for the parity/ratio extension.
theorem proportional_range (q m f N : Int) (hq : 3 ≤ q) (hm : m ≤ 5*q)
    (hf : 2*q+3 ≤ f) (hN : 56*f-q-m+1 ≤ N) :
    106*q+169 ≤ N ∧ q+m < N ∧ 2*m+2*q-2 ≤ N ∧ 2*q+m ≤ N ∧ q+3+m+4 ≤ N := by omega

theorem proportional_K (q m f N D : Int) (hq : 3 ≤ q) (hm : m ≤ 5*q)
    (hf : 2*q+3 ≤ f) (hN : 56*f-q-m+1 ≤ N) (hD : D ≤ q+m-1) :
    3*q+m+3+(f+2*q)*D-(2*q-1)*N ≤ -2153 := by
  have a : 0 ≤ 1338*(q-3) := by omega
  have b : 0 ≤ 188*(q-3)*(q-3) := Int.mul_nonneg (by omega) (by omega)
  have c : 0 ≤ (6*q+3)*(5*q-m) := Int.mul_nonneg (by omega) (by omega)
  have e : 0 ≤ (111*q-m-55)*(f-2*q-3) := Int.mul_nonneg (by omega) (by omega)
  have g : 0 ≤ (2*q-1)*(N-(56*f-q-m+1)) := Int.mul_nonneg (by omega) (by omega)
  have h : 0 ≤ (f+2*q)*(q+m-1-D) := Int.mul_nonneg (by omega) (by omega)
  have he : 3*q+m+3+(f+2*q)*D-(2*q-1)*N =
      -2153-1338*(q-3)-188*(q-3)*(q-3)-(6*q+3)*(5*q-m)-
      (111*q-m-55)*(f-2*q-3)-(2*q-1)*(N-(56*f-q-m+1))-(f+2*q)*(q+m-1-D) := by grind
  omega

theorem proportional_G (q m f N k : Int) (hq : 3 ≤ q) (hm : m ≤ 5*q)
    (hf : 2*q+3 ≤ f) (hN : 56*f-q-m+1 ≤ N) (hk : k ≤ q) :
    (f+2*q+1)*k+2-(2*q-1)*N ≤ -2385 := by
  have a : 0 ≤ 1476*(q-3) := by omega
  have b : 0 ≤ 208*(q-3)*(q-3) := Int.mul_nonneg (by omega) (by omega)
  have c : 0 ≤ (2*q-1)*(5*q-m) := Int.mul_nonneg (by omega) (by omega)
  have e : 0 ≤ (111*q-56)*(f-2*q-3) := Int.mul_nonneg (by omega) (by omega)
  have g : 0 ≤ (2*q-1)*(N-(56*f-q-m+1)) := Int.mul_nonneg (by omega) (by omega)
  have h : 0 ≤ (f+2*q+1)*(q-k) := Int.mul_nonneg (by omega) (by omega)
  have he : (f+2*q+1)*k+2-(2*q-1)*N =
      -2385-1476*(q-3)-208*(q-3)*(q-3)-(2*q-1)*(5*q-m)-
      (111*q-56)*(f-2*q-3)-(2*q-1)*(N-(56*f-q-m+1))-(f+2*q+1)*(q-k) := by grind
  omega

theorem residual_effective_range (L R Q : Nat) (hq : 3 ≤ Q) (hL : 118 ≤ L) (hR : 118 ≤ R)
    (hLQ : 5*Q < L) (hRQ : 5*Q < R) : 3*Q+2 ≤ R ∧ 80 ≤ R-Q+1 ∧ 4 ≤ L := by omega

theorem short_regular_bound : 8*(32:Nat) < 343 := by decide

theorem long_regular_bound : (192:Nat) < 253 ∧ 8*6 < 64 := by decide

theorem smaller_A_K_bound : (9:Nat)^4 > 16*4^4 := by decide

theorem single_balanced_ratio : (50:Nat)^2 < 32*9^2 ∧ 63^2*41^3 = 273547449 ∧ 2048*50^3 = 256000000 := by decide

theorem single_balanced_bound : 3*(273547449:Nat)^24 > 8*(256000000:Nat)^24 := by decide

theorem effective_balanced_bound : (19683:Nat)^20 > 16*16384^20 := by decide

theorem opposite_balanced_bound : 2*(27:Nat)^2 > 8*8^2 := by decide

#print axioms proportional_range
#print axioms proportional_K
#print axioms proportional_G
#print axioms residual_effective_range
#print axioms short_regular_bound
#print axioms long_regular_bound
#print axioms smaller_A_K_bound
#print axioms single_balanced_ratio
#print axioms single_balanced_bound
#print axioms effective_balanced_bound
#print axioms opposite_balanced_bound

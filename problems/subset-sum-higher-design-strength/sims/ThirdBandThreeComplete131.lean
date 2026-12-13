import Std

namespace ThirdBandThreeComplete131

def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

-- The exact numerical base of the monotone unbounded Vandermonde inequality.
theorem order3_vandermonde_base :
    20 * (5:Nat)^20 * fact 20 < 2^20 * 111^14 := by decide

theorem proper_vandermonde_small : 43 * 96 < (111:Nat)^2 := by decide

theorem proper_vandermonde_large : 3 * 7680 < (111:Nat)^3 := by decide

-- Numerators in the b=0 order-three signal cannot vanish.
theorem order3_parity (M L : Int) (hm : M % 2 = 1) :
    Not (M-6*L-2 = 0) /\ Not (M-2*L-2 = 0) := by
  constructor <;> omega

theorem order3_first_negative (M L : Int) (hl : 1 <= L) (hm : 2*L+1 <= M) :
    6*L-5*M+4 < 0 := by omega

theorem order3_last_positive (M L : Int) (hl : 3 <= L) (hm : 2*L+1 <= M) :
    0 < 2*M-3*L-4 := by omega

-- Cofactor three, L=3: 36 times the strict gap.
theorem cofactor3_L3 (N : Nat) (h : 37 <= N) :
    459*N < 17*N*N+54 := by
  have h1 : 459 <= 17*N := by omega
  have h2 := Nat.mul_le_mul_right N h1
  omega

-- Cofactor three, L=4: 3 times the lower bound on the strict gap.
theorem cofactor3_L4 (N : Nat) (h : 37 <= N) :
    8*N*N+27*N < 2*N*N*N := by
  have h1 : 10 <= 2*N := by omega
  have h2 := Nat.mul_le_mul_right N h1
  have h3 : 8*N+28 <= 2*N*N := by omega
  have h4 := Nat.mul_le_mul_right N h3
  rw [Nat.add_mul] at h4
  omega

-- Top powers of three, d>=9, or d=3 and u=2.
theorem top_large_d (N : Nat) (h : 37 <= N) : 162 < 5*N-18 := by omega

theorem top_u2 (N : Nat) (h : 37 <= N) : 27 < N-6 := by omega

-- Rank-one D=9, u=1: the binomial lower bound is >9+4/3.
theorem top_d9_rank1 (N : Nat) (h : 37 <= N) :
    248*N < (N-2)*(N-3)*(N-4) := by
  have ha : 35*34 <= (N-2)*(N-3) := Nat.mul_le_mul (by omega) (by omega)
  have hb : N <= 2*(N-4) := by omega
  have hc := Nat.mul_le_mul ha hb
  have he : (N-2)*(N-3)*(2*(N-4)) = 2*((N-2)*(N-3)*(N-4)) := by ac_rfl
  rw [he] at hc
  omega

-- Positive top weight A>3, with all denominators cleared.
theorem top_weight (N : Nat) (h : 37 <= N) : 12*N < N*N+5 := by
  have h1 : 12 <= N := by omega
  have h2 := Nat.mul_le_mul_right N h1
  omega

-- Exclude the endpoint r=p using both m=9 and m>=15 margins.
theorem endpoint_m9 (p : Nat) (h : 5 <= p) : 7*p+82 < 5*p*p := by
  have h1 : 25 <= 5*p := by omega
  have h2 := Nat.mul_le_mul_right p h1
  omega

theorem endpoint_m15 (p : Nat) (h : 5 <= p) : 106 < 17*p*p+65*p := by omega

-- The two coset-mass inequalities for all k>=100.
theorem coset_small_D (k : Nat) (h : 100 <= k) : 74*k+82 < 5*k*k := by
  have h1 : 500 <= 5*k := by omega
  have h2 := Nat.mul_le_mul_right k h1
  omega

theorem coset_large_D (k : Nat) (h : 100 <= k) : 157*k+121 < 2*k*k := by
  have h1 : 200 <= 2*k := by omega
  have h2 := Nat.mul_le_mul_right k h1
  omega

-- Final exact outside-coset upper bounds for the only finite B-survivors.
theorem finite_coset_margins : 6*25 < 1866 /\ 6*29 < 2640 := by decide

#print axioms order3_vandermonde_base
#print axioms proper_vandermonde_small
#print axioms proper_vandermonde_large
#print axioms order3_parity
#print axioms order3_first_negative
#print axioms order3_last_positive
#print axioms cofactor3_L3
#print axioms cofactor3_L4
#print axioms top_large_d
#print axioms top_u2
#print axioms top_d9_rank1
#print axioms top_weight
#print axioms endpoint_m9
#print axioms endpoint_m15
#print axioms coset_small_D
#print axioms coset_large_D
#print axioms finite_coset_margins
end ThirdBandThreeComplete131

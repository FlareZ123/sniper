import Std
namespace WalshPacking30

/- Arithmetic of the double-minimum-weight obstruction.  The geometric
   packing and interpolation arguments supplying these hypotheses are
   in the accompanying manuscript. All quantities are integer counts. -/
theorem evenLarge (t big small N : Int)
    (ht : 16 ≤ t) (hN : 1 ≤ N) (hn : N ≤ 2*t-3)
    (hb : 4*big ≤ t*t) (hs : 4*small ≤ t)
    (hp : t*t-1 ≤ big+(N-1)*small) : False := by
  have e1 : (N-1)*(4*small) = 4*((N-1)*small) := by
    simp [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have h4 := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ N-1 by omega)
  rw [e1] at h4
  have h5 : (2*t)*t = 2*(t*t) := by simp [Int.mul_assoc]
  have h6 := Int.mul_le_mul_of_nonneg_right (show N-1 ≤ 2*t by omega) (show 0 ≤ t by omega)
  rw [h5] at h6
  have h7 : 16*t ≤ t*t := Int.mul_le_mul_of_nonneg_right ht (by omega)
  omega

theorem oddSmall (t big small N : Int)
    (ht : 8 ≤ t) (hN : 1 ≤ N) (hn : N ≤ 2*t-3)
    (hb : big ≤ 2*t-1) (hs : 2*small ≤ t-2)
    (hp : t*t-1 ≤ big+(N-1)*small) : False := by
  have h1 := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ N-1 by omega)
  have e1 : (N-1)*(2*small) = 2*((N-1)*small) := by
    simp [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  rw [e1] at h1
  have h2 := Int.mul_le_mul_of_nonneg_right (show N-1 ≤ 2*t-4 by omega) (show 0 ≤ t-2 by omega)
  have e2 : (2*t-4)*(t-2) = 2*(t*t)-8*t+8 := by
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_assoc]
    have et : t*2 = 2*t := Int.mul_comm _ _
    rw [et]
    omega
  rw [e2] at h2
  omega

theorem fourCase (x : Int) (hx : x ≤ 13)
    (hp : 255 ≤ 15*x+3*(29-x)) : False := by omega

theorem generalEven (t x small N : Int) (ht : 64 ≤ t)
    (hN : N = 2*t-3) (hx0 : 0 ≤ N-x)
    (hx : 3*x ≤ 2*t+6) (hs : 4*small ≤ t-4)
    (hp : t*t-1 ≤ x*(t-1)+(N-x)*small) : False := by
  have h1 := Int.mul_le_mul_of_nonneg_left hs hx0
  have e1 : (N-x)*(4*small) = 4*((N-x)*small) := by
    simp [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  rw [e1] at h1
  have h2 := Int.mul_le_mul_of_nonneg_right hx (show 0 ≤ t by omega)
  have e2 : (3*x)*t = 3*(x*t) := by simp [Int.mul_assoc]
  have e3 : (2*t+6)*t = 2*(t*t)+6*t := by simp [Int.add_mul,Int.mul_assoc]
  rw [e2,e3] at h2
  have e4 : (N-x)*(t-4) = N*t-x*t-4*N+4*x := by
    simp only [Int.sub_mul, Int.mul_sub]
    have eN : N*4 = 4*N := Int.mul_comm _ _
    have ex : x*4 = 4*x := Int.mul_comm _ _
    rw [eN,ex]
    omega
  rw [e4] at h1
  have e5 : N*t = 2*(t*t)-3*t := by rw [hN, Int.sub_mul, Int.mul_assoc]
  have e6 : x*(t-1) = x*t-x := by simp [Int.mul_sub]
  rw [e5] at h1
  rw [e6] at hp
  omega

/- Central binomial ratio monotonicity, with the combinatorial recurrence
   C(2k+2,k+1)*(k+1) = 2*(2k+1)*C(2k,k) supplied explicitly. -/
theorem ratioStep (k c c' t : Nat)
    (hk : 0 < k+1) (hc : 3*c ≤ t)
    (hrec : c'*(k+1) = 2*(2*k+1)*c) : 3*c' ≤ 4*t := by
  have h1 := Nat.mul_le_mul_left (2*(2*k+1)) hc
  have h2 : 2*(2*k+1) ≤ 4*(k+1) := by omega
  have h3 := Nat.mul_le_mul_right t h2
  have e1 : 2*(2*k+1)*(3*c) = 3*(c'*(k+1)) := by
    rw [hrec]
    simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
  rw [e1] at h1
  have e2 : 4*(k+1)*t = (4*t)*(k+1) := by
    simp [Nat.mul_left_comm,Nat.mul_comm]
  rw [e2] at h3
  have h4 : (3*c')*(k+1) ≤ (4*t)*(k+1) := by
    rw [Nat.mul_assoc]
    exact Nat.le_trans h1 h3
  exact Nat.le_of_mul_le_mul_right h4 hk

end WalshPacking30
#print axioms WalshPacking30.evenLarge
#print axioms WalshPacking30.oddSmall
#print axioms WalshPacking30.fourCase
#print axioms WalshPacking30.generalEven
#print axioms WalshPacking30.ratioStep

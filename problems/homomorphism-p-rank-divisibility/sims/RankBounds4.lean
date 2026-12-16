import Std

namespace RankBounds4

-- The integer scalar reductions used in the Fourier lower bound.
theorem lower_twice (a c t d N : Nat)
    (_hcentral : a*c ≤ N) (hfourier : a*t + 2*a*c ≤ 2*N + 2*d*c) :
    a*t ≤ 2*N + 2*d*c := by
  omega

theorem coarse_uniform (a c t d N : Nat)
    (hcentral : a*c ≤ N) (hfourier : a*t + 2*a*c ≤ 2*N + 2*d*c) :
    a*a*(t+c) ≤ (3*a+2*d)*N := by
  have h1 : a*t ≤ 2*N + 2*d*c := lower_twice a c t d N hcentral hfourier
  have h2 := Nat.mul_le_mul_left a h1
  have h3 := Nat.mul_le_mul_left (2*d) hcentral
  have h4 := Nat.mul_le_mul_left a hcentral
  have id1 : a*(a*t) = a*a*t := by simp [Nat.mul_assoc]
  have id2 : a*(2*N + 2*d*c) = 2*a*N + 2*d*(a*c) := by
    simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have id3 : a*(a*c) = a*a*c := by simp [Nat.mul_assoc]
  have id4 : a*a*(t+c) = a*a*t + a*a*c := Nat.mul_add ..
  have id5 : (3*a+2*d)*N = 3*a*N + (2*d)*N := Nat.add_mul ..
  have id6 : 3*a*N = 2*a*N+a*N := by
    rw [show 3*a = 2*a+a by omega, Nat.add_mul]
  rw [id1,id2] at h2
  rw [id3] at h4
  rw [id4,id5,id6]
  omega

-- Exact scalar gap in the small-rank target union bound.
theorem small_isotropic_gap (n : Nat) (hn : 0 < n) :
    (2*n+2)*(n*n) < n*((2*n+2)*(2*n+1)/2) := by
  have hhalf : (2*n+2)*(2*n+1)/2 = (n+1)*(2*n+1) := by
    rw [show 2*n+2 = 2*(n+1) by omega]
    rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide : 0 < 2)]
  rw [hhalf]
  have hpos : 0 < n*(n+1) := Nat.mul_pos hn (by omega)
  have hdiff : n*((n+1)*(2*n+1)) = (2*n+2)*(n*n) + n*(n+1) := by
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  omega

theorem isotropic_dim_bound (n k : Nat) (_hn : 3 ≤ n) (hk : k < 2*n+2) :
    n+k ≤ 3*n+1 := by omega

theorem rank_exponent (a r m : Nat) (hr : r ≤ a) :
    a*m ≤ (2*a-r)*m ∧ (2*a-r)*m ≤ 2*a*m := by
  constructor
  · apply Nat.mul_le_mul_right; omega
  · apply Nat.mul_le_mul_right; omega

theorem edge_gap (a R r m : Nat) (hr : r < R) (hR : R ≤ a) :
    (2*a-R)*m + m ≤ (2*a-r)*m := by
  rw [show (2*a-R)*m + m = (2*a-R+1)*m by simp [Nat.add_mul]]
  apply Nat.mul_le_mul_right
  omega

theorem normalized_lower (a d t : Nat) (_ha : 0 < a) :
    t ≤ (d+1)*max 1 (t-d) := by
  by_cases h : t ≤ d+1
  · exact Nat.le_trans h (by
      have hm : 1 ≤ max 1 (t-d) := Nat.le_max_left ..
      simpa using Nat.mul_le_mul_left (d+1) hm)
  · have htd : 1 ≤ t-d := by omega
    have heq : t = (t-d)+d := by omega
    have hmul := Nat.mul_le_mul_left d htd
    rw [Nat.mul_one] at hmul
    rw [Nat.max_eq_right htd, Nat.add_mul, Nat.one_mul]
    omega

#print axioms lower_twice
#print axioms coarse_uniform
#print axioms small_isotropic_gap
#print axioms isotropic_dim_bound
#print axioms rank_exponent
#print axioms edge_gap
#print axioms normalized_lower

end RankBounds4

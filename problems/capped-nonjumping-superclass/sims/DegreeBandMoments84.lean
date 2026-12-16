import Std

namespace DegreeBandMoments84

/-- Integer-cleared conditional mean shift after forcing definers and excluding blockers. -/
theorem mean_shift (a b u k v : Int) :
    b*u + a*v - a*(u+k+v) = (b-a)*u - a*k := by
  simp [Int.mul_add, Int.sub_mul]
  omega

/-- The two sources of bias, forced-positive and forbidden-positive, have opposite signs. -/
theorem mean_error (a b u k K v : Int)
    (ha : 0 ≤ a) (hab : a ≤ b) (hu : 0 ≤ u) (hu4 : u ≤ 4)
    (hk : 0 ≤ k) (hkK : k ≤ K) :
    -(4*b+a*K) ≤ b*u + a*v - a*(u+k+v) ∧
      b*u + a*v - a*(u+k+v) ≤ 4*b+a*K := by
  rw [mean_shift]
  have hb : 0 ≤ b := by omega
  have h1 := Int.mul_nonneg (show 0 ≤ b-a by omega) hu
  have h2 := Int.mul_nonneg ha hk
  have h3 := Int.mul_le_mul_of_nonneg_left hkK ha
  have h4 := Int.mul_le_mul_of_nonneg_left hu4 (show 0 ≤ b-a by omega)
  have h5 : 0 ≤ a*K := by exact Int.mul_nonneg ha (by omega)
  have h6 : (b-a)*4 ≤ 4*b := by
    rw [Int.sub_mul]
    have he : a*4 = 4*a := Int.mul_comm a 4
    have hb4 : b*4 = 4*b := Int.mul_comm b 4
    omega
  omega

/-- A Bernoulli variance cleared by the squared denominator. -/
theorem variance_bound (a b v q : Int)
    (ha : 0 ≤ a) (hab : a ≤ b) (hv : 0 ≤ v) (hvq : v ≤ q) :
    v*a*(b-a) ≤ q*a*b := by
  have hvA := Int.mul_nonneg hv ha
  have h1 := Int.mul_le_mul_of_nonneg_left (show b-a ≤ b by omega) hvA
  have h2 := Int.mul_le_mul_of_nonneg_right hvq ha
  have h3 := Int.mul_le_mul_of_nonneg_right h2 (show 0 ≤ b by omega)
  omega

/-- Cross-multiplied probability at sampling a/b versus a/(2b).
    The remaining exponential improvement comes from the blocker ratio. -/
theorem thinning_factor (a b d k : Nat) (hab : a ≤ b) :
    2^(d+k) * a^d * (b-a)^k ≤ 2^d * a^d * (2*b-a)^k := by
  have hbase : 2*(b-a) ≤ 2*b-a := by omega
  have hp := Nat.pow_le_pow_left hbase k
  calc
    2^(d+k) * a^d * (b-a)^k = 2^d * a^d * (2*(b-a))^k := by
      simp [Nat.pow_add, Nat.mul_pow, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ ≤ _ := Nat.mul_le_mul_left _ hp

/-- Depth of each of the three locally affected gaps at a crossing. -/
theorem gap_depth (h j : Nat) (hj : j ≤ 2) :
    h ≤ h+j ∧ h+j ≤ h+2 := by omega

/-- A representative's full-degree band survives a bounded sampling bias
    and a bounded fluctuation, with integer-cleared endpoints. -/
theorem band_transfer (a lo hi d mu z B e f : Int)
    (ha : 0 ≤ a) (hlo : lo ≤ d) (hhi : d ≤ hi)
    (hmlo : a*d-e ≤ mu) (hmhi : mu ≤ a*d+e)
    (hzlo : mu-f ≤ B*z) (hzhi : B*z ≤ mu+f) :
    a*lo-e-f ≤ B*z ∧ B*z ≤ a*hi+e+f := by
  have h1 := Int.mul_le_mul_of_nonneg_left hlo ha
  have h2 := Int.mul_le_mul_of_nonneg_left hhi ha
  omega

#print axioms mean_shift
#print axioms mean_error
#print axioms variance_bound
#print axioms thinning_factor
#print axioms gap_depth
#print axioms band_transfer

end DegreeBandMoments84

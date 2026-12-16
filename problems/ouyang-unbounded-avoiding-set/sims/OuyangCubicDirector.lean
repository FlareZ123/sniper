import Std

namespace OuyangCubicDirector

/-- Integer scalar core of the Pollard argument. `m` is half the number
    of distinct nonzero ordered differences of the missing-sum set. -/
theorem cutoff (k a b p d c m : Int)
    (hk : 2 ≤ k) (hd : 1 ≤ d) (hab : a ≤ b)
    (hdef : d = a+b-p) (hcap : k*d ≤ a)
    (hc : c = min a (p-a)) (hM : 2*m = k*(k-1))
    (hsidon : 2*m ≤ p-1)
    (hPollard : ∀ u : Int, 0 ≤ u → u ≤ c →
       u*(2*m+1-u) ≤ (k-1)*(2*a-k*d)) : m ≤ c := by
  have hkpos : 0 < k := by omega
  have hkp : 0 < k-1 := by omega
  have hprod : 0 ≤ (k-1)*d := Int.mul_nonneg (by omega) (by omega)
  have hdle : d ≤ a := by grind
  have hclow : a-d ≤ c := by
    rw [hc]
    omega
  have hc0 : 0 ≤ c := by omega
  by_cases hmc : m ≤ c
  · exact hmc
  · exfalso
    have hcm : c < m := by omega
    by_cases hk4 : 4 ≤ k
    · have hpol := hPollard c hc0 (Int.le_refl c)
      have h1 : c*m ≤ c*(2*m+1-c) := Int.mul_le_mul_of_nonneg_left (by omega) hc0
      have hm0 : 0 ≤ m := by omega
      have h2 : (a-d)*m ≤ c*m := Int.mul_le_mul_of_nonneg_right hclow hm0
      have h3 : (a-d)*m ≤ (k-1)*(2*a-k*d) := Int.le_trans h2 (Int.le_trans h1 hpol)
      have h4 : 2*((a-d)*m) ≤ 2*((k-1)*(2*a-k*d)) := by omega
      have heq : 2*((a-d)*m) = (k-1)*(k*(a-d)) := by grind
      rw [heq] at h4
      have h5 : 2*((k-1)*(2*a-k*d)) = (k-1)*(2*(2*a-k*d)) := by grind
      rw [h5] at h4
      have h6 := Int.le_of_mul_le_mul_left h4 hkp
      have h7 : 0 ≤ (k-4)*a := Int.mul_nonneg (by omega) (by omega)
      have h8 : 0 < k*d := Int.mul_pos hkpos (by omega)
      grind
    · have hcases : k = 2 ∨ k = 3 := by omega
      rcases hcases with h2 | h3
      · subst k
        have hm : m = 1 := by omega
        have hc1 : 1 ≤ c := by omega
        omega
      · subst k
        have hm : m = 3 := by omega
        omega

/-- The finite cubic bound, from the exact representation-count inequality. -/
theorem cubic (k a b p d c m : Int)
    (hk : 2 ≤ k) (hd : 1 ≤ d) (hab : a ≤ b)
    (hdef : d = a+b-p) (hcap : k*d ≤ a)
    (hc : c = min a (p-a)) (hM : 2*m = k*(k-1))
    (hsidon : 2*m ≤ p-1)
    (hPollard : ∀ u : Int, 0 ≤ u → u ≤ c →
       u*(2*m+1-u) ≤ (k-1)*(2*a-k*d)) :
    k*k*(k-1)+6*k-4 ≤ 4*p := by
  have hmc := cutoff k a b p d c m hk hd hab hdef hcap hc hM hsidon hPollard
  have hm0 : 0 ≤ m := by
    have h : 0 ≤ k*(k-1) := Int.mul_nonneg (by omega) (by omega)
    omega
  have h1 := hPollard m hm0 hmc
  have h2 : m*(m+1) ≤ (k-1)*(2*a-k*d) := by grind
  have h3 : 4*(m*(m+1)) ≤ 4*((k-1)*(2*a-k*d)) := by omega
  have h4 : 4*(m*(m+1)) = (k-1)*(k*k*(k-1)+2*k) := by grind
  have h5 : 4*((k-1)*(2*a-k*d)) = (k-1)*(8*a-4*k*d) := by grind
  rw [h4,h5] at h3
  have h6 := Int.le_of_mul_le_mul_left h3 (by omega : 0 < k-1)
  have h7 : 0 ≤ (k-1)*(d-1) := Int.mul_nonneg (by omega) (by omega)
  have h8 : 2*a ≤ p+d := by omega
  grind

#print axioms cutoff
#print axioms cubic
end OuyangCubicDirector

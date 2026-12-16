import Std

/-! Exact arithmetic of the sharp factor-two separation between variable
and fixed hole capacity in the Hamming recursion. Graph and packing
implications are supplied in the independent mathematical review. -/
namespace VariableHoleGap7

theorem quotient_unique (k q a q' a' : Int)
    (hk : 0 < k) (ha0 : 0 ≤ a) (ha : a < k)
    (hb0 : 0 ≤ a') (hb : a' < k)
    (he : k*q+a = k*q'+a') : q = q' := by
  by_cases h : q ≤ q'
  · by_cases e : q = q'
    · exact e
    · have h1 : q+1 ≤ q' := by omega
      have h2 := Int.mul_le_mul_of_nonneg_left h1 (c := k) (by omega)
      rw [Int.mul_add, Int.mul_one] at h2
      omega
  · have h1 : q'+1 ≤ q := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (c := k) (by omega)
    rw [Int.mul_add, Int.mul_one] at h2
    omega

/-- If the residual long volume is kp+a, fixed packing is at least rpN
and variable packing obeys k v ≤ r(kp+a)N, then v < 2 f. -/
theorem strict_factor_two (k p a r N v f : Int)
    (hk : 0 < k) (hp : 1 ≤ p) (ha : a < k)
    (hr : 0 < r) (hN : 0 < N)
    (hv : k*v ≤ r*(k*p+a)*N) (hf : r*p*N ≤ f) :
    v < 2*f := by
  have hkp0 := Int.mul_le_mul_of_nonneg_left hp (c := k) (by omega)
  rw [Int.mul_one] at hkp0
  have hka : 0 < k*p-a := by omega
  have hpos : 0 < r*(k*p-a)*N :=
    Int.mul_pos (Int.mul_pos hr hka) hN
  have hf2 := Int.mul_le_mul_of_nonneg_left hf (c := 2*k) (by omega)
  have heq : 2*k*(r*p*N)-r*(k*p+a)*N = r*(k*p-a)*N := by grind
  have hdiff : 0 < 2*k*f-k*v := by omega
  by_cases hvf : v < 2*f
  · exact hvf
  · have hmul := Int.mul_le_mul_of_nonneg_left
      (show 2*f ≤ v from by omega) (c := k) (by omega)
    have hiden : k*(2*f) = 2*k*f := by grind
    omega

/-- Parameters of the explicit sharp family; all quotient and feasibility
conditions are exact integer statements, not numerical samples. -/
theorem sharp_family (t k m h : Int)
    (ht : 2 ≤ t) (hk : k = t*t+1)
    (hm : m = 2*k-t) (hh : h = m+k-1) :
    t < k ∧ k < m ∧ m < 2*k ∧ m < h ∧
    m-1 ≤ h-1 ∧ h-1 < 2*(m-1) ∧ h-1 ≤ 2*(m-1)+(t-1) ∧
    m = k+(k-t) ∧ 0 ≤ k-t ∧ k-t < k ∧
    t*m = k*(2*t-1)+1 ∧ 1 < k ∧
    (k-t-1)+(t-1) < k-1 := by
  have hprod : 0 < t*(t-1) := Int.mul_pos (by omega) (by omega)
  have heq : t*t-t = t*(t-1) := by grind
  have htm : t*m = k*(2*t-1)+1 := by
    rw [hm, hk]
    grind
  exact ⟨by omega, by omega, by omega, by omega, by omega, by omega,
    by omega, by omega, by omega, by omega, htm, by omega, by omega⟩

#print axioms quotient_unique
#print axioms strict_factor_two
#print axioms sharp_family
end VariableHoleGap7

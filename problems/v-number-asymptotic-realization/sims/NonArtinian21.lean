import Std

namespace NonArtinian21

-- The high-slope summand can save at most one unit after its first power.
theorem lowerShift (a c j v : Int) (hac : a < c) (hj : 2 <= j)
    (hv : c*j - 1 <= v) : c-a <= v-a*j := by
  have h : 0 <= (c-a)*(j-2) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at h
  omega

-- The first-power term attains the optimal shifted v-number.
theorem lowConvolution (a c k j v : Int) (hac : a < c) (hj : 1 <= j)
    (hfirst : j = 1 -> v = c) (hlater : 2 <= j -> c*j-1 <= v) :
    a*k+c-1 <= a*(k-j+1)-1+v := by
  by_cases h : j=1
  · subst j
    have hv := hfirst rfl
    rw [show k-1+1=k by omega, hv]
    omega
  · have hh : 2 <= j := by omega
    have hb := lowerShift a c j v hac hh (hlater hh)
    rw [Int.mul_add, Int.mul_sub]
    omega

-- For the high regularity slope, among j>=2 the terminal j=k maximizes.
theorem terminalMax (a c k j : Int) (hac : a < c) (hjk : j <= k) :
    a*(k-j+1)-1+c*j <= c*k+a-1 := by
  have h : 0 <= (c-a)*(k-j) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at h
  rw [Int.mul_add, Int.mul_sub]
  omega

-- Exactly one unit beyond the claimed Artinian boundary.
theorem artinianGap (a c : Int) : (c-1) - (c+(a-1)-a-1) = 1 := by omega

-- Finite first-power defect is eventually dominated.
theorem threshold (a c k t : Int) (h : 3*t-a <= (c-a)*k) :
    a*k+3*t-1 <= c*k+a-1 := by
  rw [Int.sub_mul] at h
  omega

#print axioms lowerShift
#print axioms lowConvolution
#print axioms terminalMax
#print axioms artinianGap
#print axioms threshold
end NonArtinian21

import Std

/-! Scalar arithmetic for the all-m near-pure endpoint comparison.
The manuscript supplies the imported no-descent classification and actual
monomial-capacity bridges; the outer affine enumeration is separate C++. -/
namespace NearPureEndpoint39

/-- The source jump identity, when an even near-pure column has complement 2K. -/
theorem source_jump (m K s l : Int) (_hm : 0 < m) (hK : 0 < K)
    (hprev : K*(s+1)-1 < l*m) (hnow : l*m ≤ K*(s+2)-1) :
    s = (l*m)/K-1 := by
  have h : (l*m)/K=s+1 := by
    apply (Int.ediv_eq_iff_of_pos hK).2
    constructor
    · rw [Int.mul_comm]; omega
    · rw [Int.mul_comm (s+1) K]
      rw [show s+2=s+1+1 by omega, Int.mul_add,Int.mul_one] at hnow
      omega
  omega

/-- The capacity identity for source 1 at the low rectangle corner. -/
theorem source_cap_u (m : Int) (hm : 13≤m) :
    ((m-1)*(2*m-12)-23 + 2*m-1)/(2*m)=m-7 := by
  have hd : 0<2*m := by omega
  apply (Int.ediv_eq_iff_of_pos hd).2
  constructor
  · have h : (m-1)*(2*m-12)-23 + 2*m-1 = (m-7)*(2*m)+(2*m-12) := by simp [Int.sub_mul,Int.mul_sub,Int.mul_comm]; omega
    rw [h]; omega
  · have h : (m-1)*(2*m-12)-23 + 2*m-1 = (m-7)*(2*m)+(2*m-12) := by simp [Int.sub_mul,Int.mul_sub,Int.mul_comm]; omega
    rw [h]; omega

/-- The mirrored source capacity. -/
theorem source_cap_v (m : Int) (hm : 13≤m) :
    ((m-1)*(2*m-8)-15 + 2*m-1)/(2*m)=m-5 := by
  have hd : 0<2*m := by omega
  apply (Int.ediv_eq_iff_of_pos hd).2
  constructor
  · have h : (m-1)*(2*m-8)-15 + 2*m-1 = (m-5)*(2*m)+(2*m-8) := by simp [Int.sub_mul,Int.mul_sub,Int.mul_comm]; omega
    rw [h]; omega
  · have h : (m-1)*(2*m-8)-15 + 2*m-1 = (m-5)*(2*m)+(2*m-8) := by simp [Int.sub_mul,Int.mul_sub,Int.mul_comm]; omega
    rw [h]; omega

/-- Even a one-coordinate augmentation cannot reach m mixed copies. -/
theorem source_count_bound (m s : Int) (hm : 13≤m)
    (_hs : 0≤s) (h : s*(2*m-12) ≤ (m-7)*(2*m)+24) : s≤m-1 := by
  by_cases hn : s≤m-1
  · exact hn
  · have h1 : m≤s := by omega
    have h2 := Int.mul_le_mul_of_nonneg_right h1 (show 0≤2*m-12 by omega)
    have he : m*(2*m-12)=(m-7)*(2*m)+2*m := by simp [Int.mul_sub,Int.mul_comm]; omega
    rw [he] at h2
    omega

theorem source_count_bound_v (m t : Int) (hm : 13≤m)
    (_ht : 0≤t) (h : t*(2*m-8) ≤ (m-5)*(2*m)+16) : t≤m-1 := by
  by_cases hn : t≤m-1
  · exact hn
  · have h1 : m≤t := by omega
    have h2 := Int.mul_le_mul_of_nonneg_right h1 (show 0≤2*m-8 by omega)
    have he : m*(2*m-8)=(m-5)*(2*m)+2*m := by simp [Int.mul_sub,Int.mul_comm]; omega
    rw [he] at h2
    omega

/-- Exact defect comparison for the four eligible period classes. -/
theorem defect_gap (j r : Int) (hm : 49≤12*j+r)
    (_hr : r=1 ∨ r=5 ∨ r=7 ∨ r=11) :
    (r=1 → 45*j+16 < 54*j+12) ∧
    (r=5 → 45*j+31 < 54*j+30) ∧
    (r=7 → 45*j+38 < 54*j+40) ∧
    (r=11 → 45*j+53 < 54*j+58) := by
  omega

theorem earlier_power (m : Int) (hm : 13≤m) :
    (m-7)+(m-5)+3+2+3+2+1=2*m-1 ∧ 2*m-1≤4*m-6 := by omega

end NearPureEndpoint39

#print axioms NearPureEndpoint39.source_jump
#print axioms NearPureEndpoint39.source_cap_u
#print axioms NearPureEndpoint39.source_cap_v
#print axioms NearPureEndpoint39.source_count_bound
#print axioms NearPureEndpoint39.source_count_bound_v
#print axioms NearPureEndpoint39.defect_gap
#print axioms NearPureEndpoint39.earlier_power

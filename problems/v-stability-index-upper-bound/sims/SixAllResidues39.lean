import Std

namespace SixAllResidues39

/-- Affine inequalities certified on a ray by its first point and slope. -/
theorem affine_ray (a b j j0 : Int) (ha : 0 ≤ a) (hj : j0 ≤ j)
    (h0 : 0 ≤ a*j0+b) : 0 ≤ a*j+b := by
  have h := Int.mul_nonneg ha (show 0 ≤ j-j0 by omega)
  rw [Int.mul_sub] at h
  omega

/-- A fixed floor quotient follows from two integer margins. -/
theorem fixed_floor (n d q : Int) (hd : 0 < d)
    (hl : q*d ≤ n) (hu : n < (q+1)*d) : n/d=q := by
  apply (Int.ediv_eq_iff_of_pos hd).2
  constructor
  · exact hl
  · simpa [Int.add_mul] using hu

/-- The ceiling of (im+1)/K is one more than the floor of im/K. -/
theorem source_jump (n K : Int) (hK : 0 < K) :
    - (-(n+1)/K) = n/K+1 := by
  have h := (Int.ediv_eq_iff_of_pos hK).1 (show n/K=n/K by rfl)
  have hneg : -(n+1)/K = -(n/K+1) := by
    apply fixed_floor _ _ _ hK
    · simp only [Int.neg_mul, Int.add_mul, Int.one_mul]
      omega
    · simp only [Int.add_mul, Int.neg_mul, Int.one_mul]
      omega
  rw [hneg]
  omega

/-- Exact source threshold in the new gain-one witness. -/
theorem source_threshold (m D : Int) :
    (2*m)*(2*m-D-32)+(32*D-1) = (2*m-D)*(2*m-32)-1 := by
  simp only [Int.mul_sub, Int.sub_mul]
  rw [Int.mul_comm 32 D, Int.mul_comm D (2*m)]
  omega

/-- Row-four is a fixed carry bound, even if row two is enlarged. -/
theorem carry_bound (m t : Int) (h : 2*t ≤ 2*m-1) : t ≤ m-1 := by
  omega

/-- At fixed private plateau counts, only the shared cap increments change. -/
theorem corner_gain (privateGain cap5 cap6 cap5' cap6' g : Int)
    (h5 : cap5 ≤ cap5') (h6 : cap6 ≤ cap6')
    (h : privateGain-cap5-cap6 ≤ g) : privateGain-cap5'-cap6' ≤ g := by
  omega

/-- A fixed nonmembership margin is unchanged by a pure-factor increment. -/
theorem persistent_margin (qsum g a capacity : Int)
    (h : capacity ≤ qsum+g) : capacity+a < qsum+a+g+1 := by
  omega

/-- The new onset is 3m-D-1, and is strictly earlier than the endpoint
    when D is positive and m≥6. -/
theorem earlier_power (m D : Int) (hm : 6 ≤ m) (hD : 1 ≤ D) :
    3*m-D-1 ≤ 4*m-6 := by omega

#print axioms affine_ray
#print axioms fixed_floor
#print axioms source_jump
#print axioms source_threshold
#print axioms carry_bound
#print axioms corner_gain
#print axioms persistent_margin
#print axioms earlier_power

end SixAllResidues39

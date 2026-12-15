import Std

/-!
Independent formal audit of the two-corner exclusion in Agent 131's proof of
Chu Conjecture 17. The residue-fiber construction supplies an odd integer z;
these lemmas verify that each corner choice makes a cross-sum impossible.
-/

theorem chu17_first_corner_no_cross_sum
    (a b i0 j0 i j z : Int)
    (ha : 0 < a) (hb : 0 < b)
    (hp1 : 2*i0 - b < b)
    (hq1 : 2*j0 - a < a)
    (hi : 0 ≤ i) (hj : 0 ≤ j)
    (hz : z % 2 = 1)
    (hpi : 2*i - (2*i0 - b) = b*z)
    (hpj : 2*j - (2*j0 - a) = -a*z) : False := by
  have hzne : z ≠ 0 := by omega
  rcases Int.lt_or_gt_of_ne hzne with hzneg | hzpos
  · have hzle : z ≤ -1 := by omega
    have hbz : b*z ≤ -b := by
      calc
        b*z ≤ b*(-1) := Int.mul_le_mul_of_nonneg_left hzle (Int.le_of_lt hb)
        _ = -b := by simp
    omega
  · have hzge : 1 ≤ z := by omega
    have haz : a ≤ a*z := by
      calc
        a = a*1 := by simp
        _ ≤ a*z := Int.mul_le_mul_of_nonneg_left hzge (Int.le_of_lt ha)
    have hneg : -a*z ≤ -a := by
      rw [Int.neg_mul]
      exact Int.neg_le_neg haz
    omega

theorem chu17_second_corner_no_cross_sum
    (a b n m i j z p q : Int)
    (ha : 0 < a) (hb : 0 < b)
    (hpLower : 2*n - b < p)
    (hqLower : 2*m - a < q)
    (hiUpper : i ≤ n)
    (hjUpper : j ≤ m)
    (hz : z % 2 = 1)
    (hpi : 2*i - p = b*z)
    (hpj : 2*j - q = -a*z) : False := by
  have hzne : z ≠ 0 := by omega
  rcases Int.lt_or_gt_of_ne hzne with hzneg | hzpos
  · have hzle : z ≤ -1 := by omega
    have haz : a ≤ -a*z := by
      have hmul : a*z ≤ -a := by
        calc
          a*z ≤ a*(-1) := Int.mul_le_mul_of_nonneg_left hzle (Int.le_of_lt ha)
          _ = -a := by simp
      calc
        a ≤ -(a*z) := by omega
        _ = -a*z := by simp [Int.neg_mul]
    omega
  · have hzge : 1 ≤ z := by omega
    have hbz : b ≤ b*z := by
      calc
        b = b*1 := by simp
        _ ≤ b*z := Int.mul_le_mul_of_nonneg_left hzge (Int.le_of_lt hb)
    omega

theorem chu17_two_corner_residual
    (a b r s i0 j0 : Int)
    (ha : 0 < a) (hb : 2 ≤ b)
    (hr : 0 ≤ r) (hs : 0 ≤ s)
    (hleft : 2*i0 < b ∨ 2*j0 < a)
    (hright : 2*(i0-r) > b ∨ 2*(j0-s) > a)
    (hpositive : a*(2*i0-r) + b*(s-2*j0) > 0) :
    2*j0 < a ∧ 2*(i0-r) > b ∧ 2 ≤ i0 ∧ a*(2*i0-r)+b*(s-2*j0) ≥ a+b := by
  have hbpos : 0 < b := by omega
  rcases hleft with hI | hJ
  · rcases hright with hIr | hJs
    · omega
    · have hbad : a*(2*i0-r) + b*(s-2*j0) < 0 := by
        have h1 : 2*i0-r < b := by omega
        have h2 : s-2*j0 < -a := by omega
        have h1' : a*(2*i0-r) < a*b := Int.mul_lt_mul_of_pos_left h1 ha
        have h2' : b*(s-2*j0) < -(a*b) := by
          calc
            b*(s-2*j0) < b*(-a) := Int.mul_lt_mul_of_pos_left h2 hbpos
            _ = -(a*b) := by rw [Int.mul_neg, Int.mul_comm]
        omega
      omega
  · rcases hright with hIr | hJs
    · have h1 : 2*(i0-r) > b := hIr
      have h2 : 2*j0 < a := hJ
      have h3 : a*(2*i0-r) ≥ a*(b+1) := by
        have : b+1 ≤ 2*i0-r := by omega
        exact Int.mul_le_mul_of_nonneg_left this (Int.le_of_lt ha)
      have h4 : -b*(a-1) ≤ b*(s-2*j0) := by
        have : -(a-1) ≤ s-2*j0 := by omega
        calc
          -b*(a-1) = b * (-(a-1)) := by simp [Int.neg_mul, Int.mul_neg]
          _ ≤ b*(s-2*j0) := Int.mul_le_mul_of_nonneg_left this (Int.le_of_lt hbpos)
      have hcancel : a*(b+1) - b*(a-1) = a+b := by
        calc
          a*(b+1)-b*(a-1) = (a*b+a) - (b*a-b) := by rw [Int.mul_add, Int.mul_sub]; simp
          _ = a+b := by rw [Int.mul_comm b a]; omega
      have hsum0 := Int.add_le_add h3 h4
      have hsum : a*(b+1)-b*(a-1) ≤ a*(2*i0-r)+b*(s-2*j0) := by
        simpa [Int.sub_eq_add_neg, Int.neg_mul] using hsum0
      rw [hcancel] at hsum
      exact ⟨by omega, hIr, by omega, hsum⟩
    · omega

/-- The oddness used in the corner contradiction follows from an odd modulus
coefficient (which coprimality of positive a,b guarantees) and odd k. -/
theorem chu17_corner_parameter_odd
    (a b i0 j0 i j k z : Int)
    (haOdd : a % 2 = 1 ∨ b % 2 = 1)
    (hk : k % 2 = 1)
    (hpi : 2*i - (2*i0 + k*b) = b*z)
    (hpj : 2*j - (2*j0 + k*a) = -a*z) : z % 2 = 1 := by
  rcases haOdd with ha | hb
  · have hpj' := hpj
    rw [Int.neg_mul] at hpj'
    have hEq : a*(k-z) = 2*(j-j0) := by
      calc
        a*(k-z) = a*k - a*z := by rw [Int.mul_sub]
        _ = 2*j - 2*j0 := by rw [Int.mul_comm a k]; omega
        _ = 2*(j-j0) := by rw [Int.mul_sub]
    have hprod : (a*(k-z)) % 2 = 0 := by rw [hEq]; omega
    rw [Int.mul_emod, ha] at hprod
    have hEven : (k-z) % 2 = 0 := by omega
    omega
  · have hEq : b*(k+z) = 2*(i-i0) := by
      calc
        b*(k+z) = b*k + b*z := by rw [Int.mul_add]
        _ = 2*i - 2*i0 := by rw [Int.mul_comm b k]; omega
        _ = 2*(i-i0) := by rw [Int.mul_sub]
    have hprod : (b*(k+z)) % 2 = 0 := by rw [hEq]; omega
    rw [Int.mul_emod, hb] at hprod
    have hEven : (k+z) % 2 = 0 := by omega
    omega

#print axioms chu17_first_corner_no_cross_sum
#print axioms chu17_second_corner_no_cross_sum
#print axioms chu17_two_corner_residual
#print axioms chu17_corner_parameter_odd

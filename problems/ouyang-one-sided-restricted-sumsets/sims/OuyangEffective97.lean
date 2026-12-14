import Std

namespace OuyangEffective97

-- Multiplying the mixed Pollard inequality by t and charging the 2w
-- omitted representations yields this exact scalar deduction.
theorem pollard_floor (m w t q f : Int)
    (ht : 0 < t) (h : t * (m + w - t) ≤ t * q + 2*w)
    (hf : 2*w < t*(f+1)) : m+w-t ≤ q+f := by
  by_cases hn : m+w-t ≤ q+f
  · exact hn
  · have h1 : q+f+1 ≤ m+w-t := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt ht)
    simp only [Int.mul_add] at h2 hf
    omega

-- The rational comparison used after squaring the support inequality.
theorem ratio_cutoff_constant :
    (3000000 : Nat)*49^4 > 16*1049*1000^3 := by decide

-- With R < 0.098 n + 1 and p >= 5n-12, these are the two
-- main hypotheses and a convenient stronger technical hypothesis
-- for Grynkiewicz's Theorem 3.5, plus the 8-hole bound.
theorem sparse_inverse_conditions (n p R : Int)
    (hn : 3000000 ≤ n) (hp : 5*n-12 ≤ p)
    (hR : 500*R < 49*n+500) :
    9*(R+3) ≤ n ∧ 2*n+10*R+27 ≤ p ∧
    101*R+365 ≤ 2*p ∧ 8*(R+1) ≤ n := by omega

-- sqrt(2 R+17/4) <= R/10+10, by squaring (R+100)/10.
theorem sqrt_majorant_squared (R : Int) :
    200*R+425 ≤ (R+100)*(R+100) := by
  have h : 0 ≤ R*R := by simpa [Int.pow_succ] using Int.sq_nonneg R
  simp only [Int.add_mul, Int.mul_add]
  omega

theorem inverse_coefficient : (9253 : Nat) < 5*1963 := by decide

-- Dense strip: the regularity/label deletion loses a total L <= n/2000.
-- R is the excess of the cleaned difference set.
theorem dense_inverse_conditions (n L R : Int)
    (hn : 1 ≤ n) (hL : 2000*L ≤ n) (hR : R ≤ L-4) :
    10000*(R+3) ≤ 527*(n-L) ∧
    9*(R+3) ≤ n-L ∧ 2*L-5 < n-L ∧
    2*L-2 < n ∧ 8*(5*L-13) ≤ n := by omega

theorem removal_constant : (81 : Nat)*5*2000 ≤ 1000000 := by decide

#print axioms pollard_floor
#print axioms ratio_cutoff_constant
#print axioms sparse_inverse_conditions
#print axioms sqrt_majorant_squared
#print axioms inverse_coefficient
#print axioms dense_inverse_conditions
#print axioms removal_constant
end OuyangEffective97

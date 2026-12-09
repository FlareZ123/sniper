import Std

namespace SexticCritic

-- Elementary rational identities used in the real proof. The merge parameters
-- are e1,e2,e3 of the unmerged list, u,v the two merged entries.
def schur (s t w : Rat) : Rat := s^3 - 4*s*t + 9*w

theorem merge_identity (s t w u v : Rat) :
    schur s t w - schur s (t-u*v) (w-u*v*(s-u-v)) =
      u*v*(5*s-9*(u+v)) := by
  unfold schur
  grind

theorem merge_nonnegative (s t w u v : Rat)
    (hu : 0 <= u) (hv : 0 <= v) (hs : 2*(u+v) <= s) :
    schur s (t-u*v) (w-u*v*(s-u-v)) <= schur s t w := by
  have h : 0 <= 5*s-9*(u+v) := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg hu hv) h
  have he := merge_identity s t w u v
  grind

theorem schur_three (x y z : Rat) (hxy : y <= x) (hyz : z <= y)
    (hz : 0 <= z) :
    0 <= schur (x+y+z) (x*y+x*z+y*z) (x*y*z) := by
  have he : schur (x+y+z) (x*y+x*z+y*z) (x*y*z) =
      (x-y)^2*(x+y-z) + z*(x-z)*(y-z) := by
    unfold schur
    grind
  have h1 : 0 <= x-y := by grind
  have h2 : 0 <= x+y-z := by grind
  have h3 : 0 <= x-z := by grind
  have h4 : 0 <= y-z := by grind
  rw [he]
  exact Rat.add_nonneg (Rat.mul_nonneg (Rat.pow_nonneg h1) h2)
    (Rat.mul_nonneg (Rat.mul_nonneg hz h3) h4)

-- Symmetric coefficients for P_m = 31 sum x_i^6 - 30 sum_{i!=j}
-- x_i^4 x_j^2 + 90 sum_{i<j<k} x_i^2 x_j^2 x_k^2.
def pureFourthCoeff (m : Int) : Int := 360*31 - 24*30*(m-1)
def lapPureCoeff (m : Int) : Int := 30*31 - 2*30*(m-1)
def lapMixedCoeff (m : Int) : Int := -24*30 + 2*90*(m-2)
def lapSquaredCoeff (m : Int) : Int := 12*lapPureCoeff m + 2*(m-1)*lapMixedCoeff m

theorem pure_coeff (m : Int) : pureFourthCoeff m = -360*(2*m-33) := by
  unfold pureFourthCoeff
  grind

theorem lap_squared_coeff (m : Int) : lapSquaredCoeff m = 360*(m*m-9*m+39) := by
  unfold lapSquaredCoeff lapPureCoeff lapMixedCoeff
  grind

theorem positive_annihilator_weights (m : Int) (hm : 17 <= m) :
    0 < 2*m-33 ∧ 0 < m*m-9*m+39 := by
  have h1 : 0 <= m-4 := by omega
  have h2 : 0 <= m-5 := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : m*m-9*m+39 = (m-4)*(m-5)+19 := by grind
  omega

theorem coefficient_cancellation (m : Int) :
    (m*m-9*m+39)*pureFourthCoeff m + (2*m-33)*lapSquaredCoeff m = 0 := by
  rw [pure_coeff, lap_squared_coeff]
  grind

-- The pure fourth-power coefficients of the diagonal derivative block are
-- 990*c_i - 60*sum_j c_j. Summing yields the second equation below.
theorem diagonal_block_scalar_injective (m s c : Rat) (hm : 17 <= m)
    (hs : (990-60*m)*s = 0) (hc : 990*c-60*s = 0) : c = 0 := by
  have hn : 990-60*m < 0 := by grind
  have hne : Ne (990-60*m) 0 := by grind
  have hzero : s = 0 := by
    rcases Rat.mul_eq_zero.mp hs with h | h
    · contradiction
    · exact h
  grind

-- A one-dimensional cubature distribution on {-1,0,1} with weights
-- 1/6, 2/3, 1/6 has the indicated second and fourth moments. The two
-- even monomial types of quartic forms have exactly the Delta^2 weights.
def momentNumerator (k : Nat) : Int := (-1 : Int)^k + 4*(0 : Int)^k + 1^k

theorem quartic_cubature_moments :
    momentNumerator 0 = 6 ∧ momentNumerator 1 = 0 ∧ momentNumerator 2 = 2 ∧
    momentNumerator 3 = 0 ∧ momentNumerator 4 = 2 ∧
    72 * momentNumerator 4 = 6*24 ∧
    72 * momentNumerator 2 * momentNumerator 2 = 36*8 := by
  decide

#print axioms merge_identity
#print axioms merge_nonnegative
#print axioms schur_three
#print axioms pure_coeff
#print axioms lap_squared_coeff
#print axioms positive_annihilator_weights
#print axioms coefficient_cancellation
#print axioms diagonal_block_scalar_injective
#print axioms quartic_cubature_moments

end SexticCritic

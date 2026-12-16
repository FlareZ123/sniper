import Std

namespace FourthBandDeep131

-- The coefficient of the scalar order-three correction is bounded by two
-- primitive order-three characters; the remaining estimates are ordinary
-- integer/rational inequalities in the manuscript.
theorem large_rank_gap (p m : Nat) (hp : 7 ≤ p) (hm : 3*p*p ≤ m) :
    8 + 2*(p*p+3*p-2) + 3 ≤ m := by
  rw [Nat.mul_assoc] at hm
  have h : p*p ≥ 7*p := Nat.mul_le_mul_right p hp
  have h' : p*p ≥ 6*p+7 := by omega
  omega

theorem small_projected_range (p D : Nat) (hp : 43 ≤ p) (hD : 3 ≤ D) (hD' : D ≤ 15) :
    10*D < 4*(p-2) := by omega

theorem large_projected_range (p D : Nat) (hp : 43 ≤ p) (hD : 17 ≤ D) :
    15*p+5*D < p*D := by
  have h1 : 17*(p-5) ≤ D*(p-5) := Nat.mul_le_mul_right (p-5) hD
  have h2 : D*(p-5) = D*p-D*5 := by rw [Nat.mul_sub_left_distrib]
  have h3 : 17*(p-5) = 17*p-85 := by rw [Nat.mul_sub_left_distrib]
  have h4 : D*5 ≤ D*p := Nat.mul_le_mul_left D (show 5 ≤ p by omega)
  rw [Nat.mul_comm D 5] at h4
  rw [Nat.mul_comm D p] at h2 h4
  rw [Nat.mul_comm D 5] at h2
  omega

theorem large_singular_range (p D : Nat) (hp : 73 ≤ p) (hD : 11 ≤ D) :
    10*p+5+5*D < (p-1)*D := by
  have h1 : 11*(p-6) ≤ D*(p-6) := Nat.mul_le_mul_right (p-6) hD
  have h2 : D*(p-6) = D*p-D*6 := by rw [Nat.mul_sub_left_distrib]
  have h3 : 11*(p-6) = 11*p-66 := by rw [Nat.mul_sub_left_distrib]
  have h4 : D*6 ≤ D*p := Nat.mul_le_mul_left D (show 6 ≤ p by omega)
  rw [Nat.mul_comm D 6] at h4
  have h5 : (p-1)*D = p*D-D := by rw [Nat.sub_mul]; simp
  rw [Nat.mul_comm D p] at h2 h4
  rw [Nat.mul_comm D 6] at h2
  omega

def margin (p : Nat) : Prop :=
    5*p*(5*p+1)^2*((p-1)/7+1) < 14*4^(p-1-(p-1)/7)

theorem margin_bases : margin 7 ∧ margin 11 ∧ margin 12 ∧ margin 13 ∧ margin 14 ∧ margin 15 ∧ margin 16 ∧ margin 17 := by
  unfold margin
  decide

#print axioms large_rank_gap
#print axioms small_projected_range
#print axioms large_projected_range
#print axioms large_singular_range
#print axioms margin_bases
end FourthBandDeep131

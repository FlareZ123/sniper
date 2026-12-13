import Std

namespace ESOReview70

def pos (x : Int) : Int := max 0 x

theorem pos_shift_lower (x e : Int) : pos (x+e) ≥ pos x - pos (-e) := by
  unfold pos
  omega

theorem pos_sub_nonneg (x e : Int) (he : e ≥ 0) : pos (x-e) ≥ pos x - e := by
  unfold pos
  omega

theorem zeta_balance (ell n0 Z R D : Int) (he : ell ≥ 0) (hn : n0 ≥ 0) (hd : D ≤ ell) :
  (2*n0-Z-R-D)+(2*ell+n0+R+Z) ≥ 0 := by omega

theorem s_deficit (ell n0 Z Ds : Int) (he : ell ≥ 0) (hn : n0 ≥ 0)
    (hz : Z ≥ 0) (hd : Ds ≤ ell) : pos (-(2*ell+2*n0-Z-Ds)) ≤ Z := by
  unfold pos
  omega

theorem collect (c a b e ds d n0 Z R : Int) :
  c*(2*n0-Z-R-d) + a*(2*e+2*n0-Z-ds) - a*(2*e+n0+R+Z) - b*Z =
  (2*c+a)*n0-(c+2*a+b)*Z-(c+a)*R-c*d-a*ds := by
  have h1 : 2*c*n0 = c*(2*n0) := by rw [Int.mul_comm 2 c, Int.mul_assoc]
  have h2 : a*(2*n0) = 2*(a*n0) := by rw [← Int.mul_assoc, Int.mul_comm a 2, Int.mul_assoc]
  have h3 : 2*a*Z = 2*(a*Z) := Int.mul_assoc 2 a Z
  have h4 : c*(2*n0) = 2*(c*n0) := by rw [← Int.mul_assoc, Int.mul_comm c 2, Int.mul_assoc]
  simp only [Int.mul_add, Int.mul_sub, Int.add_mul]
  omega

theorem large_degree (t : Int) (ht : t ≥ 0) :
  91 ≤ (t+7)*(t+7)*(t+7)+(t+7)*(t+7)-43*(t+7) := by
  have h2 : t*t ≥ 0 := Int.mul_nonneg ht ht
  have h3 : t*t*t ≥ 0 := Int.mul_nonneg h2 ht
  have h4 : 7*t*t ≥ 0 := Int.mul_nonneg (Int.mul_nonneg (by decide) ht) ht
  have h5 : t*7*t ≥ 0 := Int.mul_nonneg (Int.mul_nonneg ht (by decide)) ht
  simp only [Int.mul_add, Int.add_mul]
  omega

#print axioms pos_shift_lower
#print axioms pos_sub_nonneg
#print axioms zeta_balance
#print axioms s_deficit
#print axioms collect
#print axioms large_degree
end ESOReview70

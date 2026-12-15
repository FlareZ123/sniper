import Std
namespace TwoTreeTransfer

theorem weighted_le (A B C p c x y z : Int)
    (_hp : p ≤ c) (hx : 0 ≤ x) (hxy : x ≤ y) (hyz : y ≤ z)
    (hC : c ≤ C) (hT : p+c ≤ B+C) (hS : p+2*c ≤ A+B+C) :
    x*c+y*p+z*c ≤ x*A+y*B+z*C := by
  have h1 := Int.mul_le_mul_of_nonneg_left hS hx
  have h2 := Int.mul_le_mul_of_nonneg_left hT (show 0 ≤ y-x by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hC (show 0 ≤ z-y by omega)
  simp only [Int.mul_add, Int.sub_mul] at h1 h2 h3
  have h4 : x*(2*c)=2*(x*c) := by grind
  omega

theorem triangle_pp_strict (p c q d : Int)
    (hp : p ≤ c) (hq : q ≤ d) (hc : 2 ≤ c) (hd : 2 ≤ d) :
    0 < (c-p)*(d-q)+(c-1)*(d-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ c-p by omega) (show 0 ≤ d-q by omega)
  have h2 := Int.mul_pos (show 0 < c-1 by omega) (show 0 < d-1 by omega)
  omega

theorem triangle_pc_strict (c q d : Int)
    (hq : q ≤ d) (hc : 2 ≤ c) (hd : 2 ≤ d) :
    0 < c*(d-1)-q+1 := by
  have h := Int.mul_le_mul_of_nonneg_right hc (show 0 ≤ d-1 by omega)
  simp only [Int.mul_sub] at h ⊢
  omega

theorem triangle_cc_strict (p c q d : Int)
    (hp : p ≤ c) (hq : q ≤ d) (hc : 2 ≤ c) (hd : 2 ≤ d) :
    0 < c*d-p-q+1 := by
  have h := Int.mul_pos (show 0 < c-1 by omega) (show 0 < d-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h
  omega

theorem parallel_strict (p c q d : Int)
    (hp : 2 ≤ p) (hq : 2 ≤ q) (hc : 2 ≤ c) (hd : q ≤ d) :
    0 < (p-1)*(d-q)+(q-1)*(c-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ p-1 by omega) (show 0 ≤ d-q by omega)
  have h2 := Int.mul_pos (show 0 < q-1 by omega) (show 0 < c-1 by omega)
  omega

#print axioms weighted_le
#print axioms triangle_pp_strict
#print axioms triangle_pc_strict
#print axioms triangle_cc_strict
#print axioms parallel_strict
end TwoTreeTransfer

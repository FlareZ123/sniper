import Lean
namespace PrimeCubicClusters144

def cubic (c a b : Int) (y : Int) : Int := c+a*y+b*y*y-y*y*y

theorem secant_elimination (c a b y z : Int) :
    z*cubic c a b y - y*cubic c a b z =
      (z-y)*(c-y*z*b+y*z*(y+z)) := by
  unfold cubic
  grind

theorem translate_cubic (c a b d y : Int) :
    cubic c a b (d+y) = cubic (cubic c a b d) (a+2*b*d-3*d*d) (b-3*d) y := by
  unfold cubic
  grind

theorem cancel_secant (c a b y z : Int) (hyz : z-y ≠ 0)
    (h : z*cubic c a b y - y*cubic c a b z = 0) :
    c=y*z*(b-y-z) := by
  rw [secant_elimination] at h
  have hz : c-y*z*b+y*z*(y+z)=0 := by
    rcases Int.mul_eq_zero.mp h with hh | hh
    · contradiction
    · exact hh
  grind

theorem small_multiple_zero (a n : Int) (hn : 0 < n)
    (ha : -n < a ∧ a < n) (hd : n ∣ a) : a = 0 := by
  obtain ⟨k,hk⟩ := hd
  have h1 : k ≤ 0 := by
    by_cases h : k ≤ 0
    · exact h
    · have hkpos : 1 ≤ k := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hkpos (show 0 ≤ n by omega)
      rw [Int.mul_one] at hmul
      omega
  have h2 : 0 ≤ k := by
    by_cases h : 0 ≤ k
    · exact h
    · have hkneg : k ≤ -1 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hkneg (show 0 ≤ n by omega)
      rw [Int.mul_neg, Int.mul_one] at hmul
      omega
  have : k = 0 := by omega
  simp [hk,this]

#print axioms secant_elimination
#print axioms translate_cubic
#print axioms cancel_secant
#print axioms small_multiple_zero
end PrimeCubicClusters144

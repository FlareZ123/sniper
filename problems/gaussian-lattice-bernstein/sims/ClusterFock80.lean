import Std

namespace ClusterFock80

-- The real scalar identity behind complexified Weyl covariance.
theorem weyl_square (u v w : Int) :
    (u+v)^2 + w^2 - 2*(u+v)*w = (u+v-w)^2 := by grind

-- Two-dimensional Euclidean version, componentwise.
theorem weyl_plane (u1 u2 v1 v2 w1 w2 : Int) :
    (u1+v1)^2+(u2+v2)^2+w1^2+w2^2-
      2*((u1+v1)*w1+(u2+v2)*w2) =
      (u1+v1-w1)^2+(u2+v2-w2)^2 := by grind

theorem cross_term (x y : Int) : 2*x*y <= x^2+y^2 := by
  have h : 0 <= (x-y)^2 := Int.sq_nonneg _
  grind

theorem min_budget (m v l : Nat) (hl : 1 <= l)
    (hm : m <= l*v) (hv : v <= l*m) :
    m+v <= 2*l*min m v := by
  by_cases h : m <= v
  · rw [Nat.min_eq_left h, Nat.mul_assoc]
    simp only [Nat.succ_mul]
    have hml : m <= l*m := by
      calc
        m = 1*m := by simp
        _ <= l*m := Nat.mul_le_mul_right m hl
    omega
  · have h' : v <= m := by omega
    rw [Nat.min_eq_right h', Nat.mul_assoc]
    simp only [Nat.succ_mul]
    have hvl : v <= l*v := by
      calc
        v = 1*v := by simp
        _ <= l*v := Nat.mul_le_mul_right v hl
    omega

theorem two_band_budget (r1 r2 p1 p2 : Nat) :
    r1*p1 <= r1*p1+r2*p2 := by omega

#print axioms weyl_square
#print axioms weyl_plane
#print axioms cross_term
#print axioms min_budget
#print axioms two_band_budget
end ClusterFock80

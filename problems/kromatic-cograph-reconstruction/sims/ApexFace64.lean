import Std
/-! Scalar certificates for the exact universal apex Newton face.
The analytic clique-polynomial bound and graph bridge are in the manuscript. -/
theorem apex_face_cancellation64 (a x y z p q : Int)
    (hp : p = a * q) (hq : q = a * a) :
    x*p - y*q + z*a + a*(p - x*q + y*a - z) = a*p := by
  have hx : a * (x*q) = x*p := by
    rw [hp]
    ac_rfl
  have hy : a * (y*a) = y*q := by
    rw [hq]
    ac_rfl
  have hz : a*z = z*a := Int.mul_comm _ _
  simp only [Int.mul_sub, Int.mul_add]
  omega

theorem apex_face_deficit64 (a r c b : Int) (h : b = a - a*c) :
    b + r*c = a + (r-a)*c := by
  rw [Int.sub_mul]
  omega

#print axioms apex_face_cancellation64
#print axioms apex_face_deficit64

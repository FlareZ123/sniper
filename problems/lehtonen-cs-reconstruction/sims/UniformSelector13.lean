import Std

namespace UniformSelector13

/- Orbit counts (rather than rational averages) are measured on the
   stabilizer of the chosen support.  These five exact-cover rows
   preclude a mixed support for any number m >= 4 of free positions.
   c is the number of ways to select two free positions. -/
theorem oneFreeImpossible (m c L x y z : Int)
    (hm : 4 ≤ m) (hc : 0 < c) (hL : 0 < L)
    (hy : 0 ≤ y) (hz : 0 ≤ z)
    (h133 : x = L)
    (h223 : x + (2*m)*y + (2*c)*z = L)
    (h123 : m*y + c*z = L) : False := by
  rw [Int.mul_assoc, Int.mul_assoc] at h223
  omega

theorem twoFreeImpossible (m L x y z : Int)
    (hm : 4 ≤ m) (hL : 0 < L)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (h012 : m*y = L)
    (h022 : x + (2*m-2)*y + z = L) : False := by
  have hy' : 0 < y := by
    by_cases he : y = 0
    · simp [he] at h012
      omega
    · omega
  have hp := Int.mul_pos (show 0 < m-2 by omega) hy'
  rw [show 2*m-2=m+(m-2) by omega, Int.add_mul] at h022
  omega

#print axioms oneFreeImpossible
#print axioms twoFreeImpossible
end UniformSelector13

import Std

namespace InradiusEuler137

-- Euler's formula for the bounded faces plus the outer boundary-walk
-- incidence identity. The outer walk counts bridges twice.
theorem euler_face_count (v e f p : Nat)
    (heuler : v + f = e + 1)
    (hinc : 3 * f + p = 2 * e) :
    f + p + 2 = 2 * v := by
  omega

-- The geometric estimate F <= C*W*P is supplied by the boundary-cover lemma.
theorem euler_area_perimeter (r e f p w c : Nat)
    (heuler : r + f = e + 1)
    (hinc : 3 * f + p = 2 * e)
    (harea : f <= c * w * p) :
    2 * r <= (c * w + 1) * p + 2 := by
  have hcount := euler_face_count r e f p heuler hinc
  calc
    2 * r = f + p + 2 := by omega
    _ <= c * w * p + p + 2 := by omega
    _ = (c * w + 1) * p + 2 := by simp [Nat.add_mul]

#print axioms euler_face_count
#print axioms euler_area_perimeter
end InradiusEuler137

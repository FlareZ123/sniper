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

-- The corridor extraction uses a longest run, then O(q) endpoint cuts.
-- If r <= q*w*m0, m0 <= q*m, and m*h <= c*r, cancellation of m>0
-- gives h <= c*q^2*w. This records the exact extra endpoint-cut factor.
theorem corridor_height_bound (r q w m0 m h c : Nat)
    (hm : 0 < m)
    (hr : r <= q * w * m0)
    (hcut : m0 <= q * m)
    (harea : m * h <= c * r) :
    h <= c * q * q * w := by
  have hr' : r <= q * w * q * m := by
    calc
      r <= q * w * m0 := hr
      _ <= q * w * (q * m) := Nat.mul_le_mul_left (q * w) hcut
  have hmul : m * h <= m * (c * q * q * w) := by
    calc
      m * h <= c * r := harea
      _ <= c * (q * w * q * m) := Nat.mul_le_mul_left c hr'
      _ = m * (c * q * q * w) := by omega
  exact Nat.le_of_mul_le_mul_left hmul hm

#print axioms corridor_height_bound

end InradiusEuler137

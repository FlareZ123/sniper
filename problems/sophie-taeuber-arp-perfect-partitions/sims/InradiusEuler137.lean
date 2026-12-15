import Std

namespace InradiusEuler137

-- The geometric estimate F <= C*W*P is supplied by the boundary-cover lemma.
-- This theorem formalizes only its exact combination with planar Euler.
theorem euler_area_perimeter (r p f w c : Nat)
    (heuler : f + p + 2 = 2 * r)
    (harea : f <= c * w * p) :
    2 * r <= (c * w + 1) * p + 2 := by
  calc
    2 * r = f + p + 2 := by omega
    _ <= c * w * p + p + 2 := by omega
    _ = (c * w + 1) * p + 2 := by simp [Nat.add_mul]

#print axioms euler_area_perimeter
end InradiusEuler137

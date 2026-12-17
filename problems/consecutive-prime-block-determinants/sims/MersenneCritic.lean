import Std

namespace MersenneCritic

theorem cross_product (a p q m n t : Int)
    (hp : m * p = a + t) (hq : n * q = a - t) :
    n * p + m * q - 2 * a = (m - n) * (q - p) := by
  grind

theorem cross_difference (a p q m n t : Int)
    (hp : m * p = a + t) (hq : n * q = a - t) :
    m * q - n * p = (m + n) * (q - p) + 2 * t := by
  grind

theorem trivial_gap (h a t n m : Int)
    (hq : n * (h + 1) = a - t) (hm : m = a + t) :
    m - n = h * n + 2 * t := by
  grind

theorem residual_square (a z v x y : Int)
    (hx : x = a + z - v) (hy : y = a + z + v)
    (hxy : x * y = a * a - 1) :
    v * v = z * z + 1 + 2 * a * z := by
  grind

theorem ratio_constants :
    (3 : Nat) * 24^2 * 3 < 10 * 23^2 ∧
    3 * 23^2 * 3 > 2 * 24^2 * 4 := by decide

#print axioms cross_product
#print axioms cross_difference
#print axioms trivial_gap
#print axioms residual_square
#print axioms ratio_constants
end MersenneCritic

import Lean

namespace AxisFirstOrbit148

def iterate {G : Type} (f : G → G) : Nat → G → G
  | 0, x => x
  | n + 1, x => f (iterate f n x)

/-- If a multiplicative map squares its argument, iterating it raises
    that argument to powers of two. -/
theorem iterate_square {G : Type} (f : G → G) (pow : G → Nat → G)
    (map_pow : ∀ a n, f (pow a n) = pow (f a) n)
    (pow_one : ∀ x, pow x 1 = x)
    (pow_pow : ∀ x a b, pow (pow x a) b = pow x (a * b))
    (x : G) (square : f x = pow x 2) :
    ∀ n, iterate f n x = pow x (2 ^ n) := by
  intro n
  induction n with
  | zero => simp [iterate, pow_one]
  | succ n ih =>
      simp only [iterate]
      rw [ih, map_pow, square, pow_pow]
      simp [Nat.pow_succ, Nat.mul_comm]

#print axioms iterate_square

end AxisFirstOrbit148

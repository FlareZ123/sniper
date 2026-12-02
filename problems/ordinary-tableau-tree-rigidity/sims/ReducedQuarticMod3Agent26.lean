import Std

namespace ReducedQuartic

set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Arithmetic obstruction forced by offsets 9--12. Here z is half of
the sum of the odd integer numerators of the two constant coefficients. -/
theorem impossible (n p q2 q4 z : Int)
    (h2 : 6*q2 = 3*(n*n) - 95*n + 44496)
    (h4 : 60*q4 = 136*(p*p) + 57*z + 40*(n*n*n) -
      4027*(n*n) + 1146391*n + 171700093) : False := by
  have hn : n % 3 = 0 := by omega
  have hn2 : (n*n) % 3 = 0 := by
    rw [Int.mul_emod, hn]
    decide
  have hn3 : (n*n*n) % 3 = 0 := by
    rw [Int.mul_emod, hn2, hn]
    decide
  have hp : (p*p) % 3 = 2 := by
    generalize p*p = v at *
    generalize n*n*n = w at *
    generalize n*n = u at *
    omega
  rw [Int.mul_emod] at hp
  have hr : p % 3 = 0 ∨ p % 3 = 1 ∨ p % 3 = 2 := by omega
  rcases hr with hr | hr | hr <;> rw [hr] at hp <;> contradiction

#print axioms impossible
end ReducedQuartic

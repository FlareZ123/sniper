import Std

namespace CubeMultiscale99

-- The exact exponent arithmetic for the six contour filters.  The unit
-- is 1/1000 in the power of h, so radius factors contribute -250.
def scales (j : Fin 6) : Int := if j.val < 2 then 6 else if j.val < 5 then 8 else 12
def mult (j : Fin 6) : Int := if j.val < 2 then 8 else if j.val < 5 then 200 else 120000

def contribution (j k : Fin 6) : Int :=
  if j ≠ k ∧ scales k ≤ scales j then
    (1000 * (scales j - scales k) + 1) * mult k
  else 0

def exponent (j : Fin 6) : Int :=
  -250 * mult j +
  contribution j 0 + contribution j 1 + contribution j 2 +
  contribution j 3 + contribution j 4 + contribution j 5

theorem filter_exponent : ∀ j : Fin 6, exponent j ≤ -1000 := by decide

theorem degree_sum : mult 0 + mult 1 + mult 2 + mult 3 + mult 4 + mult 5 = 120616 := by decide

-- Tail exponent: 9N-(100N+1)/8 <= -3N, in eighths.
theorem tail_exponent (N : Int) (hN : 0 ≤ N) : 72*N - (100*N+1) ≤ -24*N := by omega

-- A cubic input has 2m=3N. A total truncation at 100N gives a physical
-- vertex count bounded by (1+812d)N. d is an absolute degree.
theorem linear_size (N m L C : Nat) (hm : 2*m=3*N) (hL : L ≤ 100*N)
    (hC : C ≤ 120616*(L+m)) : N + 8*C ≤ (1+812*120616)*N := by omega

#print axioms filter_exponent
#print axioms degree_sum
#print axioms tail_exponent
#print axioms linear_size

end CubeMultiscale99

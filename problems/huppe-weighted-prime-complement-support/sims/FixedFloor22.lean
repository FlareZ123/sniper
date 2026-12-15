import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace FixedFloor22

-- t_i = a_i/768, v_i = 1 - 3*t_i, h = 5/768.
-- Exact rational numerator and denominator of
-- h*(v_i - v_i^2/2 + v_i^3/3)/(t_i*(1-t_i)).
def a (i : Nat) : Nat := 96 + 5*i
def v (i : Nat) : Nat := 768 - 3*a i
def num (i : Nat) : Nat := 5 * (6*v i*768^2 + 2*(v i)^3 - 3*(v i)^2*768)
def den (i : Nat) : Nat := 6*768^2*a i*(768-a i)
def scale : Nat := 1000000
def up (i : Nat) : Nat := (scale*num i + den i - 1) / den i
def upperCScaled : Nat := (List.range 32).foldl (fun s i => s + up i) 0

theorem cell_positive : ∀ i : Fin 32, 0 < den i.val := by decide
theorem cell_bound : ∀ i : Fin 32, scale*num i.val ≤ up i.val*den i.val := by decide
theorem c_upper : upperCScaled < 390000 := by decide
theorem log_lower_margin : 77*100 > 192*40 := by decide
theorem log_lower_polynomial : 96 - 24 + 8 - 3 = 77 := by decide

-- q has k coefficient primes, exactly one repeated, and t new simple primes.
def w (r s x : Nat) : Nat := (if x = r - 1 then s else 0) + (if x = r then r-s else 0)

theorem one_residual (k : Nat) : w (k+1) k (k+1) = 1 := by simp [w]
theorem two_residual (k : Nat) : w (k+2) (k+1) (k+1) = k+1 := by simp [w]
theorem chen_weight (small triple : Nat) (h : small ≥ 2 ∨ (small = 1 ∧ triple ≥ 1)) : 2 ≤ small + triple := by omega

#print axioms cell_positive
#print axioms cell_bound
#print axioms c_upper
#print axioms log_lower_margin
#print axioms log_lower_polynomial
#print axioms one_residual
#print axioms two_residual
#print axioms chen_weight

end FixedFloor22

import Std
import Lean

/- Integer algebra in the quantitative Jacobi-node estimate. The
   analytic transfer-operator estimate and counting injection remain
   ordinary mathematical arguments. -/

theorem cd_recurrence_numerator (i : Int) :
  ((i+1)*(i+2)*(2*i+3))*(i+3)*(2*i+5) =
  ((i+2)*(i+3)*(2*i+5))*(i+1)*(2*i+3) := by grind

theorem jacobi_mass_lower (i : Int) (hi : 0 <= i) :
  2*(i+1)^3 <= (i+1)*(i+2)*(2*i+3) := by
  have hp : 0 <= i+1 := by omega
  have hq : 0 <= 3*i+4 := by omega
  have hm := Int.mul_nonneg hp hq
  grind

theorem sum_cubes_increment (m : Int) :
  (m+1)^2*(m+2)^2-m^2*(m+1)^2 = 4*(m+1)^3 := by grind

theorem cd_factor (N : Int) :
  (N+1)*(N+2)*(N+3)*(N+1) = (N+1)^2*(N+2)*(N+3) := by grind

theorem node_denominator_bound (n : Int) (hn : 1 <= n) :
  (n-1)^2*(n+1) <= n^3 := by
  have hp : 0 <= n := by omega
  have hq : 0 <= n-1 := by omega
  have h := Int.mul_nonneg hp hq
  grind

theorem constants_match : (48 : Nat)*64 = 3072 ∧
  3072/6 = 512 ∧ 4^2*512*2 = 128^2 ∧ 2*256 = 512 ∧
  1024 = 2*512 := by decide

#print axioms cd_recurrence_numerator
#print axioms jacobi_mass_lower
#print axioms sum_cubes_increment
#print axioms cd_factor
#print axioms node_denominator_bound
#print axioms constants_match

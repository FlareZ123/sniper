import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace CliqueNineteen10

theorem leading_identity (b c : Int) :
    (2*b+4*c+3)*(2*b+c-1)-18*b*c =
      3*(b-1)+(b-c)*(4*(b-c)+1) := by grind

theorem endpoint_identity (b c : Int) :
    (2*b+4*c-4)*(2*b+c-1)-18*b*(c-1) =
      4*(b-c+1)*(b-c+1) := by grind

theorem nonnegative_integer_factor (d : Int) : 0 ≤ d*(4*d+1) := by
  by_cases h : d ≥ 0
  · exact Int.mul_nonneg h (by omega)
  · have h1 : d ≤ -1 := by omega
    have h2 : 4*d+1 ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) h2

theorem cutoff_leading (n : Int) (hn : 180 ≤ n) :
    209*(n+6) < 216*n := by omega
theorem cutoff_endpoint (n : Int) (hn : 180 ≤ n) :
    209*(n-1) < 18*(12*n-57) := by omega

#print axioms leading_identity
#print axioms endpoint_identity
#print axioms nonnegative_integer_factor
#print axioms cutoff_leading
#print axioms cutoff_endpoint
end CliqueNineteen10

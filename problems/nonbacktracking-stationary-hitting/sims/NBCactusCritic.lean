import Lean

/- Scalar checks for the balanced triangle-arm cactus construction.
The graph, stationary excursion identity and asymptotic rounding are analytic. -/
namespace NBCactusCritic

theorem triangle_centered_sq (N : Rat) :
    (N-6-N/3)^2+2*(3-N/3)^2 = (2/3)*(N-9)^2 := by grind

/-- The sum of the three-port normalized gap and the two degree-two
    triangle gaps, after clearing the common denominator N^2. -/
theorem triangle_total_num (N : Rat) :
    (2/3)*(N-9)^2 + 1 = (2/3)*N^2-12*N+55 := by grind

/-- The path lower bound drops a nonnegative squared side-mass term. -/
theorem path_lower (m s : Rat) :
    m^2/2 - 2*m*s <= (m-2*s)^2/2 := by
  have h := Rat.mul_nonneg (show 0 <= s*s by
    by_cases hs : 0 <= s
    · exact Rat.mul_nonneg hs hs
    · have h' := Rat.mul_nonneg (show 0 <= -s by grind) (show 0 <= -s by grind)
      grind) (show 0 <= (2:Rat) by decide)
  grind

/-- Balanced arm lengths take only two adjacent integer values.
    Here a,b are the numbers of arms of lengths t,t+1. -/
theorem balanced_variance_num (a b t : Rat) :
    (a+b)*(a*t^2+b*(t+1)^2) - (a*t+b*(t+1))^2 = a*b := by grind

theorem balanced_variance_bound (a b : Rat) :
    4*a*b <= (a+b)^2 := by
  have h : 0 <= (a-b)*(a-b) := by
    by_cases hab : b <= a
    · exact Rat.mul_nonneg (by grind) (by grind)
    · have h' := Rat.mul_nonneg (show 0 <= b-a by grind) (show 0 <= b-a by grind)
      grind
  grind

/-- A cleared-denominator identity for the deficit after using
    the linear path lower bound and exact triangle contribution. -/
theorem deficit_num (n m k L S : Rat) (hn : n=1+3*k+L) :
    n*m^2/2 - (L*m^2/2-m*S+(2/3)*k*(m-9/2)^2) =
      (1/2+5*k/6)*m^2+m*S+6*k*m-(27/2)*k := by
  rw [hn]
  grind

/-- For k chosen near the real optimal x, n=(5/6)x^2.
    This exact identity controls integer rounding after multiplying by k. -/
theorem rounding_num (k x n : Rat) (hn : n=(5/6)*x^2) :
    (5/6)*k^2+n-(5/3)*x*k=(5/6)*(k-x)^2 := by grind

/-- A cubic branch all of whose ports are bridges. If the total child-side
    mass is t, dropping the child squares gives this lower bound. -/
theorem binary_bridge_parent (t : Rat) :
    2/3-2*t <= (1-t)^2-1/3 := by
  have h : 0 <= t*t := by
    by_cases ht : 0 <= t
    · exact Rat.mul_nonneg ht ht
    · have h' := Rat.mul_nonneg (show 0 <= -t by grind) (show 0 <= -t by grind)
      grind
  grind

/-- The balanced binary tree has k-2 nonroot cubic branches and k leaf
    triangles; the root contribution is discarded. -/
theorem binary_deficit_num (n m k L S depth : Rat) (hn : n=4*k-1+L) :
    n*m^2/2 - (L*m^2/2-m*S+(2/3)*k*(m-9/2)^2+
      (2/3)*(k-2)*m^2-2*depth*m^2) =
      (2*k/3+5/6+2*depth)*m^2+m*S+6*k*m-(27/2)*k := by
  rw [hn]
  grind

theorem binary_rounding_num (k x n : Rat) (hn : n=(2/3)*x^2) :
    (2/3)*k^2+n-(4/3)*x*k=(2/3)*(k-x)^2 := by grind

#print axioms triangle_centered_sq
#print axioms triangle_total_num
#print axioms path_lower
#print axioms balanced_variance_num
#print axioms balanced_variance_bound
#print axioms deficit_num
#print axioms rounding_num
#print axioms binary_bridge_parent
#print axioms binary_deficit_num
#print axioms binary_rounding_num
end NBCactusCritic

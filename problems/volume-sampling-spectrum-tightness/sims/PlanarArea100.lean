import Lean

/- Arithmetic cores of the area-rounding determinant theorem, the exact
critical contrast, and a rank-two active-row estimate. Convex geometry,
probability, and real-frame arguments remain in the manuscript. -/
namespace PlanarArea100

-- The two projective arc areas, in coordinates determined by a pair:
-- S >= 1 and T <= 2/d, where d is the squared pair determinant.
theorem arc_bound (d S T : Rat) (hd : 0 < d) (hd1 : d <= 1)
    (hS : 1 <= S) (hT : d*T <= 2) :
    d*(S+T) <= 3*S := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hd1 (show 0 <= S by grind)
  grind

theorem arc_strict (d S T : Rat) (hd : 0 < d) (hd1 : d < 1)
    (hS : 1 <= S) (hT : d*T <= 2) :
    d*(S+T) < 3*S := by
  have h1 := Rat.mul_lt_mul_of_pos_right hd1 (show 0 < S by grind)
  grind

-- Cross-count bound, with zero-sized classes allowed.
theorem count_identity (a b c : Int) :
    2*((a+b+c)^2-3*(a*b+b*c+c*a)) =
      (a-b)^2+(b-c)^2+(c-a)^2 := by grind

theorem cross_le (a b c : Int) :
    3*(a*b+b*c+c*a) <= (a+b+c)^2 := by
  have h := count_identity a b c
  have h1 := Int.sq_nonneg (a-b)
  have h2 := Int.sq_nonneg (b-c)
  have h3 := Int.sq_nonneg (c-a)
  grind

theorem balanced_counts (a b c : Int) (h : c-a >= 2)
    (h2 : a <= b) (h3 : b <= c) :
    (a+1)*b+b*(c-1)+(c-1)*(a+1) > a*b+b*c+c*a := by grind

theorem balanced_attain (k : Int) :
    (3*k)^2=3*(k*k+k*k+k*k) ∧
    (3*k+1)^2=3*(k*k+k*(k+1)+(k+1)*k)+1 ∧
    (3*k+2)^2=3*(k*(k+1)+(k+1)*(k+1)+(k+1)*k)+1 := by grind

-- All six minors cannot have unit absolute value over the reals/rationals.
-- This uses only the Pluecker relation and the three square identities.
theorem no_flat_plucker (a b c : Rat) (h : a+b+c=0)
    (ha : a*a=1) (hb : b*b=1) (hc : c*c=1) : False := by
  have ha' : a=1 ∨ a= -1 := by grind
  have hb' : b=1 ∨ b= -1 := by grind
  have hc' : c=1 ∨ c= -1 := by grind
  rcases ha' with h1|h1 <;> rcases hb' with h2|h2 <;> rcases hc' with h3|h3 <;> grind

-- Crossing occurs precisely where a pair squared determinant is t^2.
theorem critical_contrast (t z d : Rat) :
    t^2+t*z+d-t*(2*t+z)=d-t^2 := by grind

-- If A<0 put a=-A and b=2A+B.  A row-weight upper bound obtained
-- by summing all pair constraints gives positive diagonal slack.
theorem active_slack (n a b x : Rat) (hn : 0 < n) (ha : 0 < a)
    (hb : 0 < b) (hb1 : b < 1)
    (hden : 0 < n/2+(n-2)*a)
    (hx : (n/2+(n-2)*a)*x <= (n-2)*a+(n-1)*b) :
    0 < b+2*a-2*a*x := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hx (show 0 <= 2*a by grind)
  have h2 := Rat.mul_pos ha (show 0 < 1-b by grind)
  have h3 := Rat.mul_pos hn (show 0 < b/2+a*(1-b) by grind)
  have h4 : 0 < (n/2+(n-2)*a)*(b+2*a-2*a*x) := by grind
  by_cases hpos : 0 < b+2*a-2*a*x
  · exact hpos
  · have hneg : b+2*a-2*a*x <= 0 := by grind
    have hp := Rat.mul_le_mul_of_nonneg_left hneg (show 0 <= n/2+(n-2)*a by grind)
    grind

-- If all six pairs of four vertices are tight with additive positive caps,
-- each complementary product square is strictly smaller than the sum
-- of the other two. Thus no signed Pluecker equality is possible.
theorem additive_cap_triangle (a b c d : Rat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    (a+b)*(c+d) < (a+c)*(b+d)+(a+d)*(b+c) := by
  have h1 := Rat.mul_pos ha hb
  have h2 := Rat.mul_pos hc hd
  grind

-- A rational counterexample to unconstrained additive-cap three-cut
-- domination (there is no self-consistency with frame row weights here).
theorem additive_counter :
    (1:Rat)*7 + 5*(18/5) = 5*5 ∧
    5+(18/25:Rat)^2 > 5 ∧
    (18/5:Rat)^2 < 25 := by grind

#print axioms arc_bound
#print axioms arc_strict
#print axioms count_identity
#print axioms cross_le
#print axioms balanced_counts
#print axioms balanced_attain
#print axioms no_flat_plucker
#print axioms critical_contrast
#print axioms active_slack
#print axioms additive_cap_triangle
#print axioms additive_counter
end PlanarArea100

import Std
/-! Rational arithmetic for the all-density claw-free modified Randic bound.
The graph decomposition, weighted Turan inequality, exact global identity,
and layered graph construction are analytic in the companion manuscript. -/
namespace LeafDensity93
set_option maxHeartbeats 2000000

private theorem sq_nn (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hn : 0 ≤ -x := by grind
    have hh : 0 ≤ (-x)^2 := Rat.pow_nonneg hn
    grind

private theorem mul_nn (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  Rat.mul_nonneg ha hb

theorem mass_identity (tau n ell e u : Rat) :
    tau*(n-ell-e)-tau^2*(2*n-3*ell-4*e-u)/2 =
      tau*(n-ell)-tau^2*(2*n-3*ell)/2+e*(2*tau^2-tau)+u*tau^2/2 := by grind

theorem ordinary_constant (tau p d : Rat) (h : (d+1)*p=1) :
    tau*((d+2)*p-1)-(d+2)*p^2/2 = (tau-1/2)*p-p^2/2 := by grind

theorem single_constant (tau p d : Rat) (h : d*p=1) :
    tau*((d+2)*p-1)-(d+2)*p^2/2-p/2 = (2*tau-1)*p-p^2 := by grind

theorem triangle_constant (b : Rat) :
    (b+1/2)/2-3/8+(b+1/2)^2/2 = b+b^2/2 := by grind

theorem universal_neighbor (s p A : Rat) (hp : 0 ≤ p) (h : 2*p ≤ A) :
    p^2/2 ≤ (s-A)^2/4+(2*p*s-p^2)/4 := by
  have h1 := sq_nn (s-A+p)
  have h2 := mul_nn p (A-2*p) hp (by grind)
  have he : (s-A)^2/4+(2*p*s-p^2)/4-p^2/2 =
      (s-A+p)^2/4+p*(A-2*p)/2 := by grind
  grind

-- The next two inequalities are cleared by positive denominators 4*d and
-- 4*d*(d+2) respectively in the analytic proof.
theorem mass_bound (a b d : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 2 ≤ d) :
    2*(a+b)^2 ≤ 2*a^2+d*(2*a*b+b^2) := by
  have h1 := mul_nn a b ha hb
  have h2 := sq_nn b
  have h3 := mul_nn (d-2) (2*a*b+b^2) (by grind) (by grind)
  have he : 2*a^2+d*(2*a*b+b^2)-2*(a+b)^2 = (d-2)*(2*a*b+b^2) := by grind
  grind

theorem degree_square (d A s : Rat) :
    2*d*A^2 ≤ d*(d+2)*(s-A)^2+2*(d+2)*s^2 := by
  have h1 := sq_nn ((d+2)*s-d*A)
  have he : d*(d+2)*(s-A)^2+2*(d+2)*s^2-2*d*A^2 =
      ((d+2)*s-d*A)^2 := by grind
  grind

theorem degree_four_strict (d p A : Rat) (hd : 4 ≤ d) (hp : 0 < p)
    (hA : (d-1)*p ≤ A) :
    (d+2)*p^2 < A^2 := by
  have hp2 := Rat.pow_pos hp (n:=2)
  have hd1 := sq_nn (d-4)
  have hd2 : 0 < (d-1)^2-(d+2) := by grind
  have hd3 := Rat.mul_pos hd2 hp2
  have hpA : 0 ≤ (d-1)*p := Rat.mul_nonneg (by grind) (Rat.le_of_lt hp)
  have hA2 := mul_nn (A-(d-1)*p) (A+(d-1)*p) (by grind) (by grind)
  have he : A^2-(d+2)*p^2 = (A-(d-1)*p)*(A+(d-1)*p)+
      ((d-1)^2-(d+2))*p^2 := by grind
  grind

theorem degree_three_no_universal (a t : Rat) :
    1/32 < (a+t-1/2)^2/4+a^2/2+t/8 := by
  have h1 := sq_nn (a-1/8)
  have h2 := sq_nn (a+t-1/4)
  have he : (a+t-1/2)^2/4+a^2/2+t/8-1/32 =
      1/128+(a-1/8)^2/2+(a+t-1/4)^2/4 := by grind
  grind

theorem degree_three_universal (a t : Rat) (ha : 0 ≤ a) (ht : 0 ≤ t) :
    1/32 ≤ (a+t-1/2)^2/4+(a^2+2*a*t)/4+t/8 := by
  by_cases h : 1/8 ≤ a
  · have h1 := sq_nn (a-1/4)
    have h2 := sq_nn t
    have h3 := mul_nn t (a-1/8) ht (by grind)
    have he : (a+t-1/2)^2/4+(a^2+2*a*t)/4+t/8-1/32 =
        (a-1/4)^2/2+t*(a-1/8)+t^2/4 := by grind
    grind
  · have h1 := sq_nn (t+2*a-1/4)
    have h2 := mul_nn (1/8-a) (1/8+a) (by grind) (by grind)
    have he : (a+t-1/2)^2/4+(a^2+2*a*t)/4+t/8-1/32 =
        (t+2*a-1/4)^2/4+1/64-a^2/2 := by grind
    grind

theorem single_triangle_gap (r x y b : Rat) :
    (x+y-b)^2/2 ≤ (r+y+2*x-1/2-2*b)^2/4+(r-1/2-y)^2/4 := by
  have h := sq_nn (r+x-1/2-b)
  have he : (r+y+2*x-1/2-2*b)^2/4+(r-1/2-y)^2/4-(x+y-b)^2/2 =
    (r+x-1/2-b)^2/2 := by grind
  grind

theorem triangle_AA (x y b : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hb : 0 ≤ b) (hxy : x+y ≤ 1) :
    0 ≤ 3*(x+y-b)^2/2+2*b*(x+y)-x^2-y^2-x*y+b+b^2/2 := by
  have h1 := sq_nn x
  have h2 := sq_nn y
  have h3 := sq_nn b
  have h4 := mul_nn x y hx hy
  have h5 := mul_nn b (1-x-y) hb (by grind)
  have he : 3*(x+y-b)^2/2+2*b*(x+y)-x^2-y^2-x*y+b+b^2/2 =
      (x^2+y^2)/2+2*x*y+b*(1-x-y)+2*b^2 := by grind
  grind

theorem triangle_AS (x y b : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hb : 0 ≤ b) (hy1 : y ≤ 1/2) :
    0 ≤ (x+y-b)^2+2*b*x-x^2+b+b^2/2 := by
  have h1 := sq_nn y
  have h2 := sq_nn b
  have h3 := mul_nn x y hx hy
  have h4 := mul_nn b (1-2*y) hb (by grind)
  have he : (x+y-b)^2+2*b*x-x^2+b+b^2/2 =
      2*x*y+y^2+b*(1-2*y)+3*b^2/2 := by grind
  grind

theorem triangle_AM (x b : Rat) (hb : 0 ≤ b) :
    0 ≤ (x-b)^2+2*b*x-x^2+b+b^2/2-b/2 := by
  have h1 := sq_nn b
  grind

theorem triangle_no_A (x y b m : Rat) (hb : 0 ≤ b) (hm : m ≤ 2) :
    0 ≤ (x+y-b)^2/2+b+b^2/2-m*b/2 := by
  have h1 := sq_nn (x+y-b)
  have h2 := sq_nn b
  have h3 := mul_nn (2-m) b (by grind) hb
  grind

theorem suppression_target (tau : Rat) : tau*(1-tau) ≤ 1/4 := by
  have h := sq_nn (tau-1/2)
  grind

theorem deletion_target (tau : Rat) (ht : 1/2 ≤ tau) :
    3*tau-7*tau^2/2 ≤ 5/8 := by
  have h := mul_nn (tau-1/2) (7*tau/2-5/4) (by grind) (by grind)
  grind

#print axioms mass_identity
#print axioms ordinary_constant
#print axioms single_constant
#print axioms triangle_constant
#print axioms universal_neighbor
#print axioms mass_bound
#print axioms degree_square
#print axioms degree_four_strict
#print axioms degree_three_no_universal
#print axioms degree_three_universal
#print axioms single_triangle_gap
#print axioms triangle_AA
#print axioms triangle_AS
#print axioms triangle_AM
#print axioms triangle_no_A
#print axioms suppression_target
#print axioms deletion_target
end LeafDensity93

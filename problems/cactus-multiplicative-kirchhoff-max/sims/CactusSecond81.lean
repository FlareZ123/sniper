import Std

/-! Integer-scaled algebra of the runner-up cactus theorem.
The graph/block identities and convexity reductions are supplied by the
mathematical manuscript.  These checks do not assert formalization of graphs. -/
namespace CactusSecond81

-- All mass variables are integer edge counts.
theorem spine_product (c M : Int) (hc : 3 <= c) (hM : 6 <= M) :
    3*(c+M-6) <= c*(M-3) := by
  have h := Int.mul_nonneg (show 0 <= c-3 by omega) (show 0 <= M-6 by omega)
  grind

theorem triangle_product (c M : Int) (hc : 3 <= c) (hM : 9 <= M) :
    3*(c+M-9) <= c*(M-6) := by
  have h := Int.mul_nonneg (show 0 <= c-3 by omega) (show 0 <= M-9 by omega)
  grind

theorem small_spine (c M : Int) (hc : 3 <= c) (hM : M = 4 \/ M = 5) :
    8*(c+M-6) <= 4*c*(M-1) := by
  rcases hM with h|h <;> subst M <;> omega

theorem BTT_product (c r : Int) (hc : 3 <= c) (hr : 1 <= r) :
    24*(c+r) <= 64*c*r := by
  have h := Int.mul_nonneg (show 0 <= c-3 by omega) (show 0 <= r-1 by omega)
  grind

theorem small_triangle (c r : Int) (hc : 3 <= c) (hr : 1 <= r) :
    24*(c+r-3) <= 64*c*r := by
  have h := BTT_product c r hc hr
  omega

theorem TBTT_gap (e : Int) (he : 1 <= e) :
    8*(e+6) < 24+36*e := by omega

theorem two_triangles_product (e r : Int) (hr : 1 <= r) (hre : r <= e) :
    3*(e+2) <= (e+3-r)*(r+2) := by
  have h := Int.mul_nonneg (show 0 <= e-r by omega) (show 0 <= r-1 by omega)
  grind

theorem one_triangle_left (c r : Int) (hc : 1 <= c) (hr : 1 <= r) :
    c+r+1 <= c*(r+2) := by
  have h := Int.mul_nonneg (show 0 <= c-1 by omega) (show 0 <= r+1 by omega)
  grind

theorem one_triangle_right (c r : Int) (hc : 3 <= c) (hr : 2 <= r) :
    c+r-2 <= c*(r-1) := by
  have h := Int.mul_nonneg (show 0 <= c-1 by omega) (show 0 <= r-2 by omega)
  grind

-- Concavity of j*(M-j): interpolation via endpoint differences.
theorem path_internal_bound (j r : Int) (hj : 1 <= j) (hjr : j <= r) :
    r+2 <= j*(r+3-j) := by
  have h := Int.mul_nonneg (show 0 <= j-1 by omega) (show 0 <= r+2-j by omega)
  grind

theorem bridge_internal_bound (j r : Int) (hj : 1 <= j) (hjr : j < r) :
    r-1 <= j*(r-j) := by
  have h := Int.mul_nonneg (show 0 <= j-1 by omega) (show 0 <= r-j-1 by omega)
  grind

-- Lollipop vs long cycle: scaled internal index difference.
theorem long_internal (p : Int) (hp : 1 <= p) :
    1 <= p*(p*p+9*p-9) := by
  have hpp := Int.mul_nonneg (show 0 <= p by omega) (show 0 <= p by omega)
  have h := Int.mul_nonneg (show 0 <= p-1 by omega) (show 0 <= p*p+10*p+1 by omega)
  grind

theorem long_internal_strict (p : Int) (hp : 2 <= p) :
    1 < p*(p*p+9*p-9) := by
  have hpp := Int.mul_nonneg (show 0 <= p by omega) (show 0 <= p by omega)
  have h := Int.mul_pos (show 0 < p-1 by omega) (show 0 < p*p+10*p+1 by omega)
  grind

theorem long_tail_term (p R : Int) (hp : 1 <= p) (hR : 1 <= R) :
    7*(R+p-1) <= R*p*(p+6) := by
  have h1 := Int.mul_nonneg (show 0 <= R-1 by omega) (show 0 <= p+7 by omega)
  have h2 := Int.mul_nonneg (show 0 <= p-1 by omega) (show 0 <= R*(p+7)-7 by grind)
  grind

theorem long_cross_term (p R : Int) (hp : 1 <= p) (hR : 1 <= R) :
    2*(p+3) <= 3*R*(p+2) := by
  have h := Int.mul_nonneg (show 0 <= R-1 by omega) (show 0 <= p+2 by omega)
  grind

theorem lone_full_cycle (e : Int) (he : 3 <= e) :
    28*(e-1)+1 < e*(e*e+9*e-9) := by
  have h1 := Int.mul_nonneg (show 0 <= e by omega) (show 0 <= e by omega)
  have h2 := Int.mul_pos (show 0 < e-1 by omega) (show 0 < e*e+10*e-27 by omega)
  grind

theorem long_vs_split (L R e : Int) (hL : 0 <= L) (hR : e+2 <= R) (he : 1 <= e) :
    28*(e+2) < 1+(28+8*L)*R := by
  have h := Int.mul_nonneg hL (show 0 <= R by omega)
  grind

theorem lone_vs_branch (e : Int) (he : 3 <= e) :
    12*(e+1) < 28*(e-1)+1 := by omega

theorem lone_split_vs_branch (e : Int) (he : 3 <= e) :
    12*(e+1) < 28*(e-1) := by omega

theorem even_split_vs_imbalance (e : Int) (he : 2 <= e) :
    28*(e+2) < 84*e := by omega

theorem odd_split_vs_imbalance (e : Int) (he : 2 <= e) :
    28*(e-1) < 168*e := by omega

-- For the second-center convexity argument, the weighted potential at the
-- first interior triangle leaf is bounded by the endpoint potential.
-- These are all multiplied by 3 (the triangle half-length is 1/3).
theorem second_center_bound (M a : Int) (ha : a <= 3) :
    2*(M-6) <= 2*(M-a)+(M-2*a)-M := by omega

-- Exact adjacent swap deficit using 3*W and the two block masses.
def scaledPair (L R : Int) (A B : Bool) : Int :=
  let a := if A then 3 else 1
  let b := if B then 3 else 1
  let la := if A then 2 else 3
  let lb := if B then 2 else 3
  la*L*(b+R) + lb*(L+a)*R

theorem swap_TB_BT (L R : Int) :
    scaledPair L R true false - scaledPair L R false true = 7*(R-L) := by
  simp [scaledPair]
  grind

#print axioms spine_product
#print axioms triangle_product
#print axioms small_spine
#print axioms BTT_product
#print axioms small_triangle
#print axioms TBTT_gap
#print axioms two_triangles_product
#print axioms one_triangle_left
#print axioms one_triangle_right
#print axioms path_internal_bound
#print axioms bridge_internal_bound
#print axioms long_internal
#print axioms long_internal_strict
#print axioms long_tail_term
#print axioms long_cross_term
#print axioms lone_full_cycle
#print axioms long_vs_split
#print axioms lone_vs_branch
#print axioms lone_split_vs_branch
#print axioms even_split_vs_imbalance
#print axioms odd_split_vs_imbalance
#print axioms second_center_bound
#print axioms swap_TB_BT
end CactusSecond81

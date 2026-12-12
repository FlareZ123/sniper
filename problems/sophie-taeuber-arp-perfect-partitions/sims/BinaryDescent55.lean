import Lean

namespace BinaryDescent55

-- J = [[a,b],[b,c]], z=(m,-n).  The scale-rank-one term has
-- determinant zero, so the determinant of the Lorentz Gram is exact.
def q (a b c x y : Int) : Int := a*x*x+2*b*x*y+c*y*y
def p (a b c x y u v : Int) : Int := a*x*u+b*x*v+b*y*u+c*y*v

theorem gram_det (a b c n m h : Int) :
    (12*n*n+h*a)*(12*m*m+h*c)-(12*n*m+h*b)^2 =
      h*h*(a*c-b*b)+12*h*q a b c m (-n) := by
  unfold q
  grind

theorem binary_polar_det (a b c x y u v : Int) :
    q a b c x y*q a b c u v-(p a b c x y u v)^2 =
      (a*c-b*b)*(x*v-y*u)^2 := by
  unfold q p
  grind

theorem binary_reduction (a b c n m x y t r : Int)
    (h : q a b c m (-n)=2*r*t) :
    2*r*t*q a b c x y =
      (p a b c x y m (-n))^2-(b*b-a*c)*(n*x+m*y)^2 := by
  have he := binary_polar_det a b c x y m (-n)
  rw [h] at he
  grind

theorem binary_mixed_reduction (a b c n m x y u v t r : Int)
    (h : q a b c m (-n)=2*r*t) :
    2*r*t*p a b c x y u v =
      p a b c x y m (-n)*p a b c u v m (-n)-
      (b*b-a*c)*(n*x+m*y)*(n*u+m*v) := by
  unfold p q at *
  grind

theorem split_factor (a b c n m d : Int) (h : d*d=b*b-a*c) :
    (a*m-b*n-d*n)*(a*m-b*n+d*n) = a*q a b c m (-n) := by
  unfold q
  grind

theorem descent_det (a b c n m : Int) :
    n*(b*m-c*n)-m*(a*m-b*n) = -q a b c m (-n) := by
  unfold q
  grind

-- Signed determinant restriction: use a label whose primitive profile
-- has the same sign as the nonzero t.  This version has both positive.
theorem determinant_budget (delta ci r t : Int)
    (hc : 0 < ci) (hdet : 0 <= delta*ci*ci-24*r*t*ci) :
    24*r*t <= delta*ci := by
  by_cases h : 24*r*t <= delta*ci
  · exact h
  · have hp : 0 < 24*r*t-delta*ci := by omega
    have hq := Int.mul_pos hp hc
    have he : (24*r*t-delta*ci)*ci = 24*r*t*ci-delta*ci*ci := by grind
    omega

theorem defect_budget (delta ci r t g D : Int)
    (hr : 0 < r) (hg : 0 <= g) (hd : 0 <= delta)
    (h1 : 24*r*t <= delta*ci) (h2 : g*ci <= D*r) :
    24*g*t <= delta*D := by
  have ha := Int.mul_le_mul_of_nonneg_left h1 hg
  have hb := Int.mul_le_mul_of_nonneg_left h2 hd
  have hc : r*(24*g*t) <= r*(delta*D) := by grind
  by_cases h : 24*g*t <= delta*D
  · exact h
  · have hp : 0 < 24*g*t-delta*D := by omega
    have hq := Int.mul_pos hr hp
    have he : r*(24*g*t-delta*D)=r*(24*g*t)-r*(delta*D) := by grind
    omega

-- Fix the short triples and the two quadratic values plus polar product.
-- At least one nonzero short span suffices to determine both long spans.
theorem recover_longs (x1 x2 z1 z2 y1 y2 : Int)
    (hy : y1 ≠ 0 ∨ y2 ≠ 0)
    (h1 : 2*x1*y1=2*z1*y1) (h2 : 2*x2*y2=2*z2*y2)
    (h3 : x1*y2+x2*y1=z1*y2+z2*y1) : x1=z1 ∧ x2=z2 := by
  rcases hy with h | h
  · have he : (x1-z1)*y1=0 := by grind
    have hx : x1=z1 := by
      rcases Int.mul_eq_zero.mp he with hz | hz
      · omega
      · contradiction
    have he2 : (x2-z2)*y1=0 := by rw [hx] at h3; grind
    have hx2 : x2=z2 := by
      rcases Int.mul_eq_zero.mp he2 with hz | hz
      · omega
      · contradiction
    exact ⟨hx,hx2⟩
  · have he : (x2-z2)*y2=0 := by grind
    have hx : x2=z2 := by
      rcases Int.mul_eq_zero.mp he with hz | hz
      · omega
      · contradiction
    have he2 : (x1-z1)*y2=0 := by rw [hx] at h3; grind
    have hx1 : x1=z1 := by
      rcases Int.mul_eq_zero.mp he2 with hz | hz
      · omega
      · contradiction
    exact ⟨hx1,hx⟩

#print axioms gram_det
#print axioms binary_polar_det
#print axioms binary_reduction
#print axioms binary_mixed_reduction
#print axioms split_factor
#print axioms descent_det
#print axioms determinant_budget
#print axioms defect_budget
#print axioms recover_longs
end BinaryDescent55

import Std
open Lean.Grind Std
namespace SymmetricFourDirector
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false

-- Weighted quaternion product, plus the p-coordinate residual block.
-- For s^2<=1 choose r^2=1-s^2. Set unused x coordinates to zero.
theorem weighted_quaternion (u v a b c x y z s r : R)
    (hr : s*s+r*r=1) :
    (s*u*v-a*x-b*y-c*z)*(s*u*v-a*x-b*y-c*z) +
    (u*x+s*v*a+b*z-c*y)*(u*x+s*v*a+b*z-c*y) +
    (u*y+s*v*b+c*x-a*z)*(u*y+s*v*b+c*x-a*z) +
    (u*z+s*v*c+a*y-b*x)*(u*z+s*v*c+a*y-b*x) +
    (r*v*a)*(r*v*a)+(r*v*b)*(r*v*b)+(r*v*c)*(r*v*c) =
    s*s*u*u*v*v+u*u*(x*x+y*y+z*z)+v*v*(a*a+b*b+c*c)+
    (a*a+b*b+c*c)*(x*x+y*y+z*z) := by grind

-- Above the threshold take the ordinary quaternion product and a fifth square.
theorem five_quaternion (u v a b c x y z r : R) :
    (u*v-a*x-b*y-c*z)*(u*v-a*x-b*y-c*z) +
    (u*x+v*a+b*z-c*y)*(u*x+v*a+b*z-c*y) +
    (u*y+v*b+c*x-a*z)*(u*y+v*b+c*x-a*z) +
    (u*z+v*c+a*y-b*x)*(u*z+v*c+a*y-b*x) + (r*u*v)*(r*u*v) =
    (1+r*r)*u*u*v*v+u*u*(x*x+y*y+z*z)+v*v*(a*a+b*b+c*c)+
    (a*a+b*b+c*c)*(x*x+y*y+z*z) := by grind

-- Cross product perpendicular to both input vectors.
theorem cross_perp_left (a b c x y z : R) :
    a*(b*z-c*y)+b*(c*x-a*z)+c*(a*y-b*x)=0 := by grind

theorem cross_perp_right (a b c x y z : R) :
    x*(b*z-c*y)+y*(c*x-a*z)+z*(a*y-b*x)=0 := by grind

theorem dot_cross_norm (a b c x y z : R) :
    (a*x+b*y+c*z)*(a*x+b*y+c*z)+
    (b*z-c*y)*(b*z-c*y)+(c*x-a*z)*(c*x-a*z)+(a*y-b*x)*(a*y-b*x)=
    (a*a+b*b+c*c)*(x*x+y*y+z*z) := by grind

-- No real 3-by-3 skew map can be a unit isometry. The diagonal norm
-- constraints and one off-diagonal scalar product alone contradict.
theorem skew_three_no_isometry (a b c : R)
    (h1 : b*b+c*c=1) (h2 : a*a+c*c=1) (h3 : a*a+b*b=1)
    (h12 : a*b=0) : False := by
  have ha : a*a+a*a=1 := by grind
  have hb : b*b+b*b=1 := by grind
  have h : (a*a)*(b*b)=0 := by grind
  have hp : 0 < (a*a)*(b*b) := OrderedRing.mul_pos (by grind) (by grind)
  grind

-- Rank-one difference cannot be a nonzero scalar 3-by-3 identity.
-- If M = aa^T - bb^T, det M = 0 identically; scalar diagonals and
-- zero off-diagonals then force the scalar to vanish.
theorem rank_two_det (a b c x y z : R) :
    (a*a-x*x)*((b*b-y*y)*(c*c-z*z)-(b*c-y*z)*(b*c-y*z))-
    (a*b-x*y)*((a*b-x*y)*(c*c-z*z)-(a*c-x*z)*(b*c-y*z))+
    (a*c-x*z)*((a*b-x*y)*(b*c-y*z)-(a*c-x*z)*(b*b-y*y))=0 := by grind

theorem rank_two_scalar_zero (a b c x y z k : R)
    (h1 : a*a-x*x=k) (h2 : b*b-y*y=k) (h3 : c*c-z*z=k)
    (h12 : a*b-x*y=0) (h13 : a*c-x*z=0) (h23 : b*c-y*z=0) : k=0 := by
  have hd := rank_two_det a b c x y z
  rw [h1,h2,h3,h12,h13,h23] at hd
  have hk : k*k*k=0 := by grind
  by_cases hn : k = 0
  · exact hn
  · have hkk : k*k ≠ 0 := by grind
    have hkkk : k*k*k ≠ 0 := by grind
    exact False.elim (hkkk hk)

#print axioms weighted_quaternion
#print axioms five_quaternion
#print axioms cross_perp_left
#print axioms cross_perp_right
#print axioms dot_cross_norm
#print axioms skew_three_no_isometry
#print axioms rank_two_det
#print axioms rank_two_scalar_zero
end SymmetricFourDirector

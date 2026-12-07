import Lean
open Lean.Grind

/-! Algebraic components of the independent A87 rectangular review and
    the five-row distance-three construction. The finite-field trace,
    dimension arguments, and finite cardinality steps are in the manuscript. -/
namespace ClubRectangular87
variable {F : Type} [Field F]

def Q (a b c d e f x y z : F) : F :=
  a*x*x+b*y*y+c*z*z+d*x*y+e*x*z+f*y*z

def polar (a b c d e f x y z u v w : F) : F :=
  2*a*x*u+2*b*y*v+2*c*z*w+d*(x*v+y*u)+e*(x*w+z*u)+f*(y*w+z*v)

-- A nonzero ternary quadratic has a nonzero value even over F_2.
theorem quadraticNonzeroValue (a b c d e f : F)
    (h : a≠0 ∨ b≠0 ∨ c≠0 ∨ d≠0 ∨ e≠0 ∨ f≠0) :
    ∃ x y z : F, Q a b c d e f x y z ≠ 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  have hz (x y z : F) : Q a b c d e f x y z = 0 := by
    by_cases hq : Q a b c d e f x y z = 0
    · exact hq
    · exact False.elim (hn ⟨x,y,z,hq⟩)
  have h1 := hz 1 0 0
  have h2 := hz 0 1 0
  have h3 := hz 0 0 1
  have h4 := hz 1 1 0
  have h5 := hz 1 0 1
  have h6 := hz 0 1 1
  simp [Q] at h1 h2 h3 h4 h5 h6
  grind

-- No division by 2 is involved in eliminating one mixed coefficient.
theorem polarExpansion (a b c d e f x y z u v w s t : F) :
    Q a b c d e f (s*x+t*u) (s*y+t*v) (s*z+t*w) =
      s*s*Q a b c d e f x y z+t*t*Q a b c d e f u v w+
        s*t*polar a b c d e f x y z u v w := by
  unfold Q polar
  grind

-- Nonzero alternating part in the last two coordinates forces both
-- rank-one factors to have zero first coordinate, over every characteristic.
theorem zeroFirst (a b c x y z : F)
    (h1 : a*y=b*x) (h2 : a*z=c*x) (h3 : b*z≠c*y) : a=0 ∧ x=0 := by
  have ha : a*(b*z-c*y)=0 := by grind
  have hx : x*(b*z-c*y)=0 := by grind
  grind

-- A quadratic function (u-k)(v-k) has duplicate zero values for u != v.
-- Finiteness then gives a missing value; no case split on characteristic.
theorem duplicateRoots (u v : F) :
    (u-u)*(v-u)=0 ∧ (u-v)*(v-v)=0 := by grind

theorem symmetricOffDiagonalAvoid (a b c d u v s k : F)
    (ha : a*c=1) (hb : a*d=u-k) (hc : b*c=v-k) (hd : b*d=s)
    (hmiss : s≠(u-k)*(v-k)) : False := by grind

-- Distinct affine directions (1,u-k) and (1,u-j) intersect explicitly.
theorem distinctDirectionsIntersect (u k j a b c d : F) (h : k≠j) :
    ∃ x y : F, a+x=c+y ∧ b+x*(u-k)=d+y*(u-j) := by
  have hj : j-k≠0 := by grind
  let x := (d-b+(a-c)*(u-j))/(j-k)
  let y := a-c+x
  have hm : x*(j-k)=d-b+(a-c)*(u-j) := by
    dsimp [x]
    grind
  refine ⟨x,y,?_,?_⟩ <;> dsimp [y] <;> grind

-- Exact rank-one condition when the top-left entry is prescribed as 1.
theorem lastRowDirection (a b c x y u v s k l z w : F)
    (h1 : a*x=1) (h2 : a*y=u-k) (h3 : b*x=v-k) (h4 : b*y=s-l)
    (h5 : c*x=z) (h6 : c*y=w) :
    l=s-(u-k)*(v-k) ∧ w=z*(u-k) := by grind

-- The degree-six rectangular Hankel obstruction, with no division.
theorem hankelObstruction (a b c x y z w : F)
    (h00 : a*y-b*x=1) (h01 : a*z-b*y=0) (h02 : a*w-b*z=1)
    (h10 : b*y-c*x=1) (h11 : b*z-c*y=0) (h12 : b*w-c*z=0) : False := by
  have h1 : a*(b*z-c*y)-b*((b*y-c*x)+(a*z-b*y))+c*(a*y-b*x)=0 := by grind
  have h2 : a*(b*w-c*z)-b*((b*z-c*y)+(a*w-b*z))+c*(a*z-b*y)=0 := by grind
  rw [h11,h10,h01,h00] at h1
  rw [h12,h11,h02,h01] at h2
  grind

-- The two equal nonzero quadratic-field displacement pairs force a relation
-- between the base-field coefficients a,b and the quadratic generator alpha.
theorem quadraticHead (a b c alpha u v d : F)
    (hD : (b-a*alpha)*u=0) (hE : (b-a*alpha)*v=d)
    (hF : c*u-a*v=d) (hd : d≠0) : b-a*alpha= -a := by
  have hu : u=0 := by grind
  grind

#print axioms quadraticNonzeroValue
#print axioms polarExpansion
#print axioms zeroFirst
#print axioms duplicateRoots
#print axioms symmetricOffDiagonalAvoid
#print axioms distinctDirectionsIntersect
#print axioms lastRowDirection
#print axioms hankelObstruction
#print axioms quadraticHead
end ClubRectangular87

import Std

namespace AffineGlobal48

-- Adjugate of X = I+5J+diag(x,y,z), with J the all-ones matrix.
def a11 (y z : Rat) := (6+y)*(6+z)-25
def a22 (x z : Rat) := (6+x)*(6+z)-25
def a33 (x y : Rat) := (6+x)*(6+y)-25
def a12 (z : Rat) := -5*(1+z)
def a13 (y : Rat) := -5*(1+y)
def a23 (x : Rat) := -5*(1+x)
def detX (x y z : Rat) := (6+x)*(6+y)*(6+z)+250-25*(18+x+y+z)

-- All nine entries of X*adj(X), not merely a local approximation.
theorem adjugate_identity (x y z : Rat) :
  (6+x)*a11 y z+5*a12 z+5*a13 y=detX x y z ∧
  (6+x)*a12 z+5*a22 x z+5*a23 x=0 ∧
  (6+x)*a13 y+5*a23 x+5*a33 x y=0 ∧
  5*a11 y z+(6+y)*a12 z+5*a13 y=0 ∧
  5*a12 z+(6+y)*a22 x z+5*a23 x=detX x y z ∧
  5*a13 y+(6+y)*a23 x+5*a33 x y=0 ∧
  5*a11 y z+5*a12 z+(6+z)*a13 y=0 ∧
  5*a12 z+5*a22 x z+(6+z)*a23 x=0 ∧
  5*a13 y+5*a23 x+(6+z)*a33 x y=detX x y z := by
  simp [a11,a22,a33,a12,a13,a23,detX] <;> grind

-- No nonzero-diagonal or smallness assumption on x,y,z.
-- These are exactly the three off-diagonal equations after clearing
-- det(X), together with the A-norm weighted trace equation.
theorem global_diagonal_obstruction (x y z : Rat)
    (h : x+4*y+9*z=0)
    (hxy : x*y*(1+z)=0) (hxz : x*z*(1+y)=0) (hyz : y*z*(1+x)=0) :
    x=0 ∧ y=0 ∧ z=0 := by
  by_cases hx : x=0 <;> by_cases hy : y=0 <;> by_cases hz : z=0 <;> grind

-- Direct cofactor equations (multiplication by det X removes the inverse).
theorem global_cofactor_obstruction (x y z : Rat)
    (h : x+4*y+9*z=0)
    (hxy : x*y*a12 z=0) (hxz : x*z*a13 y=0) (hyz : y*z*a23 x=0) :
    x=0 ∧ y=0 ∧ z=0 := by
  apply global_diagonal_obstruction x y z h <;>
    simp [a12,a13,a23] at hxy hxz hyz <;> grind

-- The four sign equations, for arbitrary symmetric D.
def form (d1 d2 d3 p q r x y z : Rat) : Rat :=
  d1*x*x+d2*y*y+d3*z*z+2*p*x*y+2*q*x*z+2*r*y*z

theorem sign_rectangle (a b c d1 d2 d3 p q r : Rat)
    (ha : a≠0) (hb : b≠0) (hc : c≠0)
    (h1 : form d1 d2 d3 p q r a b c=0)
    (h2 : form d1 d2 d3 p q r (-a) b c=0)
    (h3 : form d1 d2 d3 p q r a (-b) c=0)
    (h4 : form d1 d2 d3 p q r (-a) (-b) c=0) :
    p=0 ∧ q=0 ∧ r=0 ∧ d1*a*a+d2*b*b+d3*c*c=0 := by
  simp [form] at h1 h2 h3 h4
  have hp : 8*p*a*b=0 := by grind
  have hq : 8*q*a*c=0 := by grind
  have hr : 8*r*b*c=0 := by grind
  grind

#print axioms adjugate_identity
#print axioms global_diagonal_obstruction
#print axioms global_cofactor_obstruction
#print axioms sign_rectangle

-- A general positive diagonal plus rank-one metric.  Here u,v,w are the
-- components of the rank-one vector, and m is the relevant diagonal term.
theorem rank_one_cofactor (u v w m d : Rat) :
    (u*w)*(v*w)-(u*v)*(m+w*w+d) = -u*v*(m+d) := by grind

-- The positivity of both the baseline diagonal entries and the norm
-- weights is sufficient for global uniqueness.  No local restriction.
theorem global_rank_one_obstruction (x y z a b c u v w : Rat)
    (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hu : 0<u) (hv : 0<v) (hw : 0<w)
    (h : a*x+b*y+c*z=0)
    (hxy : x*y*(w+z)=0) (hxz : x*z*(v+y)=0) (hyz : y*z*(u+x)=0) :
    x=0 ∧ y=0 ∧ z=0 := by
  have hau := Rat.mul_pos ha hu
  have hbv := Rat.mul_pos hb hv
  have hcw := Rat.mul_pos hc hw
  by_cases hx : x=0 <;> by_cases hy : y=0 <;> by_cases hz : z=0 <;> try grind
  have hx' : x = -u := by grind
  have hy' : y = -v := by grind
  have hz' : z = -w := by grind
  rw [hx',hy',hz'] at h
  have hsum : a*u+b*v+c*w=0 := by grind
  grind

#print axioms rank_one_cofactor
#print axioms global_rank_one_obstruction
end AffineGlobal48

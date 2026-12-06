import Std

/-! Universal local algebra for the odd-primary cone theorem. The finite
    graph support/signed-component argument is analytic in the manuscript. -/
namespace ConeFourOdd78
open Lean.Grind

variable {R : Type} [CommRing R]

def f4 (x y : R) : R := x^3+x^2*y+x*y^2+y^3
def a (x y : R) : R := y-x
def b (x y : R) : R := y^2-x^2

theorem fourth_power (x y : R) (hx : x^4=0) (h : f4 x y=0) : y^4=0 := by
  have he : (y-x)*f4 x y=y^4-x^4 := by unfold f4; grind
  rw [h,hx] at he
  grind

theorem aa (x y : R) : a x y * a x y=b x y-2*x*a x y := by
  unfold a b; grind

theorem ab (x y : R) (h : f4 x y=0) :
    a x y*b x y = -2*x*b x y-2*x^2*a x y-4*x^3 := by
  unfold a b f4 at *; grind

theorem bb (x y : R) (hx : x^4=0) (h : f4 x y=0) :
    b x y*b x y = -2*x^2*b x y := by
  have hy := fourth_power x y hx h
  unfold b; grind

theorem rim_literal (x y z : R) (hy : f4 x y=0) (hz : f4 x z=0) :
    f4 y z=a x y*b x z+b x y*a x z-4*x^3 := by
  unfold f4 a b at *; grind

theorem rim_eigen (y z : R) (hy : y^4=0) (hz : z^4=0) :
    (y-z)*f4 y z=0 := by unfold f4; grind

-- These are literal elements of the hub-only quotient. The three relation
-- generators are obtained by a triangular change from r, a_i*r, b_i*r.
def r1 (x y z : R) := a x y*b x z+b x y*a x z-4*x^3
def r2 (x y z : R) := b x y*b x z-2*x^2*a x y*a x z-4*x^3*(a x y+a x z)
def r3 (x y z : R) := 4*x^3*(a x y*a x z+b x y+b x z)

theorem r2_change (x y z : R) (hx : x^4=0) (hy : f4 x y=0) :
    r2 x y z = (a x y+2*x)*r1 x y z := by
  have ha := aa x y
  have hab := ab x y hy
  have h4 : x*x^3=0 := by grind
  unfold r1 r2
  calc
    _ = (a x y*a x y)*b x z+a x y*b x y*a x z-4*x^3*a x y+
        2*x*(a x y*b x z+b x y*a x z-4*x^3) := by rw [ha,hab]; grind
    _ = _ := by grind

theorem r3_change (x y z : R) (hx : x^4=0) (hy : f4 x y=0) :
    r3 x y z = -(b x y*r1 x y z+2*x*r2 x y z+2*x^2*r1 x y z) := by
  have hab := ab x y hy
  have hbb := bb x y hx hy
  have h5 : x^5=0 := by grind
  unfold r1 r2 r3
  calc
    _ = -((a x y*b x y)*b x z+(b x y*b x y)*a x z-4*x^3*b x y+
      2*x*(b x y*b x z-2*x^2*a x y*a x z-4*x^3*(a x y+a x z))+
      2*x^2*(a x y*b x z+b x y*a x z-4*x^3)) := by rw [hab,hbb]; grind
    _ = _ := by grind

-- Actual equality of the three-generator scalar spans, including reverse.
theorem exact_three_span (x y z w : R) (hx : x^4=0) (hy : f4 x y=0) :
    (∃ c d e : R, w=c*r1 x y z+d*(a x y*r1 x y z)+e*(b x y*r1 x y z)) ↔
    (∃ c d e : R, w=c*r1 x y z+d*r2 x y z+e*r3 x y z) := by
  have h2 := r2_change x y z hx hy
  have h3 := r3_change x y z hx hy
  constructor
  · rintro ⟨c,d,e,rfl⟩
    refine ⟨c-2*x*d-2*x^2*e,d-2*x*e,-e,?_⟩
    grind
  · rintro ⟨c,d,e,rfl⟩
    refine ⟨c+2*x*d-6*x^2*e,d-2*x*e,-e,?_⟩
    grind

-- The literal top x^3 layer becomes the cubic-algebra vertex basis.
theorem top_square (x y : R) (hx : x^4=0) :
    x^3*a x y*a x y=x^3*b x y := by have h := aa x y; grind

theorem top_cube (x y : R) (hx : x^4=0) (hy : f4 x y=0) :
    x^3*a x y*a x y*a x y=0 := by
  have h1 := top_square x y hx
  have h2 := ab x y hy
  have h4 : x^4=0 := hx
  have h5 : x^5=0 := by grind
  have h6 : x^6=0 := by grind
  calc
    _ = x^3*(a x y*b x y) := by grind
    _ = 0 := by rw [h2]; grind

-- Triangle removal in the top layer; q is an inverse of 2. Written using
-- the exact lifted endpoint pair relations, so no division by 3 is used.
theorem triangle_top (x ai aj ak bi bj bk q : R)
    (hq : 2*q=1)
    (hij : x*(ai*bj+bi*aj)=0)
    (hik : x*bi*bk=2*x^3*ai*ak)
    (hjk : x*bj*bk=2*x^3*aj*ak) : x^3*ai*aj*ak=0 := by
  have h : 4*x^3*ai*aj*ak=0 := calc
    _ = ai*(x*bj*bk)+aj*(x*bi*bk) := by rw [hik,hjk]; grind
    _ = (x*(ai*bj+bi*aj))*bk := by grind
    _ = 0 := by rw [hij]; grind
  calc
    _ = q*q*(4*x^3*ai*aj*ak) := by grind
    _ = 0 := by rw [h]; grind

-- Cubic-algebra edge identities, derived solely from the defining ideal.
def f3 (u v : R) := u^2+u*v+v^2

theorem cubic_move (u v : R) (hu : u^3=0) (h : f3 u v=0) :
    u*v^2+u^2*v=0 := by
  have h' : u*f3 u v=0 := by rw [h]; grind
  unfold f3 at h'; grind

theorem cubic_collision (u v : R) (hu : u^3=0) (hv : v^3=0) (h : f3 u v=0) :
    u^2*v^2=0 := by
  have h' : u*v*f3 u v=0 := by rw [h]; grind
  unfold f3 at h'; grind

def p1 (u t : R) := u+2*t
def p2 (u t : R) := u^2+t*u-2*t^2

theorem lift_move_poly (u v t : R) (hu : u^3=0) (h : f3 u v=0) :
    p1 u t*p2 v t+p2 u t*p1 v t = -8*t^3 := by
  have hm := cubic_move u v hu h
  unfold f3 p1 p2 at *; grind

theorem lift_collision_poly (u v t : R) (hu : u^3=0) (hv : v^3=0) (h : f3 u v=0) :
    p2 u t*p2 v t = 3*u*v*t^2-2*(u+v)*t^3+4*t^4 := by
  have hm := cubic_move u v hu h
  have hc := cubic_collision u v hu hv h
  unfold f3 p2 at *; grind

-- Explicit coefficient identities in the truncated degree-three convolution
-- with arbitrary external polynomial coefficients c0,c1,c2,c3.
theorem move_coefficients (u v : R) (h : f3 u v=0) (hm : u*v^2+u^2*v=0)
    (c0 c1 c2 c3 : R) :
    let e0 := u*v^2+u^2*v
    let e1 := 2*(u^2+u*v+v^2)
    let e2 : R := 0
    let e3 : R := -8
    e0*c0=0 ∧ e0*c1+e1*c0=0 ∧
      e0*c2+e1*c1+e2*c0=0 ∧ e0*c3+e1*c2+e2*c1+e3*c0= -8*c0 := by
  unfold f3 at h
  dsimp; grind

theorem collision_coefficients (u v : R) (h : f3 u v=0) (hm : u*v^2+u^2*v=0)
    (hc : u^2*v^2=0) (c0 c1 c2 c3 : R) :
    let e0 := u^2*v^2
    let e1 := u*v^2+u^2*v
    let e2 := u*v-2*(u^2+v^2)
    let e3 := -2*(u+v)
    e0*c0=0 ∧ e0*c1+e1*c0=0 ∧
      e0*c2+e1*c1+e2*c0=3*u*v*c0 ∧
      e0*c3+e1*c2+e2*c1+e3*c0=3*u*v*c1-2*(u+v)*c0 := by
  unfold f3 at h
  dsimp; grind

-- Actual coefficients used by the retraction at h=0 and h=2.
theorem retraction_move (q c : R) (hq : 2*q=1) :
    -q*(-8*c)=4*c := by grind

theorem retraction_collision (q u v c0 c1 : R) (hq : 2*q=1) :
    -q*(3*u*v*c1-2*(u+v)*c0) =
      2*(-3*q*q)*(u*v*c1+2*(u+v)*c0)+4*(u+v)*c0 := by grind

-- Bipartite-token sign bookkeeping in the exceptional h=1 map.
theorem two_token_sign (s t c : R) (h : s*t= -1) : -2*s*t*c=2*c := by grind

theorem three_token_sign (s t w r c : R) (h : s*t= -1) :
    -2*s*t*w*r*c=2*(w*r*c) := by grind

theorem sign_slide (s t c : R) (h : s+t=0) : s*c+t*c=0 := by grind

#print axioms fourth_power
#print axioms aa
#print axioms ab
#print axioms bb
#print axioms rim_literal
#print axioms rim_eigen
#print axioms exact_three_span
#print axioms top_square
#print axioms top_cube
#print axioms triangle_top
#print axioms lift_move_poly
#print axioms lift_collision_poly
#print axioms move_coefficients
#print axioms collision_coefficients
#print axioms retraction_move
#print axioms retraction_collision
#print axioms two_token_sign
#print axioms three_token_sign
#print axioms sign_slide
end ConeFourOdd78

import Lean
open Lean.Grind

namespace KantorCharThree37

variable {K : Type} [CommRing K] [IsCharP K 3]

structure V (K : Type) where
  x : K
  y : K
  z : K

def dot (u v : V K) : K := u.x*v.x+u.y*v.y+u.z*v.z

def cross (u v : V K) : V K :=
  ⟨u.y*v.z-u.z*v.y,u.z*v.x-u.x*v.z,u.x*v.y-u.y*v.x⟩

structure Six (K : Type) where
  a : K
  b : K
  c : K
  e : K
  f : K
  g : K

-- H_m = a*x^2*y^2+b*x^2*z^2+c*y^2*z^2+e*x^2*y*z+f*x*y^2*z+g*x*y*z^2.
-- The following expression is d^T Hess(H_m)(u) d, with each entry differentiated.
def hessian (m : Six K) (u d : V K) : K :=
  (2*m.a*u.y^2+2*m.b*u.z^2+2*m.e*u.y*u.z)*d.x^2+
  (2*m.a*u.x^2+2*m.c*u.z^2+2*m.f*u.x*u.z)*d.y^2+
  (2*m.b*u.x^2+2*m.c*u.y^2+2*m.g*u.x*u.y)*d.z^2+
  2*(4*m.a*u.x*u.y+2*m.e*u.x*u.z+2*m.f*u.y*u.z+m.g*u.z^2)*d.x*d.y+
  2*(4*m.b*u.x*u.z+2*m.e*u.x*u.y+m.f*u.y^2+2*m.g*u.y*u.z)*d.x*d.z+
  2*(4*m.c*u.y*u.z+m.e*u.x^2+2*m.f*u.x*u.y+2*m.g*u.x*u.z)*d.y*d.z

def tensor (m : Six K) (v : V K) : K :=
  -m.c*v.x^2-m.b*v.y^2-m.a*v.z^2-2*m.g*v.x*v.y-2*m.f*v.x*v.z-2*m.e*v.y*v.z

set_option maxHeartbeats 6000000 in
theorem hessianTensor (m : Six K) (u d : V K) :
    hessian m u d=tensor m (cross u d) := by
  cases m; cases u; cases d; unfold hessian tensor cross; grind

set_option maxHeartbeats 6000000 in
theorem hessianExchange (m : Six K) (u d : V K) :
    hessian m u d=hessian m d u := by
  cases m; cases u; cases d; unfold hessian; grind

-- Square of a binary quadratic: H=lam*(a*x²+b*x*y+c*y²)².
theorem squareHessian (lam a b c x y X Y : K) :
    hessian ⟨lam*(b^2+2*a*c),0,0,0,0,0⟩ ⟨x,y,0⟩ ⟨X,Y,0⟩ =
      -lam*(b^2-a*c)*(x*Y-y*X)^2 := by
  unfold hessian; grind

def f (mu nu : K) (u : V K) : V K :=
  ⟨-nu*u.x^3+u.x*u.y^2+u.y*u.z,-mu*u.y^3+u.x^2*u.y-u.x*u.z,u.z⟩

def move (u d : V K) (t : K) : V K :=
  ⟨u.x+t*d.x,u.y+t*d.y,u.z+t*d.z⟩

def delta (u v : V K) : V K := ⟨u.x-v.x,u.y-v.y,u.z-v.z⟩

def norm (mu : K) (d : V K) : K := d.x^2-mu*d.y^2

def area (u d : V K) : K := d.y*u.x-d.x*u.y

def lin (u d : V K) : K := d.z+area u d

def kernel (mu nu : K) (u d : V K) (t : K) : K :=
  dot d (delta (f mu nu (move u d t)) (f mu nu u))

set_option maxHeartbeats 6000000 in
theorem linePolynomial (mu nu : K) (h : mu*nu=1) (u d : V K) (t : K) :
    kernel mu nu u d t = -nu*(norm mu d)^2*t^3+(lin u d)^2*t := by
  cases u; cases d; unfold kernel dot delta f move norm lin area
  have h2 : nu*mu^2=mu := by grind
  grind

theorem polarKernel (mu nu : K) (h : mu*nu=1) (u d : V K) :
    kernel mu nu u d 1=(lin u d)^2-nu*(norm mu d)^2 := by
  rw [linePolynomial mu nu h]; grind

-- General odd-characteristic arbitrary-map rigidity, no polynomial hypothesis.
set_option maxHeartbeats 6000000 in
theorem skewRigidity (F1 F2 F3 : K → K → K → K)
    (h1 : F1 0 0 0=0) (h2 : F2 0 0 0=0) (h3 : F3 0 0 0=0)
    (h : ∀ x y z X Y Z : K,
      (x-X)*(F1 x y z-F1 X Y Z)+(y-Y)*(F2 x y z-F2 X Y Z)+
      (z-Z)*(F3 x y z-F3 X Y Z)=0) (x y z : K) :
    F1 x y z = -(F2 1 0 0)*y-(F3 1 0 0)*z ∧
    F2 x y z = F2 1 0 0*x-(F3 0 1 0)*z ∧
    F3 x y z = F3 1 0 0*x+F3 0 1 0*y := by
  have p := h x y z 0 0 0
  have e1 := h 1 0 0 0 0 0
  have e2 := h 0 1 0 0 0 0
  have e3 := h 0 0 1 0 0 0
  have p1 := h x y z 1 0 0
  have p2 := h x y z 0 1 0
  have p3 := h x y z 0 0 1
  have c12 := h 1 0 0 0 1 0
  have c13 := h 1 0 0 0 0 1
  have c23 := h 0 1 0 0 0 1
  constructor
  · grind
  constructor <;> grind

-- The area transformation under a binary congruence.
theorem areaTransform (a b c d X Y x y : K) :
    (c*X+d*Y)*(a*x+b*y)-(a*X+b*Y)*(c*x+d*y) =
      (a*d-b*c)*(Y*x-X*y) := by grind

-- With a compensating z shear, the canonical L transforms by det D.
theorem lineTransform (a b c d X Y Z x y hx hy : K) :
    ((a*d-b*c)*Z-((c*X+d*Y)*hx-(a*X+b*Y)*hy))+
      (c*X+d*Y)*(a*x+b*y+hx)-(a*X+b*Y)*(c*x+d*y+hy) =
      (a*d-b*c)*(Z+Y*x-X*y) := by grind

-- An affine-line cubic with nonzero quadratic coefficient cannot permute
-- because its step-one difference has a root; this is the exact identity.
theorem stepOne (a b c e t : K) :
    (a*(t+1)^3+b*(t+1)^2+c*(t+1)+e)-(a*t^3+b*t^2+c*t+e) =
      a+b+c+2*b*t := by grind

#print axioms hessianTensor
#print axioms hessianExchange
#print axioms squareHessian
#print axioms linePolynomial
#print axioms polarKernel
#print axioms skewRigidity
#print axioms areaTransform
#print axioms lineTransform
#print axioms stepOne

end KantorCharThree37

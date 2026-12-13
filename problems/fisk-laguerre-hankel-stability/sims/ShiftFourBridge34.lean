import Std

namespace ShiftFourBridge34
set_option maxHeartbeats 0
set_option maxRecDepth 10000

structure Jet where
  a : Int
  b : Int
  c : Int
  d : Int

def mulX (x : Int) (u : Jet) : Jet :=
  ⟨x*u.a, x*u.b+u.a, x*u.c+2*u.b, x*u.d+3*u.c⟩

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def wr (u v w z : Jet) : Int :=
  u.a*det3 v.b w.b z.b v.c w.c z.c v.d w.d z.d -
  v.a*det3 u.b w.b z.b u.c w.c z.c u.d w.d z.d +
  w.a*det3 u.b v.b z.b u.c v.c z.c u.d v.d z.d -
  z.a*det3 u.b v.b w.b u.c v.c w.c u.d v.d w.d

-- Polynomial identity underlying the finite imaginary-axis checker.
theorem parityWronskian (x : Int) (u v : Jet) :
  wr u (mulX x u) v (mulX x v) =
  3*(u.a*v.c-u.c*v.a)^2 -
  6*(u.a*v.b-u.b*v.a)*(u.b*v.c-u.c*v.b) -
  2*(u.a*v.b-u.b*v.a)*(u.a*v.d-u.d*v.a) := by
  rcases u with ⟨ua,ub,uc,ud⟩
  rcases v with ⟨va,vb,vc,vd⟩
  simp [wr, det3, mulX]
  grind

def one : Jet := ⟨1,0,0,0⟩
def var (x : Int) : Jet := ⟨x,1,0,0⟩
def add (u v : Jet) : Jet := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d⟩
def scale (b : Int) (u : Jet) : Jet := ⟨b*u.a,b*u.b,b*u.c,b*u.d⟩
def square (x : Int) : Jet := ⟨x*x,2*x,2,0⟩

-- Exact denominator-cleared identity for the transposed Laguerre reduction.
theorem transposeWronskian (x B : Int) (R : Jet) :
  B * wr R one (var x) (add (square x) (scale B (mulX x R))) =
  3*(B*R.c)^2-2*(1+B*R.b)*(B*R.d) := by
  rcases R with ⟨a,b,c,d⟩
  simp [wr, det3, one, var, add, scale, square, mulX]
  grind

-- Polynomial form of the boundary imaginary part; no floating or native axioms.
theorem imagProduct (u0 u1 v0 v1 : Int) :
    (u0+u1)*(v0+v1)-u0*v0-u1*v1 = u0*v1+u1*v0 := by grind

-- For the symmetric factor of a reciprocal product, sign and scale of the
-- Riccati transformation are checked in denominator-cleared form.
theorem centered (g x N : Int) :
    4*(g*g+(1-x)*g-N*(N+1))-2*x = (2*g-x+1)^2-(2*N+1)^2-x*x := by grind

#print axioms parityWronskian
#print axioms transposeWronskian
#print axioms imagProduct
#print axioms centered
end ShiftFourBridge34

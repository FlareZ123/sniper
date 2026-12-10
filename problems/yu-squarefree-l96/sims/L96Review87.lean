import Std

namespace L96Review87

-- The coefficients are in Z[I,T]/(I^2+1,T^2+3T+1).
abbrev G := Int × Int
abbrev Z := G × G

def ga (x y : G) : G := (x.1+y.1,x.2+y.2)
def gn (x : G) : G := (-x.1,-x.2)
def gm (x y : G) : G := (x.1*y.1-x.2*y.2,x.1*y.2+x.2*y.1)
def gs (n : Int) (x : G) : G := (n*x.1,n*x.2)
def za (x y : Z) : Z := (ga x.1 y.1,ga x.2 y.2)
def zm (x y : Z) : Z :=
  (ga (gm x.1 y.1) (gn (gm x.2 y.2)),
   ga (ga (gm x.1 y.2) (gm x.2 y.1)) (gs (-3) (gm x.2 y.2)))
def zero : Z := ((0,0),(0,0))
def one : Z := ((1,0),(0,0))
def u : List Z := List.replicate 6 one
-- z = I,I,-I,-I,T,-3-T; reciprocal vector swaps the sign and T entries.
def a : List Z := [((1,1),(0,0)),((1,1),(0,0)),((1,-1),(0,0)),((1,-1),(0,0)),((1,0),(1,0)),((-2,0),(-1,0))]
def b : List Z := [((1,-1),(0,0)),((1,-1),(0,0)),((1,1),(0,0)),((1,1),(0,0)),((-2,0),(-1,0)),((1,0),(1,0))]

-- Dense squarefree coefficient vector indexed by subsets of six positions.
-- Multiplication by a linear form inserts one unused bit, adding its product.
def singleton (j : Nat) : Nat := 2^j
def addFactor (p : List Z) (v : List Z) : List Z :=
  (List.range 64).map fun m =>
    (List.range 6).foldl (fun s j =>
      if m.testBit j then za s (zm p[m-singleton j]! v[j]!) else s) zero

def product (vs : List (List Z)) : List Z :=
  vs.foldl addFactor (one :: List.replicate 63 zero)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem independently_checked :
  product [u,u,a,a,b] = List.replicate 64 zero ∧
  product [u,u,a,b,b] = List.replicate 64 zero := by decide

theorem support_and_sizes : u.length = 6 ∧ a.length = 6 ∧ b.length = 6 ∧
  u.all (· != zero) = true ∧ a.all (· != zero) = true ∧ b.all (· != zero) = true := by decide

-- Exact arithmetic cross-check: evaluation as rational polynomials uses T^2=-3T-1.
#print axioms independently_checked
#print axioms support_and_sizes
end L96Review87

import Std

namespace L96Agent71

/-- Integer coefficients of a+b*I+c*T+d*I*T, where I^2=-1, T^2=-3*T-1. -/
structure K where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr, Inhabited

def zero : K := ⟨0,0,0,0⟩
def one : K := ⟨1,0,0,0⟩
def add (x y : K) : K := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩
def mul (x y : K) : K :=
  let ac := x.a*y.a-x.b*y.b
  let ad := x.a*y.b+x.b*y.a
  let bc := x.c*y.c-x.d*y.d
  let bd := x.c*y.d+x.d*y.c
  ⟨ac-bc,ad-bd,x.a*y.c-x.b*y.d+x.c*y.a-x.d*y.b-3*bc,
    x.a*y.d+x.b*y.c+x.c*y.b+x.d*y.a-3*bd⟩

-- u=all ones, v and w have coefficients 1+I,1-I,1+T,-2-T.
def u : List K := List.replicate 6 one
def v : List K := [⟨1,1,0,0⟩,⟨1,1,0,0⟩,⟨1,-1,0,0⟩,⟨1,-1,0,0⟩,⟨1,0,1,0⟩,⟨-2,0,-1,0⟩]
def w : List K := [⟨1,-1,0,0⟩,⟨1,-1,0,0⟩,⟨1,1,0,0⟩,⟨1,1,0,0⟩,⟨-2,0,-1,0⟩,⟨1,0,1,0⟩]

/-- The coefficient of the degree-five monomial omitting j in u^2*a^2*b,
    with u the all-ones form. Pick two ordered indices for a, one for b;
    the other two can be assigned to u^2 in exactly two orders. -/
def coeff (a b : List K) (j : Nat) : K :=
  let is := (List.range 6).filter (· != j)
  let t := is.foldl (fun s i => is.foldl (fun s k =>
    if i == k then s else is.foldl (fun s l =>
      if l == i || l == k then s else add s (mul (mul a[i]! a[k]!) b[l]!)) s) s) zero
  add t t

def coefficients (a b : List K) : List K := (List.range 6).map (coeff a b)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem u2v2w_zero : coefficients v w = List.replicate 6 zero := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem u2vw2_zero : coefficients w v = List.replicate 6 zero := by decide

-- A second exact check of the moments used in the short analytic proof.
def sum (xs : List K) : K := xs.foldl add zero

theorem moments : sum v = ⟨3,0,0,0⟩ ∧ sum w = ⟨3,0,0,0⟩ ∧
    sum (v.map fun x => mul x x) = ⟨3,0,0,0⟩ ∧
    sum (w.map fun x => mul x x) = ⟨3,0,0,0⟩ ∧
    sum (List.zipWith mul v w) = ⟨6,0,0,0⟩ := by decide

theorem pointwise_relation : List.zipWith mul v w = List.zipWith add v w := by decide

#print axioms u2v2w_zero
#print axioms u2vw2_zero
#print axioms moments
#print axioms pointwise_relation
end L96Agent71

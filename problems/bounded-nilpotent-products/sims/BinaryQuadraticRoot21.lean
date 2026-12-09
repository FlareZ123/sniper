import Std
open Lean.Grind

/-! Quadratic-target binary root construction: the universal first-order
Taylor identity and a concrete six-factor d=4, E=6 witness. -/
namespace BinaryQuadraticRoot21
variable {R : Type} [CommRing R]

def value (cs : List R) (x : R) : R :=
  match cs with
  | [] => 0
  | c::tail => c+x*value tail x

def deriv (cs : List R) (x : R) : R :=
  match cs with
  | [] => 0
  | _::tail => value tail x+x*deriv tail x

-- All higher terms vanish in the square-zero infinitesimal quotient.
theorem taylorSquareZero (cs : List R) (x e : R) (he : e*e=0) :
    value cs (x+e)=value cs x+e*deriv cs x := by
  induction cs with
  | nil => simp only [value,deriv]; grind
  | cons c tail ih =>
    simp only [value,deriv,ih]
    grind

-- With a derivative congruent to 1 modulo 2, the usual correction fixes
-- the next binary digit, expressed with explicit divisibility witnesses.
theorem correction (t target f df w a b : R) (h1 : target-f=t*w+2*t*a)
    (h2 : df=1+2*b) : target-(f+t*w*df)=2*t*(a-w*b) := by grind

-- Explicit polynomial coefficients in Z/64Z, little-endian.  The sparse
-- map is just a transparent finite convolution; no native_decide.
def mul64 (a b : List Nat) : List Nat :=
  (List.range 60).map fun i =>
    ((List.range (i+1)).foldl (fun s j => s+a[j]!*b[i-j]!) 0)%64

def sparse (xs : List (Nat × Nat)) : List Nat :=
  (List.range 60).map fun i => (xs.foldl (fun s (j,c) => if i=j then s+c else s) 0)%64

def G : List Nat := sparse [(0,8),(6,8),(8,4),(12,12),(14,2),(16,1)]
def x1 : List Nat := sparse [(15,1)]
def x2 : List Nat := sparse [(15,3)]
def x3 : List Nat := sparse [(15,5)]
def c1 : List Nat := sparse [(0,4)]
def c2 : List Nat := sparse [(0,12)]
def fourth (a : List Nat) : List Nat := mul64 (mul64 a a) (mul64 a a)
def prod : List Nat := mul64 (mul64 (mul64 (mul64 (mul64 c1 c2) x1) x2) x3) G

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem sixFourthPowers :
    fourth c1=List.replicate 60 0 ∧ fourth c2=List.replicate 60 0 ∧
    fourth x1=List.replicate 60 0 ∧ fourth x2=List.replicate 60 0 ∧
    fourth x3=List.replicate 60 0 ∧ fourth G=List.replicate 60 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem sixProduct : prod[59]! = 32 := by decide

theorem sixDistinct : ([c1,c2,x1,x2,x3,G]).Nodup := by decide

end BinaryQuadraticRoot21
#print axioms BinaryQuadraticRoot21.taylorSquareZero
#print axioms BinaryQuadraticRoot21.correction
#print axioms BinaryQuadraticRoot21.sixFourthPowers
#print axioms BinaryQuadraticRoot21.sixProduct
#print axioms BinaryQuadraticRoot21.sixDistinct

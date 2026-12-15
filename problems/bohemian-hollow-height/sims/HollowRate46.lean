import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace HollowRate46

/-- Nonnegative rational endpoints, represented without normalization. -/
structure Q where
  n : Nat
  d : Nat
  deriving DecidableEq, Repr

def q (n : Nat) (d : Nat := 1) : Q := ⟨n,d⟩
def plus (x y : Q) : Q := q (x.n*y.d+y.n*x.d) (x.d*y.d)
def times (x y : Q) : Q := q (x.n*y.n) (x.d*y.d)
def div (x y : Q) : Q := q (x.n*y.d) (x.d*y.n)
def pow (x : Q) (k : Nat) : Q := q (x.n^k) (x.d^k)
def lt (x y : Q) : Bool := x.n*y.d < y.n*x.d
def le (x y : Q) : Bool := x.n*y.d ≤ y.n*x.d

def slo : Q := q 1414213562373095 (10^15)
def shi : Q := q 1414213562373096 (10^15)
def llo : Q := q 177228893106842 (10^14)
def lhi : Q := q 177228893106843 (10^14)

theorem sqrt_bounds : lt (pow slo 2) (q 2) = true ∧ lt (q 2) (pow shi 2) = true := by decide

theorem lambda_bounds :
  lt (pow llo 5) (plus (q 9) (times (q 6) slo)) = true ∧
  lt (plus (q 9) (times (q 6) shi)) (pow lhi 5) = true := by decide

structure Vec where
  a : Q
  b : Q
  c : Q
  deriving DecidableEq, Repr

def addV (x y : Vec) : Vec := ⟨plus x.a y.a,plus x.b y.b,plus x.c y.c⟩
def scaleV (r : Q) (x : Vec) : Vec := ⟨times r x.a,times r x.b,times r x.c⟩
def divideV (r : Q) (x : Vec) : Vec := ⟨div x.a r,div x.b r,div x.c r⟩
def S (x : Vec) : Vec := ⟨plus x.a x.c,x.b,times (q 2) x.b⟩
def T (x : Vec) : Vec := ⟨x.b,plus x.a x.c,times (q 2) x.a⟩
def step (x : Vec) (flip : Bool) : Vec := if flip then T x else S x

def words : List (List Bool) := [[],[true],[true,false],[true,false,true],[true,false,true,false],[true,false,false],[true,false,true,false,true],[true,false,false,true]]
def base (s : Q) : Vec := ⟨plus (q 2) (times (q 3) s),q 2,q 4⟩
def endpoint (s l : Q) (i : Nat) : Vec :=
  let w := words.getD i []
  divideV (pow l w.length) (w.foldl step (base s))
def lo (i : Nat) : Vec := endpoint slo lhi i
def hi (i : Nat) : Vec := endpoint shi llo i

/-- Each row gives source index, transition (false=S,true=T), and the
    rational convex coefficients of its componentwise majorant. -/
def covers : List (Nat × Bool × List (Nat × Q)) := [
 (0,false,[(5,q 1)]),
 (1,true,[(0,q 33 100),(6,q 66 100)]),
 (3,true,[(0,q 44 100),(6,q 55 100)]),
 (5,false,[(5,q 1)]),
 (6,false,[(4,q 899 1000),(7,q 101 1000)]),
 (6,true,[(0,q 45 100),(6,q 50 100)]),
 (7,false,[(0,q 4 100),(2,q 96 100)]),
 (7,true,[(0,q 32 100),(6,q 67 100)])]

def checkCover (r : Nat × Bool × List (Nat × Q)) : Bool :=
  let (i,f,ws) := r
  let upper := divideV llo (step (hi i) f)
  let lower := ws.foldl (fun x (j,w) => addV x (scaleV w (lo j))) ⟨q 0,q 0,q 0⟩
  le (ws.foldl (fun x (_,w) => plus x w) (q 0)) (q 1) &&
  lt upper.a lower.a && lt upper.b lower.b && lt upper.c lower.c

theorem strict_cover : covers.all checkCover = true := by decide

/-- Exact linear arithmetic in the ring Z[s]/(s^2-2), here nonnegative. -/
abbrev Pair := Nat × Nat

def addP (x y : Pair) : Pair := (x.1+y.1,x.2+y.2)
def scaleP (n : Nat) (x : Pair) : Pair := (n*x.1,n*x.2)
def mulP (x y : Pair) : Pair := (x.1*y.1+2*x.2*y.2,x.1*y.2+x.2*y.1)
abbrev PVec := Pair × Pair × Pair

def sP (x : PVec) : PVec := (addP x.1 x.2.2,x.2.1,scaleP 2 x.2.1)
def tP (x : PVec) : PVec := (x.2.1,addP x.1 x.2.2,scaleP 2 x.1)
def period (x : PVec) : PVec := sP (sP (tP (sP (tP x))))
def pv : PVec := ((2,3),(2,0),(4,0))
def mu : Pair := (9,6)

theorem eigen_period : period pv = (mulP mu pv.1,mulP mu pv.2.1,mulP mu pv.2.2) := by decide

theorem positive_first_cycle : period ((1,0),(0,0),(0,0)) = ((13,0),(4,0),(8,0)) := by decide

#print axioms sqrt_bounds
#print axioms lambda_bounds
#print axioms strict_cover
#print axioms eigen_period
#print axioms positive_first_cycle
end HollowRate46

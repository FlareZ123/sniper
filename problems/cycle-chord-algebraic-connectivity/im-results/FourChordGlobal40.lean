import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FourChordGlobal40
abbrev Vec := List Int
abbrev Mat := List Vec

def capMilli : List Int := [2285,2248,2269,2234,2204,2167]
def cap (r : Nat) : Int := 6*capMilli[r]!+1000*Int.ofNat r
-- Q=sum of four leaf indicator outer products, adjacent centers 0,1.
def Q : Mat := [[0,0,0,0,0,0],[0,1,1,0,0,0],[0,1,2,1,0,0],
  [0,0,1,2,1,0],[0,0,0,1,2,1],[0,0,0,0,1,1]]
def dot (x y : Vec) : Int := (x.zipWith (·*·) y).foldl (·+·) 0
def quad (u : Vec) : Int := dot u (Q.map (dot u))
def unitTest (i : Nat) : Vec := (List.range 6).map fun j => if i=j then 5 else -1
def upper (r : Nat) : Vec := (List.range 6).map fun i =>
  (30*cap r-6000*(Int.ofNat r+quad (unitTest i)))/144000

def comps : Nat → Nat → List (List Nat)
  | 0, s => if s=0 then [[]] else []
  | 1, s => [[s]]
  | k+2, s => (List.range (s+1)).flatMap fun t => (comps (k+1) (s-t)).map (t::·)

def candidates (r : Nat) : List Vec :=
  let U := upper r
  let slack := ((U.foldl (·+·) 0)-Int.ofNat r).toNat
  (comps 6 slack).map fun w => U.zipWith (fun u t => u-Int.ofNat t) w

-- X has columns e_i-e_5.  The integer matrix is 6000 X^T(cap/6000 I-Q-diag(z))X.
def capMat (r : Nat) (z : Vec) : Mat := (List.range 5).map fun i =>
  (List.range 5).map fun j =>
    cap r * (if i=j then 2 else 1) - 6000*(Q[i]![j]!-Q[i]![5]!-Q[5]![j]!+Q[5]![5]!+z[5]!+(if i=j then z[i]! else 0))

def pairOk (r : Nat) (z : Vec) : Bool :=
  (List.range 6).all fun i => (List.range 6).all fun j =>
    if i<j then 6000*(z[i]!+z[j]!+Q[i]![i]!+Q[j]![j]!-2*Q[i]![j]!) <= 2*cap r else true

-- Exact integer Schur complement.  A positive pivot scales the new
-- Schur complement by a positive scalar; zero pivots require a zero row.
def psdAux : Nat → Mat → Bool
  | 0, _ => true
  | k+1, A =>
    let d := A[0]![0]!
    if d<0 then false else
    if d=0 then A[0]!.tail.all (· == 0) && psdAux k (A.tail.map List.tail)
    else psdAux k (A.tail.map fun row => (List.range k).map fun j => d*row[j+1]!-row[0]!*A[0]![j+1]!)
def pdAux : Nat → Mat → Bool
  | 0, _ => true
  | k+1, A =>
    let d := A[0]![0]!
    if d<=0 then false else
    pdAux k (A.tail.map fun row => (List.range k).map fun j => d*row[j+1]!-row[0]!*A[0]![j+1]!)

def survivors (r : Nat) : List Vec := (candidates r).filter fun z => pairOk r z && psdAux 5 (capMat r z)
def allStrict (r : Nat) : Bool := (survivors r).all fun z => pdAux 5 (capMat r z)

theorem upper_all : (List.range 6).map upper =
  [[2,1,1,1,1,1],[2,1,1,1,1,1],[2,2,1,1,1,2],[2,2,1,1,1,2],[2,2,1,1,1,2],[2,2,1,1,1,2]] := by decide
-- Enumeration order is nondecreasing deficits U-z.
end FourChordGlobal40

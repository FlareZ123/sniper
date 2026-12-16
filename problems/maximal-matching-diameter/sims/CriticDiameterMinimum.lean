import Std

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace CriticDiameterMinimum
abbrev Stats := Nat × Nat

def addS (a b : Stats) : Stats := (a.1+b.1, a.2+b.2)
def mulS (a b : Stats) : Stats := (a.1*b.1, a.2*b.1+a.1*b.2)
def zS (a : Stats) : Stats := (a.1,a.2+a.1)
def advance (a : Stats × Stats × Stats) : Stats × Stats × Stats :=
  (a.2.1, a.2.2, zS (addS a.1 a.2.1))
def recurrenceStats (n : Nat) : Stats := (Nat.rec (motive := fun _ => Stats × Stats × Stats) ((1,0),(1,0),(1,1)) (fun _ a => advance a) n).1
def table : Array Stats := (List.range 150 |>.map recurrenceStats).toArray
def stats (n : Nat) : Stats := table.getD n (0,0)

-- Factors are exact (value, derivative) pairs for the polynomial of a
-- maximal matching of a path with two distinct leaf-attachment sites.
def twoSite (a b c : Nat) : Stats :=
  let fa := stats a; let fc := stats c
  let A := addS fa (stats (a-1)); let C := addS fc (stats (c-1))
  if b = 0 then addS (zS (mulS fa fc)) (zS (zS (mulS A C)))
  else
    let first := mulS (mulS A C) (stats b)
    let second := mulS (addS (mulS fa C) (mulS A fc)) (stats (b-1))
    let third := if b = 1 then (0,0) else mulS (mulS fa fc) (stats (b-2))
    zS (zS (addS (addS first second) third))

def checkFinite (a b c : Nat) : Bool :=
  if a > c || (a == 1 && c == 1) || a+b+c < 8 then true else
    let x := twoSite a b c
    let y := zS (stats (a+b+c))
    decide (x.2*y.1 > y.2*x.1)

def finiteRow (a : Nat) : Bool := (List.range 49).all (fun k => (List.range 51).all (fun b => checkFinite a b (k+1)))

def finiteCheck : Bool := (List.range 49).all (fun i => finiteRow (i+1))

-- A monolithic kernel check of all 62,396 cases exceeded local resources.
-- A kernel-checked sample row of the large finite exact certificate.
-- The Python companion checks all remaining finite rows and all tail boxes.
theorem sample_first_row : finiteRow 1 = true := by decide +kernel

def shortCheck : Bool := (List.range 7).all (fun i => (List.range 7).all (fun j => (List.range 8).all (fun b =>
  let a := i+1; let c := j+1; let p := a+b+c
  if a > c || (a == 1 && c == 1) || p < 3 || p > 7 || (a == 1 && b == 2 && c == 4) then true else
    let x := twoSite a b c; let y := zS (stats p)
    decide (x.2*y.1 ≥ y.2*x.1))))
theorem shortCheck_ok : shortCheck = true := by decide +kernel

def catAdvance (a : Stats × Stats × Stats) (k : Nat) : Stats × Stats × Stats :=
  let (older,covered,total) := a
  let newA := zS (addS (k*total.1,k*total.2) older)
  (total,newA,addS newA (if k = 0 then covered else (0,0)))
def catStats (ks : List Nat) : Stats := match ks with
  | [] => (1,0)
  | k::rest => (rest.foldl catAdvance ((1,0),(k,k),(k + if k = 0 then 1 else 0,k))).2.2

def badPair : List Nat := [0,1,0,0,1,0,0,0,0]
def broomPair : List Nat := [0,2,0,0,0,0,0,0,0]
def incAt (ks : List Nat) (i : Nat) : List Nat := ks.zipIdx |>.map (fun (k,j) => if i = j then k+1 else k)
def above (x y : Stats) : Bool := decide (x.2*y.1 > y.2*x.1)
theorem diameter8_pair : above (catStats badPair) (catStats broomPair) = true := by decide +kernel
theorem diameter8_extensions : (List.range 7).all (fun i => above (catStats (incAt badPair (i+1))) (zS (stats 7))) = true := by decide +kernel

-- Exact arithmetic bridges for replacement of a matching class and for
-- monotonicity of the two-endpoint product parameter.
theorem replace_class (x u y X U Y : Int) (hx : 0 < x) (hxu : u ≤ x) (hy : 0 ≤ y)
    (ha : 0 ≤ X*y-Y*x) (hb : 0 ≤ X*u-U*x) :
    0 ≤ (Y+X)*(y+u)-(Y+U)*(y+x) := by
  have h1 := Int.mul_nonneg (show 0 ≤ x-u by omega) ha
  have h2 := Int.mul_nonneg (show 0 ≤ x+y by omega) hb
  have id : x*((Y+X)*(y+u)-(Y+U)*(y+x)) = (x-u)*(X*y-Y*x)+(x+y)*(X*u-U*x) := by grind
  have hnon : 0 ≤ x*((Y+X)*(y+u)-(Y+U)*(y+x)) := by rw [id]; omega
  apply Int.le_of_mul_le_mul_left (a := x) _ hx
  simpa using hnon

theorem product_strict (p q D N A B : Int) (hp : p < q) (h : 0 < D*B-A*N) :
    0 < (q*D+A)*(p*N+B)-(p*D+A)*(q*N+B) := by
  have id : (q*D+A)*(p*N+B)-(p*D+A)*(q*N+B) = (q-p)*(D*B-A*N) := by grind
  rw [id]
  exact Int.mul_pos (by omega) h

#print axioms sample_first_row
#print axioms shortCheck_ok
#print axioms diameter8_pair
#print axioms diameter8_extensions
#print axioms replace_class
#print axioms product_strict
end CriticDiameterMinimum

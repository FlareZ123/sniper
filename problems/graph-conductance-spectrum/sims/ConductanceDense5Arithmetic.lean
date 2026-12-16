import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace ConductanceDense5

def weights (a cap : Nat) : List Nat :=
  List.replicate (a/cap) cap ++ (if a%cap=0 then [] else [a%cap])
def signedSums : List Nat → List Int
  | [] => [0]
  | a::r => (signedSums r).flatMap (fun x => [x+a,x-a])
def absNumer (w : List Nat) (c : Nat) : Nat :=
  ((signedSums w).map (fun x => Int.natAbs (x+c))).foldl (·+·) 0

def marginGate (n q m c : Nat) (odd : Bool) (w : List Nat) : Bool :=
  let k : Int := n/2
  let b := if odd then 4 else 5
  let lhs : Int := (2^w.length : Nat)*(2*(k*k-b*k+1)+9*(q:Int)-m)
  lhs <= 5*(absNumer w c : Int)

def coarseEven (n q d m : Nat) : Bool := Id.run do
  let u := n-2*q
  let b := min (4*q) (u*d)
  if m<max q 5 || 2*m>10*q+b || (u==0 && d != 0) then return false
  let a := min (4*q) (10*q+b-2*m)
  return marginGate n q m 0 false (weights a 4 ++ (if d=0 then [] else [d]))

def coarseOdd (n q m : Nat) : Bool := Id.run do
  let u := n-1-2*q
  let b := min (4*q) (5*u)+5+min u 5
  if m<max q 5 || 2*m>10*q+b || 2*m>5*n then return false
  let a := min (4*q) (10*q+b-2*m)
  return marginGate n q m (n-1-5) true (weights a 4 ++ (if u=0 then [] else [5]))

def coarseEvenNone (n : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range 6).all fun d =>
    (List.range (5*n/2+1)).all fun m => !coarseEven n q d m

def coarseOddBound (n qmax : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range (5*n/2+1)).all fun m =>
    !coarseOdd n q m || q<=qmax

def coarseOddNone (n : Nat) : Bool :=
  (List.range (n/2+1)).all fun q => (List.range (5*n/2+1)).all fun m =>
    !coarseOdd n q m

def degreeLists (u : Nat) : List (List Nat) :=
  if u=0 then [[]] else if u=2 then (List.range 6).flatMap fun a =>
    (List.range 6).filterMap fun b => if a<=b then some [a,b] else none
  else []

def diffs : List Nat → List Nat
  | a::b::r => (b-a)::diffs r
  | _ => []

def refined (n q m : Nat) (odd : Bool) (ds : List Nat) (cap : Nat := 4) : Bool := Id.run do
  let u := ds.length
  let t := ds.foldl (·+·) 0
  let w := if odd then 5 else 0
  if t > min (4*q) (5*u) + (if odd then min u 5 else 0) then return false
  if 2*m < t+w+2*q || 2*m > t+w+10*q then return false
  let s := 2*m-t-w
  let a0 := min (cap*q) (min (s-2*q) (10*q-s))
  -- |d(x)-d(y)| and d(x)+d(y) have the same parity.
  if a0=0 && s%2=1 then return false
  let a := if a0%2=s%2 then a0 else a0-1
  return marginGate n q m (if odd then n-1-5 else 0) odd (weights a cap ++ diffs ds)

def refinedQ (n q : Nat) (odd : Bool) : Bool :=
  let u := 2*(n/2)-2*q
  (degreeLists u).all fun ds => (List.range (5*n/2+1)).all fun m =>
    !refined n q m odd ds

theorem even14 : coarseEvenNone 14 = true := by decide
theorem odd15 : coarseOddBound 15 3 = true := by decide
theorem odd17 : coarseOddNone 17 = true := by decide
theorem odd19 : coarseOddNone 19 = true := by decide
theorem even12q5 : refinedQ 12 5 false = true := by decide
theorem even12q6 : refinedQ 12 6 false = true := by decide
theorem odd13q5 : refinedQ 13 5 true = true := by decide
theorem odd13q6 : refinedQ 13 6 true = true := by decide
-- At n=11, if every degree-five vertex is exposable, no degree-five
-- vertex has a degree-one neighbor. Thus all matched differences <=3.
theorem odd11cap3 : (List.range 28).all (fun m => !refined 11 5 m true [] 3) = true := by decide

#print axioms even14
#print axioms odd15
#print axioms odd17
#print axioms odd19
#print axioms even12q5
#print axioms even12q6
#print axioms odd13q5
#print axioms odd13q6
#print axioms odd11cap3
end ConductanceDense5

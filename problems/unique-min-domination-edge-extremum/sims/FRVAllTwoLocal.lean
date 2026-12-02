import Std

/- Exhaustive local certificate for extremal all-two-private-block graphs.
   Vertices 0..k-1 are guards; private vertex b of guard i is k+2*i+b.
   Pair mode: guard edge => one private cross edge chosen by two bits;
   nonedge => one of four two-edge cross stars. -/
namespace FRVAllTwoLocal

def pairs (k : Nat) : List (Nat × Nat) :=
  (List.range k).flatMap fun i =>
    ((List.range k).filter (fun j => i < j)).map fun j => (i,j)

def bit (i : Nat) : Nat := 1 <<< i

def edge (a : Array Nat) (i j : Nat) : Array Nat :=
  (a.set! i (a[i]! ||| bit j)).set! j (a[j]! ||| bit i)

def label (p q : Nat) : Nat := (p / (4^q)) % 4

def guardEdge (mask q : Nat) : Bool := mask.testBit q

def build (k guardMask p : Nat) : Array Nat := Id.run do
  let mut a := (List.range (3*k)).map bit |>.toArray
  for i in List.range k do
    a := edge a i (k+2*i)
    a := edge a i (k+2*i+1)
  for ((i,j),q) in (pairs k).zipIdx do
    let t := label p q
    if guardEdge guardMask q then
      a := edge a i j
      a := edge a (k+2*i+t/2) (k+2*j+t%2)
    else if t < 2 then
      a := edge a (k+2*i) (k+2*j+t)
      a := edge a (k+2*i+1) (k+2*j+t)
    else
      a := edge a (k+2*i+t-2) (k+2*j)
      a := edge a (k+2*i+t-2) (k+2*j+1)
  return a

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | r+1, a::as => (choose r as).map (fun xs => a::xs) ++ choose (r+1) as
termination_by r l => l.length

def dominates (a : Array Nat) (xs : List Nat) : Bool :=
  xs.foldl (fun u i => u ||| a[i]!) 0 == bit a.size - 1

def uniqueGuards (k mask p : Nat) : Bool :=
  let a := build k mask p
  let d := List.range k
  dominates a d && (choose k (List.range (3*k))).all (fun s => s == d || !dominates a s)

def mixedAt (k p v : Nat) : Bool := Id.run do
  let mut seen0 := false
  let mut seen1 := false
  for ((i,j),q) in (pairs k).zipIdx do
    let t := label p q
    if i == v || j == v then
      let b := if i == v then t/2 else t%2
      if b == 0 then seen0 := true else seen1 := true
  return seen0 && seen1

def mixedCount (k p : Nat) : Nat := ((List.range k).filter (mixedAt k p)).length

def singleEdgeShape (p : Nat) : Bool :=
  label p 1 == 2 + label p 0 / 2 && label p 2 == 2 + label p 0 % 2

def checkP3 : Bool :=
  (List.range (4^3)).all (fun p => !uniqueGuards 3 3 p)

def checkOneEdge : Bool :=
  (List.range (4^3)).all (fun p => !uniqueGuards 3 1 p || singleEdgeShape p)

def checkClique3 : Bool :=
  (List.range (4^3)).all (fun p => !uniqueGuards 3 7 p || mixedCount 3 p <= 1)

def checkTwoEdges : Bool :=
  (List.range (4^6)).all (fun p => !uniqueGuards 4 33 p)

def checkClique4 : Bool :=
  (List.range (4^6)).all (fun p => !uniqueGuards 4 63 p || mixedCount 4 p <= 1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem localCertificate :
    checkP3 = true ∧ checkOneEdge = true ∧ checkClique3 = true ∧
    checkTwoEdges = true ∧ checkClique4 = true := by native_decide

#print axioms localCertificate

#eval (checkP3, checkOneEdge, checkClique3, checkTwoEdges, checkClique4)
end FRVAllTwoLocal

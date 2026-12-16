import Std

namespace BeattyReciprocal54

-- All certificates use integer lists of length five or ten. The analytic
-- interpretation and cyclotomic reduction are proved in the manuscript.
def words (alphabet : List Int) : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (words alphabet n).map (fun xs => a :: xs)

def idx : List Nat := List.range 5

def conv (a b : List Int) : List Int :=
  idx.map fun i => (idx.map fun j => a[(i+5-j)%5]! * b[j]!).sum

def rotate (a : List Int) (j : Nat) (s : Int) : List Int :=
  idx.map fun i => s * a[(i+5-j)%5]!

def canonical (a : List Int) : Bool :=
  (idx.flatMap fun j => [-1,1].map (rotate a j)).all (fun b => decide (a ≤ b))

def nonconst (a : List Int) : Bool := a.any fun x => x != a[0]!

def pats : List (List Int) := (words [-1,0,1] 5).filter (fun a => nonconst a && canonical a)
def bal : List (List Int) := pats.filter (fun a => a.sum == 0)
def cs4 : List (List Int) := (words [-1,0,1] 5).filter (fun a => a.sum == 0 && (a.filter (· == 0)).length == 1)

def cor (a : List Int) (j : Nat) : Int := (idx.map fun i => a[i]! * a[(i+j)%5]!).sum

def uvn (a : List Int) : Int × Int × Int :=
  let u := cor a 0 - cor a 2
  let v := cor a 1 - cor a 2
  (u,v,u*u-u*v-v*v)

def traceOne (a b : List Int) : Bool :=
  let (u,v,D) := uvn a
  let (x,y,E) := uvn b
  let L := x*(u-v)-y*v
  let K := y*u-x*v
  3*E == 2*L-K+5*D

def cs : List (List Int) := [[1,0,0,0,0],[1,-1,0,0,-1],[0,-1,0,-1,0],
  [2,0,0,2,-1],[1,0,0,0,1],[1,0,0,1,0],[0,1,-1,1,0]]

def balancedTable : Bool := bal.all fun a => bal.all fun b =>
  if a ≤ b && (uvn a).2.2 == (uvn b).2.2 then cs.any (fun c => conv c a == b) else true

def traceTable : Bool := pats.all fun a => bal.all fun b =>
  if traceOne a b then cs4.any (fun c => conv c a == b) else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem patternCounts : pats.length = 24 ∧ bal.length = 5 ∧ cs4.length = 30 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem balancedClassification : balancedTable = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem oneFixedClassification : traceTable = true := by decide

-- Modulo-three phase witnesses as masks on the ten coordinates.
def allX : List (List Int) := words [0,1,2] 5
def balancedX : List (List Int) := allX.filter (fun a => a.sum % 3 == 0)
def nzMask (a : List Int) : Nat :=
  (List.range a.length).foldl (fun m i => if a[i]! % 3 != 0 then m + 2^i else m) 0

def masks (c : List Int) (xs : List (List Int)) : List Nat :=
  (xs.map (fun x => nzMask (x ++ conv c x))).eraseDups

def containsMask (m w : Nat) : Bool := m &&& w == m

def selectors (k : Nat) : List Nat :=
  (List.range 1024).filter (fun m => (List.range 10).countP (fun i => m.testBit i) == k)

def covers (m : Nat) (ws : List Nat) : Bool := ws.any (containsMask m)

-- Affine reindexing x_i ↦ x_{a i+b}, a≠0 mod 5, and overall sign reduce
-- the 30 balanced weight-four convolution vectors to two representatives.
def c4reps : List (List Int) := [[-1,-1,0,1,1],[-1,-1,1,0,1]]
def affineOrbit (c : List Int) : List (List Int) :=
  ([1,2,3,4] : List Nat).flatMap fun a => idx.flatMap fun b => [-1,1].map fun s =>
    idx.map fun i => s*c[(a*i+b)%5]!

def c4Canonical : Bool := cs4.all fun c => c4reps.any fun d => (affineOrbit d).contains c

def c4w1 : List (List Int) := [[0,1,1,2,1],[1,0,1,1,2],[1,1,0,1,2],
  [1,1,1,1,2],[1,1,1,2,1],[1,1,1,2,2],[1,1,1,0,2]]
def c4w2 : List (List Int) := [[0,1,2,2,1],[1,0,1,2,2],[1,1,1,1,2],
  [1,1,1,2,1],[1,1,2,0,2],[1,1,2,1,1],[1,1,0,1,0]]
def c4Six : Bool := (c4reps.zip [c4w1,c4w2]).all fun (c,xs) =>
  let ws := masks c xs; (selectors 6).all fun m => covers m ws

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem weightFourOrbit : c4Canonical = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem weightFourSixWitness : c4Six = true := by decide

-- In the balanced graph, an omitted-support nonzero vector needs at least
-- two coordinates in each half. With precisely four omitted coordinates,
-- its first half must be proportional to e_i-e_j. Check the exact support.
def omittedA (m : Nat) : List Nat := idx.filter (fun i => !m.testBit i)
def omittedB (m : Nat) : List Nat := idx.filter (fun i => !m.testBit (i+5))
def omittedPossible (c : List Int) (m : Nat) : Bool :=
  let a := omittedA m
  let b := omittedB m
  if a.length == 2 && b.length == 2 then
    let x := idx.map (fun i => if i == a[0]! then 1 else if i == a[1]! then -1 else 0)
    let y := conv c x
    idx.all (fun i => b.contains i || y[i]! == 0)
  else false

def nonK5 : List (List Int) := [cs[0]!,cs[1]!,cs[3]!,cs[6]!]
def balancedFive : Bool := nonK5.all fun c => let ws := masks c balancedX;
  (selectors 5).all fun m => covers m ws

def balancedSix : Bool := nonK5.all fun c => let ws := masks c balancedX;
  (selectors 6).all fun m => covers m ws || !omittedPossible c m

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem balancedFiveWitness : balancedFive = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem balancedSixOrImpossible : balancedSix = true := by decide

#print axioms patternCounts
#print axioms balancedClassification
#print axioms oneFixedClassification
#print axioms weightFourOrbit
#print axioms weightFourSixWitness
#print axioms balancedFiveWitness
#print axioms balancedSixOrImpossible
end BeattyReciprocal54

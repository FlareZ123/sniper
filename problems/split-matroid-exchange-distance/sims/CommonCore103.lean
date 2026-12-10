import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace CommonCore103

def b (s i : Nat) : Nat := 2 ^ (i % s)
def pop (s m : Nat) : Nat := (List.range s).countP (fun i => m.testBit i)
def union (x y : Nat) : Nat := x ||| y
def inter (x y : Nat) : Nat := x &&& y
def diff (x y : Nat) : Nat := x ^^^ (x &&& y)

def chooseMasks : Nat → Nat → List Nat
  | 0, k => if k=0 then [0] else []
  | n+1, 0 => [0]
  | n+1, k+1 => chooseMasks n (k+1) ++ (chooseMasks n k).map (fun m => m + 2^n)

def rotate (s H t : Nat) : Nat := ((H <<< t) ||| (H >>> (s-t))) &&& (2^s-1)
def canonical (s H : Nat) : Bool := (List.range s).all (fun t => H ≤ rotate s H t)

def pair (s i j : Nat) : Nat := b s i ||| b s j

def Hallowed (s H : Nat) : Bool := (List.range s).all fun p =>
  let u := pair s (p+1) (p+2)
  let v := pair s (p+s-2) (p+s-3)
  inter H u == u || inter H v == v

def hMasks (s h : Nat) : List Nat :=
  (chooseMasks s h).filter (fun H => canonical s H && Hallowed s H)

structure Row where
  x : Nat
  y : Nat
  f : Nat
  g : Nat
  deriving DecidableEq, BEq, Repr

def subsets : List Nat → List Nat
  | [] => [0]
  | a::as => let z := subsets as; z ++ z.map (fun x => a ||| x)

def rowOptionsSign (s H q p : Nat) (sign : Bool) : List Row :=
  let a := b s p
  let z := b s (p+s-1)
  let b1 := b s (if sign then p+1 else p+s-2)
  let b2 := b s (if sign then p+2 else p+s-3)
  let c1 := b s (if sign then p+s-2 else p+1)
  let c2 := b s (if sign then p+s-3 else p+2)
  let pres := b1 ||| b2
  let abs := c1 ||| c2
  let pool := diff H (a ||| z)
  if inter pool pres != pres || inter pres abs != 0 then [] else
  let opt := diff pool (pres ||| abs)
  let ls := ((List.range s).filter (fun i => opt.testBit i)).map (fun i => 2^i)
  ((subsets ls).filter (fun m => pop s m + 3 == q)).map fun m =>
    let C := m ||| pres
    ⟨C ||| a, C ||| z, C ||| c1, (C ^^^ b1) ||| a ||| z⟩

def rowOptions (s H q p : Nat) : List Row := rowOptionsSign s H q p false ++ rowOptionsSign s H q p true

def stablePair (s a b : Nat) : Bool := pop s (a ^^^ b) != 2

def accepts (s : Nat) (F K : List Nat) (r : Row) : Bool :=
  !(F.contains r.x || F.contains r.y || K.contains r.f || K.contains r.g) &&
  F.all (fun a => stablePair s a r.f && stablePair s a r.g)

def enumerate (s : Nat) : List (List Row) → List Nat → List Nat → List (List Row)
  | [], _, _ => [[]]
  | opts::rest, F, K => opts.flatMap fun r =>
      if accepts s F K r then
        (enumerate s rest (r.f::r.g::F) (r.x::r.y::K)).map (r::·)
      else []

def profiles (s h q : Nat) : List (List Row) :=
  (hMasks s h).flatMap fun H => enumerate s ((List.range s).map (rowOptions s H q)) [] []

def allCounts (h : Nat) : List (Nat × Nat × Nat) :=
  ((List.range' h (8*h/5-h+1)).flatMap fun s =>
    (List.range' 3 (s-5)).map fun q => (s,q,(profiles s h q).length))

def nonzero (h : Nat) : List (Nat × Nat × Nat) := (allCounts h).filter fun z => z.2.2 != 0

#eval nonzero 6
#eval nonzero 7
#eval nonzero 8
-- Finite census, exact kernel reduction rather than native_decide.
theorem no6 : nonzero 6 = [] := by decide
theorem no7 : nonzero 7 = [] := by decide
theorem only8 : nonzero 8 = [(8,4,4)] := by decide

-- Literal exchanges on the common-core bit masks. A new mask is certified
-- as a basis only if it is an original/target basis or differs by one
-- deletion/insertion from a distinct forced nonbasis.
structure Move where
  i : Nat
  j : Nat
  a : Nat
  b : Nat
  deriving DecidableEq, BEq, Repr

def basisKnown (s : Nat) (F K : List Nat) (x : Nat) : Bool :=
  !F.contains x && (K.contains x || F.any (fun f => pop s (x ^^^ f) == 2))

def step (s : Nat) (F K X : List Nat) (m : Move) : Option (List Nat) :=
  if m.i ≥ X.length || m.j ≥ X.length || m.i == m.j || m.a ≥ s || m.b ≥ s || m.a == m.b then none else
  let x := X.getD m.i 0
  let y := X.getD m.j 0
  let aa := b s m.a
  let bb := b s m.b
  if x.testBit m.a && !y.testBit m.a && y.testBit m.b && !x.testBit m.b then
    let xx := x ^^^ aa ^^^ bb
    let yy := y ^^^ aa ^^^ bb
    if basisKnown s F K xx && basisKnown s F K yy then
      some ((X.set m.i xx).set m.j yy)
    else none
  else none

def replay (s : Nat) (F K : List Nat) : List Nat → List Move → Option (List Nat)
  | X, [] => some X
  | X, m::ms => match step s F K X m with
    | none => none
    | some X' => replay s F K X' ms

def checkRoute (s : Nat) (P : List Row) (route : List Move) : Bool :=
  let X := P.map Row.x
  let Y := P.map Row.y
  let F := P.flatMap (fun r => [r.f,r.g])
  route.length ≤ s && replay s F (X++Y) X route == some Y

def paths8 : List (List Move) := [
  [⟨0,1,0,3⟩,⟨0,7,3,7⟩,⟨4,7,4,3⟩,⟨1,6,1,3⟩,⟨3,6,3,2⟩,⟨5,6,5,4⟩,⟨6,7,6,4⟩,⟨2,6,2,1⟩],
  [⟨0,1,0,4⟩,⟨0,7,6,7⟩,⟨0,1,4,1⟩,⟨0,2,1,2⟩,⟨0,3,2,6⟩,⟨3,4,3,4⟩,⟨3,5,4,5⟩,⟨3,6,5,6⟩],
  [⟨0,1,0,3⟩,⟨0,3,2,7⟩,⟨0,2,1,2⟩,⟨0,1,3,1⟩,⟨3,6,5,6⟩,⟨3,5,4,5⟩,⟨3,4,3,4⟩,⟨3,7,6,7⟩],
  [⟨0,1,0,5⟩,⟨1,2,1,2⟩,⟨0,1,5,7⟩,⟨1,3,2,3⟩,⟨1,4,3,4⟩,⟨1,7,6,7⟩,⟨1,6,5,6⟩,⟨1,5,4,5⟩]
]

theorem all8Routes : (profiles 8 8 4).all (fun P => paths8.any (checkRoute 8 P)) = true := by decide

#print axioms no6
#print axioms no7
#print axioms only8
#print axioms all8Routes
end CommonCore103

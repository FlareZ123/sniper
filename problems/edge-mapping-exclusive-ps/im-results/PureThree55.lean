import Std
/-! Six-edge necessary flag projection, independent of hidden host order.
The graph-to-projection proof is in agent55-q8-one-path.md. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace PureThree55

def G : List Nat := List.range 8
def P : List Nat := (List.range 7).map (· + 1)
def V : List Nat := List.range 10
def I : Nat := 8
def J : Nat := 9

structure Path where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def Path.has (p : Path) (v : Nat) : Bool :=
  v == p.a || v == p.b || v == p.c

def paths : List Path :=
  G.flatMap fun a => G.flatMap fun b => G.filterMap fun c =>
    if a != b && b != c && a != c then some ⟨a,b,c⟩ else none

def first : List Path := [⟨1,2,3⟩,⟨0,1,2⟩,⟨1,0,2⟩,⟨1,2,0⟩]

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => let xs := subsets as; xs ++ xs.map (a::·)

def unitRows : List (List Nat) := (subsets P).filter (fun xs => xs.length == 4)

def res (R : List Nat) (h a : Nat) : Bool :=
  if h == 0 then R.contains a else if h == I || h == J then G.contains a else false

structure Flag where
  a : Nat
  b : Nat
  z : Nat
  w : Nat
  deriving DecidableEq, Repr

def Flag.hit (f : Flag) (x : Nat) : Bool := x == f.z || x == f.w
def Flag.leaf (f : Flag) (h : Nat) : Option Nat :=
  if h == f.a then some f.b else if h == f.b then some f.a else none

def Flag.sameEdge (f g : Flag) : Bool :=
  (f.a == g.a && f.b == g.b) || (f.a == g.b && f.b == g.a)

def Flag.sameImage (f g : Flag) : Bool := f.hit g.z && f.hit g.w

def validFlag (R : List Nat) (f : Flag) : Bool :=
  f.a != f.b && f.z != f.w && !f.hit f.a && !f.hit f.b &&
  (res R f.a f.b || (!res R f.a f.z && !res R f.a f.w)) &&
  (res R f.b f.a || (!res R f.b f.z && !res R f.b f.w))

def validFlags (R : List Nat) (fs : List Flag) : Bool :=
  fs.all (validFlag R) &&
  fs.all (fun f => fs.all (fun g => !f.sameEdge g || f.sameImage g))

def groupsAt (R : List Nat) (fs : List Flag) (h : Nat) : List (List Nat) :=
  fs.foldl (fun gs f =>
    match f.leaf h with
    | none => gs
    | some a =>
      if res R h a then gs else
        let tri := [a,f.z,f.w]
        let (yes,no) := gs.partition (fun g => g.any tri.contains)
        let all := tri ++ yes.flatten
        (V.filter all.contains) :: no) []

def groupOK (h : Nat) (fs : List Flag) (g : List Nat) : Bool :=
  g.length <= 5 && fs.all (fun f => fs.all (fun e =>
    match f.leaf h, e.leaf h with
    | some a, some b =>
      if a != b && g.contains a && g.contains b then f.hit b != e.hit a else true
    | _,_ => true))

def closureOK (R : List Nat) (fs : List Flag) : Bool :=
  V.all fun h => (groupsAt R fs h).all (groupOK h fs)

def cross (A : Path) (t : Nat) : Nat := if t == 2 then A.c else A.a
def unit (A : Path) (t : Nat) : Nat := if t == 2 then A.a else A.c

def shapeOK (A B : Path) (t s : Nat) : Bool :=
  let x := cross A t
  let y := cross B s
  let u := unit A t
  let v := unit B s
  x != y && u != v && u != 0 && v != 0 && B.has x && A.has y &&
  (if x == B.a then A.b == B.c else !B.has A.b) &&
  (if y == A.a then B.b == A.c else !A.has B.b)

def pairedOK (R : List Nat) (A : Path) : Bool :=
  !res R A.a A.b && !res R A.b A.a &&
  !res R A.b A.c && !res R A.c A.b

def targets (R : List Nat) (A : Path) (t : Nat) : List Nat :=
  if t == 0 then R.filter (· != unit A t) else [A.b]

def flags (A B : Path) (t s z w : Nat) : List Flag :=
  [⟨A.a,A.b,I,A.c⟩, ⟨B.a,B.b,J,B.c⟩,
   ⟨J,cross A t,I,A.b⟩, ⟨I,cross B s,J,B.b⟩,
   ⟨0,unit A t,I,z⟩, ⟨0,unit B s,J,w⟩]

def survives (A B : Path) (t s : Nat) : Bool :=
  if !shapeOK A B t s then false else
  unitRows.any fun R =>
    if !(R.contains (unit A t) && R.contains (unit B s) &&
         pairedOK R A && pairedOK R B) then false else
    (targets R A t).any fun z => (targets R B s).any fun w =>
      R.contains z && R.contains w &&
      ((z == unit B s) != (w == unit A t)) &&
      validFlags R (flags A B t s z w) &&
      closureOK R (flags A B t s z w)

def hasSurvivor : Bool :=
  first.any fun A => paths.any fun B =>
    (List.range 3).any fun t => (List.range 3).any fun s => survives A B t s

theorem six_edge_exclusion : hasSurvivor = false := by decide

#print axioms six_edge_exclusion
end PureThree55

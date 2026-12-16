import Std
open Lean.Grind

namespace QuarticQuadric49
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- GF(16), polynomial X^4+X+1. The four coefficients are packed as nibbles.
def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, r => r
  | n+1, x, y, r =>
    let r' := if y % 2 = 1 then r ^^^ x else r
    let x' := if x*2 >= 16 then (x*2) ^^^ 19 else x*2
    mulAux n x' (y/2) r'
def mul (a b : Nat) : Nat := mulAux 4 a b 0
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def pack (a b c d : Nat) : Nat := a + 16*b + 256*c + 4096*d

def eval (w z : Nat) : Nat :=
  let a := w % 16
  let b := w / 16 % 16
  let c := w / 256 % 16
  let d := w / 4096
  if z == 16 then d else a ^^^ mul b z ^^^ mul c (pow z 4) ^^^ mul d (pow z 5)

def ratios : List Nat := [2,3,8,9,14,15]
def choices (x : Nat) : List Nat :=
  if x == 0 then List.range 16 else 0 :: x :: ratios.map (mul x)
def pairOK (x y : Nat) : Bool := x == 0 || (choices x).contains y

def reconstruct (a d p1 p2 : Nat) : Nat :=
  let s := p1 ^^^ a ^^^ d
  let c := p2 ^^^ a ^^^ mul (pow 2 5) d ^^^ mul 2 s
  pack a (s ^^^ c) c d

theorem ratioOrbit :
  (([1,2,3] : List Nat).flatMap fun x =>
    ([1,2,3] : List Nat).filterMap fun y =>
      if x == y then none else some (mul y (pow x 14))) = [2,3,9,8,14,15] := by decide

theorem tracePlane :
  (List.range 16).filter (fun h =>
    let tr := fun x => x ^^^ pow x 2 ^^^ pow x 4 ^^^ pow x 8
    tr h == 0 && tr (mul 2 h) == 0) = [0,1,2,3] := by decide

-- Check the inverse reconstruction on the four independent coordinates.
theorem reconstructBasis :
  ([1,16,256,4096] : List Nat).all (fun w =>
    reconstruct (eval w 0) (eval w 16) (eval w 1) (eval w 2) == w) = true := by decide

structure Candidate where
  word : Nat
  values : List Nat
  deriving Repr

def makeCandidate (w : Nat) : Candidate := ⟨w, (List.range 17).map (eval w)⟩

def pairAll (a b : Candidate) : Bool :=
  (a.values.zip b.values).all fun (x,y) => pairOK x y
def allPairs (a : Candidate) : List Candidate :=
  let words := (choices (eval a.word 0)).flatMap fun x =>
    (choices (eval a.word 16)).flatMap fun y =>
      (choices (eval a.word 1)).flatMap fun p1 =>
        (choices (eval a.word 2)).map fun p2 => reconstruct x y p1 p2
  (words.filter (fun w => w != 0 && w != a.word)).filterMap fun w =>
    let b := makeCandidate w
    if pairAll a b then some b else none

def add3 (x y z : Nat) : Bool :=
  if x == 0 then pairOK y z else
  if y == 0 || x == y then pairOK x z else
  z == 0 || z == x || z == y || z == (x ^^^ y)

def full3 (x y z : Nat) : Bool :=
  (x != 0 && y != 0 && x != y) ||
  (x != 0 && z != 0 && x != z) ||
  (y != 0 && z != 0 && y != z)

def tripleOK (a b c : Candidate) : Bool :=
  ((a.values.zip b.values).zip c.values).all fun ((x,y),z) => add3 x y z
def tripleFull (a b c : Candidate) : Bool :=
  ((a.values.zip b.values).zip c.values).all fun ((x,y),z) => full3 x y z

def inSpan2 (a b c : Nat) : Bool := c == 0 || c == a || c == b || c == (a ^^^ b)
def minCoset2 (a b c : Nat) : Bool :=
  c <= (c ^^^ a) && c <= (c ^^^ b) && c <= (c ^^^ a ^^^ b)

def triples (a : Candidate) (cs : List Candidate) : List (Candidate × Candidate) :=
  cs.flatMap fun b =>
    if b.word > (a.word ^^^ b.word) then [] else
    (cs.filter fun c =>
      c.word > b.word && !inSpan2 a.word b.word c.word &&
      minCoset2 a.word b.word c.word && tripleOK a b c).map fun c => (b,c)

def add4 (x y z w : Nat) : Bool :=
  if x != 0 && y != 0 && x != y then w == 0 || w == x || w == y || w == (x ^^^ y)
  else add3 (if x == 0 then y else x) z w

def quadOK (a b c d : Candidate) : Bool :=
  (((a.values.zip b.values).zip c.values).zip d.values).all fun (((x,y),z),w) => add4 x y z w

def span2 (a b : Nat) : List Nat := [0,a,b,a ^^^ b]
def span3 (a b c : Nat) : List Nat := (span2 a b) ++ (span2 a b).map (fun x => x ^^^ c)

def noQuad (a b c : Candidate) (cs : List Candidate) : Bool :=
  let sp := span3 a.word b.word c.word
  cs.all fun d =>
    d.word <= c.word || sp.contains d.word ||
      !(sp.all fun x => d.word <= (d.word ^^^ x)) || !quadOK a b c d

-- This check branches on four values and does not scan all 65536 words.
def check (r : Nat) (pairCount tripleCount : Nat) : Bool :=
  let a := makeCandidate r
  let cs := allPairs a
  let ts := triples a cs
  cs.length == pairCount && ts.length == tripleCount &&
    ts.all (fun (b,c) => !tripleFull a b c && noQuad a b c cs)

-- Good orbit representatives (nonzero at all four selected coordinates).
#eval ([25377,31364,28678,50530,39165,4098,4100] : List Nat).map (fun r =>
  let a := makeCandidate r
  let cs := allPairs a
  (r,cs.length,(triples a cs).length))

-- Compiled exhaustive check; the orbit BFS is a separate exact C++ check.
#eval check 25377 258 0 && check 31364 106 30 && check 28678 378 60 &&
      check 50530 26 2 && check 39165 16 0 && check 4098 16 0 && check 4100 16 0

#print axioms ratioOrbit
#print axioms tracePlane
#print axioms reconstructBasis
end QuarticQuadric49

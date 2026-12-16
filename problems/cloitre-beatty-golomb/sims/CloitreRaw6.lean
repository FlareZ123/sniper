import Std

namespace CloitreRaw6
abbrev P := Int × Int
-- (a,b) represents (a+b*sqrt 6)/6.
def add (u v : P) : P := (u.1+v.1,u.2+v.2)
def sub (u v : P) : P := (u.1-v.1,u.2-v.2)
def pos (u : P) : Bool :=
  if u.1 = 0 then decide (u.2 > 0)
  else if u.2 = 0 then decide (u.1 > 0)
  else if u.1 > 0 then
    if u.2 > 0 then true else decide (u.1*u.1 > 6*u.2*u.2)
  else if u.2 < 0 then false else decide (6*u.2*u.2 > u.1*u.1)
def lt (u v : P) : Bool := pos (sub v u)
def le (u v : P) : Bool := (u == v) || lt u v
def shift (x : P) (k m : Nat) : P := add x (-6*(m : Int),k)
def scale (u : P) : P := (49*u.1-120*u.2,49*u.2-20*u.1)
def psi (u : P) : P := add (936,-382) (scale u)
abbrev Iv := P × P
structure Atom where
  a : P
  b : P
  gap : Nat
  wraps : Nat
  deriving DecidableEq, Repr

def J : List Iv := [((-12,5),(-9,4)),((-6,3),(-8,4)),((0,1),(-7,4))]
def I : Iv := ((-12,5),(-9,4))
def atoms : List Atom := [
  ⟨(-12,5),(-7,3),1,0⟩,
  ⟨(-7,3),(-2,1),3,1⟩,
  ⟨(-2,1),(3,-1),5,2⟩,
  ⟨(3,-1),(30,-12),18,7⟩,
  ⟨(30,-12),(-9,4),13,5⟩,
  ⟨(-6,3),(-8,4),2,1⟩,
  ⟨(0,1),(-7,4),2,1⟩]
def inside (a b : P) (i : Iv) : Bool := le i.1 a && le b i.2
def disjoint (a b : P) (i : Iv) : Bool := le b i.1 || le i.2 a
def checkAtom (a : Atom) : Bool :=
  lt a.a a.b && J.any (inside a.a a.b) &&
  (List.range (a.gap-1)).all (fun k =>
    (List.range (k+3)).all (fun m =>
      J.all (disjoint (shift a.a (k+1) m) (shift a.b (k+1) m)))) &&
  J.any (inside (shift a.a a.gap a.wraps) (shift a.b a.gap a.wraps))
theorem valid_first_returns : atoms.all checkAtom = true := by decide
theorem cover : atoms.map (fun a => (a.a,a.b)) =
  [((-12,5),(-7,3)),((-7,3),(-2,1)),((-2,1),(3,-1)),
   ((3,-1),(30,-12)),((30,-12),(-9,4)),((-6,3),(-8,4)),((0,1),(-7,4))] := by decide

def baseAtoms : List Atom := atoms.take 5
def tails : Nat → Nat
| 1 => 2 | 3 => 1 | 5 => 0 | 13 => 2 | 18 => 2 | _ => 0
def g (k : Nat) : List Nat := k :: List.replicate (tails k) 2
def baseTime (a : Atom) : Nat := a.gap + 2*tails a.gap
def baseWrap (a : Atom) : Nat := a.wraps + tails a.gap

def walk (a b : P) : List Nat → Option Iv
| [] => some (a,b)
| k::ks => match atoms.find? (fun x => x.gap == k && inside a b (x.a,x.b)) with
  | none => none
  | some x => walk (shift a k x.wraps) (shift b k x.wraps) ks

def baseCheck (a : Atom) : Bool :=
  let w := g a.gap
  let e := shift a.a (baseTime a) (baseWrap a)
  let f := shift a.b (baseTime a) (baseWrap a)
  inside e f I && walk a.a a.b w == some (e,f)
theorem base_return_words : baseAtoms.all baseCheck = true := by decide

-- Compact explicit base substitution. B..F are words on the five
-- non-2 letters, and W is their expansion by the base-return map g.
def B : List Nat := [1,5,13,3,13]
def C : List Nat := [1,18,5,13,1,18,5,13,3,13]
def D : List Nat := [1,18,5,13,3,18,5,13,3,13]
def E : List Nat := [1,18,3,13]
def F : List Nat := [1,18,5,13,3,13]
def tau : Nat → List Nat
| 1 => B ++ C ++ B ++ B ++ E ++ F ++ B ++ B
| 3 => B ++ D ++ B ++ B ++ E ++ F ++ B ++ B
| 5 => B ++ D ++ B ++ B ++ C ++ B ++ B
| 13 => B ++ D ++ B ++ B ++ C ++ B ++ B ++ E ++ D ++ B ++ B ++ C ++ B ++ B ++ E ++ D ++ B ++ B ++ C ++ B ++ B ++ E ++ F ++ B ++ B
| 18 => B ++ D ++ B ++ B ++ C ++ B ++ B ++ E ++ D ++ B ++ B ++ C ++ B ++ B ++ E ++ D ++ B ++ B ++ C ++ B ++ B ++ E ++ D ++ B ++ B ++ C ++ B ++ B ++ E ++ F ++ B ++ B
| _ => []
def W (k : Nat) : List Nat := (tau k).flatMap g
def L (a : Atom) : Nat := 49*baseTime a+120*baseWrap a
def fullCheck (a : Atom) : Bool :=
  inside (psi a.a) (psi a.b) I &&
  (W a.gap).foldl (·+·) 0 == L a &&
  walk (psi a.a) (psi a.b) (W a.gap) ==
    some (psi (shift a.a (baseTime a) (baseWrap a)),psi (shift a.b (baseTime a) (baseWrap a)))
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem full_interval_words : baseAtoms.all fullCheck = true := by decide

def U : List Nat := [1,2,2,5,13,2,2,3,2,13,2,2]
def sigma (k : Nat) : List Nat :=
  if k == 2 then U else (W k).take ((W k).length - (tails k)*U.length)
def letters : List Nat := [1,2,3,5,13,18]
def baseLetters : List Nat := [1,3,5,13,18]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem block_decomposition : baseLetters.all (fun a => (tau a).all (fun b => baseLetters.contains b)) = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem intertwining : baseLetters.all (fun a => (g a).flatMap sigma == W a) = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem nonerasing_and_alphabet : letters.all (fun a =>
  !(sigma a).isEmpty && (sigma a).all (fun b => letters.contains b)) = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem primitive : letters.all (fun a => letters.all (fun b => ((sigma a).eraseDups).any (fun c => (sigma c).contains b))) = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
#eval baseLetters.map (fun a => (a,(W a).length,(tau a).length,(sigma a).length))
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
#eval letters.map (fun a => (a,letters.map (fun b => (sigma a).count b)))
#print axioms valid_first_returns
#print axioms cover
#print axioms base_return_words
#print axioms full_interval_words
#print axioms block_decomposition
#print axioms intertwining
#print axioms nonerasing_and_alphabet
#print axioms primitive
end CloitreRaw6

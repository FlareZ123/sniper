import Std

/- Explicit six-coordinate counterexample to the proposed shortcut that
   a puncture-admissible AM family always has a medico.  This is NOT a
   counterexample to the full puncture-plus-global-pair criterion. -/
namespace MedicoRootless7

def V : List Nat := (List.range 64)
def B : List Nat := [1,2,4,8,16,32]
def F : List Nat := [2,3,6,7,16,18,20,21,22,23,24,28,29,30,34,35,39,48,50,56]
def iso (f : List Nat) : Bool :=
  f.all fun x => f.all fun y => x == y || B.any (fun b => (x ^^^ y) &&& b != 0 && f.contains (x ^^^ b))
def boundary (f : List Nat) (b : Nat) : List Nat := f.filter fun x => x &&& b == 0 && f.contains (x ^^^ b)
def am (f : List Nat) : Bool := iso f && B.all (fun b => iso (boundary f b))
def triple (a b c : Nat) : List Nat := [0,a,b,c,a+b,a+c,b+c,a+b+c]
def punct (f : List Nat) (x a b c z : Nat) : Bool :=
  !f.contains (x ||| z) && (triple a b c).all fun w => w == z || f.contains (x ||| w)
def nobad (f : List Nat) : Bool := B.all fun a => B.all fun b => B.all fun c =>
  if a < b && b < c then V.all fun x => if x &&& (a+b+c) == 0 then
    [0,a,b,c].all fun z => !(punct f x a b c z) else true else true
def med (x y r : Nat) : Nat := (x &&& y) ||| (x &&& r) ||| (y &&& r)
def medico (f : List Nat) (r : Nat) : Bool := f.contains r && f.all (fun x => f.all (fun y => f.contains (med x y r)))
def viable (f : List Nat) (a b : Nat) : Bool := f.any fun x => x &&& (a ||| b) == 0

theorem am_explicit : am F = true := by decide
theorem no_bad_literal : nobad F = true := by decide
theorem zero_absent : F.contains 0 = false := by decide
theorem no_medico : F.all (fun r => !(medico F r)) = true := by decide
theorem only_missing_pair : B.all (fun a => B.all (fun b => viable F a b == !((a == 2 && b == 16) || (a == 16 && b == 2)))) = true := by decide
#print axioms am_explicit
#print axioms no_bad_literal
#print axioms zero_absent
#print axioms no_medico
#print axioms only_missing_pair
end MedicoRootless7

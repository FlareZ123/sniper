import Std
/-! Exact normalized eight-point direction census.  An eight-point set
    missing two directions is an affine image of a permutation graph.
    Translation gives f(0)=0, leaving the 7! permutations below. -/
namespace EightDirections30
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def step (a : Nat) : Nat := if 2*a >= 8 then (2*a) ^^^ 11 else 2*a
def aux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => (if b % 2 == 1 then a else 0) ^^^ aux n (step a) (b/2)
def mul (a b : Nat) : Nat := aux 3 a b
def fs : List Nat := List.range 8
def nz : List Nat := List.range 7 |>.map (·+1)
def inv (a : Nat) : Nat := (nz.find? (fun b => mul a b == 1)).getD 0
def fourth (a : Nat) : Nat := mul (mul a a) (mul a a)

def insertAll (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b::bs => (a::b::bs)::(insertAll a bs).map (b::·)
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (perms as).flatMap (insertAll a)

def pairs : List (Nat × Nat) := fs.flatMap (fun x => (List.range x).map (fun y => (x,y)))
def dirs (f : List Nat) : List Nat :=
  (pairs.map (fun (x,y) => mul ((f[x]!) ^^^ (f[y]!)) (inv (x ^^^ y)))).eraseDups
def counts (f : List Nat) (d : Nat) : List Nat :=
  fs.map (fun c => (fs.filter (fun x => ((f[x]!) ^^^ mul d x) == c)).length)
def profileOK (f : List Nat) (d : Nat) (heavy : Bool) : Bool :=
  let cs := counts f d
  if heavy then (cs.filter (· == 4)).length == 2 && cs.all (fun c => c == 0 || c == 4)
  else (cs.filter (· == 2)).length == 4 && cs.all (fun c => c == 0 || c == 2)
def check (p : List Nat) : Bool :=
  let f := 0::p
  let D := dirs f
  if D.length > 5 || D.length == 1 then true else
    let missing := nz.filter (fun d => !D.contains d)
    let heavy := fourth (mul (missing[0]!) (missing[1]!))
    D.length == 5 && missing.length == 2 && D.contains heavy &&
    D.all (fun d => profileOK f d (d == heavy))

-- Chunk by first value; avoids a monolithic kernel term.
def chunk (a : Nat) : Bool := (perms (nz.filter (· != a))).all (fun p => check (a::p))
theorem chunk1 : chunk 1 = true := by decide
theorem chunk2 : chunk 2 = true := by decide
theorem chunk3 : chunk 3 = true := by decide
theorem chunk4 : chunk 4 = true := by decide
theorem chunk5 : chunk 5 = true := by decide
theorem chunk6 : chunk 6 = true := by decide
theorem chunk7 : chunk 7 = true := by decide

#print axioms chunk1
#print axioms chunk2
#print axioms chunk3
#print axioms chunk4
#print axioms chunk5
#print axioms chunk6
#print axioms chunk7
end EightDirections30

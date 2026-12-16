import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace MonogeneMinimal103

def elems (n m : Nat) : List Nat := (List.range (n+1)).filter (fun a => m.testBit a)
def mask (a : List Nat) : Nat := a.foldl (fun m i => m ||| 2^i) 0
def translate (n a m : Nat) : Nat := mask ((elems n m).map fun c => if c=n then n else (c+a)%n)
def rowOp (n : Nat) (R : List Nat) (a b : Nat) : Nat :=
  if a=n then 2^b else if b=n then 2^a else translate n a (R.getD ((n+b-a)%n) 0)
def sumMask (n M : Nat) (f : Nat → Nat) : Nat := (elems n M).foldl (fun m x => m ||| f x) 0
def valid (n e : Nat) (R : List Nat) : Bool :=
  let A := rowOp n R
  (List.range n).all (fun b => R.getD b 0 != 0 && ((R.getD b 0).testBit n == (b == e)) && R.getD ((n-b)%n) 0 == translate n ((n-b)%n) (R.getD b 0)) &&
  (List.range (n+1)).all (fun b => (List.range (n+1)).all (fun c => ((A 0 b).testBit c == (A c e).testBit b))) &&
  (List.range n).all (fun b => (List.range n).all (fun c => sumMask n (A 0 b) (fun d => A d c) == sumMask n (A b c) (A 0)))
def candidates (n e : Nat) : List (List Nat) :=
  let full := 2^(n+1)-1
  let opts := List.range (2^n)
  if n=1 then [[full]] else if n=2 then
    if e=0 then opts.map (fun b => [full,b]) else opts.map (fun a => [a,full])
  else if n=3 then opts.map (fun b => [full,b,translate n 2 b])
  else opts.flatMap fun b => opts.map fun c => [full,b,c,translate n 3 c,translate n 4 b]
def rows (n e : Nat) : List (List Nat) := (candidates n e).filter (valid n e)
#eval rows 5 0
theorem n1 : rows 1 0 = [[3]] := by decide
theorem n2e0 : rows 2 0 = [[7,3]] := by decide
theorem n2e1 : rows 2 1 = [[1,7],[3,7]] := by decide
theorem n3 : rows 3 0 = [[15,3,5],[15,7,7]] := by decide
-- No canonicalization necessary; allow the automorphic variant of the mixed row.
theorem n5 : rows 5 0 = [[63,3,5,9,17],[63,11,29,15,21],[63,23,7,25,27],[63,31,31,31,31]] := by decide
#print axioms n1
#print axioms n2e0
#print axioms n2e1
#print axioms n3
#print axioms n5
def residueRow (p n g : Nat) : List Nat :=
  let P := (List.range (p-1)).map fun i => g^i % p
  let lab := fun x => P.idxOf x % n
  (List.range n).map fun b =>
    if b=lab (p-1) then 2^(n+1)-1 else
    mask ([0,b] ++ (((List.range' 1 (p-2)).filter (fun x => lab x == b)).map (fun x => lab (1+x))))
theorem residue_3 : residueRow 3 2 2 = [3,7] := by decide
theorem residue_7 : residueRow 7 3 3 = [15,7,7] := by decide
theorem residue_11 : residueRow 11 5 2 = [63,11,29,15,21] := by decide
theorem residue_31 : residueRow 31 5 3 = [63,31,31,31,31] := by decide
#print axioms residue_3
#print axioms residue_7
#print axioms residue_11
#print axioms residue_31
end MonogeneMinimal103

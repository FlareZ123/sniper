import Std
/-! Exact finite corroboration of the characteristic-two obstruction.
The real rank implication and support geometry are proved in the manuscript. -/
namespace FivePointPrivate3
def perms : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, xs => xs.flatMap fun x => (perms n (xs.erase x)).map (x :: ·)
def colors : List Nat := List.range 5
def rows : List (List Nat) := perms 5 colors
def compatible (s : List (List Nat)) (r : List Nat) : Bool :=
  colors.all fun j => s.all fun t => t.getD j 5 != r.getD j 5
def extendSquares : Nat → Nat → List (List Nat) → List (List (List Nat))
  | 0, _, s => [s]
  | fuel+1, i, s =>
    (rows.filter fun r => r.head? == some i && compatible s r).flatMap
      fun r => extendSquares fuel (i+1) (s ++ [r])
def reducedSquares : List (List (List Nat)) := extendSquares 4 1 [colors]
-- Color 0: (1,0); colors 1,3: (0,1); colors 2,4: (1,1) modulo 2.
def rowMask (i j c : Nat) : Nat :=
  let xm := (2^(2*i)) + (2^(2*(5+j)))
  let ym := (2^(2*i+1)) + (2^(2*(5+j)+1))
  if c == 0 then xm else if c % 2 == 1 then ym else xm + ym
def matrix (s : List (List Nat)) : List Nat :=
  colors.flatMap fun i => colors.map fun j => rowMask i j ((s.getD i []).getD j 5)
def binaryRank : Nat → Nat → List Nat → Nat
  | 0, _, _ => 0
  | fuel+1, col, a =>
    match a.find? (fun x => x.testBit col) with
    | none => binaryRank fuel (col+1) a
    | some p => 1 + binaryRank fuel (col+1)
        ((a.erase p).map fun x => if x.testBit col then Nat.xor x p else x)
def rank (s : List (List Nat)) := binaryRank 20 0 (matrix s)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem reduced_count : reducedSquares.length = 56 := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem all_rank_eighteen : reducedSquares.all (fun s => rank s == 18) = true := by decide
def X : List (Int × Int) := [(0,0),(1,1),(2,-3),(3,-2)]
def Y : List (Int × Int) := [(0,1),(2,0),(1,-2),(3,-3)]
def insertInt (a : Int) : List Int → List Int
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::insertInt a bs
def proj (d : Int × Int) (s : List (Int × Int)) : List Int :=
  (s.map (fun p => d.1 * p.1 + d.2 * p.2)).foldl (fun xs a => insertInt a xs) []
theorem switch_safe : [(1,0),(0,1),(1,1),(2,1)].all
    (fun d => proj d X == proj d Y) = true := by decide
theorem switch_distinguishes : proj (3,1) X ≠ proj (3,1) Y := by decide
#print axioms reduced_count
#print axioms all_rank_eighteen
#print axioms switch_safe
#print axioms switch_distinguishes
end FivePointPrivate3

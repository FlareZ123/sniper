import Std

namespace PrimeDefect43

-- Literal circle representations with chord labels 0,...,m-1.
def word9 : List Nat := [0,1,2,3,0,4,1,5,6,7,2,4,8,6,3,5,7,8]
def word10 : List Nat := [0,1,2,3,9,0,4,1,5,6,7,9,2,4,8,6,3,5,7,8]
def rows9 : List Nat := [14,29,251,423,230,412,404,380,232]
def rows10 : List Nat := [526,541,251,423,742,924,916,892,232,243]
def marks : Nat := 260

def positions (w : List Nat) (i : Nat) : List Nat :=
  (List.range w.length).filter (fun j => w[j]! == i)
def crosses (w : List Nat) (i j : Nat) : Bool :=
  match positions w i, positions w j with
  | [a,b], [c,d] => ((a < c && c < b) != (a < d && d < b))
  | _, _ => false
def diagramRows (w : List Nat) (n : Nat) : List Nat :=
  (List.range n).map (fun i => (List.range n).foldl (fun r j =>
    if crosses w i j then r + 2^j else r) 0)

theorem word9_rows : diagramRows word9 9 = rows9 := by decide
theorem word10_rows : diagramRows word10 10 = rows10 := by decide

def size (n u : Nat) : Nat := (List.range n).countP (fun i => u.testBit i)
def crossRows (a : List Nat) (u : Nat) : List Nat :=
  ((List.range a.length).filter (fun i => u.testBit i)).map
    (fun i => a[i]! &&& ((2^a.length-1) ^^^ u))
def cutConnected (a : List Nat) (u : Nat) : Bool :=
  (crossRows a u).any (· != 0)
def noRankOne (a : List Nat) (u : Nat) : Bool :=
  let r := crossRows a u
  r.any (fun x => x != 0 && r.any (fun y => y != 0 && x != y))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem connected9 : ∀ u : Fin 512,
    u.val.testBit 0 = true → u.val ≠ 511 → cutConnected rows9 u.val = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem connected10 : ∀ u : Fin 1024,
    u.val.testBit 0 = true → u.val ≠ 1023 → cutConnected rows10 u.val = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem splitPrime9 : ∀ u : Fin 512,
    u.val.testBit 0 = true → 2 ≤ size 9 u.val → size 9 u.val ≤ 7 →
    noRankOne rows9 u.val = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem splitPrime10 : ∀ u : Fin 1024,
    u.val.testBit 0 = true → 2 ≤ size 10 u.val → size 10 u.val ≤ 8 →
    noRankOne rows10 u.val = true := by decide

-- Every three-colouring has a class of size <= floor(n/3), including an absent colour.
def par (n x : Nat) : Bool := size n x % 2 == 1
def complement (n s : Nat) : Nat := (2^n-1) ^^^ s
def localOK (rows : List Nat) (s T : Nat) : Bool :=
  let n := rows.length
  let u := complement n s
  (List.range n).all (fun i => !s.testBit i ||
    par n (rows[i]! &&& u) == T.testBit i)
def rhs (rows : List Nat) (s T : Nat) : Nat :=
  (List.range rows.length).foldl (fun r i =>
    if !s.testBit i && (par rows.length (rows[i]! &&& s) != T.testBit i)
    then r + 2^i else r) 0
def inKernel (rows : List Nat) (s y : Nat) : Bool :=
  let n := rows.length
  let u := complement n s
  (List.range n).all (fun i => s.testBit i ||
    (par n (rows[i]! &&& u &&& y) == (par n (rows[i]! &&& u) && y.testBit i)))
def dualBad (rows : List Nat) (s T y : Nat) : Bool :=
  (s &&& y) == 0 && inKernel rows s y && par rows.length (rhs rows s T &&& y)

def table9 : List (Nat × Nat) := [(0,63),(2,61),(4,234),(8,96),(14,1),
  (19,232),(21,42),(37,152),(41,22),(48,3),(64,22),(66,160),(72,166),
  (128,22),(130,77),(140,96),(196,42),(265,20),(288,22),(290,80),(336,3),(400,3)]
def table10 : List (Nat × Nat) := [(0,273),(1,22),(4,448),(8,22),(13,96),
  (16,199),(17,448),(24,3),(32,343),(33,322),(44,273),(52,3),(70,160),
  (82,160),(134,304),(138,96),(146,293),(192,273),(193,22),(266,96),
  (320,160),(321,160),(384,55),(385,34),(512,63),(516,234),(520,96),
  (560,3),(578,160),(642,77)]
def lookup (table : List (Nat × Nat)) (s : Nat) : Nat :=
  ((table.find? (fun p => p.1 == s)).map Prod.snd).getD 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate9 : ∀ s : Fin 512, size 9 s.val ≤ 3 →
    localOK rows9 s.val marks = true →
    dualBad rows9 s.val marks (lookup table9 s.val) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate10 : ∀ s : Fin 1024, size 10 s.val ≤ 3 →
    localOK rows10 s.val marks = true →
    dualBad rows10 s.val marks (lookup table10 s.val) = true := by decide

#print axioms word9_rows
#print axioms word10_rows
#print axioms connected9
#print axioms connected10
#print axioms splitPrime9
#print axioms splitPrime10
#print axioms certificate9
#print axioms certificate10
end PrimeDefect43

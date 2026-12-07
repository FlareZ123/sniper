import Std
namespace RankCycleObstruction43
def word : List Nat := [2,6,0,8,2,9,6,4,8,7,5,3,9,1,7,3,0,5,1,4]
def rows : List Nat := [118,169,321,642,769,643,773,554,596,504]
def marks : Nat := 258
def positions (w : List Nat) (i : Nat) : List Nat :=
  (List.range w.length).filter (fun j => w[j]! == i)
def crosses (w : List Nat) (i j : Nat) : Bool :=
  match positions w i, positions w j with
  | [a,b], [c,d] => ((a < c && c < b) != (a < d && d < b))
  | _, _ => false
def diagramRows (w : List Nat) (n : Nat) : List Nat :=
  (List.range n).map (fun i => (List.range n).foldl (fun r j =>
    if crosses w i j then r + 2^j else r) 0)
theorem word_rows : diagramRows word 10 = rows := by decide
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
theorem connected : ∀ u : Fin 1024,
    u.val.testBit 0 = true → u.val ≠ 1023 → cutConnected rows u.val = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem splitPrime : ∀ u : Fin 1024,
    u.val.testBit 0 = true → 2 ≤ size 10 u.val → size 10 u.val ≤ 8 →
    noRankOne rows u.val = true := by decide
def C : List Nat := [3,5,10,20,24]
def crossEdges : List Nat := (List.range 10).map fun i =>
  if i < 5 then rows[i]! &&& 992 else rows[i]! &&& 31
def cycle : List Nat := [0,5,1,7,3,9,4,8,2,6]
def cycleNeighbors (i : Nat) : Nat :=
  let j := (cycle.idxOf i)
  2 ^ cycle[(j+9)%10]! + 2 ^ cycle[(j+1)%10]!
theorem cross_cycle : crossEdges = (List.range 10).map cycleNeighbors := by decide
theorem cross_rows : (List.range 5).map (fun i => rows[i]! / 32) = C := by decide
def rowSum (s : Nat) : Nat := (List.range 5).foldl
  (fun a i => if s.testBit i then a ^^^ C[i]! else a) 0
theorem maximal_rank : ∀ s : Fin 32, rowSum s.val = 0 ↔ s.val = 0 ∨ s.val = 31 := by decide
def par (n x : Nat) : Bool := size n x % 2 == 1
def complement (n s : Nat) : Nat := (2^n-1) ^^^ s
def localOK (a : List Nat) (s T : Nat) : Bool :=
  let n := a.length
  let u := complement n s
  (List.range n).all (fun i => !s.testBit i || par n (a[i]! &&& u) == T.testBit i)
def rhs (a : List Nat) (s T : Nat) : Nat :=
  (List.range a.length).foldl (fun r i =>
    if !s.testBit i && (par a.length (a[i]! &&& s) != T.testBit i)
    then r + 2^i else r) 0
def inKernel (a : List Nat) (s y : Nat) : Bool :=
  let n := a.length
  let u := complement n s
  (List.range n).all (fun i => s.testBit i ||
    (par n (a[i]! &&& u &&& y) == (par n (a[i]! &&& u) && y.testBit i)))
def dualBad (a : List Nat) (s T y : Nat) : Bool :=
  (s &&& y) == 0 && inKernel a s y && par a.length (rhs a s T &&& y)
def table : List (Nat × Nat) := [(0,31),(3,40),(5,80),(10,149),(17,320),(32,136),
  (64,162),(74,389),(96,136),(128,53),(133,40),(145,40),(192,293),(260,80),
  (272,75),(292,26),(304,136),(321,4),(388,80),(400,97),(512,68),(515,168),
  (517,40),(536,34),(672,68),(776,34)]
def lookup (s : Nat) : Nat := ((table.find? (fun p => p.1 == s)).map Prod.snd).getD 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate : ∀ s : Fin 1024, size 10 s.val ≤ 3 →
    localOK rows s.val marks = true → dualBad rows s.val marks (lookup s.val) = true := by decide
#print axioms word_rows
#print axioms connected
#print axioms splitPrime
#print axioms cross_cycle
#print axioms cross_rows
#print axioms maximal_rank
#print axioms certificate
end RankCycleObstruction43

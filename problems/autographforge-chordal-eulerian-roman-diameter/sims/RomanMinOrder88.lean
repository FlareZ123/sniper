import Std
namespace RomanMinOrder88
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Edge := Nat × Nat

def indices := List.range
def edges (n : Nat) : List Edge := (indices n).flatMap fun i =>
  ((indices n).filter (fun j => i < j)).map (fun j => (i,j))
def mask (xs : List Nat) : Nat := xs.foldl (fun m i => m ||| (1 <<< i)) 0
def rowMasks (n : Nat) (es : List Edge) : List Nat :=
  (indices n).map fun i => mask ((indices n).filter fun j =>
    es.contains (i,j) || es.contains (j,i))
def adj (rows : List Nat) (i j : Nat) : Bool := (rows.getD i 0).testBit j
def degree (rows : List Nat) (i : Nat) : Nat := ((indices rows.length).filter (adj rows i)).length

def cutChoices : List Nat := [3,6,9,12,15]
def cutWords : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => cutChoices.flatMap fun m => (cutWords n).map (m::·)

def segmentRows (k : Nat) (terminal : Bool) (cuts : List Nat) : List Nat :=
  let pairRows := (indices k).flatMap fun i => (indices 2).map fun j =>
    let prev := cuts.getD (i-1) 0
    let next := cuts.getD i 0
    let left := if i == 0 then 1 else
      ((if prev.testBit j then 1 else 0) + (if prev.testBit (2+j) then 2 else 0)) <<< (1+2*(i-1))
    let right := if i+1 == k then (if terminal then 1 <<< (2*k+1) else 0) else
      ((next >>> (2*j)) &&& 3) <<< (1+2*(i+1))
    let inOdd := i == 0 || prev != 15
    let outOdd := if i+1 == k then terminal else next == 6 || next == 9
    let inside := if inOdd != outOdd then 1 <<< (1+2*i+(1-j)) else 0
    left ||| right ||| inside
  [6] ++ pairRows ++ (if terminal then [3 <<< (2*k-1)] else [])

def clique (rows : List Nat) (vs : List Nat) : Bool :=
  vs.all (fun i => vs.all (fun j => i == j || adj rows i j))
def peel (rows : List Nat) : Nat → List Nat → Bool
  | 0, vs => vs.isEmpty
  | fuel+1, vs =>
    if vs.isEmpty then true else
    match vs.find? (fun v => clique rows (vs.filter (adj rows v))) with
    | none => false
    | some v => peel rows fuel (vs.filter (· != v))
def valid (rows : List Nat) : Bool :=
  (indices rows.length).all (fun i => degree rows i % 2 == 0) &&
  peel rows rows.length (indices rows.length)
def census (k : Nat) (terminal : Bool) : List (List Nat) :=
  ((cutWords (k-1)).map (segmentRows k terminal)).filter valid

inductive Piece where
  | D | B | T
  deriving DecidableEq, BEq, Repr
open Piece

def pieceOrder : Piece → Nat
  | D => 6
  | B => 5
  | T => 3
def pieceEdges : Piece → List Edge
  | D => [(0,1),(0,2),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4),(3,5),(4,5)]
  | B => [(0,1),(0,2),(1,2),(1,3),(1,4),(2,3),(2,4)]
  | T => [(0,1),(0,2),(1,2)]
def wordEdges : List Piece → Nat × List Edge
  | [] => (1,[])
  | P::ps =>
    let (n,es) := wordEdges ps
    (pieceOrder P+n-1, pieceEdges P ++ es.map (fun e => (e.1+pieceOrder P-1,e.2+pieceOrder P-1)))
def wordRows (w : List Piece) : List Nat :=
  let (n,es) := wordEdges w
  rowMasks n es
structure Cert where
  rows : List Nat
  word : List Piece
  perm : List Nat
  deriving DecidableEq, BEq, Repr

def checkCert (terminal : Bool) (C : Cert) : Bool :=
  let rs := wordRows C.word
  let n := C.rows.length
  let p := C.perm
  rs.length == n && p.length == n &&
  (indices n).all (fun i => p.contains i) && p.getD 0 n == 0 &&
  (!terminal || p.getD (n-1) n == n-1) &&
  (indices n).all (fun i => (indices n).all fun j =>
    adj C.rows i j == adj rs (p.getD i n) (p.getD j n))

def c2 : List Cert := [⟨[6,29,27,54,46,24],[D],[0,1,2,3,4,5]⟩]
def c3 : List Cert := [
  ⟨[6,29,3,114,106,216,184,96],[T,D],[0,2,1,3,4,5,6,7]⟩,
  ⟨[6,5,27,116,108,216,184,96],[T,D],[0,1,2,3,4,5,6,7]⟩]
def c4 : List Cert := [
  ⟨[6,29,3,114,10,456,424,864,736,384],[T,T,D],[0,2,1,4,3,5,6,8,7,9]⟩,
  ⟨[6,29,3,18,106,464,432,864,736,384],[T,T,D],[0,2,1,3,4,5,6,8,7,9]⟩,
  ⟨[6,5,27,116,12,456,424,864,736,384],[T,T,D],[0,1,2,4,3,5,6,8,7,9]⟩,
  ⟨[6,5,27,20,108,464,432,864,736,384],[T,T,D],[0,1,2,3,4,5,6,8,7,9]⟩,
  ⟨[6,29,27,102,6,456,424,864,736,384],[B,D],[0,1,2,4,3,5,6,8,7,9]⟩,
  ⟨[6,29,27,6,102,464,432,864,736,384],[B,D],[0,1,2,3,4,5,6,8,7,9]⟩]
def tail1 : List Cert := [⟨[6,5,3],[T],[0,1,2]⟩]
def tail2 : List Cert := [
  ⟨[6,29,3,18,10],[T,T],[0,2,1,3,4]⟩,
  ⟨[6,5,27,20,12],[T,T],[0,1,2,3,4]⟩,
  ⟨[6,29,27,6,6],[B],[0,1,2,3,4]⟩]

theorem exactSegment2 : census 2 true = c2.map Cert.rows := by decide
theorem exactSegment3 : census 3 true = c3.map Cert.rows := by decide
theorem exactSegment4 : census 4 true = c4.map Cert.rows := by decide
theorem exactTail1 : census 1 false = tail1.map Cert.rows := by decide
theorem exactTail2 : census 2 false = tail2.map Cert.rows := by decide
theorem allRootedIsomorphisms :
  (c2++c3++c4).all (checkCert true) = true ∧
  (tail1++tail2).all (checkCert false) = true := by decide

#print axioms exactSegment2
#print axioms exactSegment3
#print axioms exactSegment4
#print axioms exactTail1
#print axioms exactTail2
#print axioms allRootedIsomorphisms
end RomanMinOrder88

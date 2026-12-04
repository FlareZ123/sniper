import Lean

/-! Independent finite rank certificate for the opposite-extension lemma.
The manuscript also gives a direct analytic proof. A restricted-growth
string represents a set partition by naming blocks in first-occurrence order. -/

def rgs : Nat -> List (List Nat)
  | 0 => [[]]
  | n+1 => (rgs n).flatMap fun p =>
      let q := if p.isEmpty then 0 else p.foldl max 0 + 1
      (List.range (q+1)).map fun j => p ++ [j]

def groupCount (p : List Nat) : Nat := p.foldl max 0 + 1

def choose : List Nat -> Nat -> List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => (choose xs k).map (fun c => x::c) ++ choose xs (k+1)

def collapse (rows : List (List Int)) (p : List Nat) : List (List Int) :=
  rows.map fun row => (List.range (groupCount p)).map fun j =>
    (row.zip p).foldl (fun s z => s + if z.2 == j then z.1 else 0) 0

def det3 (a b c : List Int) : Int :=
  a[0]! * (b[1]! * c[2]! - b[2]! * c[1]!) -
  a[1]! * (b[0]! * c[2]! - b[2]! * c[0]!) +
  a[2]! * (b[0]! * c[1]! - b[1]! * c[0]!)

def hasMinor3 (M : List (List Int)) : Bool :=
  (choose (List.range M[0]!.length) 3).any fun cs =>
    let N := M.map fun row => cs.map fun j => row[j]!
    det3 N[0]! N[1]! N[2]! != 0

def oppositeRows : List (List Int) :=
  [[2,-1,-1,0,0,0], [0,0,0,2,-1,-1], [3,0,0,0,-2,-1]]

def good (p : List Nat) : Bool :=
  groupCount p <= 4 || hasMinor3 (collapse oppositeRows p)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
 theorem partition_count : (rgs 6).length = 203 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
 theorem opposite_rank_certificate : (rgs 6).all good = true := by decide

#print axioms opposite_rank_certificate

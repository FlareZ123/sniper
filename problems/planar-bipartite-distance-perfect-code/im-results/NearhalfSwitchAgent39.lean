import Std

namespace NearhalfSwitchAgent39

abbrev Triple := List Nat
abbrev Domain := List Triple
abbrev Domains := Array Domain
abbrev Edge := Nat × Nat
abbrev Constraint := Nat × Nat × Nat × Nat
abbrev Port := Nat × Nat

-- Symbols are physical signed values shifted by +2.
def Q : Domain := [[2,2,2],[3,1,1],[1,3,1],[1,1,3],[4,0,0],[0,4,0],[0,0,4]]
def mate (x : Nat) : Nat := (6-x)%5

def edges : List Edge :=
  (List.range 24).flatMap (fun i =>
    [(2*i,2*((i+1)%24)),(2*i+1,2*((i+1)%24)+1)] ++
    if i%4 != 2 then [(2*i,2*i+1)] else []) ++
  (List.range 2).flatMap (fun s =>
    (List.range 3).flatMap (fun j =>
      [(48+4*s+j,2*(8*j+2)+s),
       (48+4*s+j,2*(8*j+6)+s),
       (48+4*s+j,51+4*s)]))

def neighbors (E : List Edge) (P : List Nat) (v : Nat) : List Nat :=
  E.filterMap (fun (u,w) => if u==v then some w else if w==v then some u else none) ++
    if P.contains v then [56] else []

def constraints (E : List Edge) (P : List Nat) : List Constraint :=
  E.map fun (u,v) => (u,(neighbors E P u).idxOf v,v,(neighbors E P v).idxOf u)

def ports (E : List Edge) (P : List Nat) : List Port :=
  P.map fun u => (u,(neighbors E P u).idxOf 56)

def revise (D : Domains) (c : Constraint) : Domains :=
  let (u,i,v,j) := c
  let du := D[u]!
  let dv := D[v]!
  let nu := du.filter (fun a => dv.any (fun b => mate a[i]! == b[j]!))
  let nv := dv.filter (fun b => nu.any (fun a => mate a[i]! == b[j]!))
  (D.set! u nu).set! v nv

def propagate (C : List Constraint) : Nat → Domains → Domains
  | 0,D => D
  | fuel+1,D =>
    let next := C.foldl revise D
    if next == D || next.any List.isEmpty then next else propagate C fuel next

def choose (D : Domains) : Option Nat :=
  (List.range D.size).foldl (fun best i =>
    if D[i]!.length <= 1 then best else
    match best with
    | none => some i
    | some j => if D[i]!.length < D[j]!.length then some i else best) none

def search (C : List Constraint) (P : List Port) : Nat → Domains → List (List Nat)
  | 0,_ => []
  | fuel+1,D =>
    let D' := propagate C 400 D
    if D'.any List.isEmpty then [] else
    match choose D' with
    | none => [P.map (fun (u,i) => D'[u]!.head![i]!)]
    | some v => D'[v]!.flatMap (fun t => search C P fuel (D'.set! v [t]))

def run (E : List Edge) (P : List Nat) (removed : Option Nat := none) : List (List Nat) :=
  let D := (List.range 56).toArray.map (fun v => if removed == some v then [[2,2,2]] else Q)
  search (constraints E P) (ports E P) 57 D

def pole (v : Nat) (P : List Nat) : List (List Nat) :=
  run (edges.filter (fun (u,w) => u != v && w != v)) P (some v)

def block : List (List Nat) :=
  run (edges.filter (fun e => e != (46,0) && e != (47,1))) [0,1,46,47]

def exact (actual expected : List (List Nat)) : Bool :=
  actual.length == expected.length && expected.all (fun x => actual.count x == 1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem block_table : exact block [[0,2,1,4],[2,0,4,1]] = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem S_table : exact (pole 0 [46,2,1]) [[1,1,2],[4,4,4]] = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem T_table : exact (pole 2 [3,0,4]) [[0,0,3],[1,2,1]] = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem R_table : exact (pole 4 [48,2,6]) [[0,0,3],[0,3,0]] = true := by native_decide

#print axioms block_table
#print axioms S_table
#print axioms T_table
#print axioms R_table
end NearhalfSwitchAgent39

import Std

namespace Agent37SerialFive

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def pairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map fun j => (i,j)

def bit (i : Nat) : Nat := 2^i

def has (m i : Nat) : Bool := m.testBit i

def edges (n mask : Nat) : List (Nat × Nat) :=
  ((pairs n).zipIdx).filterMap fun (p,i) => if has mask i then some p else none

def rows (n : Nat) (es : List (Nat × Nat)) : List Nat :=
  (List.range n).map fun i => es.foldl (fun m (u,v) =>
    if u == i then m ||| bit v else if v == i then m ||| bit u else m) 0

def label (m : Nat) : Nat := ((List.range 5).filter (has m)).foldl (fun _ i => i+1) 0

def predOK (m : Nat) : Bool :=
  let j := label m
  j != 0 && (j == 1 || has m (j-2))

def validWhite (m : Nat) : Bool := (rows 5 (edges 5 m)).all predOK

def block (b : Nat) : List Nat := ((List.range 64).map (fun j => 64*b+j)).filter validWhite

def whiteMasks : List Nat := block 0 ++ block 1 ++ block 2 ++ block 3 ++ block 4 ++ block 5 ++ block 6 ++ block 7 ++ block 8 ++ block 9 ++ block 10 ++ block 11 ++ block 12 ++ block 13 ++ block 14 ++ block 15

def missing (m : Nat) : List Nat :=
  let ls := (rows 5 (edges 5 m)).map label
  ([1,2,3,4,5] : List Nat).filter fun j => !(ls.contains j)

def types (j : Nat) : List Nat :=
  if j == 1 then [1] else (List.range (bit (j-2))).map fun s => 3*bit (j-2)+s

def assignments : List Nat → List (List Nat)
  | [] => [[]]
  | j::js => (types j).flatMap fun x => (assignments js).map (x::·)

def kernels (m : Nat) : List (List Nat) :=
  let js := missing m
  let n := 5+js.length
  let seedPairs := pairs js.length
  (assignments js).flatMap fun ts =>
    let es := edges 5 m ++ (ts.zipIdx).flatMap (fun (t,i) =>
      ((List.range 5).filter (has t)).map fun v => (i+5,v))
    (List.range (bit seedPairs.length)).map fun s =>
      rows n (es ++ ((seedPairs.zipIdx).filterMap fun ((u,v),i) =>
        if has s i then some (u+5,v+5) else none))

def count (n s : Nat) : Nat := ((List.range n).filter (has s)).length

def leafReduce (a : List Nat) (s : Nat) : Nat → Bool
  | 0 => s == 0
  | fuel+1 =>
    if s == 0 then true else
      match (List.range a.length).find? (fun i => let z := a[i]! &&& s; has s i && z != 0 && (z &&& (z-1)) == 0) with
      | none => false
      | some i => leafReduce a (s ^^^ bit i ^^^ (a[i]! &&& s)) fuel

def sixMasks (n : Nat) : List Nat :=
  if n == 6 then [63]
  else if n == 7 then (List.range 7).map (fun i => 127 ^^^ bit i)
  else if n == 8 then (pairs 8).map (fun (i,j) => 255 ^^^ bit i ^^^ bit j)
  else (List.range (bit n)).filter (fun s => count n s == 6)

def containsSix (a : List Nat) : Bool :=
  (sixMasks a.length).any fun s => leafReduce a s 3

def check (m : Nat) : Bool := (kernels m).all containsSix

theorem block0 : block 0 = [15, 62, 63] := by decide
theorem block1 : block 1 = [110, 111, 126, 127] := by decide
theorem block2 : block 2 = [] := by decide
theorem block3 : block 3 = [] := by decide
theorem block4 : block 4 = [] := by decide
theorem block5 : block 5 = [] := by decide
theorem block6 : block 6 = [] := by decide
theorem block7 : block 7 = [483, 486, 487, 492, 493, 494, 495, 499, 502, 503, 508, 509, 510, 511] := by decide
theorem block8 : block 8 = [] := by decide
theorem block9 : block 9 = [] := by decide
theorem block10 : block 10 = [] := by decide
theorem block11 : block 11 = [] := by decide
theorem block12 : block 12 = [] := by decide
theorem block13 : block 13 = [] := by decide
theorem block14 : block 14 = [] := by decide
theorem block15 : block 15 = [] := by decide
theorem whiteMasks_eq : whiteMasks = [15, 62, 63, 110, 111, 126, 127, 483, 486, 487, 492, 493, 494, 495, 499, 502, 503, 508, 509, 510, 511] := by
  unfold whiteMasks
  rw [block0, block1, block2, block3, block4, block5, block6, block7, block8, block9, block10, block11, block12, block13, block14, block15]
  rfl

theorem c15 : check 15 = true := by decide
theorem c62 : check 62 = true := by decide
theorem c63 : check 63 = true := by decide
theorem c110 : check 110 = true := by decide
theorem c111 : check 111 = true := by decide
theorem c126 : check 126 = true := by decide
theorem c127 : check 127 = true := by decide
theorem c483 : check 483 = true := by decide
theorem c486 : check 486 = true := by decide
theorem c487 : check 487 = true := by decide
theorem c492 : check 492 = true := by decide
theorem c493 : check 493 = true := by decide
theorem c494 : check 494 = true := by decide
theorem c495 : check 495 = true := by decide
theorem c499 : check 499 = true := by decide
theorem c502 : check 502 = true := by decide
theorem c503 : check 503 = true := by decide
theorem c508 : check 508 = true := by decide
theorem c509 : check 509 = true := by decide
theorem c510 : check 510 = true := by decide
theorem c511 : check 511 = true := by decide

theorem allFiveInduced : whiteMasks.all check = true := by
  rw [whiteMasks_eq]
  simp only [List.all_cons, List.all_nil, c15, c62, c63, c110, c111, c126, c127, c483, c486, c487, c492, c493, c494, c495, c499, c502, c503, c508, c509, c510, c511, Bool.true_and]

#print axioms allFiveInduced
end Agent37SerialFive

import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Davies116

-- All five literal width-three BC states with preferred equality at slots 0,1.
-- Shape order: 111,112,121,122,123.  The mask bit index is a+4*b;
-- the third coordinate of that vector is a XOR b.
def table : Array (Array (List Nat)) := #[
  #[[1], [1], [65,129], [65,16385], [513]],
  #[[1], [1], [65,513,16385], [65,129,513], [17025,33345]],
  #[[1], [1], [65,513,2049], [65,513,8193], [2565,8721]],
  #[[1], [1], [65,129,513], [65,513,16385], [17025,33345]],
  #[[1], [1], [65,513,8193], [65,513,2049], [2565,8721,33345]]]

def pairs : Array (Nat × Nat) := #[(1,2),(1,3),(2,1),(2,3),(3,1),(3,2)]
def perms : Array (Nat × Nat × Nat) := #[(1,2,3),(1,3,2),(2,1,3),(2,3,1),(3,1,2),(3,2,1)]
def vals : List Nat := List.range 16

def shape (a b c : Nat) : Nat := if c == a then 2 else if c == b then 3 else 4

def relabel (a b x : Nat) : Nat := if x == 0 then 0 else if x == 1 then a else if x == 2 then b else 6-a-b

-- orientation 0 = absent at h; 1 = first preferred coordinate h;
-- 2 = second preferred coordinate h. Mask projects to y+4*h.
def project (a b o m : Nat) : Nat := vals.foldl (fun acc i =>
  if m.testBit i then
    let x := relabel a b (i % 4)
    let y := relabel a b (i / 4)
    let z := relabel a b (Nat.xor (i % 4) (i / 4))
    let h := if o == 0 then 0 else if o == 1 then x else y
    acc ||| (1 <<< (z + 4*h))
  else acc) 0

def card (m : Nat) : Nat := (vals.filter m.testBit).length

def options (s a b c o : Nat) : List Nat :=
  (table[s]![shape a b c]!).filterMap fun m =>
    let q := project a b o m
    if card q == card m then some q else none

def sumMask (m n : Nat) : Nat := vals.foldl (fun acc x =>
  if m.testBit x then vals.foldl (fun ac y =>
    if n.testBit y then ac ||| (1 <<< Nat.xor x y) else ac) acc
  else acc) 0

def members (m : Nat) : List Nat := vals.filter m.testBit

-- Directly test the zero-sum condition on the three projected subspaces.
-- Injectivity of each projection is checked by matching cardinalities in options.
def independent (m n p : Nat) : Bool :=
  (members m).all fun a => (members n).all fun b => (members p).all fun c =>
    Nat.xor (Nat.xor a b) c != 0 || (a == 0 && b == 0 && c == 0)

def repeated (a b c : Nat) : Bool := c == a || c == b

def samePair (p q : Nat × Nat) : Bool :=
  (p.1 == q.1 && p.2 == q.2) || (p.1 == q.2 && p.2 == q.1)

def check (s t u i j o1 o2 : Nat) : Bool :=
  let (a,b) := pairs[i]!
  let (c,d) := pairs[j]!
  if o1 != 0 && o2 != 0 && samePair (a,b) (c,d) then true else
  perms.toList.any fun (x,y,z) =>
    repeated a b x && repeated c d y &&
    (options s a b x o1).any (fun m =>
      (options t c d y o2).any (fun n =>
        (options u 1 2 z 1).any (independent m n)))

def block (i j o1 o2 : Nat) : Bool :=
  (List.range 5).all fun s => (List.range 5).all fun t =>
    (List.range 5).all fun u => check s t u i j o1 o2

-- The literal masks encode subspaces (zero present, XOR closure).
def subspaceMask (m : Nat) : Bool :=
  m.testBit 0 && vals.all (fun a => vals.all fun b =>
    !(m.testBit a && m.testBit b) || m.testBit (Nat.xor a b))

theorem table_subspaces : table.toList.all (fun sh => sh.toList.all fun opts => opts.all subspaceMask) = true := by decide

-- Test the selected proof blocks in the ordinary kernel.  No native_decide.
def orientationBlock (o1 o2 : Nat) : Bool :=
  (List.range 6).all fun i => (List.range 6).all fun j => block i j o1 o2

theorem orientation_00 : orientationBlock 0 0 = true := by decide
theorem orientation_01 : orientationBlock 0 1 = true := by decide
theorem orientation_02 : orientationBlock 0 2 = true := by decide
theorem orientation_10 : orientationBlock 1 0 = true := by decide
theorem orientation_11 : orientationBlock 1 1 = true := by decide
theorem orientation_12 : orientationBlock 1 2 = true := by decide
theorem orientation_20 : orientationBlock 2 0 = true := by decide
theorem orientation_21 : orientationBlock 2 1 = true := by decide
theorem orientation_22 : orientationBlock 2 2 = true := by decide

#print axioms table_subspaces
#print axioms orientation_00
#print axioms orientation_01
#print axioms orientation_02
#print axioms orientation_10
#print axioms orientation_11
#print axioms orientation_12
#print axioms orientation_20
#print axioms orientation_21
#print axioms orientation_22

-- Literal strict mixed-parent example.
def ports : Array (Nat × Nat × Nat) := #[(0,1,8), (0,2,8), (0,2,9), (1,3,8), (1,3,9), (2,4,9), (2,4,10), (2,6,11), (4,5,13), (4,5,10), (4,5,14), (4,5,12), (0,1,11), (0,3,12), (0,3,11), (0,3,14), (1,3,13), (6,7,14), (6,7,13), (6,7,10), (6,7,12)]
def order : List Nat := [7, 12, 14, 6, 9, 19, 5, 2, 4, 1, 3, 11, 13, 20, 8, 16, 18, 10, 15, 17]
def routes : List (List Nat) := [[1, 2], [3, 4], [5, 6], [19, 20], [7], [8, 9], [10, 11], [12, 16, 13], [14, 15], [17, 18]]
def witnesses : List (Array (Nat × Nat × Nat)) := [
  #[(1,2,3), (2,2,1), (3,2,2), (1,1,2), (3,1,1), (1,2,3), (2,2,1), (3,3,1), (1,1,1), (1,1,2), (1,1,1), (1,1,1), (1,1,2), (1,1,2), (1,1,3), (1,1,2), (1,1,2), (1,1,3), (1,1,3), (1,2,3), (2,2,3)],
  #[(1,2,1), (2,2,2), (3,2,2), (1,1,3), (3,1,1), (1,2,3), (2,2,1), (3,3,1), (1,1,1), (1,1,2), (1,1,1), (1,1,1), (1,1,2), (1,1,2), (1,1,3), (1,1,2), (1,1,2), (1,1,3), (1,1,3), (1,2,3), (2,2,3)],
  #[(1,2,2), (2,2,1), (3,2,2), (1,1,3), (3,1,1), (1,2,3), (2,2,1), (3,3,1), (1,1,1), (1,1,2), (1,1,1), (1,1,1), (1,1,2), (1,1,2), (1,1,3), (1,1,2), (1,1,2), (1,1,3), (1,1,3), (1,2,3), (2,2,3)]]

def groupList : List Nat := List.range 15

def groups (p : Nat × Nat × Nat) : List Nat := [p.1,p.2.1,p.2.2]

def groupMask (g : Nat) : Nat := (List.range ports.size).foldl (fun m i =>
  if (groups ports[i]!).contains g then m ||| (1 <<< i) else m) 0

def masks : Array Nat := #[61447, 69657, 230, 122904, 3936, 3840, 1966208, 1966080, 11, 52, 524864, 20608, 1058816, 327936, 164864]

theorem example_masks : groupList.all (fun g => masks[g]! == groupMask g) = true := by decide

def bitCard (n m : Nat) : Nat := ((List.range n).filter m.testBit).length

def expand (del mask : Nat) : Nat := groupList.foldl (fun m g =>
  if !del.testBit g && m &&& masks[g]! != 0 then m ||| masks[g]! else m) mask

def grow (del : Nat) : Nat → Nat → Nat
  | 0, m => m
  | k+1, m => let n := expand del m; if n == m then m else grow del k n

def connCheck (del : Nat) : Bool := bitCard 21 (grow del 21 1) >= 20 || bitCard 21 (grow del 21 2) >= 20

def singles : List Nat := groupList.map (fun g => 1 <<< g)
def doubles : List Nat := groupList.flatMap (fun i => (groupList.filter (· > i)).map (fun j => (1 <<< i) ||| (1 <<< j)))
def triples (i : Nat) : List Nat := (groupList.filter (· > i)).flatMap (fun j => (groupList.filter (· > j)).map (fun k => (1 <<< i) ||| (1 <<< j) ||| (1 <<< k)))

theorem example_small_cuts : (0 :: singles ++ doubles).all connCheck = true := by decide
-- Split by first deleted group, to bound kernel evaluation depth.
theorem example_triples_0 : (triples 0).all connCheck = true := by decide
theorem example_triples_1 : (triples 1).all connCheck = true := by decide
theorem example_triples_2 : (triples 2).all connCheck = true := by decide
theorem example_triples_3 : (triples 3).all connCheck = true := by decide
theorem example_triples_4 : (triples 4).all connCheck = true := by decide
theorem example_triples_5 : (triples 5).all connCheck = true := by decide
theorem example_triples_6 : (triples 6).all connCheck = true := by decide
theorem example_triples_7 : (triples 7).all connCheck = true := by decide
theorem example_triples_8 : (triples 8).all connCheck = true := by decide
theorem example_triples_9 : (triples 9).all connCheck = true := by decide
theorem example_triples_10 : (triples 10).all connCheck = true := by decide
theorem example_triples_11 : (triples 11).all connCheck = true := by decide
theorem example_triples_12 : (triples 12).all connCheck = true := by decide

def balanced (w : Array (Nat × Nat × Nat)) : Bool :=
  w.size == ports.size && w.toList.all (fun r => (groups r).all (fun c => c > 0 && c < 4)) &&
  groupList.all (fun g => (List.range ports.size).foldl (fun sum i =>
    let p := groups ports[i]!
    let v := groups w[i]!
    (List.range 3).foldl (fun acc j => if p[j]! == g then Nat.xor acc v[j]! else acc) sum) 0 == 0)

def exceptions (w : Array (Nat × Nat × Nat)) : List Nat := (List.range ports.size).filter (fun i => i != 0 && w[i]!.1 != w[i]!.2.1)

theorem example_balance : witnesses.all (fun w => balanced w && exceptions w == [2,4,5,19]) = true := by decide

theorem example_multiplicities : groupList.map (fun g => bitCard 21 masks[g]!) = [7,5,5,6,6,4,5,4,3,3,3,3,3,3,3] := by decide

theorem example_rank : independent 8193 5 17025 = true := by decide

#print axioms example_masks
#print axioms example_small_cuts
#print axioms example_triples_0
#print axioms example_triples_1
#print axioms example_triples_2
#print axioms example_triples_3
#print axioms example_triples_4
#print axioms example_triples_5
#print axioms example_triples_6
#print axioms example_triples_7
#print axioms example_triples_8
#print axioms example_triples_9
#print axioms example_triples_10
#print axioms example_triples_11
#print axioms example_triples_12
#print axioms example_balance
#print axioms example_multiplicities
#print axioms example_rank

end Davies116

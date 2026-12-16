import Std

abbrev Pt := Int × Int
abbrev Bits := Nat × Nat × Nat × Nat

def box (p : Pt) : List Pt :=
  [p, (p.1+1,p.2), (p.1,p.2+1), (p.1+1,p.2+1)]
def roots : Nat → List Pt
  | 0 => [(-1,0),(1,-1),(1,1),(3,0)]
  | 1 => [(0,-1),(0,1),(2,-1),(2,1)]
  | _ => [(0,0),(1,-2),(1,2),(2,0)]
def support (r : Nat) : List Pt := (roots r).flatMap box
def pack : List (Pt × Nat) :=
  [((3,-2),0),((1,-3),0),((4,0),1),((-1,-2),0),
   ((-2,0),1),((-1,2),0),((3,2),0),((1,3),0)]
def packed : List Pt := pack.flatMap (fun p => box p.1)
def cycle : List (Pt × Bits) :=
  [((0,0),(0,0,0,1)),((1,0),(1,1,0,2)),((1,-1),(0,0,1,2)),
   ((2,-1),(1,0,1,2)),((2,0),(0,1,0,2)),((3,0),(1,0,0,1)),
   ((3,1),(1,1,0,1)),((2,1),(0,0,0,2)),((2,2),(1,1,1,2)),
   ((1,2),(0,1,1,2)),((1,1),(1,0,0,2)),((0,1),(0,1,0,1))]
def high : List Pt := cycle.map Prod.fst
def subset (xs ys : List Pt) : Bool := xs.all (fun x => ys.contains x)
def same (xs ys : List Pt) : Bool := subset xs ys && subset ys xs
def disjoint (xs ys : List Pt) : Bool := xs.all (fun x => !ys.contains x)
def inter (xs ys : List Pt) : List Pt := xs.filter (fun x => ys.contains x)
def low : List Pt := ((support 0) ++ (support 1) ++ (support 2)).filter (fun x => !high.contains x)
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

theorem group_geometry :
    (support 0).Nodup ∧ (support 1).Nodup ∧ (support 2).Nodup ∧ high.Nodup ∧
    same (inter (support 0) (support 1)) high = true ∧
    same (inter (support 0) (support 2)) high = true ∧
    same (inter (support 1) (support 2)) high = true := by decide

theorem packing_geometry : packed.Nodup ∧ disjoint packed high = true ∧
    subset low packed = true ∧
    pack.all (fun p => disjoint (box p.1) (support p.2)) = true := by decide

def maj (b : Bits) (i : Nat) := if i=0 then b.1 else b.2.1
def minor (b : Bits) (i : Nat) := if i=0 then b.2.2.1 else b.2.2.2
def bit (b : Bits) (r i : Nat) : Nat := if r = minor b i then 1 - maj b i else maj b i
def root (p : Pt) (b : Bits) (r : Nat) : Pt := (p.1 - Int.ofNat (bit b r 0),p.2 - Int.ofNat (bit b r 1))
def move (p : Pt) (b : Bits) (i : Nat) : Pt :=
  if i=0 then (p.1+1-2*Int.ofNat (maj b i),p.2) else (p.1,p.2+1-2*Int.ofNat (maj b i))
def lookupBits (p : Pt) : Option Bits := (cycle.find? (fun x => x.1 == p)).map Prod.snd

theorem row_roots : cycle.all (fun (p,b) => [0,1,2].all (fun r => (roots r).contains (root p b r))) = true := by decide

def validMove (p : Pt) (b : Bits) (i : Nat) : Bool :=
  let q := move p b i
  match lookupBits q with
  | none => false
  | some c => maj c i == 1 - maj b i && minor c i == minor b i &&
      [0,1,2].all (fun r => bit c r i == 1 - bit b r i &&
        (r == minor b i || root p b r == root q c r))

theorem toggle_geometry : cycle.all (fun (p,b) => [0,1].all (validMove p b)) = true := by decide

theorem cross_event : lookupBits (0,0) = some (0,0,0,1) ∧ lookupBits (1,0) = some (1,1,0,2) := by decide

#print axioms group_geometry
#print axioms packing_geometry
#print axioms row_roots
#print axioms toggle_geometry
#print axioms cross_event

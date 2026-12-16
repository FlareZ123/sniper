import Std

namespace GeomSlack57
abbrev Row := List Int

def rows (n E i : Nat) : List Row :=
  let other := (List.range n).filter (fun j => j != i)
  let base : Row := (List.range n).map fun j =>
    if j == i then 1 else if (j+n-i)%n == 1 || (i+n-j)%n == 1 then 0 else -1
  let extra := E-(n-3)
  let rec alloc : Nat → Nat → List (List Nat)
    | 0, k => if k == 0 then [[]] else []
    | s+1, k => (List.range (k+1)).flatMap fun t => (alloc s (k-t)).map (t :: ·)
  (alloc other.length extra).map fun a =>
    (List.range n).map fun j =>
      if j == i then 1 else base[j]! - Int.ofNat (a[other.idxOf j]!)

def d3 (a b c : Row) (x y z : Nat) : Int :=
  a[x]! * (b[y]! * c[z]! - b[z]! * c[y]!) -
  a[y]! * (b[x]! * c[z]! - b[z]! * c[x]!) +
  a[z]! * (b[x]! * c[y]! - b[y]! * c[x]!)

def pivots (n : Nat) : List (Nat × Nat × Nat) :=
  (List.range n).flatMap fun x =>
    ((List.range n).filter (· > x)).flatMap fun y =>
      ((List.range n).filter (· > y)).map fun z => (x,y,z)

def inSpan (n : Nat) (a b c r : Row) (x y z : Nat) (D : Int) : Bool :=
  let da := d3 r b c x y z
  let db := d3 a r c x y z
  let dc := d3 a b r x y z
  (List.range n).all fun j => D*r[j]! == da*a[j]!+db*b[j]!+dc*c[j]!

def completes (n E : Nat) (a b c : Row) : Bool :=
  match (pivots n).find? (fun (x,y,z) => d3 a b c x y z != 0) with
  | none => false
  | some (x,y,z) =>
    let D := d3 a b c x y z
    ((List.range n).drop 3).all fun i => (rows n E i).any fun r => inSpan n a b c r x y z D

def excludes (n E : Nat) : Bool :=
  (rows n E 0).all fun a => (rows n E 1).all fun b => (rows n E 2).all fun c =>
    !(completes n E a b c)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem five_defect_three : excludes 5 3 = true := by decide

#print axioms five_defect_three
end GeomSlack57

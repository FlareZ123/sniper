import Std
namespace LongCycleReview23

-- Successive images are chosen from the unused labels, rather than cycles.
def rows (labels : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => labels.flatMap fun i => (rows (labels.erase i) m).map (i :: ·)

def image (p : List Nat) (i : Nat) : Nat := p[i]?.getD p.length
def iterate (p : List Nat) (i : Nat) : Nat → Nat
  | 0 => i
  | j+1 => image p (iterate p i j)

-- On a permutation, absence of positive returns below k is exactly
-- the minimum-cycle-length predicate.
def allowed (p : List Nat) (k : Nat) : Bool :=
  (List.range p.length).all fun i =>
    (List.range (k-1)).all fun j => iterate p i (j+1) != i

def desc (p : List Nat) : Nat :=
  (List.range (p.length-1)).countP fun i => image p i > image p (i+1)

def distribution (n k : Nat) : List Nat :=
  let ds := ((rows (List.range n) n).filter (fun p => allowed p k)).map desc
  (List.range n).map fun d => ds.countP (· == d)

def eval (c : List Nat) (x : Int) : Int :=
  c.foldr (fun (a : Nat) (z : Int) => (a : Int)+x*z) 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem five4 : distribution 5 4 = [0,6,12,6,0] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem five5 : distribution 5 5 = [0,6,12,6,0] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem six4 : distribution 6 4 = [0,9,53,47,11,0] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem six5 : distribution 6 5 = [0,9,53,47,11,0] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem six3_control : distribution 6 3 = [0,12,68,68,12,0] := by decide

theorem six4_nonzero : eval (distribution 6 4) (-1) = 8 := by rw [six4]; decide
theorem six5_nonzero : eval (distribution 6 5) (-1) = 8 := by rw [six5]; decide

theorem repeated_root_forces_common {α : Type} (le : α → α → Prop)
    (antisymm : ∀ a b, le a b → le b a → a = b)
    (zero : α → Prop) (a b : α) (h1 : le a b) (h2 : le b a)
    (hb : zero b) : zero a := by
  have h : a = b := antisymm a b h1 h2
  simpa only [h] using hb

#print axioms five4
#print axioms five5
#print axioms six4
#print axioms six5
#print axioms six3_control
#print axioms six4_nonzero
#print axioms six5_nonzero
#print axioms repeated_root_forces_common
end LongCycleReview23

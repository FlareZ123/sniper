import Std

namespace BlowupCounterexample

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The apex 0 has in-neighbors 2 and 4; 1,2,3,4 form a transitive tournament.
def baseArc (i j : Nat) : Bool :=
  if i == j then false else
  if i == 0 then j % 2 == 1 else
  if j == 0 then i % 2 == 0 else i < j

def invert (arc : Nat → Nat → Bool) (mask : Nat) (i j : Nat) : Bool :=
  xor (arc i j) (i != j && mask.testBit i && mask.testBit j)

abbrev cyc (arc : Nat → Nat → Bool) (i j k : Nat) : Prop :=
  arc i j = true ∧ arc j k = true ∧ arc k i = true

-- The base is a loopless complete tournament.
theorem base_tournament :
    ∀ i j : Fin 5, i ≠ j → baseArc i.val j.val = !(baseArc j.val i.val) := by decide

theorem base_loopless : ∀ i : Fin 5, baseArc i.val i.val = false := by decide

-- All 2^5 subsets are covered, including the empty inversion.
-- Every one leaves a directed triangle.
theorem no_one_inversion : ∀ mask : Fin 32,
    ∃ i j k : Fin 5, cyc (invert baseArc mask.val) i.val j.val k.val := by decide

-- Two explicit inversions (the apex with its in-neighbors, and the in-neighbors).
theorem two_inversions : ∀ i j : Fin 5,
    invert (invert baseArc 21) 20 i.val j.val = decide (i < j) := by decide

-- Replace each vertex by a cyclic triangle. Use the reverse cyclic orientation
-- in the apex block, which is isomorphic to the ordinary directed triangle.
def localArc (i j : Nat) : Bool := (i+1)%3 == j

def blowupArc (i j : Nat) : Bool :=
  if i / 3 == j / 3 then
    if i / 3 == 0 then localArc (j%3) (i%3) else localArc (i%3) (j%3)
  else baseArc (i/3) (j/3)

theorem blowup_tournament : ∀ i j : Fin 15, i ≠ j →
    blowupArc i.val j.val = !(blowupArc j.val i.val) := by decide

theorem blowup_loopless : ∀ i : Fin 15, blowupArc i.val i.val = false := by decide

theorem every_block_cyclic : ∀ b : Fin 5,
    cyc blowupArc (3*b.val) (3*b.val+1) (3*b.val+2) ∨
    cyc blowupArc (3*b.val) (3*b.val+2) (3*b.val+1) := by decide

-- A six-coordinate inversion certificate. e=3, f=6, g=7 realize
-- H ⊕ I1 with e.e=f.f=0, e.f=1, g.g=1, e.g=f.g=0.
def label (i : Nat) : Nat :=
  let b := i/3
  let r := i%3
  if b == 0 then (if r == 1 then 5 else 6)
  else
    let cross := if b%2 == 0 then 3 else 0
    let pv := if b == 1 then 7 else 2^(b+1)
    Nat.xor cross (if r == 1 then 0 else pv)

def dot (x y : Nat) : Bool :=
  (List.range 6).foldl (fun acc j => xor acc (x.testBit j && y.testBit j)) false

theorem labels_fit : ∀ i : Fin 15, label i.val < 64 := by decide

-- Exact correspondence with six inversions: each coordinate of label is the
-- membership bit of the associated inversion set.
theorem six_inversions : ∀ i j : Fin 15, i ≠ j →
    xor (blowupArc i.val j.val) (dot (label i.val) (label j.val)) = decide (i < j) := by decide

#print axioms base_tournament
#print axioms base_loopless
#print axioms no_one_inversion
#print axioms two_inversions
#print axioms blowup_tournament
#print axioms blowup_loopless
#print axioms every_block_cyclic
#print axioms labels_fit
#print axioms six_inversions
end BlowupCounterexample

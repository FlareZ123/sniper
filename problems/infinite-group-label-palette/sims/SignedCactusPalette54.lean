import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace SignedCactus54
abbrev Mask := UInt16
abbrev Table := List Mask
-- Weight i-2 (0..4), edge label x-1 (0..2), contribution c-4 (0..8).
def bit (i : Nat) : Mask := (1 : Mask) <<< i.toUInt16
def mem (m : Mask) (i : Nat) : Bool := (m &&& bit i) != 0
def has (m : Mask) (n : Mask) : Bool := m &&& n == m
-- Pointwise inclusion for the same-length tables.
def sub (a b : Table) : Bool := (a.zip b).all fun (x,y) => has x y

def weights : List Nat := List.range 5
def labels : List Nat := List.range 3
def sums : List Nat := List.range 9
def states : List Nat := List.range 15

def proper (w t : Nat) : Bool := w % 3 != t % 3

def leaf : Table := [16,16,16,16,16]
def bridge (F : Table) : Table := weights.map fun w =>
  labels.foldl (fun r x => if weights.any (fun t => proper w t && mem F[t]! (t+3-x))
    then r ||| bit (x+3) else r) 0

def transition (F : Table) : Table := states.map fun i =>
  let x := i / 5; let w := i % 5
  states.foldl (fun r j =>
    let y := j / 5; let t := j % 5
    if proper w t && mem F[t]! (t+4-x-y) then r ||| bit j else r) 0

def compose (A B : Table) : Table := A.map fun r =>
  states.foldl (fun s j => if mem r j then s ||| B[j]! else s) 0

def closeCycle (A : Table) : Table := weights.map fun w =>
  labels.foldl (fun r x => states.foldl (fun s j =>
    if mem A[5*x+w]! j && proper w (j%5) then s ||| bit (x+j/5+2) else s) r) 0

def addMasks (a b : Mask) : Mask := sums.foldl (fun r i =>
  if mem a i then sums.foldl (fun s j => if mem b j && i+j >= 4 && i+j <= 12
    then s ||| bit (i+j-4) else s) r else r) 0

def combine (A B : Table) : Table := (A.zip B).map fun (a,b) => addMasks a b

def accept (F : Table) : Bool := weights.any fun w => mem F[w]! (w+2)

-- Root sizes are 0 (one vertex), 1 (two vertices), 2 (at least three).
def roots : Array Table := #[[16,16,16,16,16], [24,48,40,24,48],
  [28,112,84,28,112], [30,240,170,30,240], [40,40,40,40,40], [84,84,84,84,84]]
def rsize (i : Nat) : Nat := min i 2
-- Block sizes are 0 (one new vertex), 1 (at least two new vertices).
def blocks : Array Table := #[[24,48,40,24,48],[40,40,40,40,40]]
def trs : Array Table := #[
[4160,4097,65,4160,4097,130,8320,8194,130,8320,16388,260,16640,16388,260],
[194,161,99,194,161,20486,12293,24579,20486,12293,17024,8576,25344,17024,8576],
[2178,8352,10274,2178,8352,20548,4357,16705,20548,4357,642,8328,8714,642,8328]]
def walks : Array Table := #[
[12551,24710,20871,12551,24710,25029,20931,12742,25029,20931,12419,28742,28869,12419,28742],
[13071,10890,6535,13071,10890,25057,17347,8866,25057,17347,10410,30822,28876,10410,30822],
[24995,29319,29607,24995,29319,29671,29671,29127,29671,29671,28839,25283,29415,28839,25283],
[29157,22983,31207,29157,22983,10922,10922,10922,10922,10922,29133,21447,29647,29133,21447],
[31470,27627,31727,31470,27627,31727,31727,31727,31727,31727,27627,15279,31727,27627,15279],
[12419,12482,12483,12419,12482,20805,20805,20805,20805,20805,8582,24710,24966,8582,24710],
[29445,25538,12487,29445,25538,24739,25219,17057,24739,25219,8675,20583,29062,8675,20583],
[28839,28871,28903,28839,28871,25571,25571,25571,25571,25571,29063,29319,29575,29063,29319],
[24960,20800,12480,24960,20800,12291,24582,20485,12291,24582,325,195,390,325,195],
[20935,28999,29127,20935,28999,29127,29127,29127,29127,29127,28999,29125,29127,28999,29125],
[29127,29127,29127,29127,29127,29126,12743,28807,29126,12743,29127,29127,29127,29127,29127],
[24966,24966,24966,24966,24966,20805,20805,20805,20805,20805,12483,12483,12483,12483,12483],
[29575,29575,29575,29575,29575,25571,25571,25571,25571,25571,28903,28903,28903,28903,28903],
[29647,29647,29647,29647,29647,10922,10922,10922,10922,10922,31207,31207,31207,31207,31207]]

theorem leaf_base : leaf = roots[0]! := by decide

theorem bridge_cover : ∀ i : Fin 6, sub blocks[min i.val 1]! (bridge roots[i.val]!) = true := by decide

theorem transition_cover : ∀ i : Fin 6, ∃ j : Fin 3, sub trs[j.val]! (transition roots[i.val]!) = true := by decide

theorem pair_cover : ∀ i j : Fin 3, ∃ k : Fin 14,
  sub walks[k.val]! (compose trs[i.val]! trs[j.val]!) = true := by decide

theorem extend_cover : ∀ (i : Fin 14) (j : Fin 3), ∃ k : Fin 14,
  sub walks[k.val]! (compose walks[i.val]! trs[j.val]!) = true := by decide

theorem close_cover : ∀ i : Fin 14, sub blocks[1]! (closeCycle walks[i.val]!) = true := by decide

theorem combine_cover : ∀ (i : Fin 6) (j : Fin 2), ∃ k : Fin 6,
  rsize k.val = min 2 (rsize i.val + j.val + 1) ∧
  sub roots[k.val]! (combine roots[i.val]! blocks[j.val]!) = true := by decide

theorem accept_cover : ∀ i : Fin 6, rsize i.val = 2 → accept roots[i.val]! = true := by decide

-- The numerical acceptance relation excludes every odd common divisor.
-- For actual weights w,t in [-2,2], distinct mod 3 forces distance 1,2,4.
theorem odd_difference (w t : Int) (hw : -2 ≤ w ∧ w ≤ 2) (ht : -2 ≤ t ∧ t ≤ 2)
    (h : w % 3 ≠ t % 3) : w-t = 1 ∨ w-t = -1 ∨ w-t = 2 ∨ w-t = -2 ∨ w-t = 4 ∨ w-t = -4 := by omega
#print axioms leaf_base
#print axioms bridge_cover
#print axioms transition_cover
#print axioms pair_cover
#print axioms extend_cover
#print axioms close_cover
#print axioms combine_cover
#print axioms accept_cover
#print axioms odd_difference
end SignedCactus54

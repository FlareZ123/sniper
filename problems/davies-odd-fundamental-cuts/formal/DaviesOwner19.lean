import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesOwner19

/-- One of two soft BC occurrences can keep its preferred equality,
    while the other absorbs an arbitrary prescribed group sum. -/
theorem two_BC_balance : ∀ a b r : Fin 4,
    a ≠ 0 → b ≠ 0 → a ≠ b →
    ∃ x y : Fin 4, x ≠ 0 ∧ y ≠ 0 ∧ (x.val ^^^ y.val) = r.val ∧
      (x = a ∨ y = b) := by decide

/-- A second slot with two distinct admissible values suffices to
    balance a soft BC slot, even if its own preferred value is fixed. -/
theorem one_BC_adjuster : ∀ a b r : Fin 4,
    a ≠ 0 → b ≠ 0 → a ≠ b →
    ∃ t x : Fin 4, (t = a ∨ t = b) ∧ x ≠ 0 ∧
      (t.val ^^^ x.val) = r.val := by decide

/-- Two occurrences joined by an inequality inside a group contribute
    any nonzero vector, and are one adjustment unit. -/
theorem inner_inequality : ∀ r : Fin 4, r ≠ 0 →
    ∃ x y : Fin 4, x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y ∧
      (x.val ^^^ y.val) = r.val := by decide

/-- A newly owned A child can always be made good when its selected
    inequality contains the owner. -/
theorem good_A_selected : ∀ y z : Fin 3,
    ∃ x : Fin 3, x ≠ y ∧ (x = z ∨ y = z) := by decide

/-- If the owner is not selected in the inequality, both labels of
    the two other coordinates are distinct good choices. -/
theorem good_A_unselected : ∀ a b : Fin 3,
    a ≠ b → ∃ x y : Fin 3, x ≠ y ∧
      (x = a ∨ x = b) ∧ (y = a ∨ y = b) := by decide

/-- Seven-port atom: all six children BC; group 5 has six preferred
    occurrences and no parent occurrence. Every other group is triple.
    No true pair, no free slot at the high group, no safe detachment. -/
def ports : List (List Nat) := [[0,1,2],[5,0,1],[5,0,3],[5,1,4],
  [5,2,3],[5,2,4],[5,3,4]]

def groupMultiplicity (g : Nat) : Nat := (ports.filter (fun p => p.contains g)).length

theorem group_multiplicities : (List.range 6).map groupMultiplicity = [3,3,3,3,3,6] := by decide

def inMask (mask i : Nat) : Bool := mask.testBit i

def cross (mask g : Nat) : Bool :=
  ((ports.zipIdx).any fun (p,i) => inMask mask i && p.contains g) &&
  ((ports.zipIdx).any fun (p,i) => !inMask mask i && p.contains g)

def cutWidth (mask : Nat) : Nat := ((List.range 6).filter (cross mask)).length

def pop (mask : Nat) : Nat := ((List.range 7).filter (inMask mask)).length

theorem irreducible_example : (List.range 128).all (fun mask =>
  !(2 ≤ pop mask && pop mask ≤ 5) || decide (4 ≤ cutWidth mask)) = true := by decide

def tD : List (List Nat) := [[1,2,3],[2,2,1],[1,3,1],[3,3,1],[1,1,2],[2,2,2],[3,3,3]]
def t112 : List (List Nat) := [[1,1,2],[1,2,2],[3,3,1],[3,3,1],[1,1,2],[3,3,2],[3,3,3]]
def t121 : List (List Nat) := [[1,2,1],[2,2,1],[3,3,1],[3,3,1],[2,2,2],[3,3,2],[3,3,3]]
def t122 : List (List Nat) := [[1,2,2],[1,2,1],[3,3,1],[3,3,1],[1,1,2],[3,3,2],[3,3,3]]

def groupLabels (ts : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def goodGroup (ls : List Nat) : Bool :=
  ls.all (fun a => decide (1 ≤ a ∧ a ≤ 3)) && (ls.foldl (· ^^^ ·) 0 == 0)

def get (ts : List (List Nat)) (i j : Nat) : Nat := ((ts[i]?).getD [])[j]?.getD 0

def goodWitness (ts : List (List Nat)) : Bool :=
  (List.range 6).all (fun g => goodGroup (groupLabels ts g)) &&
  decide (get ts 1 1 ≠ get ts 2 1) &&
  decide (((List.range 7).filter (fun i => i != 0 && get ts i 0 != get ts i 1)).length ≤ 1)

theorem all_shape_witnesses : ([tD,t112,t121,t122].all goodWitness) = true ∧
  tD[0]? = some [1,2,3] ∧ t112[0]? = some [1,1,2] ∧
  t121[0]? = some [1,2,1] ∧ t122[0]? = some [1,2,2] := by decide

#print axioms two_BC_balance
#print axioms one_BC_adjuster
#print axioms inner_inequality
#print axioms good_A_selected
#print axioms good_A_unselected
#print axioms group_multiplicities
#print axioms irreducible_example
#print axioms all_shape_witnesses

end DaviesOwner19

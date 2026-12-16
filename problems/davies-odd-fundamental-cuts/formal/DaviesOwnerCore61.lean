import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesOwnerCore61

/-- A direct inequality between two fixed parent-pair terminals can be
    encoded by their two-edge midpoint. This remains exact even when
    the two distinguished leaves are identified. -/
theorem midpoint_constraint : ∀ a b : Fin 3,
    (∃ c : Fin 3, c ≠ a ∧ c ≠ b ∧ a ≠ b) ↔ a ≠ b := by decide

/-- The good-shape closure tests still cover both compatible exact
    shapes if one additional pair of parent slots must differ. -/
theorem good_shape_with_extra_inequality : ∀ i j k l : Fin 3,
    i ≠ j → k ≠ l → ∃ a b c : Fin 3,
      (if i = 0 then a else if i = 1 then b else c) ≠
        (if j = 0 then a else if j = 1 then b else c) ∧
      (if k = 0 then a else if k = 1 then b else c) ≠
        (if l = 0 then a else if l = 1 then b else c) ∧
      (a = b ∨ a = c ∨ b = c) := by decide

/-- Two balanced triple vertices with two equal shared slots cannot
    have different third slots. This is the residual Shannon block. -/
theorem shannon_obstruction : ∀ a b c d e f : Fin 4,
    (a.val ^^^ b.val ^^^ c.val) = 0 →
    (d.val ^^^ e.val ^^^ f.val) = 0 → b = e → c = f → a = d := by decide

/-- The actual width-three atom has one high group (7), six owned
    BC ports, and two residual BC ports preferring the low groups 5,6. -/
def ports : List (List Nat) := [[0,1,2],[7,5,2],[7,6,4],[7,0,4],
  [7,0,3],[7,4,2],[7,1,3],[5,6,1],[5,6,3]]

def groupMultiplicity (g : Nat) : Nat := (ports.filter (fun p => p.contains g)).length

theorem multiplicities : (List.range 8).map groupMultiplicity = [3,3,3,3,3,3,3,6] := by decide

def inMask (mask i : Nat) : Bool := mask.testBit i

def cross (mask g : Nat) : Bool :=
  ((ports.zipIdx).any fun (p,i) => inMask mask i && p.contains g) &&
  ((ports.zipIdx).any fun (p,i) => !inMask mask i && p.contains g)

def cutWidth (mask : Nat) : Nat := ((List.range 8).filter (cross mask)).length

def pop (mask : Nat) : Nat := ((List.range 9).filter (inMask mask)).length

theorem irreducible : (List.range 512).all (fun mask =>
  !(2 ≤ pop mask && pop mask ≤ 7) || decide (4 ≤ cutWidth mask)) = true := by decide

def tD : List (List Nat) := [[1,2,3],[1,1,1],[2,3,1],[2,2,2],[3,3,1],[3,3,2],[1,1,2],[3,1,3],[2,2,3]]
def t112 : List (List Nat) := [[1,1,2],[1,1,1],[1,3,1],[2,2,2],[3,3,1],[3,3,3],[2,2,2],[3,1,3],[2,2,3]]
def t121 : List (List Nat) := [[1,2,1],[1,1,2],[2,3,1],[2,2,2],[3,3,1],[3,3,3],[1,1,2],[3,1,3],[2,2,3]]
def t122 : List (List Nat) := [[1,2,2],[1,1,1],[2,3,1],[2,2,2],[3,3,1],[3,3,3],[1,1,2],[3,1,3],[2,2,3]]

def groupLabels (ts : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def goodGroup (ls : List Nat) : Bool :=
  ls.all (fun a => decide (1 ≤ a ∧ a ≤ 3)) && (ls.foldl (· ^^^ ·) 0 == 0)

def get (ts : List (List Nat)) (i j : Nat) : Nat := ((ts[i]?).getD [])[j]?.getD 0

def goodWitness (ts : List (List Nat)) : Bool :=
  (List.range 8).all (fun g => goodGroup (groupLabels ts g)) &&
  decide (get ts 1 1 ≠ get ts 2 1) &&
  ((List.range 9).filter (fun i => i != 0 && get ts i 0 != get ts i 1) == [2,7]) &&
  decide (get ts 7 0 = get ts 7 2)

theorem all_shape_witnesses : ([tD,t112,t121,t122].all goodWitness) = true ∧
  tD[0]? = some [1,2,3] ∧ t112[0]? = some [1,1,2] ∧
  t121[0]? = some [1,2,1] ∧ t122[0]? = some [1,2,2] := by decide

/-- Each of the two anchor coordinates is absent from the other
    remaining nonzero bounds at the time of its elimination. -/
theorem anchor_order :
  ((ports[2]?).getD []).contains 7 = true ∧
  ((ports[7]?).getD []).contains 7 = false ∧
  ((ports[7]?).getD []).contains 5 = true ∧
  ((List.range 9).filter (fun i => ((ports[i]?).getD []).contains 5)) = [1,7,8] := by decide

#print axioms midpoint_constraint
#print axioms good_shape_with_extra_inequality
#print axioms shannon_obstruction
#print axioms multiplicities
#print axioms irreducible
#print axioms all_shape_witnesses
#print axioms anchor_order

end DaviesOwnerCore61

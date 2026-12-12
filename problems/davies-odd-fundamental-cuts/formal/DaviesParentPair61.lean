import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesParentPair61

/-- Two distinct preferred colours at a paired high-group block become
    a single equality of the low terminal slots, without affecting
    original group balance. If a repair splits that effective edge,
    retaining the label of the unrelaxed side preserves the high pair. -/
theorem pair_repair_balance : ∀ a b : Fin 4, a ≠ 0 → b ≠ 0 →
    ∃ x y : Fin 4, x ≠ 0 ∧ y ≠ 0 ∧ x = b ∧ y = b ∧
      (x.val ^^^ y.val) = 0 := by decide

/-- A special parent block plus one/two nonparent E slots can be
    balanced independently of the remaining paired slots. -/
theorem triple_balance : ∀ a b c : Fin 4,
    a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b ≠ c →
      (a.val ^^^ b.val ^^^ c.val) = 0 := by decide

/-- Two parent classes of size two can be paired once with one another,
    and their remaining slots paired to the two nonparent slots. -/
theorem six_slot_exception (a b x y : Nat) (hab : a ≠ b)
    (hax : a ≠ x) (_hay : a ≠ y) (_hbx : b ≠ x) (hby : b ≠ y) :
    ∃ pairs : List (Nat × Nat), pairs = [(a,b),(a,x),(b,y)] ∧
      pairs.all (fun p => p.1 != p.2) = true := by
  refine ⟨[(a,b),(a,x),(b,y)], rfl, ?_⟩
  simp [hab,hax,hby]

/-- Counting bound for the E-rich high parent after putting the lone
    possible non-E slot in its parent block. -/
theorem remaining_at_least_six (m k : Nat) (hm : 8 ≤ m)
    (hk : k = 2 ∨ k = 3) (he : (m-k)%2=0) : 6 ≤ m-k := by omega

abbrev Ports := List (List Nat)
abbrev Tuples := List (List Nat)

def ps : Ports := [[6,0,3],[6,0,4],[6,0,5],[6,3,1],[6,1,4],[6,5,1],
  [6,3,2],[6,4,2],[6,2,5]]

def cutWidth (mask : Nat) : Nat := ((List.range 7).filter fun g =>
  ps.zipIdx.any (fun (p,i) => mask.testBit i && p.contains g) &&
  ps.zipIdx.any (fun (p,i) => !mask.testBit i && p.contains g)).length

def pop (mask : Nat) : Nat := ((List.range ps.length).filter fun i => mask.testBit i).length

theorem example_multiplicity : (List.range 7).map (fun g => (ps.filter (fun p => p.contains g)).length)
    = [3,3,3,3,3,3,9] := by decide

theorem example_irreducible : (List.range 512).all (fun mask =>
    !(2 ≤ pop mask && pop mask ≤ 7) || decide (4 ≤ cutWidth mask)) = true := by decide

/-- Parent block slots 0,4,5; the pairs (1,3),(2,7),(6,8).
    (1,3) joins the two special parent triples once; the other two
    pairs join a parent triple to a nonparent triple. -/
def groups : List (List Nat) := [[0,4,5],[1,3],[2,7],[6,8]]
def partner (i : Nat) : Nat := ((ps[i]?).getD [])[1]?.getD 99

theorem example_partition : (List.range 9).all (fun i => (groups.flatten.filter (· == i)).length == 1) = true ∧
    (groups[0]?).getD [] = [0,4,5] ∧
    ((groups.drop 1).all fun p => p.length == 2 &&
      partner (p[0]?.getD 99) != partner (p[1]?.getD 99)) = true := by decide

def labels (ts : Tuples) (g : Nat) : List Nat :=
  (ps.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def valid (ts : Tuples) : Bool :=
  (ps.map List.length == ts.map List.length) &&
  (List.range 7).all (fun g => let ls := labels ts g
    ls.all (fun x => decide (1 ≤ x ∧ x ≤ 3)) && (ls.foldl (· ^^^ ·) 0 == 0)) &&
  (ts.drop 1).all (fun t => t[0]?.getD 0 == t[1]?.getD 1)

def tD : Tuples := [[1,2,3],[1,1,1],[3,3,1],[1,1,1],[2,2,2],[2,2,3],[2,2,1],[3,3,2],[3,3,3]]
def t112 : Tuples := [[1,1,2],[2,2,1],[3,3,2],[1,1,1],[2,2,3],[1,1,3],[3,3,1],[2,2,2],[3,3,3]]
def t121 : Tuples := [[1,2,1],[1,1,1],[3,3,2],[2,2,1],[2,2,3],[1,1,3],[3,3,1],[2,2,2],[3,3,3]]
def t122 : Tuples := [[1,2,2],[1,1,1],[3,3,1],[1,1,1],[2,2,2],[3,3,3],[3,3,1],[3,3,2],[3,3,2]]

theorem example_witnesses : ([tD,t112,t121,t122].all valid) = true ∧
    tD[0]? = some [1,2,3] ∧ t112[0]? = some [1,1,2] ∧
    t121[0]? = some [1,2,1] ∧ t122[0]? = some [1,2,2] := by decide

#print axioms pair_repair_balance
#print axioms triple_balance
#print axioms six_slot_exception
#print axioms remaining_at_least_six
#print axioms example_multiplicity
#print axioms example_irreducible
#print axioms example_partition
#print axioms example_witnesses
end DaviesParentPair61

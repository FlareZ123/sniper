import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesOneHigh61

/-- The sum of two different size-two lists in F2^2 is all of F2^2. -/
theorem two_I_balance : ∀ a b R : Fin 4,
    a ≠ 0 → b ≠ 0 → a ≠ b →
    ∃ x y : Fin 4, x ≠ 0 ∧ y ≠ 0 ∧ x ≠ a ∧ y ≠ b ∧
      (x.val ^^^ y.val) = R.val := by decide

/-- One free label and one inequality list can absorb any remaining xor. -/
theorem free_I_balance : ∀ a R : Fin 4, a ≠ 0 →
    ∃ x y : Fin 4, x ≠ 0 ∧ y ≠ 0 ∧ x ≠ a ∧
      (x.val ^^^ y.val) = R.val := by decide

/-- A free hole label can be made equal to the unused label, so both
    choices at the high I slot are good and one balances with the free slot. -/
theorem good_I_with_hole : ∀ h R : Fin 4, h ≠ 0 →
    ∃ x f : Fin 4, x ≠ 0 ∧ f ≠ 0 ∧ x ≠ h ∧
      (x.val ^^^ f.val) = R.val := free_I_balance

/-- If the high group has at most one free slot and at most one I slot,
    multiplicity at least four forces at least two E slots. If neither
    free+I nor two-free applies, it forces at least three. -/
theorem dense_E (m e i f : Nat) (hm : 4 ≤ m) (hs : m = e+i+f)
    (hi : i ≤ 1) (hf : f ≤ 1) (hn : i = 0 ∨ f = 0) : 3 ≤ e := by omega

/-- In a small subdivided K4 with bridge colour m, any distinct parent
    colours a,b,c and c != m admit a split at one of the two hole edges.
    No condition on the unused third group is needed for injective repair. -/
theorem small_split : ∀ a b c m : Fin 4,
    a ≠ 0 → b ≠ 0 → c ≠ 0 → m ≠ 0 →
    a ≠ b → a ≠ c → b ≠ c → c ≠ m →
    ∃ n : Fin 4, n ≠ 0 ∧ n ≠ c ∧ n ≠ m ∧
      (a.val ^^^ b.val ^^^ c.val) = 0 ∧ (c.val ^^^ m.val ^^^ n.val) = 0 := by decide

abbrev Ports := List (List Nat)
abbrev Tuples := List (List Nat)

def groupMultiplicity (ps : Ports) (g : Nat) : Nat := (ps.filter (fun p => p.contains g)).length

def inMask (mask i : Nat) : Bool := mask.testBit i

def cross (ps : Ports) (mask g : Nat) : Bool :=
  ((ps.zipIdx).any fun (p,i) => inMask mask i && p.contains g) &&
  ((ps.zipIdx).any fun (p,i) => !inMask mask i && p.contains g)

def cutWidth (ps : Ports) (n mask : Nat) : Nat := ((List.range n).filter (cross ps mask)).length

def pop (ps : Ports) (mask : Nat) : Nat := ((List.range ps.length).filter (inMask mask)).length

def allCuts (ps : Ports) (n : Nat) : Bool := (List.range (2^ps.length)).all (fun mask =>
  !(2 ≤ pop ps mask && pop ps mask ≤ ps.length-2) || decide (4 ≤ cutWidth ps n mask))

def groupLabels (ps : Ports) (ts : Tuples) (g : Nat) : List Nat :=
  (ps.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def goodGroup (ls : List Nat) : Bool :=
  ls.all (fun a => decide (1 ≤ a ∧ a ≤ 3)) && (ls.foldl (· ^^^ ·) 0 == 0)

def balanced (ps : Ports) (ts : Tuples) (n : Nat) : Bool :=
  (ps.map List.length == ts.map List.length) && (List.range n).all (fun g => goodGroup (groupLabels ps ts g))

def get (ts : Tuples) (i j : Nat) : Nat := ((ts[i]?).getD [])[j]?.getD 0

def e (ts : Tuples) (i : Nat) : Bool := get ts i 0 == get ts i 1

def AGood (ts : Tuples) (i : Nat) : Bool := !(e ts i) && (get ts i 2 == get ts i 0 || get ts i 2 == get ts i 1)

/-- One high group, one selected BC and three selected inequalities,
    no free slot: cannot use the old safe-partition or basic owner test. -/
def psI : Ports := [[1,0,5],[6,2,3],[6,1,0],[6,0,4],[6,4,5],[2,3,4],[3,5],[1,2]]
def iD : Tuples := [[1,2,3],[1,1,1],[1,2,1],[2,3,2],[2,1,2],[3,3,3],[2,1],[3,2]]
def i112 : Tuples := [[1,1,2],[1,1,1],[1,2,2],[1,3,1],[1,3,1],[3,3,2],[2,3],[3,2]]
def i121 : Tuples := [[1,2,1],[1,1,1],[1,2,1],[2,3,2],[2,1,2],[3,3,3],[2,3],[3,2]]
def i122 : Tuples := [[1,2,2],[1,1,1],[1,2,1],[1,3,1],[1,3,1],[3,3,2],[2,3],[3,2]]

def witnessI (ts : Tuples) : Bool := balanced psI ts 7 && e ts 1 && e ts 5 &&
  (get ts 2 1 != get ts 4 1) && [2,3,4].all (AGood ts) && [6,7].all (fun i => !(e ts i))

theorem I_atom : (List.range 7).map (groupMultiplicity psI) = [3,3,3,3,3,3,4] ∧ allCuts psI 7 = true := by decide

theorem I_witnesses : ([iD,i112,i121,i122].all witnessI) = true ∧
  iD[0]? = some [1,2,3] ∧ i112[0]? = some [1,1,2] ∧
  i121[0]? = some [1,2,1] ∧ i122[0]? = some [1,2,2] := by decide

/-- One high group, five selected E slots and one unused BC slot. The
    owner T inequality makes the two remaining parallel equalities
    critical; port 3 is protected and only port 4 may be split. -/
def psP : Ports := [[0,1,2],[6,4,3],[6,5,2],[4,5,6],[4,5,1],[6,3,0],[6,0,1],[6,2,3]]
def pD : Tuples := [[1,2,3],[2,2,1],[2,1,1],[3,3,3],[1,2,1],[2,2,2],[3,3,3],[2,2,3]]
def p112 : Tuples := [[1,1,2],[1,1,1],[1,2,1],[3,3,2],[2,1,2],[2,2,2],[3,3,3],[3,3,3]]
def p121 : Tuples := [[1,2,1],[2,2,1],[2,1,2],[3,3,2],[1,2,1],[2,2,2],[3,3,3],[3,3,3]]
def p122 : Tuples := [[1,2,2],[2,2,1],[2,1,1],[3,3,2],[1,2,1],[2,2,2],[3,3,3],[3,3,3]]

def witnessP (ts : Tuples) : Bool := balanced psP ts 7 && (get ts 1 1 != get ts 2 1) &&
  ((List.range 8).filter (fun i => i != 0 && !(e ts i)) == [2,4]) &&
  (get ts 4 0 == get ts 4 2)

theorem P_atom : (List.range 7).map (groupMultiplicity psP) = [3,3,3,3,3,3,6] ∧ allCuts psP 7 = true := by decide

theorem P_witnesses : ([pD,p112,p121,p122].all witnessP) = true ∧
  pD[0]? = some [1,2,3] ∧ p112[0]? = some [1,1,2] ∧
  p121[0]? = some [1,2,1] ∧ p122[0]? = some [1,2,2] := by decide

theorem P_anchor_order :
  ((psP[2]?).getD []).contains 6 = true ∧ ((psP[4]?).getD []).contains 6 = false ∧
  ((List.range 8).filter (fun i => ((psP[i]?).getD []).contains 4)) = [1,3,4] := by decide

#print axioms two_I_balance
#print axioms free_I_balance
#print axioms good_I_with_hole
#print axioms dense_E
#print axioms small_split
#print axioms I_atom
#print axioms I_witnesses
#print axioms P_atom
#print axioms P_witnesses
#print axioms P_anchor_order

end DaviesOneHigh61

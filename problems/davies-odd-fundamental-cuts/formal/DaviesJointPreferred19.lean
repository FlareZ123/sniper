import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesJointPreferred19

/-- Cardinality calculation for the two-port split: at least two shared
    groups and at least one internal pair group leave at most three
    crossing groups. The set-count interpretation is proved in the text. -/
theorem pair_shared_cut (p q shared internal cross : Nat)
    (hp : p ≤ 3) (hq : q ≤ 3) (hs : 2 ≤ shared) (hi : 1 ≤ internal)
    (hc : cross + internal + shared ≤ p + q) : cross ≤ 3 := by omega

/-- A direct TP equality consumes a parent pair slot, so the protected
    actual-parent-triple count plus one cubic closure is at most three. -/
theorem special_budget (width parentPairs parentTriples closure : Nat)
    (hw : width ≤ 3) (hp : 1 ≤ parentPairs)
    (hs : parentPairs + parentTriples ≤ width) (hc : closure ≤ 1) :
    parentTriples + closure ≤ 3 := by omega

/-- Every residual hole consumes two disjoint special vertices which are
    not cubic in the cubic core. The core branch count is even. -/
theorem residual_hole_budget (b h special : Nat)
    (hb : b % 2 = 0) (hh : 1 ≤ h) (hs : b + 2*h ≤ special)
    (ht : special ≤ 3) : b = 0 ∧ h = 1 := by omega

/-- With at most three special vertices an all-special edge-critical
    subgraph has exactly two cubic vertices. The only possible positive
    degree-two count under the adjacency bound is one. -/
theorem all_special_count (t s : Nat) (ht : 0 < t) (he : t % 2 = 0)
    (hcap : t ≤ 3) (hcore : 2*s ≤ t) : t = 2 ∧ s ≤ 1 := by omega

/-- In a nonconstant exact-pair test K_ij, the two edges meeting the cubic
    closure vertex have distinct colours; the remaining edge meets the
    degree-two vertex and avoids the third colour. -/
abbrev Distinct3 (a b c : Fin 3) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c

theorem exact_pair_gadget : ∀ a b c : Fin 3,
    (∃ d : Fin 3, Distinct3 a b d ∧ c ≠ d) ↔
    (a ≠ b ∧ (c = a ∨ c = b)) := by decide

/-- Splitting a BC edge to the closure retains its two local missing
    colours independently; the vertex constraint at either endpoint
    can be satisfied even when the missing colours differ. -/
theorem two_independent_stubs : ∀ a b c d : Fin 3,
    a ≠ b → c ≠ d → ∃ x y : Fin 3, Distinct3 a b x ∧ Distinct3 c d y := by decide

/-- The two-branch residual obstruction is excluded when two cubic
    vertices are joined by parallel edges, and their third edges meet a
    common degree-two vertex: all four edges are pairwise incident. -/
theorem shannon_not_three_coloured : ∀ a b c d : Fin 3,
    Distinct3 a b c → Distinct3 a b d → c ≠ d → False := by decide

/-- Six-port irreducible instance with joint TT and direct TP preferences.
    Parent 0, BC 1,2,3 (first two coordinates preferred), A 4,5
    (first two coordinates unequal). Pairs 0,1,6; triples 2,3,4,5. -/
def ports : List (List Nat) := [[0,1,2],[0,3,4],[1,3,5],
  [2,3,6],[2,4,5],[4,5,6]]

def groupMultiplicity (g : Nat) : Nat := (ports.filter (fun p => p.contains g)).length

theorem group_multiplicities : (List.range 7).map groupMultiplicity = [2,2,3,3,3,3,2] := by decide

def inMask (mask i : Nat) : Bool := mask.testBit i

def cross (mask g : Nat) : Bool :=
  ((ports.zipIdx).any fun (p,i) => inMask mask i && p.contains g) &&
  ((ports.zipIdx).any fun (p,i) => !inMask mask i && p.contains g)

def cutWidth (mask : Nat) : Nat := ((List.range 7).filter (cross mask)).length

def pop (mask : Nat) : Nat := ((List.range 6).filter (inMask mask)).length

theorem irreducible_example : (List.range 64).all (fun mask =>
  !(2 ≤ pop mask && pop mask ≤ 4) || decide (4 ≤ cutWidth mask)) = true := by decide

/-- In the D parent shape, both TP equalities force the third w label
    equal to the actual parent's triple label, contradicting the TT
    equality at its different occurrence. -/
theorem joint_D_obstruction : ∀ a b c x y z k : Fin 3,
  Distinct3 a b c → Distinct3 x y z → x = a → y = b → z = k → k ≠ c → False := by
  intro a b c x y z k hab hxyz hxa hyb hzk hkc
  subst x
  subst y
  subst k
  exact shannon_not_three_coloured a b c z hab hxyz (Ne.symm hkc)

def tuplesD : List (List Nat) := [[1,2,3],[1,3,1],[2,2,1],[1,1,1],[2,3,2],[2,3,1]]
def tuples112 : List (List Nat) := [[1,1,2],[1,2,1],[1,1,1],[3,3,1],[1,2,3],[3,2,1]]
def tuples121 : List (List Nat) := [[1,2,1],[1,1,1],[2,2,1],[3,3,1],[2,3,2],[2,3,1]]
def tuples122 : List (List Nat) := [[1,2,2],[1,1,1],[2,2,1],[3,3,1],[1,2,3],[3,2,1]]

def groupLabels (ts : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def groupOK (vs : List Nat) : Bool :=
  match vs with
  | [a,b] => decide (a = b ∧ 1 ≤ a ∧ a ≤ 3)
  | [a,b,c] => decide (a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ 1 ≤ a ∧ a ≤ 3 ∧ 1 ≤ b ∧ b ≤ 3 ∧ 1 ≤ c ∧ c ≤ 3)
  | _ => false

def get (ts : List (List Nat)) (i j : Nat) : Nat := ((ts[i]?).getD [])[j]?.getD 0

def goodWitness (ts : List (List Nat)) : Bool :=
  (List.range 7).all (fun g => groupOK (groupLabels ts g)) &&
  decide (get ts 2 0 = get ts 2 1 ∧ get ts 3 0 = get ts 3 1 ∧
          get ts 4 0 ≠ get ts 4 1 ∧ get ts 5 0 ≠ get ts 5 1)

/-- BC child 1 may be split for any shape, because the two other ports
    containing its nonparent triple anchor 3 retain their preferences. -/
theorem all_shape_witnesses : ([tuplesD,tuples112,tuples121,tuples122].all goodWitness) = true ∧
  tuplesD[0]? = some [1,2,3] ∧ tuples112[0]? = some [1,1,2] ∧
  tuples121[0]? = some [1,2,1] ∧ tuples122[0]? = some [1,2,2] := by decide

/-- When a pair path has at least one inequality and a fixed terminal,
    one may avoid a specified bridge colour at its other endpoint.
    This is the single-inequality case; longer inequality paths are
    already treated by the first mixed-pair certificate. -/
theorem avoid_bridge_with_forbid : ∀ t m : Fin 3,
    ∃ h : Fin 3, h ≠ t ∧ h ≠ m := by decide

#print axioms pair_shared_cut
#print axioms special_budget
#print axioms residual_hole_budget
#print axioms all_special_count
#print axioms exact_pair_gadget
#print axioms two_independent_stubs
#print axioms shannon_not_three_coloured
#print axioms group_multiplicities
#print axioms irreducible_example
#print axioms joint_D_obstruction
#print axioms all_shape_witnesses
#print axioms avoid_bridge_with_forbid

end DaviesJointPreferred19

import Std

namespace DaviesBranch61

/-- The fifteen BC rows of the exact width-three certificate. Five shapes
    111,112,121,122,123; each mask lists vectors in K3 by the first two labels. -/
def bc : List (List (List Nat)) := [
 [[1],[1],[65,129],[65,16385],[513]],
 [[1],[2049,16385],[1],[65,16385],[513]],
 [[1],[2049,16385],[65,129],[1],[513]],
 [[1],[129,513,2049],[129,2049,8193],[1],[8721,17025]],
 [[1],[65,8193,16385],[1],[2049,8193,16385],[2565,17025]],
 [[1],[1],[65,513,16385],[65,129,513],[17025,33345]],
 [[1],[1],[65,513,2049],[65,513,8193],[2565,8721]],
 [[1],[129,8193,16385],[1],[513,8193,16385],[8721,33345]],
 [[1],[129,2049,8193],[129,513,2049],[1],[2565,33345]],
 [[1],[129,2049,16385],[65,129,2049],[1],[8721,17025]],
 [[1],[65,129,2049],[129,2049,16385],[1],[2565,8721,33345]],
 [[1],[2049,8193,16385],[1],[65,8193,16385],[2565,17025]],
 [[1],[513,8193,16385],[1],[129,8193,16385],[2565,8721,33345]],
 [[1],[1],[65,129,513],[65,513,16385],[17025,33345]],
 [[1],[1],[65,513,8193],[65,513,2049],[2565,8721,33345]]]
def vecCoord (r i : Nat) : Nat :=
  if i == 0 then r % 4 else if i == 1 then (r / 4) % 4 else (r % 4) ^^^ ((r / 4) % 4)
def injectiveProjection (m i : Nat) : Bool :=
  (List.range 15).all fun k => !m.testBit (k+1) || vecCoord (k+1) i != 0

theorem d_projection_every_coordinate : bc.all (fun s =>
  (List.range 3).all fun i => (s[4]!).any fun m => injectiveProjection m i) = true := by decide

theorem d_contains_actual_row : bc.all (fun s => (s[4]!).all fun m => m.testBit 9) = true := by decide

theorem exact_line_full_support : bc.all (fun s =>
  (List.range 3).all fun k =>
    let ms := s[k+1]!
    ms == [1] || ms.all fun m => (List.range 3).all fun i => injectiveProjection m i) = true := by decide

theorem preferred_zero_shapes : bc.all (fun s =>
  s[0]! == [1] && ((List.range 3).filter fun k => s[k+1]! == [1]).length == 1) = true := by decide

/-- An abstract private-anchor lemma: if every nonzero vector of a distinguished
    summand has a nonzero coordinate at which every other summand is zero,
    then a relation supported on the boundary cannot use that summand. -/
theorem private_anchor {G V : Type} [Zero V] [Add V]
    (add_zero : ∀ v : V, v + 0 = v)
    (x : G) (v rest : G → V) (nonzero : v x ≠ 0) (hrest : rest x = 0) :
    (fun g => v g + rest g) x ≠ 0 := by
  change v x + rest x ≠ 0
  rw [hrest, add_zero]
  exact nonzero

#print axioms d_projection_every_coordinate
#print axioms d_contains_actual_row
#print axioms exact_line_full_support
#print axioms preferred_zero_shapes
#print axioms private_anchor

-- A strict irreducible atom containing a nonsaturated Petersen-minus-vertex core.
def ports : List (List Nat) := [[7,8,9],[0,1,6],[1,2,8],[2,3,10],[3,4,10],
 [4,5,9],[5,0,10],[0,6,8],[6,3,7],[1,4,9],[2,5,7]]
def groups : List (List Nat) := (List.range 11).map fun g =>
  (List.range 11).filter fun p => (ports[p]!).contains g

def cutWidth (m : Nat) : Nat := (groups.filter fun ps =>
  ps.any (fun p => m.testBit p) && ps.any (fun p => !m.testBit p)).length
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem strict_atom : ports.all (fun ps => ps.length == 3 && ps.Nodup) = true ∧
  groups.all (fun ps => ps.length == 3) = true ∧
  (List.range 1024).all (fun m => let k := ((List.range 11).filter fun p => m.testBit p).length
    if 2 ≤ k && k ≤ 9 then 4 ≤ cutWidth m else true) = true := by decide

-- Six cycle edges: the six missing colours at consecutive cycle vertices
-- must differ at opposite vertices, which is impossible.
def cycleLabels : List (List Nat) := (List.range 729).map fun n =>
  (List.range 6).map fun i => (n / 3^i) % 3 + 1
def miss (xs : List Nat) (i : Nat) : Nat := xs[i]! ^^^ xs[(i+5)%6]!
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pstar_obstruction : cycleLabels.all (fun xs =>
  !(List.range 6).all (fun i => xs[i]! != xs[(i+5)%6]!) ||
  !(List.range 3).all (fun i => miss xs i != miss xs (i+3))) = true := by decide

def witness : List (List Nat) := [[1,2,3],[3,1,2],[1,3,2],[3,2,1],[2,1,3],[1,2,3],
 [2,3,1],[1,2,3],[2,1,3],[3,1,2],[1,2,3]]
def label (g p : Nat) : Nat := witness[g]![(groups[g]!).idxOf p]!
def tupleAt (p : Nat) : List Nat := (ports[p]!).map fun g => label g p

theorem explicit_D_witness : tupleAt 0 = [1,2,3] ∧ tupleAt 1 = [1,3,2] ∧
  (List.range 7).all (fun i => let t := tupleAt (i+2); t[0]! == t[1]!) = true ∧
  (List.range 2).all (fun i => let t := tupleAt (i+9); t[0]! != t[1]!) = true ∧
  witness.all (fun xs => xs.length == 3 && xs.Nodup && xs.all (fun x => 1 ≤ x && x ≤ 3)) = true := by decide

#print axioms strict_atom
#print axioms pstar_obstruction
#print axioms explicit_D_witness
end DaviesBranch61

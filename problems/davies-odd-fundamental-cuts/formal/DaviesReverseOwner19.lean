import Std
namespace DaviesReverseOwner19

/-- The extra labels reserved at unused owner slots only change the xor remainder.
Two distinct preferred targets allow an arbitrary remainder with at most one exception. -/
theorem reserve_xor : ∀ r a b : Fin 4, a ≠ 0 → b ≠ 0 → a ≠ b →
    ∃ x y : Fin 4, x ≠ 0 ∧ y ≠ 0 ∧ (x.val ^^^ y.val) = r.val ∧ (x = a ∨ y = b) := by decide

def ports : List (List Nat) := [[14, 15, 16], [0, 1, 10], [1, 2, 11], [2, 3, 12], [3, 4, 13], [0, 4, 10], [0, 5, 11], [1, 6, 12], [2, 7, 13], [3, 8, 10], [4, 9, 11], [5, 7, 12], [6, 8, 13], [7, 9, 10], [5, 8, 11], [6, 9, 12], [10, 11, 12], [10, 11, 13], [10, 14, 11], [10, 11, 15], [10, 11, 16], [10, 12, 13], [10, 14, 12], [10, 12, 15], [10, 12, 16], [10, 14, 13], [10, 13, 15], [10, 13, 16], [10, 14, 15], [10, 14, 16], [10, 15, 16], [11, 12, 13], [11, 14, 12], [11, 12, 15], [11, 12, 16], [11, 14, 13], [11, 13, 15], [11, 13, 16], [11, 14, 15], [11, 14, 16], [11, 15, 16], [12, 14, 13], [12, 13, 15], [12, 13, 16], [12, 14, 15], [12, 14, 16], [12, 15, 16], [13, 14, 15], [13, 14, 16], [13, 15, 16]]
def witnesses : List (List (List Nat)) := [[[1, 2, 3], [1, 3, 1], [2, 2, 1], [1, 3, 1], [2, 2, 1], [3, 3, 1], [2, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [2, 2, 1], [3, 3, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [3, 2, 1], [3, 3, 2]], [[1, 1, 2], [1, 3, 1], [2, 2, 1], [1, 3, 1], [2, 2, 1], [3, 3, 1], [2, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [2, 2, 1], [3, 3, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 2], [3, 2, 1], [3, 3, 3]], [[1, 2, 1], [1, 3, 1], [2, 2, 1], [1, 3, 1], [2, 2, 1], [3, 3, 1], [2, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [2, 2, 1], [3, 3, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [3, 2, 2], [3, 3, 3]], [[1, 2, 2], [1, 3, 1], [2, 2, 1], [1, 3, 1], [2, 2, 1], [3, 3, 1], [2, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [2, 2, 1], [3, 3, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [3, 2, 1], [1, 1, 1], [3, 3, 1], [1, 1, 1], [1, 1, 1], [1, 1, 1], [2, 2, 1], [1, 1, 1], [1, 1, 1], [3, 2, 1], [3, 3, 3]]]
def anchors : List (Nat × Nat) := [(1,0), (3,2), (28,10), (39,11), (48,13)]
def groups (g : Nat) : List Nat := (List.range 50).filter (fun p => (ports[p]!).contains g)
def maskOf (xs : List Nat) : Nat := xs.foldl (fun m p => m ||| (1 <<< p)) 0
def groupMasks : List Nat := (List.range 17).map (fun g => maskOf (groups g))
def fullMask : Nat := (1 <<< 50)-1

def expand (excluded : Nat) (m : Nat) : Nat :=
  (groupMasks.zipIdx).foldl (fun acc (s,g) =>
    if !excluded.testBit g && (acc &&& s != 0) then acc ||| s else acc) m

def reachable (excluded start : Nat) : Nat :=
  (List.range 4).foldl (fun m _ => expand excluded m) (1 <<< start)
def nearlyAll (m : Nat) : Bool :=
  let d := fullMask ^^^ m
  d &&& (d-1) == 0

def deletionMasks : List Nat := [0] ++ (List.range 17).map (fun g => 1 <<< g) ++
  (List.range 17).flatMap (fun i => (List.range i).map (fun j => (1 <<< i) ||| (1 <<< j))) ++
  (List.range 17).flatMap (fun i => (List.range i).flatMap (fun j =>
    (List.range j).map (fun k => (1 <<< i) ||| (1 <<< j) ||| (1 <<< k))))

-- Reachability after every deletion of at most three group coordinates.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem strict_atom : ports.length = 50 ∧
  ports.all (fun ps => ps.length == 3 && ps.Nodup) = true ∧
  (List.range 10).all (fun g => (groups g).length == 3) = true ∧
  (List.range 7).all (fun g => 4 ≤ (groups (g+10)).length) = true ∧
  deletionMasks.length = 834 ∧
  deletionMasks.all (fun x => nearlyAll (reachable x 0) || nearlyAll (reachable x 1)) = true := by decide

def labelAt (w : List (List Nat)) (p g : Nat) : Nat := w[p]![(ports[p]!).idxOf g]!
def balanced (w : List (List Nat)) : Bool :=
  (List.range 17).all (fun g => ((groups g).map (fun p => labelAt w p g)).foldl (· ^^^ ·) 0 == 0)
def exceptions (w : List (List Nat)) : List Nat :=
  (List.range 49).map (·+1) |>.filter (fun p => w[p]![0]! != w[p]![1]!)
def anchorOrder : Bool :=
  (anchors.zipIdx).all (fun ((p,g),i) => g < 14 && (ports[p]!).contains g &&
    (anchors.drop (i+1)).all (fun (q,_) => !(ports[q]!).contains g))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_witnesses : witnesses.map (fun w => w[0]!) = [[1,2,3],[1,1,2],[1,2,1],[1,2,2]] ∧
  witnesses.all (fun w => w.length == 50 && w.all (fun t => t.length == 3 && t.all (fun c => 1 ≤ c && c ≤ 3)) &&
    balanced w && exceptions w == anchors.map Prod.fst) = true ∧ anchorOrder = true := by decide

-- All three preferred incidences of every low vertex are protected by owners.
theorem all_low_edges_protected : (List.range 10).all (fun g =>
  (groups g).all (fun p => p > 0 && p ≤ 15 && (ports[p]![0]! == g || ports[p]![1]! == g) &&
    10 ≤ ports[p]![2]! && ports[p]![2]! < 14)) = true := by decide

-- Every selected T candidate is high-only, and its two partner occurrences are distinct.
def ownerChoices : List (Nat × Nat × Nat) := [(10,28,29),(11,38,39),(12,44,45),(13,47,48)]
theorem owner_choices_valid : ownerChoices.all (fun (g,p,q) => p != q &&
  ports[p]![0]! == g && ports[q]![0]! == g && ports[p]![1]! == 14 && ports[q]![1]! == 14 &&
  ports[p]!.all (fun x => x >= g) && ports[q]!.all (fun x => x >= g)) = true := by decide

#print axioms reserve_xor
#print axioms strict_atom
#print axioms literal_witnesses
#print axioms all_low_edges_protected
#print axioms owner_choices_valid
end DaviesReverseOwner19

import Std
namespace TransitiveSevenAgent60

def residues : List Nat := [1,3,4,8,13,14,15,16,18,19,20,23]
def arc (i j : Nat) : Bool := residues.contains ((j + 25 - i) % 25)
def flippedArc (d i j : Nat) : Bool :=
  if (i == 0 && j == d) || (i == d && j == 0) then !arc i j else arc i j

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (fun s => x::s) ++ choose (k+1) xs

def triangleIn (s : List Nat) : Bool :=
  s.any (fun i => s.any (fun j => arc i j && s.any (fun k => arc j k && arc k i)))

def transitiveOrder (d : Nat) : List Nat → Bool
  | [] => true
  | x::xs => xs.all (flippedArc d x) && transitiveOrder d xs

def witnesses : List (Nat × List Nat) := [
  (1,[1,21,0,15,16,4,19]),(3,[3,11,6,0,1,4,19]),
  (4,[4,2,17,5,0,20,18]),(8,[5,8,6,21,9,24,0]),
  (13,[9,24,12,13,2,0,3]),(14,[11,24,14,12,2,0,15]),
  (15,[2,15,10,5,0,3,18]),(16,[2,16,17,5,6,0,20]),
  (18,[2,17,5,18,6,21,0]),(19,[6,19,9,7,22,10,0]),
  (20,[2,17,5,6,20,21,0]),(23,[7,22,10,23,11,0,1])]

theorem tournament : (List.range 25).all (fun i => (List.range 25).all (fun j =>
  if i == j then !arc i j else arc i j != arc j i)) = true := by decide

theorem normalized_out_neighborhood : (List.range 25).filter (arc 0) = residues := by decide

set_option maxRecDepth 30000 in
theorem all_six_subsets_count : (choose 6 residues).length = 924 := by decide

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem no_transitive_six_in_out_neighborhood : (choose 6 residues).all triangleIn = true := by decide

theorem witness_all_arc_classes : witnesses.map Prod.fst = residues := by decide

theorem witness_valid : witnesses.all (fun (d,s) =>
  s.length == 7 && s.all (fun i => i < 25) && s.contains 0 && s.contains d &&
  transitiveOrder d s) = true := by decide

end TransitiveSevenAgent60
#print axioms TransitiveSevenAgent60.tournament
#print axioms TransitiveSevenAgent60.normalized_out_neighborhood
#print axioms TransitiveSevenAgent60.all_six_subsets_count
#print axioms TransitiveSevenAgent60.no_transitive_six_in_out_neighborhood
#print axioms TransitiveSevenAgent60.witness_all_arc_classes
#print axioms TransitiveSevenAgent60.witness_valid

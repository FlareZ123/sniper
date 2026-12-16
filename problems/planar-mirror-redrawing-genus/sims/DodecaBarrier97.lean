import Std
namespace DodecaBarrier97
def rot : List (List Nat) := [
 [1,10,19], [0,2,8], [1,3,6], [2,19,4], [3,17,5],
 [4,15,6], [5,7,2], [6,14,8], [7,9,1], [8,13,10],
 [9,11,0], [10,12,18], [11,13,16], [12,9,14], [13,7,15],
 [14,5,16], [15,17,12], [16,4,18], [17,19,11], [18,3,0]]
def nbr (v : Nat) : List Nat := rot[v]?.getD []
def verts : List Nat := List.range 20
def pent : List (List Nat) := [
 [0,19,3,2,1], [0,10,11,18,19], [0,1,8,9,10],
 [1,2,6,7,8], [2,3,4,5,6], [3,19,18,17,4],
 [4,17,16,15,5], [5,15,14,7,6], [7,14,13,9,8],
 [9,13,12,11,10], [11,12,16,17,18], [12,13,14,15,16]]
def graphOK : Bool := verts.all fun v =>
  (nbr v).length == 3 && (nbr v).eraseDups.length == 3 &&
  (nbr v).all (fun u => u < 20 && u != v && (nbr u).contains v)
def darts : List (Nat × Nat) := verts.flatMap fun v => (nbr v).map (fun u => (v,u))
def faceDarts (p : List Nat) : List (Nat × Nat) := p.zip (p.drop 1 ++ p.take 1)
def turn (a b : Nat) : Nat :=
  let ns := nbr b
  ns[(ns.idxOf a + 2) % 3]?.getD 20
def rotationOK : Bool :=
  let ds := pent.flatMap faceDarts
  ds.length == 60 && ds.eraseDups.length == 60 &&
  ds.all (fun d => darts.contains d) &&
  pent.all (fun p => (faceDarts p).zip (p.drop 2 ++ p.take 2) |>.all
    (fun z => turn z.1.1 z.1.2 == z.2))
def paths (s : Nat) : Nat → List (List Nat)
  | 0 => [[s]]
  | k+1 => (paths s k).flatMap fun p =>
     ((nbr (p.getLast!)).filter (fun v => s < v && !p.contains v)).map (fun v => p ++ [v])
def cycles (n : Nat) : List (List Nat) := verts.flatMap fun s =>
  (paths s (n-1)).filter fun p => (nbr p.getLast!).contains s && p[1]! < p.getLast!
def mask (xs : List Nat) : Nat := xs.foldl (fun m x => m + 2^x) 0
def pentagonsOK : Bool :=
  let a := (cycles 5).map mask
  let b := pent.map mask
  a.length == 12 && b.length == 12 && a.eraseDups.length == 12 &&
  b.eraseDups.length == 12 && a.all (fun m => b.contains m)
def union4OK : Bool := (List.range 12).all fun i =>
  (List.range 12).all fun j =>
    (List.range 12).all fun k =>
      (List.range 12).all fun l =>
        if i < j && j < k && k < l then
          12 ≤ (pent[i]! ++ pent[j]! ++ pent[k]! ++ pent[l]!).eraseDups.length
        else true
def reach (del : List Nat) (s : Nat) : Nat → List Nat
  | 0 => [s]
  | k+1 => let r := reach del s k
           (r ++ r.flatMap (fun v => (nbr v).filter (fun u => !del.contains u))).eraseDups
def connectedWithout (del : List Nat) : Bool :=
  let live := verts.filter (fun v => !del.contains v)
  (reach del live.head! 20).length == live.length
def connectivityOK : Bool := connectedWithout [] &&
  verts.all (fun v => connectedWithout [v]) &&
  verts.all (fun v => verts.all (fun w => if v < w then connectedWithout [v,w] else true))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_graph : graphOK = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_sphere_rotation : rotationOK = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_triangles : cycles 3 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_quadrilaterals : cycles 4 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_pentagons : pentagonsOK = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_hexagons : cycles 6 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_heptagons : cycles 7 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_faces_cover_twelve : union4OK = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem three_connected : connectivityOK = true := by decide
#print axioms literal_graph
#print axioms literal_sphere_rotation
#print axioms no_triangles
#print axioms no_quadrilaterals
#print axioms all_pentagons
#print axioms no_hexagons
#print axioms no_heptagons
#print axioms four_faces_cover_twelve
#print axioms three_connected
end DodecaBarrier97

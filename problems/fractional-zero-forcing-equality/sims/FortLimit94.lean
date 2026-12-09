import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace FortLimit94
-- Six degree>=3 vertices (4,5,6,9,10,11), renumbered 0..5.
def direct : List (Nat × Nat) := [(0,1),(0,2),(0,3),(3,4),(0,5),(3,5)]
def paths : List (Nat × Nat × Bool) := [(0,1,false),(0,2,false),(1,3,false),(2,4,false),(4,5,true),(0,5,false)]
def has (h c : Nat) : Bool := h == c || h == 3
def allowed (x y h : Nat) (odd : Bool) : Bool :=
  (x == 0 || has h x) && (y == 0 || has h y) &&
  (h != 3 || (x != 0 && y != 0 && ((x != y) == odd)))
def opts (cs : List Nat) (p : Nat × Nat × Bool) : List Nat :=
  (List.range 4).filter (fun h => allowed cs[p.1]! cs[p.2.1]! h p.2.2)
def prod : List (List Nat) → List (List Nat)
  | [] => [[]]
  | l::ls => l.flatMap (fun x => (prod ls).map (fun r => x::r))
def colors : List (List Nat) := prod (List.replicate 6 (List.range 3))
def masks (cs : List Nat) : List (List Nat) := prod (paths.map (opts cs))
def countAt (cs hs : List Nat) (v c : Nat) : Nat :=
  (direct.filter (fun (x,y) => (x == v && cs[y]! == c) || (y == v && cs[x]! == c))).length +
  ((paths.zip hs).filter (fun ((x,y,_),h) => (x == v || y == v) && has h c)).length
def seen (cs hs : List Nat) (c : Nat) : Bool := cs.contains c || hs.any (fun h => has h c)
def good (cs hs : List Nat) : Bool :=
  seen cs hs 1 && seen cs hs 2 &&
  (List.range 6).all (fun v => [1,2].all (fun c => cs[v]! == c || countAt cs hs v c != 1))
def exhaustive : Bool := colors.all (fun cs => (masks cs).all (fun hs => !(good cs hs)))
theorem no_pair : exhaustive = true := by decide
-- Exact enumeration size, including states not using both colors.
theorem size : (colors.map (fun cs => (masks cs).length)).sum = 4537 := by decide
-- Any projected singleton-seed fort has this six-core signature.
def singleAllowed (cs hs : List Nat) : Bool :=
  ((paths.zip hs).all (fun ((x,y,_),h) => (cs[x]! == 0 && cs[y]! == 0) || h == 1)) &&
  ((hs[1]! == 1) == (hs[0]! == 0 || cs[0]! == 1)) &&
  (List.range 6).all (fun v => cs[v]! == 1 || countAt cs hs v 1 != 1)
def singleSignatures : List (List Nat × List Nat) :=
  let bits := prod (List.replicate 6 [0,1])
  bits.flatMap (fun cs => (bits.filter (singleAllowed cs)).map (fun hs => (cs,hs)))
theorem single_size : singleSignatures.length = 58 := by decide
theorem strict_implications : singleSignatures.all (fun (cs,hs) =>
  (cs[0]! == 1 || hs[4]! == 1) &&
  (hs[0]! == 1 || (hs[4]! == 1 && cs[4]! == cs[5]!))) = true := by decide
#print axioms single_size
#print axioms strict_implications
-- Literal 13-vertex relaxed patterns: masks over vertices and path indices.
def baseDirect : List (Nat × Nat) := [(0,1),(4,2),(5,4),(6,4),(9,4),(10,9),(11,4),(11,9),(12,11)]
def baseRails : List (Nat × Nat) := [(1,3),(0,4),(3,5),(2,6),(5,7),(6,8),(7,9),(8,10),(10,11),(4,12)]
def pat : List (Nat × Nat) := [(3396,936),(4113,607),(682,343)]
def bit (m i : Nat) : Bool := m.testBit i
def baseCount (m h v : Nat) : Nat :=
  (baseDirect.filter (fun (x,y) => (x == v && bit m y) || (y == v && bit m x))).length +
  ((baseRails.zipIdx).filter (fun ((x,y),i) => (x == v || y == v) && bit h i)).length
def baseGood (p : Nat × Nat) : Bool :=
  p.1 != 0 && (List.range 13).all (fun v => bit p.1 v || baseCount p.1 p.2 v != 1) &&
  (baseRails.zipIdx).all (fun ((x,y),i) => !(bit p.1 x || bit p.1 y) || bit p.2 i)
theorem base_patterns : pat.all baseGood = true := by decide
theorem base_load : (List.range 13).all (fun v => (pat.filter (fun p => bit p.1 v)).length == 1) = true := by decide
theorem active_load : (List.range 10).all (fun i => (pat.filter (fun p => bit p.2 i)).length ≤ 2) = true := by decide
-- The integer packing bound exceeds two for every m>=2.
theorem above_two (m : Nat) (hm : 2 ≤ m) : 2*(2*m+1) < 6*m := by omega
#print axioms no_pair
#print axioms size
#print axioms base_patterns
#print axioms base_load
#print axioms active_load
#print axioms above_two
end FortLimit94

import Std

namespace DaviesSpecial61

def cycle : List (Nat × Nat) := (List.range 6).map fun i => (i,(i+1)%6)
def pstar : List (Nat × Nat) := cycle ++ (List.range 6).map (fun i => (i,i%3+6))
def splitEdges (j : Nat) : List (Nat × Nat) :=
  let (x,y) := cycle[j]!
  (pstar.take j ++ pstar.drop (j+1)) ++ [(6,9),(x,10),(y,11)]
def incident (es : List (Nat × Nat)) (cs : List Nat) (v : Nat) : List Nat :=
  ((es.zip cs).filter fun z => z.1.1 == v || z.1.2 == v).map Prod.snd
def proper (es : List (Nat × Nat)) (cs : List Nat) (n : Nat) : Bool :=
  es.length == cs.length && cs.all (fun c => 1 ≤ c && c ≤ 3) &&
  (List.range n).all (fun v => (incident es cs v).Nodup)
def witnesses : List (Nat × Nat × Nat × List Nat) := [
  (0,0,1,[3,1,3,1,2,3,1,2,2,2,3,1,1,2]),
  (0,0,2,[2,3,1,2,1,3,1,1,2,3,3,1,2,3]),
  (0,1,1,[2,1,2,3,1,2,3,3,3,1,2,1,3,1]),
  (0,1,2,[1,2,1,3,1,2,3,3,3,2,2,1,3,2]),
  (1,0,1,[2,1,3,2,1,3,3,2,2,1,3,1,1,3]),
  (1,0,2,[1,1,3,1,2,3,3,2,2,2,3,1,2,3]),
  (1,1,1,[1,2,1,2,3,2,2,3,3,3,1,1,3,1]),
  (1,1,2,[3,1,2,3,1,2,2,3,3,1,2,1,1,2]),
  (2,0,1,[3,2,1,3,1,2,1,3,3,2,2,1,1,2]),
  (2,0,2,[3,1,2,3,1,2,2,3,3,1,2,1,2,1]),
  (2,1,1,[1,3,2,1,3,2,2,1,3,3,2,1,2,1]),
  (2,1,2,[3,2,1,2,1,2,1,1,3,3,3,1,3,2]),
  (3,0,1,[3,1,2,3,1,2,2,3,3,1,2,1,1,2]),
  (3,0,2,[3,2,1,3,1,2,1,3,3,2,2,1,2,1]),
  (3,1,1,[2,3,1,2,1,3,1,2,2,3,3,1,3,1]),
  (3,1,2,[1,3,1,1,2,3,2,2,2,3,3,1,3,2]),
  (4,0,1,[1,3,1,2,3,2,2,2,3,3,1,1,1,2]),
  (4,0,2,[3,1,2,1,1,2,2,3,3,3,2,1,2,3]),
  (4,1,1,[1,2,3,1,2,3,3,1,2,2,3,1,3,1]),
  (4,1,2,[2,1,3,1,1,3,3,2,2,2,3,1,3,2]),
  (5,0,1,[1,3,2,1,2,2,2,1,3,3,3,1,1,3]),
  (5,0,2,[1,3,1,2,1,2,2,2,3,3,3,1,2,3]),
  (5,1,1,[2,1,3,1,3,3,3,2,2,2,1,1,2,1]),
  (5,1,2,[1,2,3,1,3,3,3,1,2,2,2,1,1,2])]

theorem pstar_all_split_witnesses : witnesses.all (fun (j,a,v,cs) =>
  proper (splitEdges j) cs 12 && cs[11]! == 1 && cs[12+a]! == v && cs[12]! != cs[13]!) = true := by decide

theorem pstar_split_coverage : (List.range 6).all (fun j => (List.range 2).all (fun a =>
  [1,2].all (fun v => witnesses.any (fun (k,b,u,_) => j == k && a == b && v == u)))) = true := by decide

-- In the all-special small obstruction, bridge m and outside third h differ.
-- The third colour c is the label of the cubic parent opposite the hole.
def smallLabels (m h : Nat) : List Nat := [m,h,m ^^^ h]
theorem small_label_choice : (List.range 3).all (fun i => (List.range 3).all (fun j =>
  if i == j then true else
    let cs := smallLabels (i+1) (j+1)
    cs.Nodup && cs.all (fun v => 1 ≤ v && v ≤ 3) && cs.foldl (· ^^^ ·) 0 == 0)) = true := by decide

-- Literal six-port strict atom with a subdivided-K4 D-closure obstruction.
def ports : List (List Nat) := [[0,1,2],[0,2,4],[1,2,5],[0,3,4],[1,3,5],[3,4,5]]
def groups : List (List Nat) := (List.range 6).map fun g =>
  (List.range 6).filter fun p => (ports[p]!).contains g
def cutWidth (m : Nat) : Nat := (groups.filter fun ps =>
  ps.any (fun p => m.testBit p) && ps.any (fun p => !m.testBit p)).length

theorem small_strict_atom : ports.all (fun ps => ps.length == 3 && ps.Nodup) = true ∧
  groups.all (fun ps => ps.length == 3) = true ∧
  (List.range 32).all (fun m => let k := ((List.range 6).filter fun p => m.testBit p).length
    if 2 ≤ k && k ≤ 4 then 4 ≤ cutWidth m else true) = true := by decide

def witness : List (List Nat) := [[1,2,3],[2,1,3],[3,2,1],[1,3,2],[2,1,3],[1,2,3]]
def label (g p : Nat) : Nat := witness[g]![(groups[g]!).idxOf p]!
def tupleAt (p : Nat) : List Nat := (ports[p]!).map fun g => label g p

theorem small_repair : tupleAt 0 = [1,2,3] ∧ tupleAt 3 = [3,1,1] ∧
  ([1,2,4] : List Nat).all (fun p => let t := tupleAt p; t[0]! == t[1]!) = true ∧
  (tupleAt 5)[0]! ≠ (tupleAt 5)[1]! ∧
  witness.all (fun cs => cs.length == 3 && cs.Nodup && cs.all (fun c => 1 ≤ c && c ≤ 3)) = true := by decide

#print axioms pstar_all_split_witnesses
#print axioms pstar_split_coverage
#print axioms small_label_choice
#print axioms small_strict_atom
#print axioms small_repair
end DaviesSpecial61

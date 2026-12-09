import Lean

/-! Finite base case for the tagged deletion-table pumping lemma.
    Vertices are indexed by 2*rung+rail; all masks fit in Nat. -/
namespace FourColumnLadder

def vertices (m : Nat) : List Nat := List.range (2*m)
def corners (m : Nat) : List Nat := [0,1,2*m-2,2*m-1]
def tagSets (m : Nat) : List (List Nat) :=
  let short := (corners m).map (fun i => [i]) ++
    [[0,2],[1,3],[2*m-2,2*m-4],[2*m-1,2*m-3]]
  short ++ short.map (fun s => (vertices m).filter (fun i => !s.contains i))

def neighbors (m v : Nat) : List Nat :=
  [if v%2 == 0 then v+1 else v-1] ++
  (if v >= 2 then [v-2] else []) ++
  (if v+2 < 2*m then [v+2] else [])

def bitMask (xs : List Nat) : Nat := xs.foldl (fun a v => a ||| (1 <<< v)) 0

def step (m remaining visited : Nat) : Nat :=
  (vertices m).foldl (fun a v => if visited.testBit v then a ||| (bitMask (neighbors m v) &&& remaining) else a) visited

def component (m remaining root : Nat) : Nat :=
  (List.range (2*m)).foldl (fun a _ => step m remaining a) (1 <<< root)

def componentMasks (m remaining : Nat) : List Nat :=
  ((vertices m).foldl (fun acc v =>
    if !(acc.1.testBit v) then acc else
      let c := component m acc.1 v
      (acc.1 ^^^ c, c :: acc.2)) (remaining, [])).2

def tagsOf (m c : Nat) : Nat :=
  ((tagSets m).zipIdx).foldl (fun a (s,j) =>
    if c &&& bitMask s != 0 then a ||| (1 <<< j) else a) 0

def signature (m : Nat) (d : List Nat) : List Nat :=
  let rem := bitMask (vertices m) ^^^ bitMask d
  let cs := componentMasks m rem
  (cs.filterMap (fun c => if c &&& bitMask (corners m) != 0 then some (tagsOf m c) else none)).mergeSort

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

def sigTable (m h : Nat) : List (List Nat) :=
  (((List.range (h+1)).flatMap (fun d => choose d (vertices m))).map (signature m)).eraseDups

def eqTables (m n h : Nat) : Bool :=
  let a := sigTable m h; let b := sigTable n h
  a.all b.contains && b.all a.contains

theorem finiteBase : ((List.range 6).all (fun i => (List.range 4).all (fun h => eqTables 4 (i+4) h))) = true := by native_decide
theorem totalSignatures : (sigTable 4 3).length = 56 := by native_decide

#print axioms finiteBase
#print axioms totalSignatures
end FourColumnLadder

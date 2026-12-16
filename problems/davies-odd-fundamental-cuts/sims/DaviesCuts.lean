import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesCuts

-- All numbers are vertex indices in the usual outer/inner Petersen model.
def chords : List (Nat × Nat) := [(0,1),(0,4),(1,2),(2,7),(4,9),(7,9)]
def tree : List (Nat × Nat) := [(0,5),(1,6),(2,3),(3,4),(3,8),(5,7),(5,8),(6,8),(6,9)]

def step (es : List (Nat × Nat)) (s : List Nat) : List Nat :=
  es.foldl (fun acc (u,v) =>
    if acc.contains u || acc.contains v then
      (if acc.contains u then acc else u :: acc) |> fun acc' =>
        if acc'.contains v then acc' else v :: acc'
    else acc) s

def reach (es : List (Nat × Nat)) (v : Nat) : List Nat :=
  (List.range 10).foldl (fun s _ => step es s) [v]

def cutRow (f : Nat × Nat) : List Nat :=
  let s := reach (tree.filter (· != f)) f.1
  (List.range chords.length).filter fun i =>
    let (u,v) := chords[i]!
    s.contains u != s.contains v

def rows : List (List Nat) := tree.map cutRow

theorem treeConnected : (reach tree 0).length = 10 := by decide

theorem treeEdgeCount : tree.length = 9 := by decide

theorem computedRows : rows = [[0,1],[0,2],[2,3],[1,4],[1,2,3,4],[3,5],[0,1,3,5],[0,2,4,5],[4,5]] := by decide

def colorings : Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | k, n+1 => (List.range k).flatMap (fun c => (colorings k n).map (fun xs => c::xs))

def oddOn (k : Nat) (cs : List Nat) (r : List Nat) : Bool :=
  (List.range k).any fun c => ((r.filter fun i => cs[i]! == c).length % 2) == 1

def valid (k : Nat) (cs : List Nat) : Bool := rows.all (oddOn k cs)

-- Exact exhaustive enumeration of all 3^6 assignments, no native_decide.
theorem noThree : (colorings 3 6).any (valid 3) = false := by decide

theorem fourWitness : valid 4 [0,1,1,0,2,3] = true := by decide

-- Handshake parity for an even subgraph and all seven nonzero binary vectors.
theorem cutEven (inside crossing degreeSum : Nat)
    (h : degreeSum = 2*inside + crossing) (he : degreeSum % 2 = 0) : crossing % 2 = 0 := by omega

theorem sevenColorParity (a b c d e f g : Nat)
    (ha : a%2=0) (hb : b%2=0) (hc : c%2=0) (hd : d%2=0)
    (he : e%2=0) (hf : f%2=0) (hg : g%2=0) :
    (a+c+e+g)%2=0 ∧ (b+c+f+g)%2=0 ∧ (d+e+f+g)%2=0 := by omega

#print axioms treeConnected
#print axioms computedRows
#print axioms noThree
#print axioms fourWitness
#print axioms cutEven
#print axioms sevenColorParity

end DaviesCuts

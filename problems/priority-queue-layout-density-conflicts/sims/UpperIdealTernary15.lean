import Std

namespace UpperIdealTernary15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev Word := List Nat

def heights : Word := [5,6,1,7,2,0,8,4,3,9]
def reaches : Word := [9,1,4,3,8,7,6,9,9,9]
def palettes : List Word :=
  [[0,1],[0,1,2],[0,2],[0,1,2],[0,1],[0,2],[0,1,2],[0,2],[0,1],[0,1,2]]
def full : Word := [1,3,6,9]
def binary : Word := [0,2,4,5,7,8]
def vertices : Word := List.range 10
def edge (i j : Nat) : Bool :=
  decide (i < j && j <= reaches.getD i 0 && heights.getD i 0 < heights.getD j 0)
def edges : List (Nat × Nat) :=
  [(0,1),(0,3),(0,6),(0,9),(2,3),(2,4),(4,6),(4,7),(4,8),(5,6),(5,7),(7,9),(8,9)]
def computedEdges : List (Nat × Nat) :=
  vertices.flatMap (fun i => (vertices.filter (edge i)).map (fun j => (i,j)))
theorem exact_edges : computedEdges = edges := by decide
theorem independent_upper_ideal :
  (full.all (fun i => full.all (fun j => !(edge i j)))) = true ∧
  (full.all (fun i => binary.all (fun j => decide (heights.getD j 0 < heights.getD i 0)))) = true := by decide

def words : List Word → List Word
  | [] => [[]]
  | l :: ls => l.flatMap (fun c => (words ls).map (fun cs => c :: cs))
def bWords : List Word := words [[0,1],[0,2],[0,1],[0,2],[0,2],[0,1]]
def fill (w : Word) (a b c z : Nat) : Word :=
  [w.getD 0 3,a,w.getD 1 3,b,w.getD 2 3,w.getD 3 3,c,w.getD 4 3,w.getD 5 3,z]
def proper (w : Word) : Bool := edges.all (fun (i,j) => w.getD i 3 != w.getD j 3)
def legal (w : Word) : Bool := vertices.all (fun i => (palettes.getD i []).contains (w.getD i 3))
def prefixWord (w : Word) : Word := [w.getD 1 3,w.getD 3 3,w.getD 6 3]
def good : List Word :=
  [[1,0,2,0,1,2,0,0,0,2], [1,0,2,0,0,0,2,2,1,0], [1,0,0,2,1,2,0,0,0,2],
   [1,2,2,0,1,2,0,0,0,2], [1,2,2,0,0,0,2,2,1,0], [1,2,0,2,1,2,0,0,0,2],
   [0,2,0,2,1,0,2,2,0,1]]
theorem allowed_witnesses :
  good.all (fun w => legal w && proper w) = true ∧
  good.map prefixWord = [[0,0,0],[0,0,2],[0,2,0],[2,0,0],[2,0,2],[2,2,0],[2,2,2]] := by decide

def earlierEdges : List (Nat × Nat) := edges.filter (fun (_,j) => j != 9)
def priorB : List Word := bWords.filter (fun w =>
  let t := fill w 0 2 2 3
  earlierEdges.all (fun (i,j) => t.getD i 3 != t.getD j 3))
theorem forced_prior_binary : priorB = [[1,0,1,0,2,0]] := by decide
theorem last_vertex_impossible :
  ([0,1,2].all (fun z => !(proper (fill [1,0,1,0,2,0] 0 2 2 z)))) = true := by decide

-- All three colors of every full vertex individually extend to B.
def unaryWs : List (Word × List Word) :=
  [([1], [[1,0,1,0,2,0],[0,0,1,0,2,0],[0,0,1,0,2,0]]),
   ([3], [[1,2,0,0,2,1],[0,0,1,0,2,0],[0,0,1,0,2,0]]),
   ([6], [[1,0,1,2,0,0],[0,2,0,0,2,1],[0,0,1,0,2,0]]),
   ([9], [[1,2,0,0,2,1],[0,0,1,0,2,0],[0,0,1,2,0,0]])]
def uncheck (p : Word × List Word) : Bool :=
  let v := p.1.getD 0 10
  [0,1,2].all (fun c =>
    let b := p.2.getD c []
    let w := fill b c c c c
    bWords.contains b &&
      (edges.filter (fun (i,j) => binary.contains i && (binary.contains j || j == v))).all
        (fun (i,j) => w.getD i 3 != w.getD j 3))
theorem stable_full_palettes : unaryWs.all uncheck = true := by decide

#print axioms exact_edges
#print axioms independent_upper_ideal
#print axioms allowed_witnesses
#print axioms forced_prior_binary
#print axioms last_vertex_impossible
#print axioms stable_full_palettes
end UpperIdealTernary15

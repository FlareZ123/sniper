import Std

namespace DirectHCSF50

/- The source traversal orders are 3,0,1,2,7,4,5,6 and
   0,2,1,3,4,5,8,6,7. Each row lists exactly the earlier neighbors. -/
def source8 : List (List Nat) := [[],[0],[0],[0],[],[4],[4],[4]]
def source9 : List (List Nat) := [[],[0],[1],[0,2],[2],[0],[],[6],[6]]

def edges (k : Nat) : List (Nat × Nat) :=
  (List.range k).flatMap (fun i => (List.range (k-i)).map (fun d => (i,i+d)))

def targetEdges (k mask : Nat) : List (Nat × Nat) :=
  ((edges k).zipIdx).filterMap fun (e,b) => if mask.testBit b then some e else none

def neighbors (k mask : Nat) : List (List Nat) :=
  let es := targetEdges k mask
  (List.range k).map fun i => (List.range k).filter (fun j => es.contains (min i j,max i j))

def extend (nb : List (List Nat)) (req : List Nat) (asgn : List Nat) : List (List Nat) :=
  (List.range nb.length).filterMap fun v =>
    if req.all (fun j => (nb[v]!).contains (asgn[j]!)) then some (asgn ++ [v]) else none

-- Prune exactly when the number of unrepresented colors exceeds the remaining
-- source vertices; at completion, retain exactly the onto maps.
def ontoImages (nb : List (List Nat)) : List (List Nat) → List Nat → List Nat → List (List Nat)
  | [], asgn, unused => if unused.isEmpty then [asgn] else []
  | req :: rest, asgn, unused =>
    if unused.length > rest.length + 1 then [] else
      (List.range nb.length).flatMap (fun v =>
        if req.all (fun j => (nb[v]!).contains (asgn[j]!)) then
          ontoImages nb rest (asgn ++ [v]) (unused.erase v) else [])

def homImages (src : List (List Nat)) (nb : List (List Nat)) : List (List Nat) :=
  ontoImages nb src [] (List.range nb.length)

def insertNat (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insertNat x ys

def sortNat (xs : List Nat) : List Nat := xs.foldr insertNat []

def fiberType (k : Nat) (a : List Nat) : List Nat :=
  sortNat ((List.range k).map (fun i => a.count i))

def directColumn (src : List (List Nat)) (k mask : Nat) (rows : List (List Nat)) : List Int :=
  let images := homImages src (neighbors k mask)
  let types := images.map (fiberType k)
  rows.map (fun p => Int.ofNat (types.count p))

def matrix (src : List (List Nat)) (k : Nat) (masks : List Nat) (rows : List (List Nat)) : List (List Int) :=
  masks.map (fun m => directColumn src k m rows)

-- A small recursive Laplace determinant: the matrices are at most 7 x 7.
def detFuel : Nat → List (List Int) → Int
  | 0, m => if m.isEmpty then 1 else 0
  | _+1, [] => 1
  | d+1, row :: rest => (row.zipIdx).foldl (fun acc (x,j) =>
      acc + (if j % 2 == 0 then x else -x) * detFuel d (rest.map fun r => r.eraseIdx j)) 0

def determinant (m : List (List Int)) : Int := detFuel m.length m

-- All weakly increasing partitions of n into k positive parts, with lower bound m.
def partitions : Nat → Nat → Nat → List (List Nat)
  | n, 0, _ => if n == 0 then [[]] else []
  | n, k+1, m => ((List.range (n+1)).filter (fun a => m ≤ a && a*(k+1) ≤ n)).flatMap
      (fun a => (partitions (n-a) k a).map (fun p => a::p))

-- The displayed source orders and edge sets are exact relabelings.
def sourceEdges (src : List (List Nat)) (order : List Nat) : List (Nat × Nat) :=
  (src.zipIdx).flatMap (fun (js,i) => js.map (fun j => (min order[i]! order[j]!,max order[i]! order[j]!)))

def sourceWellFormed (src : List (List Nat)) : Bool :=
  src.zipIdx |>.all (fun (js,i) => js.all (· < i))

theorem source8_exact : sourceWellFormed source8 = true ∧
  (sourceEdges source8 [3,0,1,2,7,4,5,6]).all (fun e => [(0,3),(1,3),(2,3),(4,7),(5,7),(6,7)].contains e) = true ∧
  [(0,3),(1,3),(2,3),(4,7),(5,7),(6,7)].all (fun e => (sourceEdges source8 [3,0,1,2,7,4,5,6]).contains e) = true := by decide

theorem source9_exact : sourceWellFormed source9 = true ∧
  (sourceEdges source9 [0,2,1,3,4,5,8,6,7]).all (fun e => [(0,2),(0,3),(0,5),(1,2),(1,3),(1,4),(6,8),(7,8)].contains e) = true ∧
  [(0,2),(0,3),(0,5),(1,2),(1,3),(1,4),(6,8),(7,8)].all (fun e => (sourceEdges source9 [0,2,1,3,4,5,8,6,7]).contains e) = true := by decide

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def rows_n8k1 : List (List Nat) := [[8]]
def masks_n8k1 : List Nat := [1]
def matrix_n8k1 : List (List Int) := [[1]]
theorem check_n8k1 : partitions 8 1 1 = rows_n8k1 ∧ matrix source8 1 masks_n8k1 rows_n8k1 = matrix_n8k1 ∧ determinant matrix_n8k1 = 1 := by decide
#print axioms check_n8k1

def rows_n8k2 : List (List Nat) := [[1, 7], [2, 6], [3, 5], [4, 4]]
def masks_n8k2 : List Nat := [2, 3, 5, 7]
def matrix_n8k2 : List (List Int) := [[0, 2, 0, 2], [8, 23, 32, 17], [0, 0, 0, 2], [16, 56, 112, 70]]
theorem check_n8k2 : partitions 8 2 1 = rows_n8k2 ∧ matrix source8 2 masks_n8k2 rows_n8k2 = matrix_n8k2 ∧ determinant matrix_n8k2 = 1536 := by decide
#print axioms check_n8k2

def rows_n8k3 : List (List Nat) := [[1, 1, 6], [1, 2, 5], [1, 3, 4], [2, 2, 4], [2, 3, 3]]
def masks_n8k3 : List Nat := [6, 12, 7, 13, 14]
def matrix_n8k3 : List (List Int) := [[2, 12, 16, 42, 20], [0, 0, 4, 0, 0], [44, 168, 196, 132, 140], [0, 0, 10, 6, 0], [8, 42, 44, 60, 50]]
theorem check_n8k3 : partitions 8 3 1 = rows_n8k3 ∧ matrix source8 3 masks_n8k3 rows_n8k3 = matrix_n8k3 ∧ determinant matrix_n8k3 = -51840 := by decide
#print axioms check_n8k3

def rows_n8k4 : List (List Nat) := [[1, 1, 1, 5], [1, 1, 2, 4], [1, 1, 3, 3], [1, 2, 2, 3], [2, 2, 2, 2]]
def masks_n8k4 : List Nat := [40, 14, 28, 41, 42]
def matrix_n8k4 : List (List Int) := [[0, 0, 8, 0, 0], [0, 162, 0, 360, 90], [0, 12, 0, 0, 0], [0, 0, 20, 12, 0], [12, 12, 38, 48, 18]]
theorem check_n8k4 : partitions 8 4 1 = rows_n8k4 ∧ matrix source8 4 masks_n8k4 rows_n8k4 = matrix_n8k4 ∧ determinant matrix_n8k4 = -1244160 := by decide
#print axioms check_n8k4

def rows_n8k5 : List (List Nat) := [[1, 1, 1, 1, 4], [1, 1, 1, 2, 3], [1, 1, 2, 2, 2]]
def masks_n8k5 : List Nat := [2178, 16592, 332]
def matrix_n8k5 : List (List Int) := [[0, 24, 0], [0, 60, 36], [18, 84, 18]]
theorem check_n8k5 : partitions 8 5 1 = rows_n8k5 ∧ matrix source8 5 masks_n8k5 rows_n8k5 = matrix_n8k5 ∧ determinant matrix_n8k5 = 15552 := by decide
#print axioms check_n8k5

def rows_n8k6 : List (List Nat) := [[1, 1, 1, 1, 1, 3], [1, 1, 1, 1, 2, 2]]
def masks_n8k6 : List Nat := [308, 524812]
def matrix_n8k6 : List (List Int) := [[24, 0], [0, 72]]
theorem check_n8k6 : partitions 8 6 1 = rows_n8k6 ∧ matrix source8 6 masks_n8k6 rows_n8k6 = matrix_n8k6 ∧ determinant matrix_n8k6 = 1728 := by decide
#print axioms check_n8k6

def rows_n8k7 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 2]]
def masks_n8k7 : List Nat := [540770]
def matrix_n8k7 : List (List Int) := [[72]]
theorem check_n8k7 : partitions 8 7 1 = rows_n8k7 ∧ matrix source8 7 masks_n8k7 rows_n8k7 = matrix_n8k7 ∧ determinant matrix_n8k7 = 72 := by decide
#print axioms check_n8k7

def rows_n8k8 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1, 1]]
def masks_n8k8 : List Nat := [4295240753]
def matrix_n8k8 : List (List Int) := [[72]]
theorem check_n8k8 : partitions 8 8 1 = rows_n8k8 ∧ matrix source8 8 masks_n8k8 rows_n8k8 = matrix_n8k8 ∧ determinant matrix_n8k8 = 72 := by decide
#print axioms check_n8k8

def rows_n9k1 : List (List Nat) := [[9]]
def masks_n9k1 : List Nat := [1]
def matrix_n9k1 : List (List Int) := [[1]]
theorem check_n9k1 : partitions 9 1 1 = rows_n9k1 ∧ matrix source9 1 masks_n9k1 rows_n9k1 = matrix_n9k1 ∧ determinant matrix_n9k1 = 1 := by decide
#print axioms check_n9k1

def rows_n9k2 : List (List Nat) := [[1, 8], [2, 7], [3, 6], [4, 5]]
def masks_n9k2 : List Nat := [2, 3, 5, 7]
def matrix_n9k2 : List (List Int) := [[0, 0, 2, 2], [9, 28, 38, 29], [0, 0, 2, 0], [18, 72, 168, 252]]
theorem check_n9k2 : partitions 9 2 1 = rows_n9k2 ∧ matrix source9 2 masks_n9k2 rows_n9k2 = matrix_n9k2 ∧ determinant matrix_n9k2 = 576 := by decide
#print axioms check_n9k2

def rows_n9k3 : List (List Nat) := [[1, 1, 7], [1, 2, 6], [1, 3, 5], [1, 4, 4], [2, 2, 5], [2, 3, 4], [3, 3, 3]]
def masks_n9k3 : List Nat := [6, 12, 7, 13, 14, 22, 15]
def matrix_n9k3 : List (List Int) := [[0, 6, 20, 10, 6, 50, 20], [0, 2, 0, 0, 0, 2, 0], [56, 222, 188, 70, 132, 170, 20], [0, 4, 6, 0, 0, 10, 4], [4, 32, 70, 36, 26, 98, 30], [0, 18, 84, 42, 78, 450, 180], [60, 292, 418, 230, 196, 334, 38]]
theorem check_n9k3 : partitions 9 3 1 = rows_n9k3 ∧ matrix source9 3 masks_n9k3 rows_n9k3 = matrix_n9k3 ∧ determinant matrix_n9k3 = -79927296 := by decide
#print axioms check_n9k3

def rows_n9k4 : List (List Nat) := [[1, 1, 1, 6], [1, 1, 2, 5], [1, 1, 3, 4], [1, 2, 2, 4], [1, 2, 3, 3], [2, 2, 2, 3]]
def masks_n9k4 : List Nat := [40, 14, 28, 41, 42, 15]
def matrix_n9k4 : List (List Int) := [[0, 0, 0, 8, 0, 0], [6, 36, 150, 90, 360, 90], [2, 0, 2, 0, 8, 6], [0, 12, 0, 28, 8, 0], [0, 28, 32, 48, 56, 20], [222, 792, 510, 630, 360, 90]]
theorem check_n9k4 : partitions 9 4 1 = rows_n9k4 ∧ matrix source9 4 masks_n9k4 rows_n9k4 = matrix_n9k4 ∧ determinant matrix_n9k4 = -822804480 := by decide
#print axioms check_n9k4

def rows_n9k5 : List (List Nat) := [[1, 1, 1, 1, 5], [1, 1, 1, 2, 4], [1, 1, 1, 3, 3], [1, 1, 2, 2, 3], [1, 2, 2, 2, 2]]
def masks_n9k5 : List Nat := [208, 330, 1316, 25602, 4432]
def matrix_n9k5 : List (List Int) := [[0, 8, 0, 16, 12], [8, 60, 44, 144, 36], [12, 28, 8, 32, 24], [0, 12, 0, 24, 12], [0, 0, 4, 0, 0]]
theorem check_n9k5 : partitions 9 5 1 = rows_n9k5 ∧ matrix source9 5 masks_n9k5 rows_n9k5 = matrix_n9k5 ∧ determinant matrix_n9k5 = -92160 := by decide
#print axioms check_n9k5

def rows_n9k6 : List (List Nat) := [[1, 1, 1, 1, 1, 4], [1, 1, 1, 1, 2, 3], [1, 1, 1, 2, 2, 2]]
def masks_n9k6 : List Nat := [82180, 69920, 536578]
def matrix_n9k6 : List (List Int) := [[8, 32, 24], [0, 0, 72], [0, 8, 0]]
theorem check_n9k6 : partitions 9 6 1 = rows_n9k6 ∧ matrix source9 6 masks_n9k6 rows_n9k6 = matrix_n9k6 ∧ determinant matrix_n9k6 = -4608 := by decide
#print axioms check_n9k6

def rows_n9k7 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 3], [1, 1, 1, 1, 1, 2, 2]]
def masks_n9k7 : List Nat := [18940162, 25166860]
def matrix_n9k7 : List (List Int) := [[8, 0], [0, 72]]
theorem check_n9k7 : partitions 9 7 1 = rows_n9k7 ∧ matrix source9 7 masks_n9k7 rows_n9k7 = matrix_n9k7 ∧ determinant matrix_n9k7 = 576 := by decide
#print axioms check_n9k7

def rows_n9k8 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1, 2]]
def masks_n9k8 : List Nat := [17213495300]
def matrix_n9k8 : List (List Int) := [[4]]
theorem check_n9k8 : partitions 9 8 1 = rows_n9k8 ∧ matrix source9 8 masks_n9k8 rows_n9k8 = matrix_n9k8 ∧ determinant matrix_n9k8 = 4 := by decide
#print axioms check_n9k8

def rows_n9k9 : List (List Nat) := [[1, 1, 1, 1, 1, 1, 1, 1, 1]]
def masks_n9k9 : List Nat := [828968539392]
def matrix_n9k9 : List (List Int) := [[8]]
theorem check_n9k9 : partitions 9 9 1 = rows_n9k9 ∧ matrix source9 9 masks_n9k9 rows_n9k9 = matrix_n9k9 ∧ determinant matrix_n9k9 = 8 := by decide
#print axioms check_n9k9

#print axioms source8_exact
#print axioms source9_exact
end DirectHCSF50

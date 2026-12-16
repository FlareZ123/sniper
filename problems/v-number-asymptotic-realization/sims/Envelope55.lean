import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Envelope55

def choose : Nat -> List Nat -> List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def vertices (n : Nat) : List Nat := (List.range n).map (·+1)
def contained (a b : List Nat) : Bool := a.all b.contains

def plane : List (List Nat) := [
  [1,2,3],[1,2,4],[1,3,5],[1,4,6],[1,5,6],
  [2,3,6],[2,4,5],[2,5,6],[3,4,5],[3,4,6]]

def complex8 : List (List Nat) := [
  [1,2,3,7],[1,2,3,8],[1,2,4,5],[1,2,4,7],[1,2,4,8],
  [1,2,5,6],[1,2,6,7],[1,2,6,8],[1,3,4,6],[1,3,4,7],
  [1,3,4,8],[1,3,5,7],[1,3,5,8],[1,3,6,8],[1,3,7,8],
  [1,4,5,7],[1,4,6,7],[1,5,6,8],[1,5,7,8],[2,3,4,5],
  [2,3,4,6],[2,3,5,8],[2,3,6,7],[2,3,6,8],[2,4,5,7],
  [2,4,5,8],[2,4,6,7],[2,5,6,7],[2,5,7,8],[2,6,7,8],
  [3,4,5,6],[3,4,7,8],[3,5,6,7],[4,5,6,8],[4,6,7,8]]

def incidence (F : List (List Nat)) (r : List Nat) : Nat := (F.filter (contained r)).length

theorem plane_data : plane.length = 10 /\ plane.Nodup /\
    plane.all (fun f => (choose 3 (vertices 6)).contains f) = true /\
    (choose 2 (vertices 6)).all (fun r => incidence plane r == 2) = true /\
    (vertices 6).all (fun i => (plane.filter (fun f => !f.contains i)).length == 5) = true /\
    plane.contains [3,4,5] = true := by decide

theorem eight_data : complex8.length = 35 /\ complex8.Nodup /\
    complex8.all (fun f => (choose 4 (vertices 8)).contains f) = true /\
    (choose 3 (vertices 8)).all (fun r => decide (2 <= incidence complex8 r)) = true /\
    (vertices 8).all (fun i => decide ((complex8.filter (fun f => !f.contains i)).length < 20)) = true /\
    complex8.contains [3,4,5,6] = true := by decide

def boundary (r f : List Nat) : Int :=
  ((List.range f.length).map (fun i =>
    if f.eraseIdx i == r then (if i % 2 == 0 then 1 else -1) else 0)).foldl (·+·) 0

def matrix (n s : Nat) (F : List (List Nat)) : List (List Int) :=
  (choose (s-1) ((vertices n).drop 1)).map (fun r => F.map (boundary r))

def planeLeft : List (List Int) := [
  [2,0,1,1,-1,0,-1,1,0,0],
  [0,2,1,1,1,0,1,-1,0,0],
  [0,0,1,1,1,2,1,1,0,0],
  [0,0,1,1,-1,0,1,1,2,0],
  [0,0,-1,1,1,0,1,-1,0,2],
  [0,0,-1,-1,1,0,1,-1,0,0],
  [0,0,-1,-1,-1,0,-1,1,0,0],
  [0,0,1,-1,-1,0,-1,1,0,0],
  [0,0,1,1,1,0,1,1,0,0],
  [0,0,-1,-1,1,0,-1,-1,0,0]]

def entry (m : List (List Int)) (i j : Nat) : Int := ((m[i]?).getD [])[j]?.getD 0

def matMul (a b : List (List Int)) : List (List Int) :=
  (List.range a.length).map (fun i => (List.range b.length).map (fun j =>
    ((List.range b.length).map (fun k => entry a i k * entry b k j)).foldl (·+·) 0))

def scalarId (n : Nat) (a : Int) : List (List Int) :=
  (List.range n).map (fun i => (List.range n).map (fun j => if i == j then a else 0))

-- Integral left inverse up to 2; transport is valid in every field of char != 2.
theorem plane_certificate : matMul planeLeft (matrix 6 3 plane) = scalarId 10 2 := by decide

def left8 : List (List (Nat × Int)) := [
  [(1,-1),(3,1),(11,1),(14,1),(15,1),(19,1),(22,-1),(25,2),(27,1),(29,-1),(34,1)],
  [(0,1),(1,2),(2,1),(4,1),(11,-1),(14,-1),(15,-1),(19,-1),(22,1),(25,-2),(27,-1),(29,1),(34,-1)],
  [(5,1),(10,-1),(14,1),(15,1),(19,1),(25,2),(27,1),(29,-1),(31,1),(34,1)],
  [(0,-1),(1,1),(6,1),(7,1),(10,1),(11,-1),(14,-2),(15,-2),(19,-1),(25,-3),(27,-1),(29,2),(31,-1),(34,-2)],
  [(1,-1),(8,1),(11,1),(14,1),(15,1),(25,1),(29,-1),(34,1)],
  [(1,-1),(9,1),(11,1),(14,1),(15,1),(19,1),(25,2),(27,1),(29,-1),(31,1),(34,1)],
  [(0,1),(6,-1),(12,1),(15,1),(22,1),(25,1),(29,-1),(31,1),(34,1)],
  [(0,-1),(1,-1),(2,-1),(11,1),(13,1),(14,1),(19,1),(22,-1),(25,1),(27,1)],
  [(0,1),(15,1),(16,1)],
  [(1,-1),(11,1),(14,1),(15,1),(17,1),(25,1),(27,1),(30,1),(34,1)],
  [(1,1),(11,-1),(14,-1),(15,-1),(18,1),(25,-1),(27,-1),(30,-1),(34,-1)],
  [(1,-1),(11,1),(14,1),(15,1),(19,1),(20,1),(25,2),(27,1),(29,-1),(34,1)],
  [(1,2),(11,-1),(14,-1),(15,-2),(21,1),(25,-2),(27,-1),(29,1),(34,-1)],
  [(0,1),(2,1),(15,1),(19,-1),(22,1),(23,1)],
  [(1,-1),(11,1),(14,1),(15,1),(24,1),(25,1),(27,1),(30,1),(34,1)],
  [(10,1),(14,-1),(19,-1),(25,-1),(26,1),(29,1),(31,-1),(34,-1)],
  [(0,-1),(6,1),(15,-1),(25,-1),(28,1),(29,1)],
  [(1,1),(11,-1),(14,-1),(15,-1),(25,-1),(27,-1),(29,1),(32,1),(34,-1)],
  [(1,1),(11,-1),(15,-1),(25,-1),(27,-1),(33,1)],
  [(1,-1),(11,1),(14,1),(15,2),(25,2),(27,1),(29,-1),(34,1)],
  [(0,-1),(1,1),(11,-1),(14,-1),(15,-2),(25,-2),(27,-1),(29,1),(34,-1)],
  [(1,-2),(11,1),(14,1),(15,2),(25,2),(27,1),(29,-1),(34,1)],
  [(1,1),(11,-1),(14,-1),(15,-1),(19,-1),(22,1),(25,-2),(27,-1),(29,1),(34,-1)],
  [(0,-1),(2,-1),(15,-1),(19,1),(22,-1)],
  [(10,-1),(14,1),(19,1),(25,1),(29,-1),(31,1),(34,1)],
  [(1,1),(11,-1),(14,-1),(15,-1),(25,-1),(29,1),(34,-1)],
  [(0,1),(1,-1),(6,-1),(11,1),(14,1),(15,2),(25,2),(27,1),(29,-1),(34,1)],
  [(1,-1),(11,1),(14,1),(15,1),(19,1),(25,2),(27,1),(29,-1),(31,1),(34,1)],
  [(1,-1),(11,1),(15,1),(25,1),(27,1)],
  [(1,1),(11,-1),(14,-1),(15,-1),(25,-1),(27,-1)],
  [(1,-1),(11,1),(14,1),(15,1),(25,2),(27,1),(29,-1),(34,1)],
  [(1,-1),(11,1),(14,1),(15,1),(25,1),(27,1),(30,1),(34,1)],
  [(1,1),(11,-1),(14,-1),(15,-1),(19,-1),(25,-2),(27,-1),(29,1),(34,-1)],
  [(1,-1),(11,1),(14,1),(15,1),(25,1),(27,1),(29,-1),(34,1)],
  [(1,-1),(11,1),(14,1),(15,1),(25,1),(27,1),(34,1)]
]

def rows8 : List (List Nat) := choose 3 ((vertices 8).drop 1)
def leftCheck8 : List (List Int) := left8.map (fun coeffs => complex8.map (fun f =>
  (coeffs.map (fun p => p.2 * boundary ((rows8[p.1]?).getD []) f)).foldl (·+·) 0))

-- Independently computed sparse integral left inverse, no pivot replay.
theorem eight_certificate : leftCheck8 = scalarId 35 1 := by decide

-- Literal count lemma for arbitrary overlapping absorbed pair labels.
-- The third coordinate is even, first two odd. Squares, three decorated pairs,
-- and a pure triple are counted by the seven nonnegative integers below.
theorem absorbed_pair_necessary
    (q1 q2 q3 s1 s2 s3 d12 d13 d23 t : Nat)
    (h1 : 2*s1+d12+d13+t <= 2*q1+1)
    (h2 : 2*s2+d12+d23+t <= 2*q2+1)
    (h3 : 2*s3+d13+d23+t <= 2*q3)
    (hcount : s1+s2+s3+d12+d13+d23+t = q1+q2+q3+1) :
    t = 0 /\ (0 < d12 \/ (0 < d13 /\ 0 < d23)) := by
  omega

-- Any packing into three coordinates gives at most square budget + floor(r/2).
theorem packing_upper
    (q r squares pairs triples : Nat)
    (h : 2*squares+2*pairs+3*triples <= 2*q+r) :
    squares+pairs+triples <= q+r/2 := by omega

-- Four-square constants for the six-vertex outer complex.
theorem plane_full_constants : min 18 (2*9-1) = 17 /\ 3+17 = 20 /\ 2+13 = 15 := by decide

theorem plane_trim_constants : min 16 (2*9-1) = 16 /\ 3+16 = 19 := by decide

-- Mixed block normalization V=b+1, D=d+1; a 15-budget has all gaps 0..5.
def blockGaps : List Nat := [0,1,2,3,4,5]
def costGap (g : Nat) : Nat := if g <= 3 then 5*g else 15

theorem fifteen_budget : blockGaps.all (fun g => decide (costGap g <= 15)) = true := by decide

-- The scalar minimum / maximum over positive powers after adjoining z.
theorem z_minimum (k j V : Nat) (hj : 1 <= j) (hjk : j <= k) (hV : 1 <= V) :
    k+V-1 <= k-j+(2*j+V-2) := by omega

theorem z_maximum (k j D : Nat) (hj : 1 <= j) (hjk : j <= k) (hD : 1 <= D) :
    k-j+(2*j+D-1) <= 2*k+D-1 := by omega

-- The no-full-support obstruction: L <= m-2+h and reg profile sees both
-- the sum label B and each constituent A_i.
theorem no_full_support_bound (m h b d rB rA : Nat)
    (hm : 4 <= m) (hb : b <= m-3+h)
    (hdB : m+rB-2 <= d) (hdA : m+rA-3 <= d)
    (hbridge : h <= rB+1 \/ h <= rA) : b <= d := by omega

def planeMissing : List (List Nat) := (choose 3 (vertices 6)).filter (fun f => !(plane.contains f))
def mixedWeight (f : List Nat) : Nat := (f.map fun i => if i <= 3 then 2 else 3).sum
def mixedCost (f : List Nat) : Nat := 12 + (f.filter fun i => decide (i <= 3)).length

theorem mixed_minima :
    planeMissing.all (fun f => decide (7 <= mixedWeight f)) = true /\
    planeMissing.any (fun f => mixedWeight f == 7) = true /\
    plane.all (fun f => decide (13 <= mixedCost f)) = true /\
    plane.any (fun f => mixedCost f == 13) = true /\
    min 13 (2*7-1) = 13 /\ 3+13=16 /\ 2+11=13 := by decide

#print axioms mixed_minima
#print axioms plane_data
#print axioms eight_data
#print axioms plane_certificate
#print axioms eight_certificate
#print axioms absorbed_pair_necessary
#print axioms packing_upper
#print axioms plane_full_constants
#print axioms plane_trim_constants
#print axioms fifteen_budget
#print axioms z_minimum
#print axioms z_maximum
#print axioms no_full_support_bound
end Envelope55

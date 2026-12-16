import Std

/- Finite arithmetic certificates; no representation-theory claims are formalized. -/
namespace Mare
abbrev Vec := List Int
abbrev Mat := List Vec

def dot (u v : Vec) : Int := (List.zipWith (· * ·) u v).sum
def add (u v : Vec) : Vec := List.zipWith (· + ·) u v
def sub (u v : Vec) : Vec := List.zipWith (· - ·) u v
def scale (c : Int) (u : Vec) : Vec := u.map (c * ·)
def col (M : Mat) (j : Nat) : Vec := M.map (fun v => v[j]!)
def transp (M : Mat) : Mat := (List.range (M.head!.length)).map (col M)
def mul (M N : Mat) : Mat := M.map (fun v => (transp N).map (dot v))
def unit (n i : Nat) : Vec := (List.range n).map (fun j => if i = j then 1 else 0)
def units (n : Nat) : List Vec := (List.range n).map (unit n)

def C8 : Mat := [[2,-1,0,0,0,-1,0,-1],[-1,2,-1,0,0,0,0,0],
 [0,-1,2,-1,0,0,0,0],[0,0,-1,2,-1,0,0,0],[0,0,0,-1,2,0,0,0],
 [-1,0,0,0,0,2,-1,0],[0,0,0,0,0,-1,2,0],[-1,0,0,0,0,0,0,2]]
def norm8 (v : Vec) : Int := dot v (C8.map (fun w => dot w v))
def next8 (rs : List Vec) : List Vec :=
  ((rs.flatMap (fun r => (units 8).map (add r))).filter (fun v => norm8 v == 2)).eraseDups

def rootTable : List (List Vec) := [
  [],
  [[0, 0, 0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0], [0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 0, 0, 1, 0, 0, 0], [0, 0, 0, 1, 0, 0, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0], [0, 1, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 0, 0]],
  [[0, 0, 0, 0, 0, 1, 1, 0], [0, 0, 0, 1, 1, 0, 0, 0], [0, 0, 1, 1, 0, 0, 0, 0], [0, 1, 1, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 0, 1], [1, 0, 0, 0, 0, 1, 0, 0], [1, 1, 0, 0, 0, 0, 0, 0]],
  [[0, 0, 1, 1, 1, 0, 0, 0], [0, 1, 1, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 1, 0, 1], [1, 0, 0, 0, 0, 1, 1, 0], [1, 1, 0, 0, 0, 0, 0, 1], [1, 1, 0, 0, 0, 1, 0, 0], [1, 1, 1, 0, 0, 0, 0, 0]],
  [[0, 1, 1, 1, 1, 0, 0, 0], [1, 0, 0, 0, 0, 1, 1, 1], [1, 1, 0, 0, 0, 1, 0, 1], [1, 1, 0, 0, 0, 1, 1, 0], [1, 1, 1, 0, 0, 0, 0, 1], [1, 1, 1, 0, 0, 1, 0, 0], [1, 1, 1, 1, 0, 0, 0, 0]],
  [[1, 1, 0, 0, 0, 1, 1, 1], [1, 1, 1, 0, 0, 1, 0, 1], [1, 1, 1, 0, 0, 1, 1, 0], [1, 1, 1, 1, 0, 0, 0, 1], [1, 1, 1, 1, 0, 1, 0, 0], [1, 1, 1, 1, 1, 0, 0, 0], [2, 1, 0, 0, 0, 1, 0, 1]],
  [[1, 1, 1, 0, 0, 1, 1, 1], [1, 1, 1, 1, 0, 1, 0, 1], [1, 1, 1, 1, 0, 1, 1, 0], [1, 1, 1, 1, 1, 0, 0, 1], [1, 1, 1, 1, 1, 1, 0, 0], [2, 1, 0, 0, 0, 1, 1, 1], [2, 1, 1, 0, 0, 1, 0, 1]],
  [[1, 1, 1, 1, 0, 1, 1, 1], [1, 1, 1, 1, 1, 1, 0, 1], [1, 1, 1, 1, 1, 1, 1, 0], [2, 1, 0, 0, 0, 2, 1, 1], [2, 1, 1, 0, 0, 1, 1, 1], [2, 1, 1, 1, 0, 1, 0, 1], [2, 2, 1, 0, 0, 1, 0, 1]],
  [[1, 1, 1, 1, 1, 1, 1, 1], [2, 1, 1, 0, 0, 2, 1, 1], [2, 1, 1, 1, 0, 1, 1, 1], [2, 1, 1, 1, 1, 1, 0, 1], [2, 2, 1, 0, 0, 1, 1, 1], [2, 2, 1, 1, 0, 1, 0, 1]],
  [[2, 1, 1, 1, 0, 2, 1, 1], [2, 1, 1, 1, 1, 1, 1, 1], [2, 2, 1, 0, 0, 2, 1, 1], [2, 2, 1, 1, 0, 1, 1, 1], [2, 2, 1, 1, 1, 1, 0, 1], [2, 2, 2, 1, 0, 1, 0, 1]],
  [[2, 1, 1, 1, 1, 2, 1, 1], [2, 2, 1, 1, 0, 2, 1, 1], [2, 2, 1, 1, 1, 1, 1, 1], [2, 2, 2, 1, 0, 1, 1, 1], [2, 2, 2, 1, 1, 1, 0, 1], [3, 2, 1, 0, 0, 2, 1, 1]],
  [[2, 2, 1, 1, 1, 2, 1, 1], [2, 2, 2, 1, 0, 2, 1, 1], [2, 2, 2, 1, 1, 1, 1, 1], [2, 2, 2, 2, 1, 1, 0, 1], [3, 2, 1, 0, 0, 2, 1, 2], [3, 2, 1, 1, 0, 2, 1, 1]],
  [[2, 2, 2, 1, 1, 2, 1, 1], [2, 2, 2, 2, 1, 1, 1, 1], [3, 2, 1, 1, 0, 2, 1, 2], [3, 2, 1, 1, 1, 2, 1, 1], [3, 2, 2, 1, 0, 2, 1, 1]],
  [[2, 2, 2, 2, 1, 2, 1, 1], [3, 2, 1, 1, 1, 2, 1, 2], [3, 2, 2, 1, 0, 2, 1, 2], [3, 2, 2, 1, 1, 2, 1, 1], [3, 3, 2, 1, 0, 2, 1, 1]],
  [[3, 2, 2, 1, 1, 2, 1, 2], [3, 2, 2, 2, 1, 2, 1, 1], [3, 3, 2, 1, 0, 2, 1, 2], [3, 3, 2, 1, 1, 2, 1, 1]],
  [[3, 2, 2, 2, 1, 2, 1, 2], [3, 3, 2, 1, 1, 2, 1, 2], [3, 3, 2, 2, 1, 2, 1, 1], [4, 3, 2, 1, 0, 2, 1, 2]],
  [[3, 3, 2, 2, 1, 2, 1, 2], [3, 3, 3, 2, 1, 2, 1, 1], [4, 3, 2, 1, 0, 3, 1, 2], [4, 3, 2, 1, 1, 2, 1, 2]],
  [[3, 3, 3, 2, 1, 2, 1, 2], [4, 3, 2, 1, 0, 3, 2, 2], [4, 3, 2, 1, 1, 3, 1, 2], [4, 3, 2, 2, 1, 2, 1, 2]],
  [[4, 3, 2, 1, 1, 3, 2, 2], [4, 3, 2, 2, 1, 3, 1, 2], [4, 3, 3, 2, 1, 2, 1, 2]],
  [[4, 3, 2, 2, 1, 3, 2, 2], [4, 3, 3, 2, 1, 3, 1, 2], [4, 4, 3, 2, 1, 2, 1, 2]],
  [[4, 3, 3, 2, 1, 3, 2, 2], [4, 4, 3, 2, 1, 3, 1, 2]],
  [[4, 4, 3, 2, 1, 3, 2, 2], [5, 4, 3, 2, 1, 3, 1, 2]],
  [[5, 4, 3, 2, 1, 3, 1, 3], [5, 4, 3, 2, 1, 3, 2, 2]],
  [[5, 4, 3, 2, 1, 3, 2, 3], [5, 4, 3, 2, 1, 4, 2, 2]],
  [[5, 4, 3, 2, 1, 4, 2, 3]],
  [[6, 4, 3, 2, 1, 4, 2, 3]],
  [[6, 5, 3, 2, 1, 4, 2, 3]],
  [[6, 5, 4, 2, 1, 4, 2, 3]],
  [[6, 5, 4, 3, 1, 4, 2, 3]],
  [[6, 5, 4, 3, 2, 4, 2, 3]],
  []
]

def roots8 (h : Nat) : List Vec := rootTable[h]!

def sameSet (u v : List Vec) : Bool := u.all v.contains && v.all u.contains

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_table_valid : sameSet (roots8 1) (units 8) = true ∧
  ((List.range 29).all (fun h => sameSet (next8 (roots8 (h+1))) (roots8 (h+2)))) = true := by decide +kernel

def edges8 (h i : Nat) : Nat := ((roots8 h).filter (fun r => (roots8 (h+1)).contains (add r (unit 8 i)))).length

def topData : List (Nat × Nat × Nat × List Nat) := (List.range 9).map fun i =>
  let h := i+20
  (h, (roots8 h).length, (roots8 (h+1)).length, (List.range 8).map (edges8 h))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem top_data : topData = [
 (20,2,2,[1,1,0,0,0,0,1,0]),(21,2,2,[1,0,0,0,0,0,1,1]),
 (22,2,2,[0,0,0,0,0,1,1,1]),(23,2,1,[0,0,0,0,0,1,0,1]),
 (24,1,1,[1,0,0,0,0,0,0,0]),(25,1,1,[0,1,0,0,0,0,0,0]),
 (26,1,1,[0,0,1,0,0,0,0,0]),(27,1,1,[0,0,0,1,0,0,0,0]),
 (28,1,1,[0,0,0,0,1,0,0,0])] := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_count : ((List.range 30).map (fun h => (roots8 h).length)).sum = 120 ∧ roots8 30 = [] := by decide +kernel

/- The height-20 block has two diagonal edges and one off-diagonal edge,
    after independently ordering its two levels. In particular its rank is 2
    for nonzero coefficients. -/
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triangular20 : ∃ a : Fin 2, ∃ b : Fin 2,
    add (roots8 20)[a.val]! (unit 8 0) = (roots8 21)[b.val]! ∧
    add (roots8 20)[1-a.val]! (unit 8 1) = (roots8 21)[1-b.val]! ∧
    add (roots8 20)[a.val]! (unit 8 6) = (roots8 21)[1-b.val]! := by decide +kernel

def C6 : Mat := [[2,-1,0,-1,0,-1],[-1,2,-1,0,0,0],[0,-1,2,0,0,0],
 [-1,0,0,2,-1,0],[0,0,0,-1,2,0],[-1,0,0,0,0,2]]
def orbitStep (W : List Vec) : List Vec :=
 (W ++ W.flatMap (fun w => (List.range 6).map (fun i => sub w (scale w[i]! (col C6 i))))).eraseDups
def weights : List Vec := [[-1, 0, 0, 1, 0, 0], [-1, 0, 0, 1, 0, 1], [-1, 0, 1, 0, 0, 1], [-1, 1, -1, 0, 0, 1], [-1, 1, 0, 0, 1, 0], [-1, 1, 0, 1, -1, 0], [0, -1, 0, 0, 0, 1], [0, -1, 1, 0, 1, 0], [0, -1, 1, 1, -1, 0], [0, 0, -1, 0, 1, 0], [0, 0, -1, 1, -1, 0], [0, 0, 0, -1, 1, 0], [0, 0, 0, -1, 1, 1], [0, 0, 0, 0, -1, 0], [0, 0, 0, 0, -1, 1], [0, 0, 0, 1, 0, -1], [0, 0, 1, 0, 0, -1], [0, 0, 1, 0, 0, 0], [0, 1, -1, 0, 0, -1], [0, 1, -1, 0, 0, 0], [0, 1, 0, -1, 0, 0], [1, -1, 0, 0, 0, -1], [1, -1, 0, 0, 0, 0], [1, -1, 1, -1, 0, 0], [1, 0, -1, -1, 0, 0], [1, 0, 0, -1, 1, -1], [1, 0, 0, 0, -1, -1]]
def height6 (w : Vec) : Int := dot w [21,15,8,15,8,11]
def level6 (h : Int) : List Vec := weights.filter (fun w => height6 w == h)
def foldColor : List (List Nat) := [[2,4],[1,3],[0],[5]]
def f4block (h : Int) (i : Nat) : Mat := (level6 (h+1)).map fun v =>
 (level6 h).map fun w => (foldColor[i]!.map (fun j => if w[j]! == -1 && add w (col C6 j) == v then (1 : Int) else 0)).sum

def f4table : List (Nat × List Int) := (List.range 4).map fun i =>
 let h : Int := (Int.ofNat i)-8
 ((level6 h).length, (List.range 4).map (fun j => ((f4block h j).map List.sum).sum))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem f4_orbit : weights.length = 27 ∧ sameSet (orbitStep weights) weights = true ∧ weights.contains (unit 6 2) = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem f4_top : f4table = [(1,[1,0,0,0]),(1,[0,1,0,0]),(1,[0,0,1,0]),(1,[0,1,0,1])] := by decide +kernel

def sumMat (M N : Mat) : Mat := List.zipWith add M N
def f4middle : Mat := ((List.range 4).map (f4block (-1))).foldl sumMat [[0,0],[0,0],[0,0]]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem f4_middle_gram : mul (transp f4middle) f4middle = [[2,1],[1,2]] := by decide +kernel

-- A smaller weighted E8 construction using 18 central rows.
def c : Vec := [242,194,146,98,50,169,96,121]
def edgeRows (i j : Nat) (ks : List Int) : Mat := ks.map (fun k => scale k (add (unit 8 i) (unit 8 j)))
def privateRows (i : Nat) (ks : List Int) : Mat := ks.map (fun k => scale k (unit 8 i))
def B : Mat := edgeRows 0 1 [198,88] ++ edgeRows 1 2 [168,10] ++ edgeRows 2 3 [112,42] ++
 edgeRows 3 4 [70] ++ edgeRows 0 5 [187,77] ++ edgeRows 5 6 [124,28,8] ++ edgeRows 0 7 [121,121] ++
 privateRows 4 [10] ++ privateRows 6 [44,16,4]
def targetGram : Mat := (List.range 8).map fun i => (List.range 8).map fun j =>
 c[i]! * c[j]! * (Int.natAbs C8[i]![j]! : Int)

theorem compressed_gram : B.length = 18 ∧ mul (transp B) B = targetGram := by decide +kernel
theorem separation_eigenvalues : C8.map (fun r => dot r (c.map (fun x => x*x))) =
 [36290,-4608,-4608,-4608,-4604,-10658,-10129,-29282] := by decide +kernel

#print axioms root_table_valid
#print axioms top_data
#print axioms root_count
#print axioms triangular20
#print axioms f4_orbit
#print axioms f4_top
#print axioms f4_middle_gram
#print axioms compressed_gram
#print axioms separation_eigenvalues
end Mare

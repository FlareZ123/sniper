import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace RankOneCritic

def size (ms : List Nat) : Nat := ms.foldl (· * ·) 1

def coords (ms : List Nat) (x : Nat) : List Nat :=
  match ms with
  | [] => []
  | m::rest => ((x / size rest) % m) :: coords rest (x % size rest)

def negCode (ms : List Nat) (x : Nat) : Nat :=
  match ms with
  | [] => 0
  | m::rest => ((m - ((x / size rest) % m)) % m) * size rest + negCode rest (x % size rest)

def coordSum (ms : List Nat) (xs : List Nat) : Bool :=
  match ms with
  | [] => true
  | m::rest => ((xs.map (fun x => (x / size rest) % m)).sum % m == 0) && coordSum rest (xs.map (fun x => x % size rest))

def valid (ms : List Nat) (allowed : Nat → Bool) (ts : List (List Nat)) : Bool :=
  let n := size ms
  let ys := ts.flatMap (fun t => t ++ t.map (negCode ms))
  ts.all (fun t => t.length == 3 && t.all (fun x => x < n) && coordSum ms t) &&
  ys.length == ((List.range n).filter allowed).length &&
  (List.range n).all (fun x => (ys.filter (· == x)).length == (if allowed x then 1 else 0))

def relativeAllowed (x : Nat) : Bool := x % 9 != 0

def cyclicAllowed (l x : Nat) : Bool :=
  let a := if l % 4 == 1 || l % 4 == 2 then 1 else 2
  x != 0 && x != 3*l && x != a && x != 2*a && x != 6*l-a && x != 6*l-2*a

theorem C2_cyclic27 : valid [2, 27] relativeAllowed [[1, 28, 52], [5, 30, 46], [12, 31, 38], [10, 32, 39], [2, 6, 19], [13, 48, 47], [4, 7, 16], [3, 37, 41]] = true := by decide
theorem C2_product3x9 : valid [2, 3, 9] relativeAllowed [[1, 28, 34], [11, 12, 13], [15, 37, 38], [4, 10, 22], [3, 40, 47], [17, 33, 49], [2, 42, 46], [16, 32, 51]] = true := by decide
theorem C2_cube3 : valid [2, 3, 3, 3] relativeAllowed [[1, 30, 35], [10, 14, 15], [5, 12, 22], [11, 32, 53], [16, 29, 48], [13, 37, 43], [4, 38, 51], [3, 41, 49]] = true := by decide
theorem C4_cyclic27 : valid [4, 27] relativeAllowed [[1, 2, 24], [10, 58, 67], [6, 60, 69], [38, 51, 73], [32, 42, 61], [12, 34, 89], [7, 33, 95], [11, 80, 71], [37, 41, 57], [28, 48, 59], [13, 106, 43], [47, 50, 65], [8, 31, 96], [5, 105, 52], [4, 49, 82], [35, 44, 56]] = true := by decide
theorem C4_product3x9 : valid [4, 3, 9] relativeAllowed [[1, 2, 6], [13, 43, 97], [17, 31, 105], [14, 59, 80], [4, 65, 75], [16, 33, 104], [28, 42, 74], [38, 49, 57], [12, 82, 50], [10, 88, 46], [32, 44, 77], [34, 53, 66], [15, 62, 76], [11, 37, 96], [41, 51, 61], [30, 52, 71]] = true := by decide
theorem C4_cube3 : valid [4, 3, 3, 3] relativeAllowed [[38, 47, 56], [29, 34, 57], [40, 49, 58], [1, 67, 79], [31, 39, 77], [5, 19, 15], [3, 73, 71], [12, 85, 50], [16, 28, 103], [14, 41, 95], [17, 43, 96], [30, 53, 64], [10, 59, 78], [4, 101, 42], [13, 88, 46], [33, 51, 69]] = true := by decide
theorem cyclic6m_1 : valid [6] (cyclicAllowed 1) [] = true := by decide
theorem cyclic6m_2 : valid [12] (cyclicAllowed 2) [[3, 4, 5]] = true := by decide
theorem cyclic6m_3 : valid [18] (cyclicAllowed 3) [[3, 7, 8], [1, 5, 12]] = true := by decide
theorem cyclic6m_4 : valid [24] (cyclicAllowed 4) [[3, 5, 16], [1, 9, 14], [6, 7, 11]] = true := by decide
theorem cyclic6m_5 : valid [30] (cyclicAllowed 5) [[4, 6, 20], [5, 7, 18], [8, 9, 13], [3, 11, 16]] = true := by decide
theorem cyclic6m_7 : valid [42] (cyclicAllowed 7) [[1, 9, 32], [7, 8, 27], [11, 13, 18], [5, 12, 25], [6, 14, 22], [3, 16, 23]] = true := by decide
theorem cyclic6m_8 : valid [48] (cyclicAllowed 8) [[10, 17, 21], [8, 18, 22], [3, 20, 25], [6, 9, 33], [7, 12, 29], [1, 13, 34], [5, 11, 32]] = true := by decide
theorem cyclic6m_11 : valid [66] (cyclicAllowed 11) [[10, 12, 44], [9, 27, 30], [16, 19, 31], [1, 5, 60], [13, 24, 29], [7, 8, 51], [3, 23, 40], [11, 17, 38], [14, 18, 34], [20, 21, 25]] = true := by decide
theorem cyclic6m_12 : valid [72] (cyclicAllowed 12) [[10, 20, 42], [3, 9, 60], [16, 25, 31], [17, 18, 37], [15, 23, 34], [11, 28, 33], [21, 22, 29], [8, 24, 40], [1, 5, 66], [7, 19, 46], [13, 14, 45]] = true := by decide
theorem cyclic6m_15 : valid [90] (cyclicAllowed 15) [[8, 10, 72], [17, 24, 49], [11, 27, 52], [5, 28, 57], [3, 26, 61], [13, 35, 42], [12, 34, 44], [19, 20, 51], [7, 40, 43], [9, 16, 65], [6, 15, 69], [14, 23, 53], [22, 32, 36], [1, 30, 59]] = true := by decide
theorem cyclic6m_16 : valid [96] (cyclicAllowed 16) [[10, 39, 47], [5, 16, 75], [3, 19, 74], [30, 32, 34], [8, 12, 76], [15, 18, 63], [14, 26, 56], [9, 35, 52], [17, 29, 50], [7, 38, 51], [27, 28, 41], [11, 13, 72], [6, 25, 65], [23, 36, 37], [1, 42, 53]] = true := by decide
theorem cyclic6m_19 : valid [114] (cyclicAllowed 19) [[1, 10, 103], [7, 9, 98], [24, 28, 62], [5, 30, 79], [27, 36, 51], [13, 43, 58], [17, 33, 64], [19, 23, 72], [25, 34, 55], [22, 45, 47], [29, 37, 48], [18, 31, 65], [3, 38, 73], [12, 32, 70], [6, 8, 100], [20, 26, 68], [15, 39, 60], [21, 40, 53]] = true := by decide

end RankOneCritic

#print axioms RankOneCritic.C2_cyclic27
#print axioms RankOneCritic.C2_product3x9
#print axioms RankOneCritic.C2_cube3
#print axioms RankOneCritic.C4_cyclic27
#print axioms RankOneCritic.C4_product3x9
#print axioms RankOneCritic.C4_cube3
#print axioms RankOneCritic.cyclic6m_1
#print axioms RankOneCritic.cyclic6m_2
#print axioms RankOneCritic.cyclic6m_3
#print axioms RankOneCritic.cyclic6m_4
#print axioms RankOneCritic.cyclic6m_5
#print axioms RankOneCritic.cyclic6m_7
#print axioms RankOneCritic.cyclic6m_8
#print axioms RankOneCritic.cyclic6m_11
#print axioms RankOneCritic.cyclic6m_12
#print axioms RankOneCritic.cyclic6m_15
#print axioms RankOneCritic.cyclic6m_16
#print axioms RankOneCritic.cyclic6m_19

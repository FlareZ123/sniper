import Std

/-! Exact local S4 identities for the characteristic-free four-prefix theorem.
    No Mathlib, native_decide, or extra axioms. The finite arithmetic checks
    are generated from the literal permutation composition and JM products.
    The passage to fields and dimension counting are in the manuscript. -/
namespace GTFour19

set_option maxRecDepth 12000
set_option maxHeartbeats 0

abbrev P4 := List Nat
abbrev Form := List Int
abbrev Spec := List (Nat × Int) × Form

def perms : List P4 := [[0, 1, 2, 3], [0, 1, 3, 2], [0, 2, 1, 3], [0, 2, 3, 1], [0, 3, 1, 2], [0, 3, 2, 1], [1, 0, 2, 3], [1, 0, 3, 2], [1, 2, 0, 3], [1, 2, 3, 0], [1, 3, 0, 2], [1, 3, 2, 0], [2, 0, 1, 3], [2, 0, 3, 1], [2, 1, 0, 3], [2, 1, 3, 0], [2, 3, 0, 1], [2, 3, 1, 0], [3, 0, 1, 2], [3, 0, 2, 1], [3, 1, 0, 2], [3, 1, 2, 0], [3, 2, 0, 1], [3, 2, 1, 0]]

def id4 : P4 := [0,1,2,3]
def pmul (p q : P4) : P4 := q.map (fun j => p.getD j 0)
def pinv (p : P4) : P4 := (List.range 4).map (fun j => p.idxOf j)
def tr (i j : Nat) : P4 := (List.range 4).map (fun k => if k == i then j else if k == j then i else k)
def cyc3 (i j k : Nat) : P4 := (List.range 4).map (fun x => if x == i then j else if x == j then k else if x == k then i else x)
def triple (i : Nat) : List P4 := match (List.range 4).filter (· != i) with
  | [a,b,c] => [cyc3 a b c, cyc3 a c b]
  | _ => []
def groups : List (List P4) :=
  [[tr 0 1],[tr 0 2],[tr 0 3],[tr 1 2],[tr 1 3],[tr 2 3]] ++
  (List.range 4).map triple ++
  [[pmul (tr 0 1) (tr 2 3)], [pmul (tr 0 2) (tr 1 3)], [pmul (tr 0 3) (tr 1 2)]]

-- Rightmost JM factor first. k is the zero-based largest moved letter.
def factors : List (List Nat) := [[],[3],[2],[1],[3,3],[3,2],[2,2],[3,1],[3,3,3],[3,3,2]]
def monCoeff : List Nat → P4 → Int
  | [], p => if p == id4 then 1 else 0
  | k::ks, p => ((List.range k).map (fun j => monCoeff ks (pmul p (tr j k)))).sum

def coeff (a : Nat) (p : P4) : Int := monCoeff (factors.getD a []) p

def parity (p : P4) : Nat := ((List.range 4).map (fun i => ((List.range 4).filter (fun j => i < j && p.getD j 0 < p.getD i 0)).length)).sum % 2

def linCoeff (f : Form) (p : P4) : Int := ((List.range 10).map (fun i => f.getD i 0 * coeff i p)).sum

def hEven : Form := [-1,0,0,0,0,1,1,1,0,0]
def hOdd : Form := [0,-4,-1,-1,0,0,0,0,1,0]

theorem paritySums : (perms.all (fun p => linCoeff hEven p == (if parity p == 0 then 1 else 0) && linCoeff hOdd p == (if parity p == 1 then 1 else 0))) = true := by decide

def pivots : List Nat := [0,1,2,3,5,6,7,8,9,11]
def minorMatrix : List (List Int) := (List.range 10).map (fun i => pivots.map (fun j => coeff i (perms.getD j [])))
def minorInverse : List (List Int) := [[1, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 4, -1, 2, 0, 0, 0, 0, -1, 1], [0, 0, 1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, 0, 0, 0, 0], [0, -3, 1, -2, 0, 0, 0, 0, 1, -1], [0, 0, 0, 1, 0, 0, 0, 0, 0, 0], [3, 0, 0, 0, -1, 1, 0, 1, 0, 0], [-2, 0, 0, 0, 0, 0, 1, 0, 0, 0], [0, -5, -2, -2, 0, 0, 0, 0, 1, 0], [-3, 0, 0, 0, 1, -1, 0, 0, 0, 0]]

def matMul (a b : List (List Int)) : List (List Int) := (List.range 10).map (fun i => (List.range 10).map (fun j => ((List.range 10).map (fun k => (a.getD i []).getD k 0 * (b.getD k []).getD j 0)).sum))
def identity10 : List (List Int) := (List.range 10).map (fun i => (List.range 10).map (fun j => if i == j then 1 else 0))
theorem unitMinor : matMul minorInverse minorMatrix = identity10 := by decide

-- Literal coefficient table, kernel-checked against the actual JM products.
def basisTable : List (List Int) :=
  [[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [3, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0], [0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1], [2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0], [0, 5, 2, 0, 0, 5, 2, 0, 0, 1, 1, 0, 0, 1, 2, 0, 0, 1, 1, 0, 0, 5, 1, 0], [0, 2, 3, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 1, 3, 0, 0, 2, 1, 0, 0, 1, 2, 0]]
theorem basisTableExact : (List.range 10).map (fun i => perms.map (coeff i)) = basisTable := by decide

def fastCoeff (a : Nat) (p : P4) : Int := (basisTable.getD a []).getD (perms.idxOf p) 0

-- Each row is the difference of the coefficient at the same output
-- permutation after conjugating all marked cycle-support factors by tau.
-- Column j encodes block j/10 and basis coefficient j%10.
def rowCoeff (r j : Nat) : Int :=
  let tau := perms.getD (r / 24) []
  let p := perms.getD (r % 24) []
  let gs := groups.getD (j / 10) []
  let a := j % 10
  (gs.map (fun g => fastCoeff a (pmul p (pinv (pmul (pmul tau g) (pinv tau)))) - fastCoeff a (pmul p (pinv g)))).sum

-- Sparse exact rows used by the certificates. Check every used coordinate.
abbrev SparseRow := Nat × Nat × List (Nat × Int)
def rowTable : List SparseRow := [
  (24, 60, [(11, 1), (12, -1), (18, 3), (19, -2), (21, -1), (22, 1), (28, -3), (29, 2), (31, 1), (32, -1), (38, 3), (39, -2), (41, -1), (42, 1), (48, -3), (49, 2)]),
  (26, 60, [(15, 1), (16, -1), (25, -1), (26, 1), (30, -1), (34, -2), (35, 1), (36, -2), (40, 1), (44, 2), (45, -1), (46, 2)]),
  (27, 60, [(19, -1), (29, 1), (39, 1), (49, -1)]),
  (28, 60, [(19, 1), (29, -1), (31, -1), (32, 1), (38, -3), (39, 1), (41, 1), (42, -1), (48, 3), (49, -1)]),
  (29, 60, [(14, 1), (15, -1), (17, 1), (24, -1), (25, 1), (27, -1), (30, 1), (34, 2), (35, -1), (36, 2), (40, -1), (44, -2), (45, 1), (46, -2)]),
  (30, 60, [(14, 1), (16, -1), (17, 1), (24, -1), (26, 1), (27, -1), (34, 1), (36, -1), (37, 1), (44, -1), (46, 1), (47, -1)]),
  (32, 60, [(12, -1), (18, -1), (19, -1), (22, 1), (28, 1), (29, 1), (33, -1), (38, -1), (39, 1), (43, 1), (48, 1), (49, -1)]),
  (33, 60, [(14, 1), (24, -1), (34, -1), (44, 1)]),
  (36, 60, [(13, -1), (18, -1), (19, 1), (23, 1), (28, 1), (29, -1), (32, -1), (38, -1), (39, -1), (42, 1), (48, 1), (49, 1)]),
  (38, 60, [(10, -1), (14, -2), (15, 1), (16, -2), (20, 1), (24, 2), (25, -1), (26, 2), (35, 1), (36, -1), (45, -1), (46, 1)]),
  (40, 60, [(11, -1), (18, -4), (21, 1), (28, 4), (32, 1), (38, 1), (39, 2), (42, -1), (48, -1), (49, -2)]),
  (41, 60, [(15, 1), (17, -1), (25, -1), (27, 1), (34, -1), (35, -1), (36, 1), (44, 1), (45, 1), (46, -1)]),
  (48, 60, [(2, 1), (3, -1), (9, 3), (12, -1), (13, 1), (19, -3), (49, 1), (59, -1)]),
  (49, 130, [(4, 1), (5, 1), (7, -1), (14, -1), (15, -1), (17, 1), (40, 1), (44, 2), (45, -1), (46, 2), (50, -1), (54, -2), (55, 1), (56, -2), (71, -1), (72, -1), (78, -5), (79, -2), (81, 1), (82, 1), (88, 5), (89, 2), (103, -1), (108, -1), (109, 2), (113, 1), (118, 1), (119, -2)]),
  (51, 60, [(9, 1), (19, -1), (41, -1), (42, 1), (48, -3), (49, 1), (51, 1), (52, -1), (58, 3), (59, -1)]),
  (52, 60, [(41, 1), (42, -1), (48, 3), (49, -2), (51, -1), (52, 1), (58, -3), (59, 2)]),
  (53, 130, [(4, -1), (5, 1), (7, -1), (14, 1), (15, -1), (17, 1), (40, -1), (44, -2), (45, 1), (46, -2), (50, 1), (54, 2), (55, -1), (56, 2), (71, 1), (73, 1), (78, 5), (79, -2), (81, -1), (83, -1), (88, -5), (89, 2), (102, 1), (108, 1), (109, 2), (112, -1), (118, -1), (119, -2)]),
  (54, 60, [(0, -1), (4, -3), (6, -1), (10, 1), (14, 3), (16, 1), (44, -1), (54, 1)]),
  (55, 130, [(1, -1), (8, -4), (9, -1), (11, 1), (18, 4), (19, 1), (43, 1), (48, 1), (49, -1), (53, -1), (58, -1), (59, 1), (74, 1), (75, 2), (76, -1), (77, -1), (84, -1), (85, -2), (86, 1), (87, 1), (100, -1), (104, -3), (105, 1), (106, -2), (110, 1), (114, 3), (115, -1), (116, 2)]),
  (57, 60, [(4, -1), (14, 1), (46, 1), (47, -1), (56, -1), (57, 1)]),
  (58, 60, [(44, 1), (46, -1), (47, 1), (54, -1), (56, 1), (57, -1)]),
  (59, 130, [(1, -1), (8, -4), (9, 1), (11, 1), (18, 4), (19, -1), (43, -1), (48, -1), (49, 1), (53, 1), (58, 1), (59, -1), (70, 1), (74, 3), (75, -2), (76, 2), (77, 1), (80, -1), (84, -3), (85, 2), (86, -2), (87, -1), (104, -1), (105, -1), (106, 1), (114, 1), (115, 1), (116, -1)]),
  (61, 60, [(5, -1), (7, 1), (15, 1), (17, -1), (44, -1), (45, -1), (46, 1), (54, 1), (55, 1), (56, -1)]),
  (63, 60, [(1, 1), (8, 4), (11, -1), (18, -4), (42, 1), (48, 1), (49, 2), (52, -1), (58, -1), (59, -2)]),
  (72, 60, [(2, 1), (3, -1), (9, 3), (11, 1), (12, -1), (18, 3), (19, -2), (21, -1), (23, 1), (28, -3), (29, -1), (31, 1), (32, -1), (38, 3), (39, -1), (41, -1), (42, 1), (48, -3), (49, 2), (59, -1)]),
  (73, 60, [(4, 1), (5, 1), (7, -1), (24, -1), (25, -1), (27, 1), (30, 1), (34, 2), (35, -1), (36, 2), (50, -1), (54, -2), (55, 1), (56, -2)]),
  (96, 60, [(1, 1), (3, -1), (8, 3), (9, 1), (12, -1), (13, 1), (19, -3), (21, -1), (22, 1), (28, -3), (29, 2), (31, 1), (32, -1), (38, 3), (39, -2), (49, 1), (51, -1), (52, 1), (58, -3), (59, 1)]),
  (98, 60, [(5, 1), (6, -1), (25, -1), (26, 1), (30, -1), (34, -2), (35, 1), (36, -2), (50, 1), (54, 2), (55, -1), (56, 2)]),
  (146, 60, [(10, 1), (14, 3), (16, 1), (24, 1), (30, -1), (34, -3), (36, -1), (44, -1)]),
  (147, 60, [(11, 1), (18, 4), (19, -1), (21, 1), (28, 4), (29, 1), (31, -1), (38, -4), (39, 1), (41, -1), (48, -4), (49, -1)]),
  (148, 60, [(11, 1), (18, 4), (19, 1), (22, 1), (28, 1), (29, 1), (31, -1), (38, -4), (39, -1), (42, -1), (48, -1), (49, -1)]),
  (149, 60, [(14, 1), (20, 1), (24, 2), (26, 2), (27, -1), (34, -1), (40, -1), (44, -2), (46, -2), (47, 1)]),
  (152, 60, [(12, -1), (13, 1), (19, -3), (29, -1), (32, 1), (33, -1), (39, 3), (49, 1)]),
  (153, 60, [(14, 1), (15, -1), (17, 1), (24, -1), (25, -1), (27, 1), (34, -1), (35, 1), (37, -1), (44, 1), (45, 1), (47, -1)])
]
def sparseGet (v : List (Nat × Int)) (j : Nat) : Int := ((v.filter (fun x => x.1 == j)).map Prod.snd).sum
def tableRow (r j : Nat) : Int := match rowTable.find? (fun x => x.1 == r) with
  | some x => sparseGet x.2.2 j
  | none => 0
def checkSparse (x : SparseRow) : Bool := (List.range x.2.1).all (fun j => sparseGet x.2.2 j == rowCoeff x.1 j)
theorem rowExact0 : checkSparse (rowTable.getD 0 (0,0,[])) = true := by decide
theorem rowExact1 : checkSparse (rowTable.getD 1 (0,0,[])) = true := by decide
theorem rowExact2 : checkSparse (rowTable.getD 2 (0,0,[])) = true := by decide
theorem rowExact3 : checkSparse (rowTable.getD 3 (0,0,[])) = true := by decide
theorem rowExact4 : checkSparse (rowTable.getD 4 (0,0,[])) = true := by decide
theorem rowExact5 : checkSparse (rowTable.getD 5 (0,0,[])) = true := by decide
theorem rowExact6 : checkSparse (rowTable.getD 6 (0,0,[])) = true := by decide
theorem rowExact7 : checkSparse (rowTable.getD 7 (0,0,[])) = true := by decide
theorem rowExact8 : checkSparse (rowTable.getD 8 (0,0,[])) = true := by decide
theorem rowExact9 : checkSparse (rowTable.getD 9 (0,0,[])) = true := by decide
theorem rowExact10 : checkSparse (rowTable.getD 10 (0,0,[])) = true := by decide
theorem rowExact11 : checkSparse (rowTable.getD 11 (0,0,[])) = true := by decide
theorem rowExact12 : checkSparse (rowTable.getD 12 (0,0,[])) = true := by decide
theorem rowExact13 : checkSparse (rowTable.getD 13 (0,0,[])) = true := by decide
theorem rowExact14 : checkSparse (rowTable.getD 14 (0,0,[])) = true := by decide
theorem rowExact15 : checkSparse (rowTable.getD 15 (0,0,[])) = true := by decide
theorem rowExact16 : checkSparse (rowTable.getD 16 (0,0,[])) = true := by decide
theorem rowExact17 : checkSparse (rowTable.getD 17 (0,0,[])) = true := by decide
theorem rowExact18 : checkSparse (rowTable.getD 18 (0,0,[])) = true := by decide
theorem rowExact19 : checkSparse (rowTable.getD 19 (0,0,[])) = true := by decide
theorem rowExact20 : checkSparse (rowTable.getD 20 (0,0,[])) = true := by decide
theorem rowExact21 : checkSparse (rowTable.getD 21 (0,0,[])) = true := by decide
theorem rowExact22 : checkSparse (rowTable.getD 22 (0,0,[])) = true := by decide
theorem rowExact23 : checkSparse (rowTable.getD 23 (0,0,[])) = true := by decide
theorem rowExact24 : checkSparse (rowTable.getD 24 (0,0,[])) = true := by decide
theorem rowExact25 : checkSparse (rowTable.getD 25 (0,0,[])) = true := by decide
theorem rowExact26 : checkSparse (rowTable.getD 26 (0,0,[])) = true := by decide
theorem rowExact27 : checkSparse (rowTable.getD 27 (0,0,[])) = true := by decide
theorem rowExact28 : checkSparse (rowTable.getD 28 (0,0,[])) = true := by decide
theorem rowExact29 : checkSparse (rowTable.getD 29 (0,0,[])) = true := by decide
theorem rowExact30 : checkSparse (rowTable.getD 30 (0,0,[])) = true := by decide
theorem rowExact31 : checkSparse (rowTable.getD 31 (0,0,[])) = true := by decide
theorem rowExact32 : checkSparse (rowTable.getD 32 (0,0,[])) = true := by decide
theorem rowExact33 : checkSparse (rowTable.getD 33 (0,0,[])) = true := by decide

def targetCoeff (s : Spec) (j : Nat) : Int :=
  ((s.1.filter (fun x => x.1 == j / 10)).map Prod.snd).sum * s.2.getD (j % 10) 0

def hForms : List Form := [[0, 1, -4, 0, 0, 0, 0, 0, 0, 0], [0, 0, -1, 1, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 1, 0, 0, 0], [1, 0, 0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1]]
def dOddForms : List Form := [[0, -1, 2, 2, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 5, 1, 0, 0, 0, 0], [1, 0, 0, 0, 4, 0, 1, 0, 0, 0], [1, 0, 0, 0, 5, 0, 0, 1, 0, 0], [0, 1, 0, 0, 0, 0, 0, 0, 4, 0], [0, -1, 4, 0, 0, 0, 0, 0, 0, 8]]
def dEvenForms : List Form := [[0, 0, 1, 1, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 1, 0, 0, 0], [1, 0, 0, 0, 1, 0, 0, 1, 0, 0], [0, 1, 1, 0, 0, 0, 0, 0, 1, 0]]
def f2Forms : List Form := [[0, 0, 1, 1, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 1, 0, 0, 0]]

def homSpecs (fs : List Form) : List Spec :=
  [1,5].flatMap (fun j => fs.map (fun f => ([(0,1),(j,-1)],f))) ++
  hForms.map (fun f => ([(0,1),(5,1),(1,-1),(4,-1)],f))
def lowSpecs : List Spec := f2Forms.map (fun f => ([(7,1),(8,1),(10,1),(11,1)],f))

abbrev OddCertificate := Int × List (Nat × Int)
def oddCerts : List OddCertificate := [
  (2, [(24, 8), (48, 4), (51, -4), (52, 4), (55, -3), (59, -3), (96, -8)]),
  (2, [(26, -2), (49, 1), (53, -1), (54, -2), (57, -2), (58, -2), (98, 2)]),
  (1, [(54, -1), (57, -1), (58, -1)]),
  (1, [(26, -1), (53, -1), (54, -1), (57, -1), (58, -1), (98, 1)]),
  (2, [(55, -1), (59, -1)]),
  (2, [(24, 8), (48, 8), (52, 8), (55, -3), (59, -3), (96, -8)]),
  (2, [(24, 4), (27, 5), (28, -8), (32, -4), (36, 1), (48, 5), (52, 6), (59, -4), (63, 2), (72, -1), (96, -8), (147, -5), (148, 8), (152, 4)]),
  (2, [(26, -1), (29, 2), (30, -1), (33, 1), (38, 2), (41, -3), (49, -3), (53, -4), (54, -2), (61, -4), (73, 3), (98, 2), (146, 4), (149, -2), (153, -1)]),
  (1, [(41, -1), (49, -1), (53, -1), (54, -1), (61, -1), (73, 1), (146, 1)]),
  (1, [(26, -1), (29, 1), (38, 1), (41, -1), (49, -1), (53, -2), (54, -1), (58, 1), (61, -1), (73, 1), (98, 1), (146, 2), (149, -1)]),
  (2, [(27, -1), (36, -1), (48, -1), (52, 2), (63, 2), (72, 1), (147, 1)]),
  (2, [(27, 5), (28, -8), (36, -3), (48, 5), (52, 6), (63, 6), (72, 3), (96, -8), (147, -5), (148, 8)]),
  (1, [(24, -4), (48, -4), (51, 8), (52, 3), (55, 3), (59, 3), (63, 3), (96, 4)]),
  (1, [(48, -1), (51, 2), (52, 2), (59, 1), (63, 1)]),
  (1, [(57, -1), (58, -1)]),
  (1, [(26, -1), (49, 1), (53, 1), (54, -1), (57, 3), (58, 3), (61, 2), (98, 1)]),
  (1, [(53, 1), (54, -1), (57, 2), (58, 2), (61, 1)]),
  (1, [(26, -1), (54, -1), (57, 3), (58, 2), (61, 1), (98, 1)]),
  (1, [(24, 1), (48, 1), (51, -2), (52, -1), (55, -1), (59, -1), (63, -1), (96, -1)]),
  (1, [(51, 1), (52, 1)])
]
def evenCerts : List (List Nat) := [[48, 51, 52], [54, 57, 58], [26, 49, 54, 57, 58, 98], [24, 48, 52, 96], [24, 27, 28, 32, 40, 48, 55, 63, 152], [29, 41, 49, 54, 61, 146], [26, 38, 41, 54, 58, 61, 98, 149], [27, 40, 48, 96, 148], [52, 63], [48, 55, 63], [57, 58], [26, 54, 57, 58, 98], [49, 54, 61], [26, 54, 57, 61, 98], [24, 48, 52, 63, 96], [51, 52]]
def lowCerts : List (List Nat) := [[49, 53], [55, 59]]

def covered (w r : Nat) : Bool := rowTable.any (fun x => x.1 == r && w <= x.2.1)

def checkOdd (s : Spec) (c : OddCertificate) : Bool :=
  (c.1 == 1 || c.1 == 2) && c.2.all (fun x => covered 60 x.1) && (List.range 60).all (fun j => (c.2.map (fun x => x.2 * tableRow x.1 j)).sum == c.1 * targetCoeff s j)
def checkEven (w : Nat) (s : Spec) (c : List Nat) : Bool :=
  c.all (covered w) && (List.range w).all (fun j => (c.map (fun r => tableRow r j)).sum % 2 == targetCoeff s j % 2)

def checkOddAll : Bool := let ss := homSpecs dOddForms; ss.length == oddCerts.length && (ss.zip oddCerts).all (fun z => checkOdd z.1 z.2)
def checkEvenAll : Bool := let ss := homSpecs dEvenForms; ss.length == evenCerts.length && (ss.zip evenCerts).all (fun z => checkEven 60 z.1 z.2)
def checkLowAll : Bool := lowSpecs.length == lowCerts.length && (lowSpecs.zip lowCerts).all (fun z => checkEven 130 z.1 z.2)

theorem oddLocalRows : checkOddAll = true := by decide
theorem evenLocalRows : checkEvenAll = true := by decide
theorem twoPartRows : checkLowAll = true := by decide

#print axioms basisTableExact
#print axioms rowExact0
#print axioms rowExact33
#print axioms paritySums
#print axioms unitMinor
#print axioms oddLocalRows
#print axioms evenLocalRows
#print axioms twoPartRows
end GTFour19

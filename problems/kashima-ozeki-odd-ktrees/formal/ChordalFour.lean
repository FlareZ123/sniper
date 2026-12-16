import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ChordalFour
abbrev State := List Nat
-- A signature for one boundary vertex is a 3-bit mask omitting its own color.
-- An edge signature consists of two such masks, first in the high 3 bits.
def expand (s omitted : Nat) : Nat :=
  s % (2^omitted) + (s / (2^omitted)) * (2^(omitted+1))
def compress (s omitted : Nat) : Nat :=
  s % (2^omitted) + (s / (2^(omitted+1))) * (2^omitted)
def first (s : Nat) := expand (s/8) 0
def second (s : Nat) := expand (s%8) 1
def encode (a b : Nat) := compress a 0 * 8 + compress b 1
def ren (s : Nat) (p : List Nat) : Nat :=
  (List.range 4).foldl (fun a i => if s.testBit i then a+2^(p[i]!) else a) 0
def edgePerm (a x : Nat) : List Nat :=
  [a,x] ++ (List.range 4).filter (fun j => j != a && j != x)
def vertexPerm (x : Nat) : List Nat :=
  [x] ++ (List.range 4).filter (· != x)
def plus (s t : State) : State :=
  s.flatMap fun i => t.map fun j => Nat.xor i j
def vbPoint (i j x : Nat) : List Nat :=
  let p := edgePerm 0 x
  let r := vertexPerm x
  if Nat.xor 1 (Nat.xor (ren (second i) p) (ren (expand j 0) r)) != 0 then
    [compress (Nat.xor (ren (first i) p) (2^x)) 0]
  else []
def vb (s t : State) : State :=
  s.flatMap fun i => t.flatMap fun j => [1,2,3].flatMap (vbPoint i j)
def ebPoint (i j k x : Nat) : List Nat :=
  let p := edgePerm 0 x
  let q := edgePerm 1 x
  let r := vertexPerm x
  if Nat.xor 3 (Nat.xor (ren (second i) p) (Nat.xor (ren (second j) q) (ren (expand k 0) r))) != 0 then
    [encode (Nat.xor (ren (first i) p) (2^x)) (Nat.xor (ren (first j) q) (2^x))]
  else []
def eb (s t u : State) : State :=
  s.flatMap fun i => t.flatMap fun j => u.flatMap fun k => [2,3].flatMap (ebPoint i j k)
def sub (s t : State) : Bool := s.all t.contains
def covered (catalog : List State) (s : State) : Bool := catalog.any (fun t => sub t s)
def vertexGood (s : State) : Bool := s.any (· != 0)
def edgeGood (s : State) : Bool := s.any (fun i => first i != 2 && second i != 1)
def E : List State := [
  [0],
  [18, 36],
  [16, 21, 22, 32, 35, 38],
  [19, 22, 37, 38],
  [17, 20, 23, 33, 34, 39],
  [6, 24, 30, 40, 46, 48],
  [2, 4, 28, 42, 50, 52],
  [26, 44, 50, 52],
  [2, 4, 7, 49, 50, 52],
  [3, 5, 27, 29, 30, 43, 45, 46, 51, 53],
  [24, 27, 29, 30, 40, 43, 45, 46, 51, 53],
  [3, 5, 6, 48, 51, 53],
  [3, 5, 6, 27, 29, 30, 43, 45, 46, 54],
  [30, 46, 51, 53, 54],
  [24, 27, 29, 40, 43, 45, 48, 51, 53, 54],
  [1, 25, 26, 28, 31, 41, 42, 44, 47, 55],
  [1, 7, 25, 26, 31, 41, 44, 47, 49, 55],
  [1, 2, 4, 50, 52, 55],
  [28, 31, 42, 47, 49, 50, 52, 55],
  [14, 16, 22, 32, 38, 56],
  [10, 12, 20, 34, 58, 60],
  [8, 16, 22, 32, 38, 62],
  [8, 11, 13, 19, 21, 35, 37, 59, 61, 62],
  [14, 21, 22, 35, 38, 59, 61, 62],
  [8, 11, 13, 14, 19, 37, 56, 59, 61, 62],
  [15, 23, 39, 57, 58, 60, 63]
]
def V : List State := [
  [0],
  [1, 2, 4],
  [3, 5, 6]
]
def VN : List State := [
  [1, 2, 4],
  [3, 5, 6]
]

-- Witness-state tables derived by the independent Python search. Every row below
-- is checked against the actual transition formulas, not trusted as an axiom.
def eeWitness : List (List Nat) := [
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25],
  [1, 0, 8, 17, 11, 20, 19, 21, 2, 25, 25, 4, 1, 1, 1, 24, 22, 3, 2, 6, 5, 7, 16, 6, 15, 9],
  [2, 8, 0, 0, 8, 3, 1, 1, 1, 2, 2, 2, 2, 2, 2, 4, 1, 1, 1, 0, 6, 0, 0, 0, 5, 6],
  [3, 17, 0, 0, 8, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 0, 6, 0, 0, 0, 0, 6],
  [4, 11, 8, 8, 0, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 7, 0, 6, 6, 6, 6, 0],
  [5, 20, 3, 2, 1, 0, 6, 6, 6, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 19, 1, 19, 2, 2, 2, 1],
  [6, 19, 1, 1, 2, 6, 0, 0, 0, 6, 6, 7, 6, 6, 6, 0, 5, 0, 0, 1, 19, 1, 4, 1, 1, 2],
  [7, 21, 1, 1, 2, 6, 0, 0, 0, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 1, 19, 1, 1, 1, 1, 2],
  [8, 2, 1, 1, 2, 6, 0, 0, 0, 6, 6, 8, 6, 6, 6, 5, 0, 0, 0, 1, 3, 1, 1, 1, 4, 2],
  [9, 25, 2, 2, 1, 0, 6, 6, 6, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 2, 1, 2, 2, 2, 2, 1],
  [10, 25, 2, 2, 1, 0, 6, 6, 6, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 2, 1, 2, 2, 2, 2, 1],
  [11, 4, 2, 2, 1, 0, 7, 6, 8, 0, 0, 0, 0, 0, 0, 6, 6, 8, 6, 2, 1, 2, 2, 2, 2, 1],
  [12, 1, 2, 2, 1, 0, 6, 6, 6, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 2, 1, 2, 2, 2, 2, 1],
  [13, 1, 2, 2, 1, 0, 6, 6, 6, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 2, 1, 2, 2, 2, 2, 1],
  [14, 1, 2, 2, 1, 0, 6, 6, 6, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 2, 1, 2, 2, 2, 2, 1],
  [15, 24, 4, 1, 2, 6, 0, 0, 5, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 1, 2, 1, 1, 1, 1, 2],
  [16, 22, 1, 1, 2, 6, 5, 0, 0, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 4, 2, 1, 1, 1, 1, 2],
  [17, 3, 1, 1, 2, 6, 0, 0, 0, 6, 6, 8, 6, 6, 6, 0, 0, 0, 0, 1, 2, 1, 1, 1, 1, 2],
  [18, 2, 1, 1, 2, 6, 0, 0, 0, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 1, 2, 1, 1, 1, 1, 2],
  [19, 6, 0, 0, 7, 19, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 4, 1, 1, 0, 6, 0, 5, 0, 0, 6],
  [20, 5, 6, 6, 0, 1, 19, 19, 3, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 6, 0, 6, 6, 6, 6, 0],
  [21, 7, 0, 0, 6, 19, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 0, 6, 0, 0, 0, 0, 6],
  [22, 16, 0, 0, 6, 2, 4, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 5, 6, 0, 0, 0, 0, 6],
  [23, 6, 0, 0, 6, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 0, 6, 0, 0, 0, 0, 6],
  [24, 15, 5, 0, 6, 2, 1, 1, 4, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 0, 6, 0, 0, 0, 0, 6],
  [25, 9, 6, 6, 0, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 6, 0, 6, 6, 6, 6, 0]
]
def ebWitness : List (List Nat) := [
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [7, 7, 7, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 18, 18, 18, 7, 7, 7, 7, 7, 7, 7, 7, 7, 18, 18, 18, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [7, 7, 7, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 18, 18, 18, 7, 7, 7, 7, 7, 7, 7, 7, 7, 18, 18, 18, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [7, 7, 7, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 18, 18, 18, 7, 7, 7, 7, 7, 7, 7, 7, 7, 18, 18, 18, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [7, 7, 7, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 7, 7, 7, 7, 7, 7, 18, 18, 18, 18, 18, 18, 7, 7, 7, 7, 7, 7, 7, 7, 7, 18, 18, 18, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [20, 20, 20, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 24, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [20, 20, 20, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [20, 20, 20, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 25, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2],
  [20, 20, 20, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [20, 20, 20, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 23, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 20, 20, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2],
  [6, 6, 6, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0],
  [6, 6, 6, 12, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [6, 6, 6, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [6, 6, 6, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [6, 6, 6, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0],
  [6, 6, 6, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [6, 6, 6, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 6, 6, 6, 6, 6, 6, 16, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
]
def vbWitness : List (List Nat) := [
  [0, 0, 0],
  [1, 1, 1],
  [1, 1, 1],
  [1, 1, 1],
  [1, 1, 1],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [0, 0, 0],
  [1, 1, 1],
  [1, 1, 1],
  [1, 1, 1],
  [1, 1, 1],
  [1, 1, 1],
  [1, 1, 1],
  [1, 1, 1]
]
def vvWitness : List (List Nat) := [
  [0, 1, 0],
  [1, 0, 1]
]

def checkEE (i : Nat) : Bool :=
  (List.range E.length).all fun j => sub E[eeWitness[i]![j]!]! (plus E[i]! E[j]!)
def checkEB (i : Nat) : Bool :=
  (List.range E.length).all fun j => (List.range V.length).all fun k =>
    sub E[ebWitness[i]![j*V.length+k]!]! (eb E[i]! E[j]! V[k]!)
def checkVB (i : Nat) : Bool :=
  (List.range V.length).all fun j => sub VN[vbWitness[i]![j]!]! (vb E[i]! V[j]!)
def checkVV (i : Nat) : Bool :=
  (List.range V.length).all fun j => sub VN[vvWitness[i]![j]!]! (plus VN[i]! V[j]!)
theorem checkEE0 : checkEE 0 = true := by decide
theorem checkEE1 : checkEE 1 = true := by decide
theorem checkEE2 : checkEE 2 = true := by decide
theorem checkEE3 : checkEE 3 = true := by decide
theorem checkEE4 : checkEE 4 = true := by decide
theorem checkEE5 : checkEE 5 = true := by decide
theorem checkEE6 : checkEE 6 = true := by decide
theorem checkEE7 : checkEE 7 = true := by decide
theorem checkEE8 : checkEE 8 = true := by decide
theorem checkEE9 : checkEE 9 = true := by decide
theorem checkEE10 : checkEE 10 = true := by decide
theorem checkEE11 : checkEE 11 = true := by decide
theorem checkEE12 : checkEE 12 = true := by decide
theorem checkEE13 : checkEE 13 = true := by decide
theorem checkEE14 : checkEE 14 = true := by decide
theorem checkEE15 : checkEE 15 = true := by decide
theorem checkEE16 : checkEE 16 = true := by decide
theorem checkEE17 : checkEE 17 = true := by decide
theorem checkEE18 : checkEE 18 = true := by decide
theorem checkEE19 : checkEE 19 = true := by decide
theorem checkEE20 : checkEE 20 = true := by decide
theorem checkEE21 : checkEE 21 = true := by decide
theorem checkEE22 : checkEE 22 = true := by decide
theorem checkEE23 : checkEE 23 = true := by decide
theorem checkEE24 : checkEE 24 = true := by decide
theorem checkEE25 : checkEE 25 = true := by decide
theorem allEE (i : Nat) (h : i < 26) : checkEE i = true := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨ i = 24 ∨ i = 25 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact checkEE0
  · exact checkEE1
  · exact checkEE2
  · exact checkEE3
  · exact checkEE4
  · exact checkEE5
  · exact checkEE6
  · exact checkEE7
  · exact checkEE8
  · exact checkEE9
  · exact checkEE10
  · exact checkEE11
  · exact checkEE12
  · exact checkEE13
  · exact checkEE14
  · exact checkEE15
  · exact checkEE16
  · exact checkEE17
  · exact checkEE18
  · exact checkEE19
  · exact checkEE20
  · exact checkEE21
  · exact checkEE22
  · exact checkEE23
  · exact checkEE24
  · exact checkEE25
theorem checkEB0 : checkEB 0 = true := by decide
theorem checkEB1 : checkEB 1 = true := by decide
theorem checkEB2 : checkEB 2 = true := by decide
theorem checkEB3 : checkEB 3 = true := by decide
theorem checkEB4 : checkEB 4 = true := by decide
theorem checkEB5 : checkEB 5 = true := by decide
theorem checkEB6 : checkEB 6 = true := by decide
theorem checkEB7 : checkEB 7 = true := by decide
theorem checkEB8 : checkEB 8 = true := by decide
theorem checkEB9 : checkEB 9 = true := by decide
theorem checkEB10 : checkEB 10 = true := by decide
theorem checkEB11 : checkEB 11 = true := by decide
theorem checkEB12 : checkEB 12 = true := by decide
theorem checkEB13 : checkEB 13 = true := by decide
theorem checkEB14 : checkEB 14 = true := by decide
theorem checkEB15 : checkEB 15 = true := by decide
theorem checkEB16 : checkEB 16 = true := by decide
theorem checkEB17 : checkEB 17 = true := by decide
theorem checkEB18 : checkEB 18 = true := by decide
theorem checkEB19 : checkEB 19 = true := by decide
theorem checkEB20 : checkEB 20 = true := by decide
theorem checkEB21 : checkEB 21 = true := by decide
theorem checkEB22 : checkEB 22 = true := by decide
theorem checkEB23 : checkEB 23 = true := by decide
theorem checkEB24 : checkEB 24 = true := by decide
theorem checkEB25 : checkEB 25 = true := by decide
theorem allEB (i : Nat) (h : i < 26) : checkEB i = true := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨ i = 24 ∨ i = 25 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact checkEB0
  · exact checkEB1
  · exact checkEB2
  · exact checkEB3
  · exact checkEB4
  · exact checkEB5
  · exact checkEB6
  · exact checkEB7
  · exact checkEB8
  · exact checkEB9
  · exact checkEB10
  · exact checkEB11
  · exact checkEB12
  · exact checkEB13
  · exact checkEB14
  · exact checkEB15
  · exact checkEB16
  · exact checkEB17
  · exact checkEB18
  · exact checkEB19
  · exact checkEB20
  · exact checkEB21
  · exact checkEB22
  · exact checkEB23
  · exact checkEB24
  · exact checkEB25
theorem checkVB0 : checkVB 0 = true := by decide
theorem checkVB1 : checkVB 1 = true := by decide
theorem checkVB2 : checkVB 2 = true := by decide
theorem checkVB3 : checkVB 3 = true := by decide
theorem checkVB4 : checkVB 4 = true := by decide
theorem checkVB5 : checkVB 5 = true := by decide
theorem checkVB6 : checkVB 6 = true := by decide
theorem checkVB7 : checkVB 7 = true := by decide
theorem checkVB8 : checkVB 8 = true := by decide
theorem checkVB9 : checkVB 9 = true := by decide
theorem checkVB10 : checkVB 10 = true := by decide
theorem checkVB11 : checkVB 11 = true := by decide
theorem checkVB12 : checkVB 12 = true := by decide
theorem checkVB13 : checkVB 13 = true := by decide
theorem checkVB14 : checkVB 14 = true := by decide
theorem checkVB15 : checkVB 15 = true := by decide
theorem checkVB16 : checkVB 16 = true := by decide
theorem checkVB17 : checkVB 17 = true := by decide
theorem checkVB18 : checkVB 18 = true := by decide
theorem checkVB19 : checkVB 19 = true := by decide
theorem checkVB20 : checkVB 20 = true := by decide
theorem checkVB21 : checkVB 21 = true := by decide
theorem checkVB22 : checkVB 22 = true := by decide
theorem checkVB23 : checkVB 23 = true := by decide
theorem checkVB24 : checkVB 24 = true := by decide
theorem checkVB25 : checkVB 25 = true := by decide
theorem allVB (i : Nat) (h : i < 26) : checkVB i = true := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨ i = 24 ∨ i = 25 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact checkVB0
  · exact checkVB1
  · exact checkVB2
  · exact checkVB3
  · exact checkVB4
  · exact checkVB5
  · exact checkVB6
  · exact checkVB7
  · exact checkVB8
  · exact checkVB9
  · exact checkVB10
  · exact checkVB11
  · exact checkVB12
  · exact checkVB13
  · exact checkVB14
  · exact checkVB15
  · exact checkVB16
  · exact checkVB17
  · exact checkVB18
  · exact checkVB19
  · exact checkVB20
  · exact checkVB21
  · exact checkVB22
  · exact checkVB23
  · exact checkVB24
  · exact checkVB25
theorem checkVV0 : checkVV 0 = true := by decide
theorem checkVV1 : checkVV 1 = true := by decide
theorem allVV (i : Nat) (h : i < 2) : checkVV i = true := by
  have hi : i = 0 ∨ i = 1 := by omega
  rcases hi with rfl | rfl
  · exact checkVV0
  · exact checkVV1
theorem edgeCatalogGood : E.all edgeGood = true := by decide
theorem nonemptyVertexCatalogGood : VN.all vertexGood = true := by decide
theorem baseEdge : E.contains [0] = true := by decide
theorem baseVertex : V.contains [0] = true := by decide
theorem vnInV : VN.all V.contains = true := by decide
#print axioms allEE
#print axioms allEB
#print axioms allVB
#print axioms allVV
#print axioms edgeCatalogGood
#print axioms nonemptyVertexCatalogGood
end ChordalFour

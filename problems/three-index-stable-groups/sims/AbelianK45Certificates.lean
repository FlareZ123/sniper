import Std

/-! Literal finite abelian packing certificates for k=4 and k=5.
The analytic normalization and subgroup/duality arguments are in the manuscript. -/
namespace AbelianK45

def op : List Nat -> Nat -> Nat -> Bool -> Nat
  | [], _, _, _ => 0
  | d :: ds, x, y, sub =>
    let a := x % d
    let b := y % d
    ((if sub then a+d-b else a+b) % d) + d * op ds (x/d) (y/d) sub

def order (ds : List Nat) : Nat := ds.foldl (· * ·) 1

def valid (ds : List Nat) (a : List Nat) : Bool :=
  a.all (fun x => x < order ds) && a.eraseDups.length == a.length

def diff (ds a : List Nat) : List Nat :=
  (a.flatMap (fun x => a.map (fun y => op ds x y true))).eraseDups

def compatible (ds d : List Nat) (x : Nat) (b : List Nat) : Bool :=
  b.all (fun y => !(d.contains (op ds x y true)))

def dominating (ds d b : List Nat) : Bool :=
  (List.range (order ds)).all (fun x => b.any (fun y => d.contains (op ds x y true)))

def maximal (ds a b : List Nat) : Bool :=
  let d := diff ds a
  b.all (fun x => b.all (fun y => x == y || !(d.contains (op ds x y true)))) &&
  dominating ds d b

def witness (k : Nat) (ds a b c : List Nat) : Bool :=
  a.length == k && valid ds a && valid ds b && valid ds c &&
  b.length != c.length && maximal ds a b && maximal ds a c

-- These recursions enumerate every independent subset containing 0,
-- excluding or including the next vertex; inclusion tests exact compatibility.
def hasPack (ds d : List Nat) (t : Nat) : List Nat -> List Nat -> Bool
  | [], b => b.length >= t
  | x :: xs, b =>
    if b.length >= t then true else
      (compatible ds d x b && hasPack ds d t xs (x :: b)) || hasPack ds d t xs b

def allMax (ds d : List Nat) (t : Nat) : List Nat -> List Nat -> Bool
  | [], b => !(dominating ds d b) || b.length == t
  | x :: xs, b =>
    allMax ds d t xs b && (!compatible ds d x b || allMax ds d t xs (x :: b))

def noFive (ds a : List Nat) : Bool :=
  let d := diff ds a
  !(hasPack ds d 5 ((List.range (order ds)).filter (fun x => !d.contains x)) [0])

def allFour (ds a : List Nat) : Bool :=
  let d := diff ds a
  allMax ds d 4 ((List.range (order ds)).filter (fun x => !d.contains x)) [0]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w1 : witness 4 [2, 6] [0, 3, 6, 9] [10, 11] [6, 2, 4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w2 : witness 4 [2, 2, 4] [0, 15, 11, 10] [5, 3, 13, 11] [15, 12] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w3 : witness 4 [2, 8] [0, 7, 5, 6] [5, 1, 13, 9] [15, 6] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w4 : witness 4 [4, 4] [0, 15, 11, 10] [14, 12] [8, 14, 0, 6] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w5 : witness 4 [3, 6] [0, 3, 1, 13] [2, 13, 6] [12, 3] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w6 : witness 4 [2, 10] [0, 9, 1, 6] [2, 7] [12, 16, 14] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w7 : witness 4 [5, 5] [0, 16, 24, 7] [23, 22, 2, 12] [0, 3, 1, 2, 4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w8 : witness 4 [3, 3, 3] [0, 16, 2, 26] [8, 2, 5] [21, 15, 26, 20] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w9 : witness 4 [3, 9] [0, 16, 13, 7] [20, 25, 8, 10, 15, 0] [20, 25, 21] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w10 : witness 4 [7, 7] [0, 30, 27, 29] [9, 35, 42, 21, 5, 37, 11, 26] [7, 10, 25, 48, 14, 3, 35, 46, 31] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w11 : witness 4 [11, 11] [0, 89, 8, 45] [14, 80, 93, 47, 22, 56, 23, 75, 78, 117, 42, 9, 116, 8, 76, 57, 21, 29] [53, 87, 38, 60, 49, 120, 65, 2, 37, 73, 32, 19, 106, 7, 18, 23, 101, 59, 54] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w12 : witness 5 [3, 6] [0, 13, 9, 14, 16] [10, 16, 4] [12, 5] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w13 : witness 5 [2, 10] [0, 12, 7, 4, 18] [8, 13] [19, 8, 18, 9] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w14 : witness 5 [2, 2, 6] [0, 8, 10, 23, 9] [2, 9, 7] [11, 15] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w15 : witness 5 [2, 12] [0, 11, 21, 22, 9] [8, 4, 0] [16, 11, 10, 17] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w16 : witness 5 [5, 5] [0, 24, 18, 12, 13] [2, 9, 11, 18, 20] [18, 14, 16] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w17 : witness 5 [3, 9] [0, 14, 21, 5, 6] [21, 11] [6, 8, 7] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w18 : witness 5 [2, 14] [0, 11, 14, 7, 23] [6, 12, 4, 14] [18, 8, 21] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w19 : witness 5 [2, 2, 8] [0, 23, 20, 21, 11] [31, 7, 0] [22, 28, 4, 12] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w20 : witness 5 [2, 4, 4] [0, 6, 16, 1, 8] [5, 17, 31, 11] [25, 4, 19] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w21 : witness 5 [4, 8] [0, 11, 23, 28, 16] [1, 2, 7] [9, 27, 3, 17] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w22 : witness 5 [7, 7] [0, 36, 21, 33, 48] [8, 22, 39, 48, 46] [22, 3, 36, 27, 38, 5] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w23 : witness 5 [3, 3, 3, 3] [0, 32, 7, 20, 56] [56, 2, 3, 40, 46, 43, 37, 24, 54, 77] [50, 33, 67, 48, 7, 36, 34] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w24 : witness 5 [11, 11] [0, 1, 89, 95, 119] [106, 76, 115, 2, 56, 58, 51, 48, 41, 22, 0, 112, 98] [60, 37, 30, 58, 80, 2, 21, 100, 108, 52, 116, 89] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w25 : witness 5 [13, 13] [0, 92, 45, 146, 39] [164, 21, 127, 71, 92, 4, 1, 90, 70, 112, 154, 156, 168, 153, 29, 107, 19, 155, 56, 140, 28] [137, 12, 118, 20, 129, 117, 119, 143, 50, 116, 115, 46, 146, 101, 134, 29, 132, 58, 32, 167] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4c4 : noFive [4,4] [0,1,4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_0 : noFive [2,8] [0,2,1] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_1 : noFive [2,8] [0,2,3] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_2 : noFive [2,8] [0,2,5] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_3 : noFive [2,8] [0,2,7] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_4 : noFive [2,8] [0,2,9] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_5 : noFive [2,8] [0,2,11] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_6 : noFive [2,8] [0,2,13] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c2c8_7 : noFive [2,8] [0,2,15] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c3cube : noFive [3,3,3] [0,1,3,9] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_0 : allFour [2,2,2,4] [0, 8, 1, 2, 4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_1 : allFour [2,2,2,4] [0, 8, 9, 2, 4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_2 : allFour [2,2,2,4] [0, 8, 1, 10, 4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_3 : allFour [2,2,2,4] [0, 8, 9, 10, 4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_4 : allFour [2,2,2,4] [0, 8, 1, 2, 12] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_5 : allFour [2,2,2,4] [0, 8, 9, 2, 12] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_6 : allFour [2,2,2,4] [0, 8, 1, 10, 12] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c4e3_7 : allFour [2,2,2,4] [0, 8, 9, 10, 12] = true := by decide
#print axioms w1
#print axioms w2
#print axioms w3
#print axioms w4
#print axioms w5
#print axioms w6
#print axioms w7
#print axioms w8
#print axioms w9
#print axioms w10
#print axioms w11
#print axioms w12
#print axioms w13
#print axioms w14
#print axioms w15
#print axioms w16
#print axioms w17
#print axioms w18
#print axioms w19
#print axioms w20
#print axioms w21
#print axioms w22
#print axioms w23
#print axioms w24
#print axioms w25
#print axioms c4c4
#print axioms c2c8_0
#print axioms c2c8_1
#print axioms c2c8_2
#print axioms c2c8_3
#print axioms c2c8_4
#print axioms c2c8_5
#print axioms c2c8_6
#print axioms c2c8_7
#print axioms c3cube
#print axioms c4e3_0
#print axioms c4e3_1
#print axioms c4e3_2
#print axioms c4e3_3
#print axioms c4e3_4
#print axioms c4e3_5
#print axioms c4e3_6
#print axioms c4e3_7
end AbelianK45

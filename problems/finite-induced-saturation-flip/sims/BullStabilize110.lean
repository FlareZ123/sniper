import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace BullStabilize110

def parity (n x : Nat) : Bool :=
  (List.range n).foldl (fun a i => Bool.xor a (x.testBit i)) false
def bitRow (n : Nat) (f : Nat → Bool) : Nat :=
  (List.range n).foldl (fun a j => if f j then a + 2 ^ j else a) 0
def firstSet (n x : Nat) : Nat :=
  ((List.range n).find? fun i => x.testBit i).getD n
def decomp : Nat → List Nat → Nat → Nat × Bool × Bool
| 0, _, diag => (0, diag != 0, false)
| fuel+1, rows, diag =>
  let n := rows.length
  let k := ((List.range n).find? fun i => rows.getD i 0 != 0).getD n
  if k == n then (0, diag != 0, false) else
    let l := firstSet n (rows.getD k 0)
    let keep := (List.range n).filter fun i => i != k && i != l
    let reducedRows := keep.map fun i =>
      let x := (rows.getD i 0).testBit l
      let y := (rows.getD i 0).testBit k
      let row := Nat.xor (Nat.xor (rows.getD i 0) (if x then rows.getD k 0 else 0))
        (if y then rows.getD l 0 else 0)
      bitRow keep.length fun j => row.testBit (keep.getD j n)
    let reducedDiag := bitRow keep.length fun j =>
      let i := keep.getD j n
      let x := (rows.getD i 0).testBit l
      let y := (rows.getD i 0).testBit k
      Bool.xor (Bool.xor (Bool.xor (diag.testBit i) (x && diag.testBit k)) (y && diag.testBit l)) (x && y)
    let (r, e, a) := decomp fuel reducedRows reducedDiag
    (r+2, e, Bool.xor a (diag.testBit k && diag.testBit l))
def kernelCount (rows : List Nat) : Nat :=
  2 ^ (rows.length - (decomp rows.length rows 0).1)
def signedGauss (rows : List Nat) (diag : Nat) : Int :=
  let (r,e,a) := decomp rows.length rows diag
  if e then 0 else if a then -(Int.ofNat (2 ^ (rows.length - r/2)))
  else Int.ofNat (2 ^ (rows.length - r/2))
def qval (rows : List Nat) (diag x : Nat) : Bool :=
  (List.range rows.length).foldl (fun a i =>
    if x.testBit i then
      Bool.xor a (Bool.xor (diag.testBit i)
        (parity rows.length (Nat.land (Nat.land x (rows.getD i 0)) (2 ^ i - 1))))
    else a) false
def toggle (rows : List Nat) (i j : Nat) : List Nat :=
  (List.range rows.length).map fun k =>
    Nat.xor (rows.getD k 0) (if k == i then 2 ^ j else if k == j then 2 ^ i else 0)
def affineRows (rows : List Nat) : List Nat :=
  (List.range (rows.length-1)).map fun i => bitRow (rows.length-1) fun j =>
    Bool.xor ((rows.getD (i+1) 0).testBit (j+1))
      (Bool.xor ((rows.getD (i+1) 0).testBit 0) ((rows.getD (j+1) 0).testBit 0))
def affineDiag (rows : List Nat) : Nat :=
  bitRow (rows.length-1) fun i => (rows.getD (i+1) 0).testBit 0
def stats (affine : Bool) (rows : List Nat) : Nat × Int × Nat × Nat :=
  let mat := if affine then affineRows rows else rows
  let diag := if affine then affineDiag rows else 2 ^ rows.length - 1
  (kernelCount mat, signedGauss mat diag,
    rows.foldl (fun c row => max c (rows.count row)) 0, rows.count 0)
def triple (affine : Bool) (rows : List Nat) (a b c d : Nat) :=
  (stats affine rows, stats affine (toggle rows a b), stats affine (toggle rows c d))
def graphOk (rows : List Nat) : Bool :=
  (List.range rows.length).all fun i =>
    !(rows.getD i 0 |>.testBit i) &&
      (List.range rows.length).all fun j =>
        ((rows.getD i 0).testBit j == (rows.getD j 0).testBit i)
def witnessOk (rows : List Nat) (a b c d : Nat) : Bool :=
  graphOk rows && !(a == b) && !(c == d) &&
    !((rows.getD a 0).testBit b) && ((rows.getD c 0).testBit d)
theorem neutral2 :
  witnessOk [30,45,11,7,1,2] 0 5 0 1 = true ∧
  triple false [30,45,11,7,1,2] 0 5 0 1 = ((1,8,1,0),(1,-8,1,0),(1,-8,1,0)) := by decide
theorem neutral3 :
  witnessOk [62,93,27,23,15,1,2] 0 6 0 1 = true ∧
  triple true [62,93,27,23,15,1,2] 0 6 0 1 = ((1,8,1,0),(4,0,1,0),(1,-8,1,0)) := by decide
theorem neutral4 :
  witnessOk [126,189,59,55,47,31,1,2] 2 6 0 1 = true ∧
  triple false [126,189,59,55,47,31,1,2] 2 6 0 1 = ((1,16,1,0),(4,32,1,0),(1,-16,1,0)) := by decide
theorem neutral5 :
  witnessOk [254,381,123,119,111,95,63,1,2] 0 8 0 2 = true ∧
  triple false [254,381,123,119,111,95,63,1,2] 0 8 0 2 = ((2,0,1,0),(2,32,1,0),(2,32,1,0)) := by decide
theorem leaf2 :
  witnessOk [30,37,3,17,9,2] 1 3 1 2 = true ∧
  triple false [30,37,3,17,9,2] 1 3 1 2 = ((1,8,1,0),(1,-8,1,0),(1,-8,1,0)) := by decide
theorem leaf3 :
  witnessOk [62,69,3,49,41,25,2] 1 3 1 2 = true ∧
  triple true [62,69,3,49,41,25,2] 1 3 1 2 = ((1,8,1,0),(4,0,1,0),(4,0,1,0)) := by decide
theorem leaf4 :
  witnessOk [126,133,3,113,105,89,57,2] 2 3 1 7 = true ∧
  triple false [126,133,3,113,105,89,57,2] 2 3 1 7 = ((1,16,1,0),(4,32,1,0),(4,0,1,1)) := by decide
theorem leaf5 :
  witnessOk [254,261,3,241,233,217,185,121,2] 1 3 1 2 = true ∧
  triple false [254,261,3,241,233,217,185,121,2] 1 3 1 2 = ((2,0,1,0),(2,32,1,0),(2,32,1,0)) := by decide
theorem k4Block : kernelCount [14,13,11,7] = 1 ∧
  signedGauss [14,13,11,7] 0 = -4 ∧
  signedGauss [14,13,11,7] 15 = -4 ∧
  qval [14,13,11,7] 0 15 = false ∧
  qval [14,13,11,7] 15 15 = false := by decide
theorem projectionBits (a b c : Bool) :
    Bool.xor (Bool.xor (Bool.xor a (b && false)) (c && false)) ((b && c) && false) = a := by
  cases a <;> cases b <;> cases c <;> decide
theorem affineProjectionBits (a b w : Bool) :
    Bool.xor (Bool.xor a b) (Bool.xor w (Bool.xor a b)) = w := by
  cases a <;> cases b <;> cases w <;> decide
#print axioms neutral2
#print axioms neutral3
#print axioms neutral4
#print axioms neutral5
#print axioms leaf2
#print axioms leaf3
#print axioms leaf4
#print axioms leaf5
#print axioms k4Block
#print axioms projectionBits
#print axioms affineProjectionBits
end BullStabilize110

import Std

namespace JointKernel5
-- k is tower height, field size 2^(2^k).  The integer labels
-- are binary coefficients in Conway's quadratic tower.
def nimMul : Nat → Nat → Nat → Nat
  | 0, a, b => a*b
  | k+1, a, b =>
    let q := 2^(2^k)
    let a0 := a % q
    let a1 := a / q
    let b0 := b % q
    let b1 := b / q
    let z := nimMul k a1 b1
    let lo := Nat.xor (nimMul k a0 b0) (nimMul k (q/2) z)
    let hi := Nat.xor (Nat.xor (nimMul k a0 b1) (nimMul k a1 b0)) z
    lo + q*hi

def basis : Array Nat := #[1,3,5,10,17,34,119,238,257,514,1799,3598,6425,14135,20303,34181]
def gram (x y : Nat) : Bool := (nimMul 4 32768 (nimMul 4 x y)).testBit 15

def orthCheck : Bool := (List.range 16).all fun j =>
  ((basis[j]! / 2^j) == 1) && (List.range 16).all (fun k => gram basis[j]! basis[k]! == (j == k))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem orthCheck_true : orthCheck = true := by decide +kernel

-- Explicit masks for the linear maps d |-> bit_i(c_16*v_j*d).
def masks : Array (Array Nat) := #[
  #[26112,47872,30464,39168,13568,6656,51968,19712,20560,41120,45232,53456,52428,17476,43690,65535],
  #[56576,26112,60928,30464,12032,13568,34304,51968,61680,20560,24672,45232,34952,52428,21845,43690],
  #[65280,21760,26112,47872,30720,39936,13568,6656,32896,49344,20560,41120,13107,4369,52428,17476],
  #[21760,43520,47872,56576,39936,58368,6656,12032,49344,16448,41120,61680,4369,8738,17476,34952],
  #[57344,28672,8192,12288,26112,47872,30464,39168,1285,2570,2827,3341,20560,41120,45232,53456],
  #[28672,36864,12288,4096,47872,56576,39168,60928,2570,3855,3341,1542,41120,61680,53456,24672],
  #[40960,61440,53248,24576,17408,34816,65280,21760,514,771,2056,3084,8224,12336,32896,49344],
  #[20480,40960,45056,53248,52224,17408,43520,65280,257,514,1028,2056,4112,8224,16448,32896],
  #[102,187,119,153,53,26,203,77,26112,47872,30464,39168,13568,6656,51968,19712]
]

def masksCheck : Bool := (List.range 9).all fun j =>
  (List.range 16).all fun k =>
    let x := nimMul 4 32768 (nimMul 4 basis[j]! (2^k))
    (List.range 16).all fun i => masks[j]![i]!.testBit k == x.testBit i

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem masksCheck_true : masksCheck = true := by decide +kernel

-- Parity by XOR folding (all values are at most 16 bits).
def parity16 (x : Nat) : Bool :=
  let x := Nat.xor x (x / 256)
  let x := Nat.xor x (x / 16)
  let x := Nat.xor x (x / 4)
  (Nat.xor x (x / 2)).testBit 0

def parityRef (x : Nat) : Bool :=
  (List.range 16).foldl (fun p j => p != x.testBit j) false

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem parity512 : (List.range 512).all (fun x => parity16 x == parityRef x) = true := by decide +kernel

def hit (b i d : Nat) : Bool := (List.range 9).all fun j =>
  !b.testBit j || parity16 (Nat.land masks[j]![i]! d) == parity16 (Nat.land masks[j]![15]! b)

def verify (b : Nat) : Bool :=
  (b < 512) && (List.range b).all (fun d => (List.range 16).all fun i => !hit b i d) &&
  (List.range 16).all (fun i => hit b i b == (i == 15))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem exception365 : verify 365 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem exception383 : verify 383 = true := by decide +kernel

#print axioms orthCheck_true
#print axioms masksCheck_true
#print axioms parity512
#print axioms exception365
#print axioms exception383
end JointKernel5

import Std

namespace ExactP3Spine72

set_option exponentiation.threshold 200000

-- All numbers are fixed-point integer enclosures with scale 2^P.
def q (P : Nat) : Nat := 2^P

def weightLo (P j : Nat) : Nat :=
  if j%2=1 then 2^(P-j) else q P / (2^j+1)

def weightHi (P j : Nat) : Nat := weightLo P j + if j%2=1 then 0 else 1

def upperIndex (P : Nat) : Nat := 2*((P+2)/4)

def ceilDeficit (P j : Nat) : Nat := 2^(P-j) - weightLo P j

def sumDeficit (P j : Nat) : Nat :=
  (List.range (upperIndex P / 2 - j/2)).foldl
    (fun s i => s + ceilDeficit P (2*(j/2+i+1))) 0

def tailLo (P j d : Nat) : Nat := 2^(P-j)-d-1

def tailHi (P j d : Nat) : Nat := 2^(P-j)-d+(upperIndex P/2-j/2)

def depth (k : Nat) : Nat := 3 * 2^(k-1)-2

def cutoff (k : Nat) : Nat := depth k+3+(Nat.log2 k+2)/2

def precision (k : Nat) : Nat := 2*cutoff k+80

def spineBits (k : Nat) : List Nat :=
  ((List.range (k-2)).flatMap (fun i => [depth (i+2)-1, depth (i+2)])) ++ [depth k-1]

def left (k : Nat) : Nat :=
  ((spineBits k).foldl (fun s j => s+weightHi (precision k) j) 0) + weightHi (precision k) (depth k)

def right (k : Nat) : Nat :=
  ((spineBits k).foldl (fun s j => s+weightLo (precision k) j) 0) +
    tailLo (precision k) (depth k) (sumDeficit (precision k) (depth k))

def cell (k : Nat) : Nat × Nat :=
  let t := (right k-left k)/4
  (left k+t, right k-t)

abbrev Node := Nat × Nat

def childNodes (P j a b rhi : Nat) (nodes : List Node) : List Node :=
  nodes.flatMap fun p =>
    [p, (p.1+weightLo P j,p.2+weightHi P j)].filter
      (fun z => z.1 < b && a < z.2+rhi)

def descend (k : Nat) : List Node × Nat :=
  let P := precision k
  let (a,b) := cell k
  (List.range (cutoff k-1)).foldl (fun (nodes,d) i =>
    let j := i+2
    let d' := if j%2=0 && j≤upperIndex P then d-ceilDeficit P j else d
    (childNodes P j a b (tailHi P j d') nodes,d')) ([(0,0)],sumDeficit P 1)

def certified (k : Nat) : Bool :=
  let P := precision k
  let K := cutoff k
  let (a,b) := cell k
  let (ns,d) := descend k
  (left k < right k) && (0<a) && (a<b) && (b<2^(P-1)) &&
  (ns.length=k) && ns.all (fun z => z.2≤a && b≤z.1+tailLo P K d) &&
  (k*2^(P-2*K)<b-a)

-- Checking the exact executable finite predicate by ordinary kernel reduction.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert2 : certified 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert3 : certified 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert4 : certified 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert5 : certified 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert6 : certified 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert7 : certified 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert8 : certified 8 = true := by decide


#print axioms cert2
#print axioms cert3
#print axioms cert4
#print axioms cert5
#print axioms cert6
#print axioms cert7
#print axioms cert8
end ExactP3Spine72

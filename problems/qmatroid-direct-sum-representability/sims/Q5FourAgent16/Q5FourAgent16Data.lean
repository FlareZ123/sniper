import Std

/- Independent finite certificate for A25's four quinary height-two pencils.
   No native_decide, sorry, external computation or mathlib is used by these theorems.
   The accompanying mathematical review proves the determinant and normalization reductions. -/
namespace Q5FourAgent16
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def digit (a i : Nat) : Nat := a / 5^i % 5
def ds (a : Nat) : List Nat := (List.range 11).map (digit a)
def getN (a : List Nat) (i : Nat) : Nat := a.getD i 0
def sum (a : List Nat) : Nat := a.foldl (· + ·) 0
def prod (a : List Nat) : Nat := a.foldl (· * ·) 1
def sub5 (a b : Nat) : Nat := (a % 5 + 5 - b % 5) % 5
def inv5 (a : Nat) : Nat := a^3 % 5
def bit (i j : Nat) : Bool := i / 2^j % 2 == 1
def fcode : Nat := 27914974
def mul (a b : Nat) : Nat :=
  let p := (List.range 21).map fun k => sum ((List.range 11).map fun i =>
    if i <= k && k-i < 11 then digit a i * digit b (k-i) else 0) % 5
  let p' := [20,19,18,17,16,15,14,13,12,11].foldl (fun w k =>
    let c := getN w k
    (List.range 21).map fun i => if i == k then 0 else
      if k-11 <= i && i < k then sub5 (getN w i) (c * digit fcode (i-(k-11))) else getN w i) p
  sum ((List.range 11).map fun i => getN p' i * 5^i)
def pow5 (a : Nat) : Nat := mul (mul (mul a a) (mul a a)) a
def polyEval (x : Nat) : Nat := (x^11 + sum ((List.range 11).map fun i => digit fcode i * x^i)) % 5

def ratios : List Nat := [5,25,12991405,30769766]
def columns : List Nat := [1, 5, 25, 125, 12991405, 47217831, 17812854, 22574426, 30769766, 41299873, 38691689, 34033838, 11746555, 42931081, 35519729, 25986538]
def dot (a b : List Nat) : Nat := sum (List.zipWith (· * ·) a b) % 5
def pivots : List Nat := [0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 12]
def free : List Nat := [7, 11, 13, 14, 15]
def basis : List (List Nat) := [[1, 4, 4, 0, 1, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0], [4, 3, 3, 0, 3, 1, 0, 0, 1, 0, 4, 1, 0, 0, 0, 0], [3, 1, 0, 4, 1, 0, 3, 0, 1, 1, 0, 0, 0, 1, 0, 0], [2, 4, 3, 1, 4, 1, 2, 0, 3, 1, 1, 0, 1, 0, 1, 0], [1, 2, 4, 3, 2, 3, 1, 0, 0, 2, 2, 0, 4, 0, 0, 1]]
def inverseRows : List (List Nat) := [[1, 0, 0, 0, 0, 1, 0, 3, 1, 0, 2], [0, 1, 0, 0, 2, 1, 4, 1, 2, 1, 3], [0, 0, 1, 0, 1, 3, 4, 1, 2, 4, 2], [0, 0, 0, 1, 4, 1, 3, 0, 3, 4, 2], [0, 0, 0, 0, 3, 1, 0, 3, 1, 2, 3], [0, 0, 0, 0, 0, 3, 1, 2, 2, 3, 2], [0, 0, 0, 0, 2, 2, 3, 4, 3, 2, 1], [0, 0, 0, 0, 2, 4, 1, 4, 2, 3, 1], [0, 0, 0, 0, 0, 3, 3, 2, 2, 2, 1], [0, 0, 0, 0, 0, 0, 3, 1, 3, 0, 2], [0, 0, 0, 0, 4, 1, 4, 2, 0, 2, 1]]
def row (j : Nat) : List Nat := columns.map (fun c => digit c j)
def col (i : Nat) : List Nat := ds (getN columns i)
def invOK : Bool := (List.range 11).all fun i => (List.range 11).all fun j =>
  dot (inverseRows.getD i []) (col (getN pivots j)) == (if i == j then 1 else 0)
def kernelOK : Bool := (List.range 5).all fun i =>
  let b := basis.getD i []
  (List.range 11).all (fun j => dot (row j) b == 0) &&
  (List.range 5).all (fun j => getN b (getN free j) == (if i == j then 1 else 0))

def denNums : List (Nat × Nat) := [(1,5),(1,25),(176,34),(9384,4715)]

def tuples : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range 5).flatMap (fun x => (tuples n).map (fun l => x :: l))
def projective (n : Nat) : List (List Nat) :=
  (List.range n).flatMap fun i => (tuples (n-i-1)).map fun l => List.replicate i 0 ++ [1] ++ l
def tensor (c : List Nat) : List Nat := (List.range 16).map fun i =>
  dot c (basis.map (fun b => getN b i))
def points : List (Nat × Nat) := [(1,0),(1,1),(1,2),(1,3),(1,4),(0,1)]
def sliceEntry (t : List Nat) (i j k l : Nat) (u v : Nat × Nat) (e d : Nat) : Nat :=
  let b := e*2^k+d*2^l
  (u.1*v.1*getN t b + u.2*v.1*getN t (b+2^i) + u.1*v.2*getN t (b+2^j) + u.2*v.2*getN t (b+2^i+2^j)) % 5
def sliceOK (t : List Nat) (i j uIndex : Nat) : Bool :=
  let rest := (List.range 4).filter (fun k => k != i && k != j)
  let k := getN rest 0
  let l := getN rest 1
  let u := points.getD uIndex (0,0)
  i < 4 && j < 4 && i != j && uIndex < 6 && points.all fun v =>
    let a := sliceEntry t i j k l u v 0 0
    let b := sliceEntry t i j k l u v 0 1
    let c := sliceEntry t i j k l u v 1 0
    let d := sliceEntry t i j k l u v 1 1
    sub5 (a*d) (b*c) != 0

def normalize (t : List Nat) (mask : Nat) : List Nat :=
  let d := (List.range 16).map (fun i => getN t (mask ^^^ i) * inv5 (getN t mask) % 5)
  (List.range 16).map fun i => sum (((List.range 16).filter (fun j => i &&& j == j)).map fun j =>
    getN d j * prod (((List.range 4).filter (fun k => bit (i ^^^ j) k)).map (fun k => sub5 0 (getN d (2^k))))) % 5

def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def pairMinor (z : List Nat) (e : Nat) : Nat :=
  let (i,j) := pairs.getD e (0,0)
  getN z (2^i+2^j)
def reach (tree : List Nat) (old : List Nat) : List Nat :=
  old ++ (tree.flatMap fun e => let (i,j) := pairs.getD e (0,0)
    (if old.contains i then [j] else []) ++ (if old.contains j then [i] else []))
def treeOK (z tree : List Nat) : Bool :=
  tree.length == 3 && tree.all (fun e => e < 6 && pairMinor z e != 0) &&
  (List.range 4).all (fun i => (reach tree (reach tree (reach tree [0]))).contains i)
def opts (z tree : List Nat) (e : Nat) : List (Nat × Nat) :=
  let target := sub5 0 (pairMinor z e)
  if tree.contains e then [(1,target)] else
    (List.range 5).flatMap fun x => ((List.range 5).filter (fun y => x*y%5 == target)).map (fun y => (x,y))
def matrices (z tree : List Nat) : List (List (Nat × Nat)) :=
  (List.range 6).foldl (fun acc e => acc.flatMap (fun m => (opts z tree e).map (fun p => m ++ [p]))) [[]]
def mat (a : List (Nat × Nat)) (i j : Nat) : Nat :=
  if i == j then 0 else if i < j then
    (a.getD (if i == 0 then j-1 else if i == 1 then j+1 else 5) (0,0)).1
  else (a.getD (if j == 0 then i-1 else if j == 1 then i+1 else 5) (0,0)).2
def triple (a : List (Nat × Nat)) (i j k : Nat) : Nat :=
  (mat a i j * mat a j k * mat a k i + mat a i k * mat a k j * mat a j i) % 5
def full (a : List (Nat × Nat)) : Nat :=
  let p := fun i j k l => mat a i j * mat a j k * mat a k l * mat a l i
  let pair := fun i j => mat a i j * mat a j i
  sub5 (pair 0 1 * pair 2 3 + pair 0 2 * pair 1 3 + pair 0 3 * pair 1 2)
    (p 0 1 2 3 + p 0 1 3 2 + p 0 2 1 3 + p 0 2 3 1 + p 0 3 1 2 + p 0 3 2 1)
def agrees (z : List Nat) (a : List (Nat × Nat)) : Bool :=
  triple a 0 1 2 == getN z 7 && triple a 0 1 3 == getN z 11 &&
  triple a 0 2 3 == getN z 13 && triple a 1 2 3 == getN z 14 && full a == getN z 15
def residualOK (t : List Nat) (mask : Nat) (tree : List Nat) : Bool :=
  let z := normalize t mask
  mask < 16 && getN t mask != 0 && treeOK z tree && (matrices z tree).all (fun a => !agrees z a)
def check (c cert : List Nat) : Bool :=
  let t := tensor c
  if getN cert 0 == 0 then sliceOK t (getN cert 1) (getN cert 2) (getN cert 3)
  else getN cert 0 == 1 && residualOK t (getN cert 1) (cert.drop 2)
def decodeCert (x : Nat) : List Nat :=
  if x < 96 then [0,x/24,x/6%4,x%6]
  else let y := x-96; [1,y/216,y/36%6,y/6%6,y%6]
def decodeCerts (xs : List Nat) : List (List Nat) := xs.map decodeCert
def cert0 : List (List Nat) := decodeCerts [72, 6, 6, 7, 10, 6, 6, 10, 72, 8, 10, 72, 8, 8, 25, 7, 10, 7, 7, 72, 6, 11, 72, 6, 8, 26, 6, 24, 6, 7, 7, 6]
def cert1 : List (List Nat) := decodeCerts [9, 10, 6, 7, 10, 8, 104, 7, 72, 7, 8, 7, 6, 25, 10, 111, 9, 9, 24, 7, 7, 9, 27, 8, 8, 24, 6, 6, 53, 6, 28, 72]
def cert2 : List (List Nat) := decodeCerts [11, 8, 6, 8, 6, 11, 320, 6, 9, 6, 9, 24, 6, 7, 7, 28, 7, 75, 11, 10, 10, 25, 6, 6, 7, 6, 6, 10, 9, 11, 6, 6]
def cert3 : List (List Nat) := decodeCerts [7, 9, 7, 10, 25, 11, 8, 6, 73, 6, 9, 7, 6, 7, 8, 11, 7, 7, 53, 24, 24, 6, 6, 9, 6, 9, 9, 49, 6, 50, 11, 6]
def cert4 : List (List Nat) := decodeCerts [8, 8, 9, 26, 6, 7, 9, 7, 6, 6, 9, 7, 6, 6, 197, 8, 11, 7, 8, 6, 9, 11, 11, 6, 11, 7, 6, 10, 10, 24, 8, 10]
def cert5 : List (List Nat) := decodeCerts [9, 24, 6, 24, 11, 10, 8, 7, 6, 9, 7, 8, 11, 8, 11, 9, 8, 7, 7, 9, 8, 6, 8, 6, 8, 6, 9, 7, 7, 7, 11, 7]
def cert6 : List (List Nat) := decodeCerts [25, 6, 6, 8, 9, 27, 10, 25, 8, 10, 24, 24, 24, 7, 6, 9, 76, 9, 11, 11, 9, 29, 6, 6, 6, 10, 8, 7, 11, 8, 7, 7]
def cert7 : List (List Nat) := decodeCerts [6, 10, 8, 8, 9, 9, 9, 10, 10, 147, 8, 7, 6, 10, 9, 10, 10, 9, 48, 9, 24, 9, 7, 7, 8, 6, 49, 10, 6, 8, 6, 6]
def cert8 : List (List Nat) := decodeCerts [7, 28, 24, 51, 6, 6, 6, 6, 8, 9, 8, 6, 8, 6, 6, 8, 10, 6, 8, 8, 8, 6, 7, 6, 8, 6, 10, 76, 6, 8, 7, 8]
def cert9 : List (List Nat) := decodeCerts [6, 24, 7, 8, 6, 26, 10, 8, 6, 11, 7, 7, 9, 9, 8, 24, 9, 6, 9, 147, 11, 28, 8, 10, 9, 6, 6, 11, 8, 6, 147, 10]
def cert10 : List (List Nat) := decodeCerts [6, 28, 8, 9, 6, 9, 7, 322, 6, 8, 6, 9, 6, 9, 9, 6, 7, 7, 6, 9, 7, 10, 6, 7, 6, 7, 7, 10, 8, 24, 52, 25]
def cert11 : List (List Nat) := decodeCerts [10, 6, 6, 25, 10, 6, 52, 7, 8, 6, 7, 7, 147, 6, 10, 8, 7, 6, 7, 320, 106, 6, 7, 48, 8, 6, 11, 8, 7, 26, 7, 7]
def cert12 : List (List Nat) := decodeCerts [6, 10, 6, 8, 6, 27, 6, 7, 24, 7, 10, 8, 7, 7, 9, 8, 11, 24, 6, 10, 11, 7, 8, 6, 8, 24, 11, 6, 8, 10, 10, 6]
def cert13 : List (List Nat) := decodeCerts [7, 8, 9, 6, 7, 11, 6, 6, 8, 9, 9, 10, 8, 7, 27, 9, 8, 6, 6, 7, 6, 6, 6, 6, 29, 6, 8, 8, 7, 6, 11, 10]
def cert14 : List (List Nat) := decodeCerts [9, 6, 8, 8, 7, 364, 10, 9, 7, 7, 7, 10, 7, 24, 8, 11, 364, 11, 7, 10, 10, 9, 7, 7, 7, 9, 29, 11, 7, 11, 8, 7]
def cert15 : List (List Nat) := decodeCerts [6, 49, 7, 72, 24, 6, 8, 7, 6, 11, 6, 6, 52, 7, 6, 6, 6, 6, 6, 26, 48, 8, 10, 24, 6, 8, 6, 6, 10, 8, 24, 50]
def cert16 : List (List Nat) := decodeCerts [7, 6, 8, 6, 6, 6, 6, 7, 8, 8, 6, 6, 6, 10, 6, 7, 7, 6, 8, 8, 8, 26, 25, 11, 6, 6, 10, 7, 104, 8, 8, 6]
def cert17 : List (List Nat) := decodeCerts [6, 6, 8, 10, 6, 7, 10, 6, 10, 6, 6, 6, 6, 7, 72, 25, 7, 6, 6, 9, 8, 8, 10, 8, 8, 6, 25, 6, 6, 6, 6, 9]
def cert18 : List (List Nat) := decodeCerts [6, 7, 52, 8, 6, 48, 7, 8, 8, 8, 29, 25, 9, 104, 7, 11, 9, 10, 11, 8, 7, 8, 147, 7, 9, 7, 7, 8, 6, 9, 9, 6]
def cert19 : List (List Nat) := decodeCerts [7, 8, 7, 7, 9, 9, 9, 25, 7, 11, 8, 8, 26, 6, 7, 7, 11, 51, 11, 8, 7, 6, 8, 9, 8, 26, 9, 8, 6, 8, 10, 6]
def cert20 : List (List Nat) := decodeCerts [9, 27, 6, 8, 7, 7, 9, 10, 8, 9, 8, 28, 26, 26, 6, 8, 25, 8, 7, 7, 8, 7, 7, 8, 26, 8, 10, 27, 6, 9, 25, 25]
def cert21 : List (List Nat) := decodeCerts [7, 10, 9, 8, 11, 6, 8, 7, 6, 6, 7, 26, 28, 6, 9, 11, 7, 7, 7, 6, 7, 6, 8, 6, 9, 26, 7, 7, 72, 8, 7, 8]
def cert22 : List (List Nat) := decodeCerts [7, 7, 7, 9, 6, 8, 25, 6, 7, 7, 6, 6, 25, 7, 7, 6, 25, 7, 7, 10, 8, 9, 6, 6, 27, 50, 28, 24, 10, 11, 9, 9]
def cert23 : List (List Nat) := decodeCerts [7, 9, 7, 24, 10, 10, 25, 7, 6, 25, 7, 6, 6, 7, 24, 6, 7, 11, 8, 7, 11, 9, 9, 7, 8, 24, 8, 9, 6, 8, 9, 25]
def cert24 : List (List Nat) := decodeCerts [10, 6, 6, 8, 6, 72, 7, 51, 6, 6, 73, 24, 24]
def coeffs := projective 5
def checkChunk (i : Nat) (cs : List (List Nat)) : Bool := (List.zipWith check ((coeffs.drop i).take cs.length) cs).all id
end Q5FourAgent16

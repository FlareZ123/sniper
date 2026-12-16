import Std

namespace PrimeElevenCenters25

def bits (n m : Nat) : List Int := (List.range n).map fun i => Int.ofNat ((m / 2^i)%2)
def row (o m : Nat) : List Int := 1 :: bits o m
def dot (a b : List Int) : Int := (List.zipWith (·*·) a b).foldl (·+·) 0
def residue (o m : Nat) : Nat :=
  ((List.range o).foldl (fun s i => s+(i+1)*((m/2^i)%2)) 0)%11

def rows (o r : Nat) : List Nat := (List.range (2^o)).filter fun m => residue o m == r

def matRow (v : List Int) (M : List (List Int)) (n : Nat) : List Int :=
  (List.range n).map fun j => dot v (M.map fun r => r[j]!)

def matrixCheck (o r : Nat) (B : List Nat) (M A : List (List Int)) : Bool :=
  let n := o+1
  let rs := rows o r
  B.length == n && M.length == n && M.all (fun v => v.length == n) &&
  A.length == rs.length && A.all (fun v => v.length == n) &&
  B.all (fun m => m < 2^o && residue o m == r) &&
  (List.range n).all (fun i =>
    matRow (row o B[i]!) M n == (List.range n).map (fun j => if i==j then 11 else 0)) &&
  (List.zip rs A).all (fun (m,v) =>
    v.map (11*·) == matRow (row o m) M n &&
    decide ((v.map (max 0)).foldl (·+·) 0 <= 9) &&
    decide ((v.map (min 0)).foldl (·+·) 0 >= -9))

def pointset (c : List Int) : List (Nat × Int) :=
  (c.zipIdx).foldl (fun P (v,j) =>
    (P ++ P.map (fun (r,s) => ((r+j+1)%11,s+v))).eraseDups) [(0,0)]

def booleanCheck (o : Nat) (M A : List (List Int)) (m : Nat) : Bool :=
  let b := bits (o+1) m
  if !(A.all (fun v => let z := dot v b; z == 0 || z == 1)) then true else
    let c := (M.map (fun v => dot v b)).drop 1
    let norm := (c.map Int.natAbs).foldl (·+·) 0
    decide (norm <= 31) &&
    (List.range o).all (fun j => c[j]! % 11 == ((Int.ofNat (j+1))*c[0]!) % 11) &&
    (if (c.filter (· != 0)).length <= 1 then true else
      let P := pointset c
      let counts := (List.range 11).map (fun r => (P.filter (fun v => v.1 == r)).length)
      counts.all (fun k => k >= 2) &&
      decide (((counts.map (fun k => min 2 (k-1))).foldl (·+·) 0) >= (if o == 9 then (15 : Nat) else 20)))

def boolBatch (o : Nat) (M A : List (List Int)) (b : Nat) : Bool :=
  (List.range 128).all (fun m => booleanCheck o M A (128*b+m))

end PrimeElevenCenters25

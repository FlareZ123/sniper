import Std

namespace PolygonEhrhart

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun c i => c * (n-i) / (i+1)) 1

def sign (j : Nat) : Int := if j % 2 = 1 then 1 else -1

def traceNewton (m n : Nat) : Int :=
  let p := (List.range n).foldl (fun p i0 =>
    let i := i0+1
    let total := (List.range i0).foldl (fun total j0 =>
      let j := j0+1
      total + sign j * Int.ofNat (choose (m+j) (2*j)) * p.getD (i-j) 0)
      (sign i * Int.ofNat (i * choose (m+i) (2*i)))
    p ++ [total]) [0]
  p.getD n 0

def ehrhartValues (n : Nat) : List Int :=
  let s := (List.range (2*n+3)).foldl (fun (s : Int × Int × List Int) k =>
    let a := s.1 + traceNewton (k+1) n
    let b := s.2.1 + a
    (a,b,s.2.2 ++ [b])) (0,0,[])
  s.2.2

def diffs (row : List Int) : List Int :=
  let s := (List.range row.length).foldl (fun (s : List Int × List Int) _ =>
    (List.zipWith (fun x y => y-x) s.1 s.1.tail,s.2 ++ [s.1.headD 0])) (row,[])
  s.2

def scaleLinear (n : Nat) : Int × Int :=
  let ds := diffs (ehrhartValues n)
  let d := 2*n+2
  let den := (List.range d).foldl (fun a i => Nat.lcm a (i+1)) 1
  let num := (List.range d).foldl (fun total j0 =>
    let j := j0+1
    total + sign j * ds.getD j 0 * Int.ofNat (den/j)) 0
  (num, Int.ofNat den)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_linear_13 : scaleLinear 13 = (-679077742525, 80313433200) := by
  decide

def factorial (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def scaledCoefficients (n : Nat) : List Int :=
  let d := 2*n+2
  let ds := diffs (ehrhartValues n)
  let f := factorial d
  let s := (List.range (d+1)).foldl (fun (s : List Int × List Int) j =>
    let scale := ds.getD j 0 * Int.ofNat (f / factorial j)
    let p := s.1
    let padded := p ++ List.replicate (d+1-p.length) 0
    let out := List.zipWith (fun a b => a + scale*b) s.2 padded
    let next := List.zipWith (fun a b => a - Int.ofNat j * b) (0::p) (p++[0])
    (next,out)) ([1],List.replicate (d+1) 0)
  s.2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_positive : ((List.range 10).all (fun i => (scaledCoefficients (i+3)).all (fun c => c > 0))) = true := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_negative : ((List.range 11).all (fun i =>
  let n := i+13
  (scaledCoefficients n).getD (if n%2=1 then 1 else 2) 0 < 0)) = true := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem factorial_bound : factorial 48 > 240 * 100^24 := by decide

#print axioms exact_linear_13
#print axioms finite_positive
#print axioms finite_negative
#print axioms factorial_bound

end PolygonEhrhart

import Std

namespace Agent135

def p2 (n : Nat) : Nat := 2^n
def prodR (n : Nat) (f : Nat → Nat) : Nat := (List.range n).foldl (fun a j => a * f j) 1
def sumR (n : Nat) (f : Nat → Int) : Int := (List.range n).foldl (fun a j => a + f j) 0
def bases (t : Nat) : Nat := prodR t (fun i => p2 t - p2 i)
def gb (n t : Nat) : Nat := if t > n then 0 else prodR t (fun i => p2 (n-i)-1) / prodR t (fun i => p2 (t-i)-1)
def symp (h t : Nat) : Nat := if t > h then 0 else prodR t (fun i => p2 (2*h-i)-p2 i) / bases t

def qzeros (h : Nat) (plus : Bool) : Nat :=
  if h=0 then (if plus then 1 else 0)
  else if plus then p2 (2*h-1)+p2 (h-1) else p2 (2*h-1)-p2 (h-1)
def orth (h t : Nat) (plus : Bool) : Nat :=
  if t > h || (!plus && t == h) then 0
  else prodR t (fun i => p2 i * (qzeros (h-i) plus-1)) / bases t

-- kind 0=bilinear, 1=split quadratic, 2=nonsplit quadratic,
-- 3=quadratic with a one-dimensional nonsingular radical.
def space (n : Nat) (quad : Bool) : Nat × Nat × Nat :=
  let z := if n%2==0 then 1 else 0
  let h := (n-1-z)/2
  let kind := if !quad then 0 else if n%4==2 then 3 else if [0,1,7].contains (n%8) then 1 else 2
  (h,z,kind)
def counts (h z kind t j : Nat) : Nat :=
  if j > min z t then 0 else
  if kind==3 then (if j==0 then symp h t else 0) else
  let u := t-j
  let b := if kind==0 then symp h u else orth h u (kind==1)
  gb z j * b * p2 (u*(z-j))
def ext (n : Nat) (quad : Bool) (r j s : Nat) : Nat :=
  let (h,z,kind) := space n quad
  if j > z || r < j || r-j > h then 0 else
  (List.range (z-j+1)).foldl (fun a l => a + counts (h-(r-j)) (z-j) kind s l) 0
def mu (t : Nat) : Int := if t%2==0 then Int.ofNat (p2 (t*(t-1)/2)) else -Int.ofNat (p2 (t*(t-1)/2))

def transverse (k m : Nat) (quad : Bool) (t : Nat) : Int :=
  let (h1,z1,c1) := space k quad
  let (h2,z2,c2) := space m quad
  sumR (t+1) fun r => sumR (t-r+1) fun s =>
    mu r * mu s * (sumR (z1+1) fun i => sumR (z2+1) fun j =>
      let a := counts h1 z1 c1 r i
      let b := counts h2 z2 c2 s j
      if a==0 || b==0 then 0 else
      Int.ofNat (a*b*ext (k+m) quad (r+s) (if i==1 && j==1 then 1 else 0) (t-r-s)))
def factMoment (k m : Nat) (quad : Bool) (t : Nat) : Int := transverse k m quad t * Int.ofNat (p2 ((k-t)*(m-t)))
def coeff (t : Nat) : Int :=
  let a := Int.ofNat (prodR (t-1) (fun i => p2 (i+1)-1))
  if t%2==1 then a else -a
def rootCount (k m : Nat) : Int := sumR (min k m) fun j =>
  let t := j+1
  coeff t * (factMoment k m false t - factMoment k m true t)
def qBinomialDimension (d : Nat) : Int := sumR d (fun j => coeff (j+1) * Int.ofNat (gb d (j+1)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactDimensionIdentityThrough12 : (List.range 13).all (fun d => qBinomialDimension d == Int.ofNat d) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact16_8 : rootCount 8 8 = 6079604299411333120 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact4_4 : rootCount 4 4 = 15960 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangularSymmetryThrough4 : (List.range 4).all (fun k => (List.range 4).all (fun m => rootCount (k+1) (m+1) == rootCount (m+1) (k+1))) = true := by decide

#print axioms exactDimensionIdentityThrough12
#print axioms exact16_8
#print axioms exact4_4
#print axioms rectangularSymmetryThrough4

end Agent135

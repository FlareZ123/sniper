import Lean

namespace PencilCounts71

-- Algebraic identities for the exact Burnside series and its degree estimates.
theorem doubledClassTotal (q : Int) :
  2 + 2*(q*q-1) + q*(q+1)*(q-2) + q*(q-1)*q = 2*q*(q*q-1) := by grind

def geom (x : Int) : Nat → Int
  | 0 => 0
  | n+1 => 1+x*geom x n

theorem branchGeometric (x : Int) (m : Nat) :
  (1-x)*geom x m = 1-x^m := by
  induction m with
  | zero => simp [geom]
  | succ m ih =>
    simp only [geom, Int.pow_succ]
    grind

theorem rankDeficientDifference (n : Nat) (hn : 0<n) :
  (n/2+1)-((n-1)/2+1) = if n%2=0 then 1 else 0 := by
  split <;> omega

theorem nonidentityDegree (m j n : Nat) (hm : 2≤m) (h : 2*m*j≤n) :
  j≤n/4 := by
  have h1 : 4≤2*m := by omega
  have h2 := Nat.mul_le_mul_right j h1
  omega

theorem identityDominates (n : Nat) (hn : 10≤n) : n/4+2<n/2 := by omega

theorem radicalFreeOddDominates (n : Nat) (hn : 13≤n) (ho : n%2=1) :
  (n-3)/4+2<(n-3)/2 := by omega

theorem cutoffFactor (m j e n : Nat) (hm : n/2<m) (hj : 1≤j) (he : 1≤e) :
  n<2*j*m*e := by
  have h1 : n<2*m := by omega
  have h2 : 2≤2*j := by omega
  have h3 := Nat.mul_le_mul_right m h2
  have h4 := Nat.mul_le_mul_left (2*j*m) he
  omega

-- Kernel-reducible coefficient implementation using ordinary lists.
def multiplyGeom (a : List Nat) (k w : Nat) : List Nat :=
  (List.range a.length).map fun i =>
    (List.range (i/k+1)).foldl (fun s j => s+w^j*a.getD (i-j*k) 0) 0

def finiteFactor (a : List Nat) (k m : Nat) : List Nat :=
  (List.range a.length).map fun i =>
    (List.range m).foldl (fun s j => if j*k≤i then s+a.getD (i-j*k) 0 else s) 0

def fixedSeries (q m : Nat) (B : List Nat) (N : Nat) : List Nat :=
  let a := (List.range (N+1)).foldl (fun a j =>
    if 2*j+1≤N then multiplyGeom a (2*j+1) 1 else a) (1::List.replicate N 0)
  let a := (List.range N).foldl (fun a i =>
    let j := i+1
    if 2*j*m≤N then multiplyGeom (multiplyGeom a (2*j*m) 1) (2*j*m) q else a) a
  B.foldl (fun a e => (List.range N).foldl (fun a i =>
    let j := i+1
    if 2*j*e≤N then finiteFactor a (2*j*e) m else a) a) a

def counts (q : Nat) (classes : List (Nat×Nat×List Nat)) (N : Nat) : List Nat :=
  let a := classes.foldl (fun a (w,m,B) =>
    List.zipWith (fun x y => x+w*y) a (fixedSeries q m B N)) (List.replicate (N+1) 0)
  (List.range (N+1)).map fun i => a.getD i 0/(q*(q*q-1))-(i/2+1)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem binaryCoefficients :
  counts 2 [(1,1,[]),(3,2,[1]),(2,3,[2])] 10 =
  [0,0,0,1,4,6,14,20,41,56,101] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem ternaryCoefficients :
  counts 3 [(1,1,[]),(8,3,[1]),(6,2,[1,1]),(3,2,[2]),(6,4,[2])] 10 =
  [0,0,0,1,4,6,14,20,46,61,117] := by decide

#print axioms doubledClassTotal
#print axioms branchGeometric
#print axioms rankDeficientDifference
#print axioms nonidentityDegree
#print axioms identityDominates
#print axioms radicalFreeOddDominates
#print axioms cutoffFactor
#print axioms binaryCoefficients
#print axioms ternaryCoefficients
end PencilCounts71

import Std
namespace CzechResidueReview30

-- Exactly the seven tight masks of the unique 1/17 vertex, on seven
-- arbitrary nonnegative integral weights. No denominator restrictions.
theorem exceptional_capacity (k r a b c d e f g : Nat)
    (h1 : a+c+d+e <= k) (h2 : a+b+d+f <= k)
    (h3 : c+e+f <= k) (h4 : a+b+c+g <= k)
    (h5 : c+d+g <= k) (h6 : b+e+g <= k)
    (h7 : a+f+g <= k) (hs : a+b+c+d+e+f+g = 2*k+r) :
    Not (k = 17*r+1) := by
  intro hk
  let s1 := k-(a+c+d+e)
  let s2 := k-(a+b+d+f)
  let s3 := k-(c+e+f)
  let s4 := k-(a+b+c+g)
  let s5 := k-(c+d+g)
  let s6 := k-(b+e+g)
  let s7 := k-(a+f+g)
  have he : 4*s1+8*s2+6*s3+2*s4+5*s5+7*s6+3*s7 = 1 := by
    dsimp [s1,s2,s3,s4,s5,s6,s7]
    omega
  omega

-- Use literal row-mask and column-mask arithmetic. All sums here are
-- the original integer quantities, not a surrogate rational problem.
def dot (a b : List Nat) : Nat := (List.zipWith (· * ·) a b).sum
def rows (n : Nat) (masks : List Nat) : List (List Nat) := masks.map fun m =>
  (List.range n).map fun i => m / 2^i % 2
def cols (n : Nat) (a : List (List Nat)) : List (List Nat) :=
  (List.range n).map fun i => a.map fun r => r[i]!
def checkP (q a d : Nat) (mat : List (List Nat)) (w : List Nat) (j : Nat) (res : List Nat) : Bool :=
  res.length == w.length && res.sum == q*j+(a*j)/d &&
  mat.all (fun r => dot r res <= j)
def checkC (q a d : Nat) (mat : List (List Nat)) (z : List Nat) (j : Nat) (res : List Nat) : Bool :=
  res.length == z.length && res.sum == q*j+(a*j+d-1)/d &&
  mat.all (fun c => j <= dot c res)

def a2 := rows 7 [29,43,52,71,76,82,97,44]
def b2 := cols 7 a2
def w2 : List Nat := [2,3,4,5,6,7,8]
def z2 : List Nat := [4,8,6,2,5,7,3,0]
def r2 (j : Nat) : List Nat :=
  if j=1 then [0,0,0,0,0,0,1] else
  if j%2=0 then [0,0,0,j/2,j/2,j/2,j/2] else
  [0,1,1,(j-3)/2+1,(j-3)/2+1,(j-3)/2+1,(j-3)/2+1]
def s2 : List (List Nat) := [
 [0,0,0,0,0,0,0,0],[0,0,0,0,1,1,1,0],[0,1,1,0,1,1,1,0],
 [0,2,1,1,1,2,0,0],[0,3,2,1,1,2,0,0],[1,2,2,1,2,2,1,0],
 [1,3,2,1,2,3,1,0],[1,4,3,1,2,3,1,0],[1,5,3,2,2,4,0,0],
 [2,4,3,1,3,4,2,0],[2,5,4,1,3,4,2,0],[2,6,4,2,3,5,1,0],
 [3,6,4,1,4,5,2,0],[3,6,5,2,4,5,2,0],[3,7,5,2,4,6,2,0],
 [4,7,5,2,4,6,3,0],[4,7,5,2,4,7,3,1]]
theorem q2_primitive : w2.sum = 35 ∧ z2.sum = 35 ∧
    a2.all (fun r => dot r w2 <= 17) = true ∧
    b2.all (fun c => dot c z2 = 17) = true := by decide
theorem q2_capacity_residues : (List.range 17).all (fun j =>
    (r2 j).length == 7 && (r2 j).sum == 2*j-(if j=1 then 1 else 0) &&
    a2.all (fun r => dot r (r2 j) <= j)) = true := by decide
theorem q2_stock_residues : (List.range 17).all (fun j =>
    checkC 2 1 17 b2 z2 j s2[j]!) = true := by decide

def a3 := rows 8 [31,42,49,71,73,80,131,132]
def b3 := cols 8 a3
def w3 : List Nat := [1,2,3,5,6,10,11,14]
def z3 : List Nat := [1,11,6,2,5,10,3,14]
def r3 (j : Nat) : List Nat := [0,0,0,0,0,j,j,j]
-- Independently compressed form of the table (only j=1,2 special).
def s3 (j : Nat) : List Nat :=
  if j=0 then [0,0,0,0,0,0,0,0] else
  if j=1 then [0,0,1,0,1,0,1,1] else
  if j=2 then [1,0,2,1,1,0,2,0] else
  if j<8 then [1,1,j-1,2,j-2,0,3,j-3] else
  [1,j-6,6,2,5,j-7,3,j-3]
theorem q3_primitive : w3.sum = 52 ∧ z3.sum = 52 ∧
    a3.all (fun r => dot r w3 = 17) = true ∧
    b3.all (fun c => dot c z3 = 17) = true := by decide
theorem q3_capacity_residues : (List.range 17).all (fun j =>
    checkP 3 1 17 a3 w3 j (r3 j)) = true := by decide
theorem q3_stock_residues : (List.range 17).all (fun j =>
    checkC 3 1 17 b3 z3 j (s3 j)) = true := by decide

-- Arithmetic identity used when a conic ray of integral height d is
-- removed D times and replaced with d-1 optimal period vectors.
-- This is the exact scalar step, not a formalization of the cone theorem.
theorem ray_height_replace (k D d : Nat) (hd : 1 <= d) (hk : D*d <= k) :
    k-D*d+(d-1)*D = k-D := by
  have h : (d-1)*D+D=d*D := by
    have h1 : d-1+1=d := by omega
    simpa [Nat.add_mul] using congrArg (fun z : Nat => z * D) h1
  rw [Nat.mul_comm d D] at h
  omega

theorem packing_objective_replace (v X D d : Nat) (hd : 1 <= d)
    (h : D*v <= d*X) : D*v <= (d-1)*X+X := by
  have he : (d-1)*X+X=d*X := by
    have h1 : d-1+1=d := by omega
    simpa [Nat.add_mul] using congrArg (fun z : Nat => z * X) h1
  omega

theorem cover_objective_replace (v X D d : Nat) (hd : 1 <= d)
    (h : d*X <= D*v) : (d-1)*X+X <= D*v := by
  have he : (d-1)*X+X=d*X := by
    have h1 : d-1+1=d := by omega
    simpa [Nat.add_mul] using congrArg (fun z : Nat => z * X) h1
  omega

#print axioms exceptional_capacity
#print axioms q2_primitive
#print axioms q2_capacity_residues
#print axioms q2_stock_residues
#print axioms q3_primitive
#print axioms q3_capacity_residues
#print axioms q3_stock_residues
#print axioms ray_height_replace
#print axioms packing_objective_replace
#print axioms cover_objective_replace
end CzechResidueReview30

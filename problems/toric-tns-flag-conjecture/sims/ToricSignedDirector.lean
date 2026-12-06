import Lean

/-! Exact signed-parameter Gram obstruction for the A48 twelve-ray fan.
    Integer identities only; geometry and real PSD interpretation are analytic. -/
namespace ToricSignedDirector

def nonedges : List (Nat × Nat) :=
  [(0,1),(0,7),(0,8),(1,9),(2,8),(2,10),(2,11),(3,4),(3,6),(4,7),(4,8),
   (4,9),(4,10),(5,6),(5,7),(5,8),(5,9),(5,10),(7,10),(7,11),(8,11),(9,11)]

def a (k : Int) : List Int := [1,1,1,1-k,1,1,0,0,0,0,0,0]
def b (k : Int) : List Int := [1,1,1,-k-1,-1,-1,0,0,0,0,0,0]
def c : List Int := [0,0,0,-1,-1,0,1,0,0,0,0,0]
def d : List Int := [1,-1,0,1,0,0,1,0,0,0,-1,1]
def entry (v : List Int) (i : Nat) : Int := v.getD i 0

def gram (k : Int) (i j : Nat) : Int :=
  (k*k+2*k)*entry (a k) i*entry (a k) j +
  (k*k-2*k)*entry (b k) i*entry (b k) j +
  (2*k*k)*entry c i*entry c j + (2*k*k)*entry d i*entry d j

def U (k : Int) : List (List Int) :=
 [[1,0,-1,0,0,0,0,0,1,0,2,1],
  [0,1,-1,0,0,0,0,0,0,-1,0,1],
  [0,0,k,1,0,-1,1,2,2,k+2,2,0],
  [0,0,0,0,1,-1,1,1,1,1,1,0]]

def dot (x y : List Int) : Int := ((x.zip y).map fun (i,j) => i*j).foldl (· + ·) 0

def balance (k : Int) (v : List Int) : List Int := (U k).map fun r => dot r v

set_option maxHeartbeats 0 in
 theorem balance_all (k : Int) :
  balance k (a k) = [0,0,0,0] ∧ balance k (b k) = [0,0,0,0] ∧
  balance k c = [0,0,0,0] ∧ balance k d = [0,0,0,0] := by
  simp [balance,U,a,b,c,d,dot,List.foldl,List.zip,List.map]
  <;> grind

set_option maxHeartbeats 0 in
 theorem zero_nonedges (k : Int) :
  nonedges.map (fun p => gram k p.1 p.2) = List.replicate 22 0 := by
  simp [nonedges,gram,entry,a,b,c,d,List.getD,List.map,List.replicate]
  <;> grind

 theorem gram_diag (k : Int) : gram k 2 2 = 2*k*k := by
  simp [gram,entry,a,b,c,d,List.getD]
  <;> grind

 theorem nonnegative_coeffs (k : Int) (h : k ≤ -2 ∨ 2 ≤ k) :
   0 ≤ k*k+2*k ∧ 0 ≤ k*k-2*k ∧ 0 ≤ 2*k*k := by
   rcases h with h | h
   · have h1 : 0 ≤ (-k)*(-k-2) := Int.mul_nonneg (by omega) (by omega)
     have h2 : 0 ≤ (-k)*(-k+2) := Int.mul_nonneg (by omega) (by omega)
     have h3 : 0 ≤ (-k)*(-k) := Int.mul_nonneg (by omega) (by omega)
     grind
   · have h1 : 0 ≤ k*(k+2) := Int.mul_nonneg (by omega) (by omega)
     have h2 : 0 ≤ k*(k-2) := Int.mul_nonneg (by omega) (by omega)
     have h3 : 0 ≤ k*k := Int.mul_nonneg (by omega) (by omega)
     grind

-- New positive certificate at k=-1, independent of the A48 endpoints 0,1.
abbrev Mat := List (List Int)
def me (A : Mat) (i j : Nat) : Int := (A.getD i []).getD j 0
def mk (m n : Nat) (f : Nat → Nat → Int) : Mat :=
  (List.range m).map fun i => (List.range n).map fun j => f i j
def tr (A : Mat) : Mat := mk (A.headD []).length A.length fun i j => me A j i
def mm (A B : Mat) : Mat := mk A.length (B.headD []).length fun i j =>
  ((List.range B.length).map fun k => me A i k * me B k j).foldl (· + ·) 0
def Zneg : Mat :=
 [[1,0,0,0,-1,0,-2,-1],
  [1,0,0,0,0,1,0,-1],
  [1,0,0,0,0,0,0,0],
  [1,1,-1,-2,-2,-1,-2,0],
  [0,1,-1,-1,-1,-1,-1,0],
  [0,1,0,0,0,0,0,0],
  [0,0,1,0,0,0,0,0],
  [0,0,0,1,0,0,0,0],
  [0,0,0,0,1,0,0,0],
  [0,0,0,0,0,1,0,0],
  [0,0,0,0,0,0,1,0],
  [0,0,0,0,0,0,0,1]]
def wneg : List Int := [3,7,3,6,6,12,5,7,5,10,9,9,9,6,10,11,7,11,8,8,2,6]
def Qneg : Mat := mk 12 12 fun i j =>
  ((nonedges.zip wneg).find? fun ((a,b),_) => (i==a && j==b) || (i==b && j==a)).map Prod.snd |>.getD 0

def next (A : Mat) (prev : Int) : Option Mat :=
  let p := me A 0 0
  let n := A.length - 1
  let num := mk n n fun i j => p * me A (i+1) (j+1) - me A (i+1) 0 * me A 0 (j+1)
  if prev == 0 || !num.all (fun r => r.all (fun x => x % prev == 0)) then none
  else some (mk n n fun i j => me num i j / prev)
def minorsAux : Nat → Mat → Int → Option (List Int)
  | 0, _, _ => some []
  | fuel+1, A, prev => do
    let p := me A 0 0
    if p <= 0 then none else
    let B ← next A prev
    let rest ← minorsAux fuel B p
    return p :: rest
def minors (A : Mat) := minorsAux A.length A 1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem negative_one_certificate :
  mm (U (-1)) Zneg = mk 4 8 (fun _ _ => 0) ∧
  [2,5,6,7,8,9,10,11].map (fun i => Zneg.getD i []) = mk 8 8 (fun i j => if i=j then 1 else 0) ∧
  minors (mm (mm (tr Zneg) Qneg) Zneg) = some [6,35,114,865,2276,15324,65472,106785] := by decide

end ToricSignedDirector
#print axioms ToricSignedDirector.balance_all
#print axioms ToricSignedDirector.zero_nonedges
#print axioms ToricSignedDirector.gram_diag
#print axioms ToricSignedDirector.nonnegative_coeffs

#print axioms ToricSignedDirector.negative_one_certificate

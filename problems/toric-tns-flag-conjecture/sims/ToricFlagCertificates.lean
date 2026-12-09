import Lean

/-! Finite integer certificate arithmetic for the 12-ray toric pair.
    Geometry, Sylvester's criterion, and the general TNS criterion are in the manuscript. -/
namespace ToricFlagCertificates
abbrev Mat := List (List Int)
def entry (A : Mat) (i j : Nat) : Int := (A.getD i []).getD j 0
def mk (m n : Nat) (f : Nat → Nat → Int) : Mat :=
  (List.range m).map fun i => (List.range n).map fun j => f i j
def tr (A : Mat) : Mat := mk (A.headD []).length A.length fun i j => entry A j i
def add (A B : Mat) : Mat := mk A.length (A.headD []).length fun i j => entry A i j + entry B i j
def scale (s : Int) (A : Mat) : Mat := mk A.length (A.headD []).length fun i j => s * entry A i j
def mm (A B : Mat) : Mat := mk A.length (B.headD []).length fun i j =>
  ((List.range B.length).map fun k => entry A i k * entry B k j).foldl (· + ·) 0

def pairs : List (Nat × Nat) := (List.range 12).flatMap fun i =>
  ((List.range 12).filter (i < ·)).map fun j => (i,j)
def nonedges : List (Nat × Nat) :=
  [(0,1),(0,7),(0,8),(1,9),(2,8),(2,10),(2,11),(3,4),(3,6),(4,7),(4,8),
   (4,9),(4,10),(5,6),(5,7),(5,8),(5,9),(5,10),(7,10),(7,11),(8,11),(9,11)]
def start : List (List Nat) :=
  [[0,1,3,4],[0,1,3,5],[0,1,4,5],[0,2,3,4],[0,2,3,5],[0,2,4,5],
   [1,2,3,4],[1,2,3,5],[1,2,4,5]]
def path : List (Nat × Nat × Nat) := [(3,4,6),(3,6,7),(0,7,8),(2,8,9),(0,8,10),(0,1,11)]
def subdiv (facets : List (List Nat)) (a b s : Nat) : List (List Nat) :=
  facets.flatMap fun c =>
    if c.contains a && c.contains b then
      [(c.filter (· != a)) ++ [s],(c.filter (· != b)) ++ [s]] else [c]
def facets : List (List Nat) := path.foldl (fun f (a,b,s) => subdiv f a b s) start
def edge (i j : Nat) : Bool := facets.any fun c => c.contains i && c.contains j
def containsMask (mask : Nat) (i : Nat) : Bool := (mask &&& (2^i)) != 0
def subsetMask (mask : Nat) (c : List Nat) : Bool :=
  (List.range 12).all fun i => !containsMask mask i || c.contains i
def isClique (mask : Nat) : Bool :=
  nonedges.all fun (i,j) => !(containsMask mask i && containsMask mask j)
def flagCheck : Bool := (List.range 4096).all fun mask =>
  !isClique mask || facets.any (subsetMask mask)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem facet_count : facets.length = 32 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_nonedges : pairs.filter (fun (i,j) => !edge i j) = nonedges := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem flag_check : flagCheck = true := by decide

def U (k : Int) : Mat :=
 [[1,0,-1,0,0,0,0,0,1,0,2,1],
  [0,1,-1,0,0,0,0,0,0,-1,0,1],
  [0,0,k,1,0,-1,1,2,2,k+2,2,0],
  [0,0,0,0,1,-1,1,1,1,1,1,0]]
def Z (k : Int) : Mat :=
 [[1,0,0,0,-1,0,-2,-1],
  [1,0,0,0,0,1,0,-1],
  [1,0,0,0,0,0,0,0],
  [-k,1,-1,-2,-2,-k-2,-2,0],
  [0,1,-1,-1,-1,-1,-1,0],
  [0,1,0,0,0,0,0,0],
  [0,0,1,0,0,0,0,0],
  [0,0,0,1,0,0,0,0],
  [0,0,0,0,1,0,0,0],
  [0,0,0,0,0,1,0,0],
  [0,0,0,0,0,0,1,0],
  [0,0,0,0,0,0,0,1]]
def z0 := Z 0
def z1 := add (Z 1) (scale (-1) z0)
def u0 := U 0
def u1 := add (U 1) (scale (-1) u0)
def cinf : Mat :=
 [[10,-4,0,-3,0,-1,0,0],[-4,7,0,0,0,0,0,-1],
  [0,0,20,-4,-1,0,-9,12],[-3,0,-4,8,-3,-1,0,0],
  [0,0,-1,-3,8,0,-4,0],[-1,0,0,-1,0,1,0,0],
  [0,0,-9,0,-4,0,13,-10],[0,-1,12,0,0,0,-10,11]]
def cdelta : Mat := mk 8 8 fun i j =>
  if (i==0 && j==1) || (i==1 && j==0) then 21 else
  if (i==0 && j==2) || (i==2 && j==0) then 8 else 0
def c2scaled := add (scale 2 cinf) cdelta
def nz (A : Mat) : Bool := nonedges.all fun (i,j) => entry A i j == 0
def b0 := mm (mm z0 cdelta) (tr z0)
def b1 := add (mm (mm z0 cinf) (tr z0))
  (add (mm (mm z1 cdelta) (tr z0)) (mm (mm z0 cdelta) (tr z1)))
def b2 := add (mm (mm z1 cinf) (tr z0))
  (add (mm (mm z0 cinf) (tr z1)) (mm (mm z1 cdelta) (tr z1)))
def b3 := mm (mm z1 cinf) (tr z1)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem symbolic_kernel :
  mm u0 z0 = mk 4 8 (fun _ _ => 0) ∧
  add (mm u1 z0) (mm u0 z1) = mk 4 8 (fun _ _ => 0) ∧
  mm u1 z1 = mk 4 8 (fun _ _ => 0) := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem symbolic_nonedges : (nz b0 && nz b1 && nz b2 && nz b3) = true := by decide

-- Fraction-free elimination for leading principal minors. In this application
-- all pivots are positive; each exact division is checked explicitly.
def next (A : Mat) (prev : Int) : Option Mat :=
  let p := entry A 0 0
  let n := A.length - 1
  let num := mk n n fun i j => p * entry A (i+1) (j+1) - entry A (i+1) 0 * entry A 0 (j+1)
  if prev == 0 || !num.all (fun r => r.all (fun x => x % prev == 0)) then none
  else some (mk n n fun i j => entry num i j / prev)
def minorsAux : Nat → Mat → Int → Option (List Int)
  | 0, _, _ => some []
  | fuel+1, A, prev => do
    let p := entry A 0 0
    if p <= 0 then none else
    let B ← next A prev
    let rest ← minorsAux fuel B p
    return p :: rest
def minors (A : Mat) := minorsAux A.length A 1

def weights0 : List Int := [1,2,1,2,1,2,2,3,2,3,3,3,3,2,3,3,3,3,2,3,1,3]
def weights1 : List Int := [4,2,1,4,3,6,8,8,6,6,7,6,7,7,4,6,4,8,1,5,2,8]
def Q (w : List Int) : Mat := mk 12 12 fun i j =>
  ((nonedges.zip w).find? fun ((a,b),_) => (i==a && j==b) || (i==b && j==a)).map Prod.snd |>.getD 0
def R (k : Int) (w : List Int) := mm (mm (tr (Z k)) (Q w)) (Z k)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem negative_endpoints :
  minors cinf = some [10,54,1080,6516,40743,18899,25694,18988] ∧
  minors c2scaled = some [20,111,3544,40192,505216,62320,382656,584576] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem positive_endpoints :
  minors (R 0 weights0) = some [2,12,16,28,26,52,48,20] ∧
  minors (R 1 weights1) = some [8,64,216,612,792,2204,776,528] := by decide
end ToricFlagCertificates

#print axioms ToricFlagCertificates.facet_count
#print axioms ToricFlagCertificates.exact_nonedges
#print axioms ToricFlagCertificates.flag_check
#print axioms ToricFlagCertificates.symbolic_kernel
#print axioms ToricFlagCertificates.symbolic_nonedges
#print axioms ToricFlagCertificates.negative_endpoints
#print axioms ToricFlagCertificates.positive_endpoints

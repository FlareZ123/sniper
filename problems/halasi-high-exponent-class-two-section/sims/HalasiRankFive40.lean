import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace HalasiRankFive40

abbrev V := List Nat
abbrev Mat := List V

def pivots : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def unit (i : Nat) : V := (List.range 5).map fun j => if i=j then 1 else 0
def dot (p : Nat) (a b : V) : Nat := ((a.zipWith (·*·) b).foldl (·+·) 0)%p
def wedge (p : Nat) (a b : V) : V := pivots.map fun (i,j) =>
  (a[i]!*b[j]!+p*p-a[j]!*b[i]!)%p
-- Columns of beta in the ordered wedge basis; rows of gamma in the
-- ordered tensor basis (w_i a_j, i,j=0,...,4).
def b2 : Mat := [[0,1,1,0,0],[0,0,1,0,1],[0,1,0,0,0],[1,0,1,1,1],
 [1,0,1,0,1],[1,0,0,0,1],[0,0,0,0,1],[1,0,0,1,1],[0,0,1,1,1],[0,1,1,0,1]]
def b3 : Mat := [[0,2,0,1,0],[0,2,0,0,0],[2,1,0,2,2],[0,0,1,1,0],
 [1,2,2,1,0],[1,2,0,0,0],[2,1,1,0,1],[1,0,1,1,1],[1,2,0,0,1],[0,2,0,0,2]]
def g2 : Mat := [[1,0,0,0,1,0,1,1,0,0,0,0,1,1,0,0,1,0,0,0,1,0,0,0,0],
 [1,1,0,0,1,1,1,1,1,1,0,1,0,1,0,0,0,1,0,1,0,1,0,1,1]]
def g3 : Mat := [[2,2,2,0,0,2,2,2,2,1,0,1,1,0,0,2,2,1,2,1,0,1,0,0,2],
 [1,0,1,2,2,1,2,1,1,0,0,0,2,1,0,0,1,2,0,0,1,2,0,1,1]]

def beta (p : Nat) (B : Mat) (a b : V) : V :=
  let w := wedge p a b
  (List.range 5).map fun j => dot p w (B.map fun col => col[j]!)
def gamma (p : Nat) (G : Mat) (w a : V) : V :=
  let z := w.flatMap fun x => a.map fun y => x*y
  G.map fun row => dot p row z

def jacobi (p : Nat) (B G : Mat) (a b c : V) : Bool :=
  let x := gamma p G (beta p B a b) c
  let y := gamma p G (beta p B b c) a
  let z := gamma p G (beta p B c a) b
  (List.range 2).all fun j => (x[j]!+y[j]!+z[j]!)%p==0

def jacobiCheck (p : Nat) (B G : Mat) : Bool :=
  (List.range 5).all fun i => (List.range 5).all fun j =>
    (List.range 5).all fun k => jacobi p B G (unit i) (unit j) (unit k)

-- All unique reduced row-echelon bases of two-dimensional subspaces.
def freeCols (i j : Nat) : List Nat := (List.range 5).filter fun k => i < k && k != j
def row (p i : Nat) (free : List Nat) (code : Nat) : V :=
  (List.range 5).map fun k => if k=i then 1 else (code/p^(free.idxOf k))%p

def planes (p : Nat) : List (V × V) := pivots.flatMap fun (i,j) =>
  let ai := freeCols i j
  let bj := freeCols j i
  (List.range (p^ai.length)).flatMap fun x =>
    (List.range (p^bj.length)).map fun y => (row p i ai x,row p j bj y)

def pairGood (p : Nat) (B G : Mat) (ab : V × V) : Bool :=
  let w := beta p B ab.1 ab.2
  (gamma p G w ab.1 ++ gamma p G w ab.2).any (· != 0)

-- Check a contiguous range of the first free-row codes at fixed pivots.
def planeSlice (p i j lo count : Nat) : List (V × V) :=
  let ai := freeCols i j
  let bj := freeCols j i
  (List.range count).flatMap fun dx =>
    (List.range (p^bj.length)).map fun y => (row p i ai (lo+dx),row p j bj y)

theorem binary_plane_count : (planes 2).length=155 := by decide
theorem ternary_plane_count : (planes 3).length=1210 := by decide
theorem binary_jacobi : jacobiCheck 2 b2 g2=true := by decide
theorem ternary_jacobi : jacobiCheck 3 b3 g3=true := by decide
theorem binary_obstruction : (planes 2).all (pairGood 2 b2 g2)=true := by decide
#print axioms binary_plane_count
#print axioms ternary_plane_count
#print axioms binary_jacobi
#print axioms ternary_jacobi
#print axioms binary_obstruction
end HalasiRankFive40

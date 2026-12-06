import Lean

/-! Independent finite certificate for explicit moment polytopes realizing the
    12-ray toric fans. The manuscript proves the passage from these integer
    checks (Cramer's rule, affine slacks, and completeness) to the geometry. -/
namespace ExplicitPolytope13
abbrev Vec := List Int
abbrev Mat := List Vec
def row (A : Mat) (i : Nat) := A.getD i []
def valAt (v : Vec) (i : Nat) := v.getD i 0
def plus (v w : Vec) : Vec := (List.range 4).map fun i => valAt v i + valAt w i
def dot (v w : Vec) : Int := ((List.range 4).map fun i => valAt v i * valAt w i).foldl (· + ·) 0
def initial (k : Int) : Mat := [[1,0,0,0],[0,1,0,0],[-1,-1,k,0],[0,0,1,0],[0,0,0,1],[0,0,-1,-1]]
def cuts : List (Nat × Nat × Nat × Int) :=
  [(3,4,6,243),(3,6,7,81),(0,7,8,27),(2,8,9,9),(0,8,10,3),(0,1,11,1)]
def rays (k : Int) : Mat := cuts.foldl (fun u (i,j,_,_) => u ++ [plus (row u i) (row u j)]) (initial k)
def rhs : Vec := cuts.foldl (fun b (i,j,_,e) => b ++ [valAt b i + valAt b j + e]) [0,0,-729,0,0,-729]
def start : List (List Nat) :=
  [[0,1,3,4],[0,1,3,5],[0,1,4,5],[0,2,3,4],[0,2,3,5],[0,2,4,5],
   [1,2,3,4],[1,2,3,5],[1,2,4,5]]
def subdiv (facets : List (List Nat)) (a b s : Nat) : List (List Nat) :=
  facets.flatMap fun c =>
    if c.contains a && c.contains b then
      [(c.filter (· != a)) ++ [s],(c.filter (· != b)) ++ [s]] else [c]
def facets : List (List Nat) := cuts.foldl (fun f (a,b,s,_) => subdiv f a b s) start

def det : Nat → Mat → Int
  | 0, _ => 1
  | n+1, A => ((List.range (n+1)).map fun j =>
    (if j % 2 == 0 then 1 else -1) * valAt (row A 0) j * det n
      (A.drop 1 |>.map fun r => r.take j ++ r.drop (j+1))).foldl (· + ·) 0

def basis (k : Int) (f : List Nat) : Mat := f.map (row (rays k))
def basisRhs (f : List Nat) : Vec := f.map (valAt rhs)
def replaceCol (A : Mat) (b : Vec) (j : Nat) : Mat :=
  (List.range 4).map fun i => (List.range 4).map fun h =>
    if h == j then valAt b i else valAt (row A i) h
def determinant (k : Int) (f : List Nat) : Int := det 4 (basis k f)
def vertex (k : Int) (f : List Nat) : Vec :=
  (List.range 4).map fun j => determinant k f * det 4 (replaceCol (basis k f) (basisRhs f) j)
def slack (k : Int) (f : List Nat) (i : Nat) : Int := dot (row (rays k) i) (vertex k f) - valAt rhs i

def certificate : Bool := facets.all fun f =>
  let d := determinant 0 f
  (d == 1 || d == -1) && (determinant 1 f == d) &&
  (valAt (vertex 0 f) 2 == valAt (vertex 1 f) 2) &&
  (List.range 12).all fun i =>
    if f.contains i then slack 0 f i == 0 && slack 1 f i == 0
    else decide (0 < slack 0 f i) && decide (slack 0 f i ≤ slack 1 f i)

def pair (i j : Nat) : Bool := facets.any fun f => f.contains i && f.contains j
def bits (m : Nat) : List Nat := (List.range 12).filter fun i => (m &&& (2^i)) != 0
def clique (v : List Nat) : Bool := v.all fun i => v.all fun j => i == j || pair i j
def flag : Bool := (List.range 4096).all fun m =>
  !clique (bits m) || facets.any fun f => (bits m).all f.contains
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem explicit_supports : rhs = [0,0,-729,0,0,-729,243,324,351,-369,354,1] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem affine_slack_certificate : certificate = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem identical_flag_complex : facets.length = 32 ∧ flag = true := by decide
end ExplicitPolytope13
#print axioms ExplicitPolytope13.explicit_supports
#print axioms ExplicitPolytope13.affine_slack_certificate
#print axioms ExplicitPolytope13.identical_flag_complex

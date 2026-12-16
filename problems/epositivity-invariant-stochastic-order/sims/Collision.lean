import Std
namespace EPosA9
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev Edge := Nat × Nat
abbrev Graph := List Edge
abbrev Part := List Nat
abbrev Blocks := List (List Nat)
def adjacent (g : Graph) (u v : Nat) : Bool :=
  g.contains (u,v) || g.contains (v,u)
def extend (g : Graph) (v : Nat) : Blocks → List Blocks
| [] => []
| b::bs =>
  (if b.all (fun u => !(adjacent g u v)) then [(v::b)::bs] else []) ++
  (extend g v bs).map (fun c => b::c)
def stablePartitions (g : Graph) : Nat → List Blocks
| 0 => [[]]
| n+1 => (stablePartitions g n).flatMap fun b => extend g n b ++ [b ++ [[n]]]
def ins (x : Nat) : List Nat → List Nat
| [] => [x]
| y::ys => if x ≥ y then x::y::ys else y::ins x ys
def sortDesc : List Nat → List Nat
| [] => []
| x::xs => ins x (sortDesc xs)
def shape (b : Blocks) : Part := sortDesc (b.map List.length)
def fact : Nat → Nat
| 0 => 1
| n+1 => (n+1)*fact n
def multFactor (p : Part) : Nat :=
  ((List.range 8).map (fun i => fact (p.count i))).foldl (· * ·) 1
def monomialCoeff (g : Graph) (n : Nat) (p : Part) : Nat :=
  ((stablePartitions g n).filter (fun b => shape b == p)).length * multFactor p
def lower : Nat → List Nat → List (List Nat)
| 0, xs => [xs]
| _+1, [] => []
| k+1, x::xs =>
  (lower (k+1) xs).map (fun ys => x::ys) ++
  (if x=0 then [] else (lower k xs).map (fun ys => (x-1)::ys))
termination_by structural _k xs => xs
def ec : Part → Part → Nat
| [], p => if p.all (· == 0) then 1 else 0
| x::xs, p => ((lower x p).map (ec xs)).foldl (· + ·) 0
termination_by structural p _q => p
def p7 : List Part := [[7],[6,1],[5,2],[5,1,1],[4,3],[4,2,1],[4,1,1,1],[3,3,1],[3,2,2],[3,2,1,1],[3,1,1,1,1],[2,2,2,1],[2,2,1,1,1],[2,1,1,1,1,1],[1,1,1,1,1,1,1]]
def gP : Graph := [(0,1),(0,4),(1,2),(2,3),(2,5),(4,5),(5,6)]
def gN : Graph := [(0,1),(0,2),(0,5),(1,4),(2,3),(3,5),(3,6)]
def eP : List Int := [28,38,12,12,8,10,0,4,6,2,0,0,0,0,0]
def eN : List Int := [21,27,19,8,15,14,0,6,-1,2,0,1,0,0,0]
def expansion (v : List Int) (p : Part) : Int :=
  ((p7.zip v).map fun (q,c) => c * Int.ofNat (ec q p)).foldl (· + ·) 0
def equality (g : Graph) (v : List Int) : Bool :=
  p7.all fun p => Int.ofNat (monomialCoeff g 7 p) == expansion v p
theorem pos_expansion : equality gP eP = true := by decide +kernel
theorem neg_expansion : equality gN eN = true := by decide +kernel
theorem pos_coefficients : eP.all (· ≥ 0) = true := by decide +kernel
theorem neg_coefficient : eN[8]? = some (-1) := by decide +kernel
def deg (g : Graph) (v : Nat) : Nat := ((List.range 7).filter (adjacent g v)).length
def dseq (g : Graph) : List Nat := (sortDesc ((List.range 7).map (deg g))).reverse
def degreeProduct (g : Graph) : Nat := (g.map fun (u,v) => deg g u * deg g v).foldl (· + ·) 0
def triples : List (Nat × Nat × Nat) := (List.range 7).flatMap fun i =>
  ((List.range 7).filter (· > i)).flatMap fun j =>
    ((List.range 7).filter (· > j)).map fun k => (i,j,k)
def triangles (g : Graph) : Nat := (triples.filter fun (i,j,k) => adjacent g i j && adjacent g j k && adjacent g i k).length
def claws (g : Graph) : Nat := ((List.range 7).map fun v =>
  (triples.filter fun (i,j,k) => adjacent g v i && adjacent g v j && adjacent g v k && !(adjacent g i j || adjacent g j k || adjacent g i k)).length).foldl (· + ·) 0
theorem identical_invariants :
  dseq gP = [1,1,2,2,2,3,3] ∧ dseq gN = [1,1,2,2,2,3,3] ∧
  degreeProduct gP = 35 ∧ degreeProduct gN = 35 ∧ triangles gP = 0 ∧ triangles gN = 0 ∧ claws gP = 2 ∧ claws gN = 2 := by decide +kernel
#print axioms pos_expansion
#print axioms neg_expansion
#print axioms pos_coefficients
#print axioms neg_coefficient
#print axioms identical_invariants
end EPosA9

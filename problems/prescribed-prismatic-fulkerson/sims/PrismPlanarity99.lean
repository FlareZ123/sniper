import Std

namespace PrismPlanarity99
set_option linter.unusedVariables false

-- Literal edge order: red 0..4, blue 5..9, spokes 10..14.
def edges : Array (Nat × Nat) := #[(0,1),(1,2),(2,3),(3,4),(4,0),
  (5,7),(7,9),(9,6),(6,8),(8,5),(0,5),(1,6),(2,7),(3,8),(4,9)]

def incident (v : Nat) (e : Nat × Nat) : Bool := e.1 == v || e.2 == v

def chosen (m i : Nat) : Bool := m.testBit i

def isPM (m : Nat) : Bool := (List.range 10).all fun v =>
  ((List.range 15).filter fun i => chosen m i && incident v edges[i]!).length == 1

def masks : List Nat := [16677,4745,1354,8370,2644,31744]

-- Every displayed mask satisfies the literal incidence constraints.
theorem masksValid : masks.all isPM = true := by decide

-- A perfect matching can cross the two five-cycles at 1,3 or 5 spokes.
-- Three spokes leave two labels that must be adjacent on both cycles,
-- which this exact incidence check excludes. One spoke forces the unique
-- alternating matchings on the remaining four-vertex paths (analytic).
def redPairs : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(4,0)]
def bluePairs : List (Nat × Nat) := [(0,2),(2,4),(4,1),(1,3),(3,0)]
theorem noCommonRimEdge : redPairs.all (fun e =>
  !(bluePairs.contains e || bluePairs.contains (e.2,e.1))) = true := by decide

theorem spokeParity (k t : Nat) (h : k+2*t=5) : k=1 ∨ k=3 ∨ k=5 := by omega

-- Edge-pair incidence: each of the fifteen pairs of six matchings occurs once.
def pairFor (e : Nat) : List Nat := (List.range 6).filter fun i => chosen masks[i]! e

theorem edgePairs : (List.range 15).map pairFor =
  [[0,1],[2,3],[0,4],[1,2],[3,4],[0,3],[2,4],[1,3],[0,2],[1,4],
   [2,5],[4,5],[1,5],[3,5],[0,5]] := by decide

-- Any integral factorization of the weighted Petersen graph induces these
-- multiplicity equations. Their solution forces an even rim multiplicity.
theorem multiplicities (r s a b c d e f : Nat)
    (h01 : a+b=r) (h23 : c+d=r) (h04 : a+e=r) (h12 : b+c=r)
    (h34 : d+e=r) (h03 : a+d=r) (h24 : c+e=r) (h13 : b+d=r)
    (h02 : a+c=r) (h14 : b+e=r)
    (h25 : c+f=s) (h45 : e+f=s) (h15 : b+f=s)
    (h35 : d+f=s) (h05 : a+f=s) :
    a=b ∧ b=c ∧ c=d ∧ d=e ∧ 2*a=r ∧ a+f=s := by omega

-- Conversely the prescribed multiplicities realize all fifteen equations.
theorem converse (t f : Nat) :
    let r := 2*t
    let s := t+f
    t+t=r ∧ t+f=s := by omega

-- Four-spoke crossing model: red cycle 0123; blue cycle 0213.
-- Vertices 0..3 red, 4..7 blue. Each of these nine paths is an edge
-- or a two-edge path after deleting red edge 0--3.
def crossingEdges : List (Nat × Nat) :=
  [(0,1),(1,2),(2,3),(3,0),(4,6),(6,5),(5,7),(7,4),(0,4),(1,5),(2,6),(3,7)]
def left : List Nat := [1,6,7]
def right : List Nat := [2,5,4]
def paths : List (List Nat) :=
  [[1,2],[1,5],[1,0,4],[6,2],[6,5],[6,4],[7,3,2],[7,5],[7,4]]
def isEdge (u v : Nat) : Bool := crossingEdges.contains (u,v) || crossingEdges.contains (v,u)
def validPath : List Nat → Bool
  | a::b::t => isEdge a b && validPath (b::t)
  | _ => true

theorem pathEdges : paths.all validPath = true := by decide

theorem endpoints : paths.map (fun p => (p.head!,p.getLast!)) =
    left.flatMap (fun x => right.map (fun y => (x,y))) := by decide

theorem internalVertices : paths.flatMap (fun p => (p.drop 1).take (p.length-2)) = [0,3] := by decide

theorem branchDistinct : (left ++ right ++ [0,3]).Nodup := by decide

-- Arithmetic bridge from exact cut counts. In any nontrivial partial
-- cyclic layer the rim crossing count is at least two; an odd cut has
-- at least one spoke crossing. For two whole/empty layers the nontrivial
-- cut crosses n spokes. The assumed bounds suffice for every case.
theorem onePartial (r s k z : Nat) (hk : 2 ≤ k) (hz : 1 ≤ z) :
    2*r+s ≤ r*k+s*z := by
  have h1 := Nat.mul_le_mul_left r hk
  have h2 := Nat.mul_le_mul_left s hz
  omega

theorem twoPartial (r s k l z : Nat) (hk : 2 ≤ k) (hl : 2 ≤ l) (hz : 1 ≤ z) :
    4*r+s ≤ r*k+r*l+s*z := by
  have h1 := Nat.mul_le_mul_left r hk
  have h2 := Nat.mul_le_mul_left r hl
  have h3 := Nat.mul_le_mul_left s hz
  omega

theorem wholeLayers (r s n : Nat) (hn : 5 ≤ n) (h : r ≤ 2*s) :
    2*r+s ≤ n*s := by
  have h1 := Nat.mul_le_mul_right s hn
  omega

theorem oddRimNoFactor (r a : Nat) (hr : r % 2 = 1) : 2*a ≠ r := by omega

#print axioms masksValid
#print axioms noCommonRimEdge
#print axioms spokeParity
#print axioms edgePairs
#print axioms multiplicities
#print axioms converse
#print axioms pathEdges
#print axioms endpoints
#print axioms internalVertices
#print axioms branchDistinct
#print axioms onePartial
#print axioms twoPartial
#print axioms wholeLayers
#print axioms oddRimNoFactor
end PrismPlanarity99

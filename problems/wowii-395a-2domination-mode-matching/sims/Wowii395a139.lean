import Lean

namespace Wowii395a139

/-- The selected-count conditions for the two K2,2 parts, its cubic
    attachments u,v and the two degree-two path vertices x,y. The port z
    is unrestricted: its additional neighbors need not be modeled. -/
theorem gadget_cost (p q u v x y z : Nat)
    (hp : p ≤ 2) (hq : q ≤ 2)
    (hu : u ≤ 1) (hv : v ≤ 1) (hx : x ≤ 1) (hy : y ≤ 1) (hz : z ≤ 1)
    (hpdom : p < 2 → 2 ≤ q + u) (hqdom : q < 2 → 2 ≤ p + v)
    (hudom : u = 0 → 2 ≤ p + x) (hvdom : v = 0 → 2 ≤ q + y)
    (hxdom : x = 0 → 2 ≤ u + z) (hydom : y = 0 → 2 ≤ v + z) :
    5 ≤ p + q + u + v + x + y + z := by
  omega

/-- Independent sharp budget arithmetic for arbitrary port graph F. -/
theorem port_gap (t L m : Nat) (hm : 2*m ≤ t) :
    (max L (6*t) + 4*t + 2*m < L + 5*t) ↔
    (2*m < t ∧ 5*t + 2*m < L) := by
  omega

theorem original_family_gap (t : Nat) (h : 2 ≤ t) :
    7*t + (4*t+1) < 12*t := by omega

/-- Vertex numbering p1,p2,q1,q2,u,v,x,y,z, then six leaves. -/
def edges : List (Nat × Nat) :=
  [(0,2),(0,3),(1,2),(1,3),(0,4),(1,4),(2,5),(3,5),
   (4,6),(6,8),(8,7),(7,5)] ++ (List.range 6).map (fun i => (8,9+i))

def adj (i j : Nat) : Bool := edges.contains (i,j) || edges.contains (j,i)
def vertices : List Nat := List.range 15
def neigh (i : Nat) : List Nat := vertices.filter (adj i)
def degree (i : Nat) : Nat := (neigh i).length
def degreeFreq (d : Nat) : Nat := (vertices.filter (fun i => degree i == d)).length
def minDegree : Nat := (vertices.map degree).foldl min 15
def modeClass : List Nat := vertices.filter fun v => vertices.all fun w =>
  degreeFreq (degree w) ≤ degreeFreq (degree v) &&
  (degreeFreq (degree w) != degreeFreq (degree v) || degree v ≤ degree w)
def minClass : List Nat := vertices.filter (fun v => degree v == minDegree)
def degreeTwo : List Nat := vertices.filter (fun v => degree v == 2)
def neighborhood2 : List Nat := vertices.filter (fun v => degreeTwo.any (adj v))
def afterLeafRemoval : List Nat := vertices.filter (fun v => !minClass.contains v)
def inducedEdges (vs : List Nat) : List (Nat × Nat) := edges.filter (fun e => vs.contains e.1 && vs.contains e.2)
def dom (s : List Nat) : Bool := vertices.all fun v =>
  s.contains v || ((neigh v).filter s.contains).length ≥ 2

theorem degree_vector : vertices.map degree = [3,3,3,3,3,3,2,2,8,1,1,1,1,1,1] := by decide
theorem mode_exact : modeClass = [9,10,11,12,13,14] := by decide
theorem minimum_exact : minClass = [9,10,11,12,13,14] := by decide
theorem neighborhood_exact : degreeTwo = [6,7] ∧ neighborhood2 = [4,5,8] ∧ inducedEdges neighborhood2 = [] := by decide
theorem core_vertices_exact : afterLeafRemoval = [0,1,2,3,4,5,6,7,8] := by decide

def witness : List Nat := [0,1,2,6,7,9,10,11,12,13,14]
theorem upper_witness : dom witness = true ∧ witness.length = 11 := by decide

def matchingWitness : List (Nat × Nat) := [(0,2),(1,3),(4,6),(7,5)]
def endpoints (es : List (Nat × Nat)) : List Nat := es.flatMap (fun e => [e.1,e.2])
def matching (vs : List Nat) (es : List (Nat × Nat)) : Bool :=
  es.all (fun e => (inducedEdges vs).contains e) && (endpoints es).Nodup

theorem matching_witness : matching afterLeafRemoval matchingWitness = true ∧ matchingWitness.length = 4 := by decide

/-- Connectivity certificate: every vertex has a walk to vertex 8. -/
def paths : List (List Nat) := [[0,4,6,8],[1,4,6,8],[2,5,7,8],[3,5,7,8],
  [4,6,8],[5,7,8],[6,8],[7,8],[8],[9,8],[10,8],[11,8],[12,8],[13,8],[14,8]]
def isWalk : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::cs => adj a b && isWalk (b::cs)
theorem connected_certificate : paths.map List.head? = vertices.map some ∧
    paths.all (fun p => p.getLast? == some 8 && p.all vertices.contains && isWalk p) = true := by decide
theorem simple_certificate : vertices.all (fun v => !adj v v) = true ∧
    vertices.all (fun v => vertices.all (fun w => adj v w == adj w v)) = true := by decide

#print axioms gadget_cost
#print axioms port_gap
#print axioms original_family_gap
#print axioms degree_vector
#print axioms mode_exact
#print axioms minimum_exact
#print axioms neighborhood_exact
#print axioms core_vertices_exact
#print axioms upper_witness
#print axioms matching_witness
#print axioms connected_certificate
#print axioms simple_certificate

end Wowii395a139

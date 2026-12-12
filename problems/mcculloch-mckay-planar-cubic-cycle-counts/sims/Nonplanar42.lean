import Std
namespace Nonplanar42
abbrev Edge := Nat × Nat
-- The unique 42-cycle simple cubic graph in independent ear enumeration.
def edges : Array Edge := #[(0,5),(0,6),(0,8),(1,3),(1,4),(1,9),(2,3),(2,6),(2,7),(3,7),(4,5),(4,8),(5,9),(6,7),(8,9)]
def incident (v : Nat) : Nat :=
  (List.range edges.size).foldl (fun s i => let (a,b) := edges[i]!; if a==v || b==v then s+2^i else s) 0
def incidentDegree (mask v : Nat) : Nat :=
  ((List.range edges.size).filter (fun i => mask.testBit i && ((edges[i]!).1==v || (edges[i]!).2==v))).length
def support (mask : Nat) : List Nat := (List.range 10).filter (fun v => incidentDegree mask v>0)
def adjacent (u v : Nat) : Bool := edges.contains (u,v) || edges.contains (v,u)
def maskAdjacent (mask u v : Nat) : Bool := (List.range edges.size).any fun i => mask.testBit i && (edges[i]! == (u,v) || edges[i]! == (v,u))
def close (mask : Nat) (seen : List Nat) : Nat → List Nat
  | 0 => seen
  | k+1 => close mask ((List.range 10).filter (fun v => seen.contains v || seen.any (fun u => maskAdjacent mask u v))) k

def simpleCycle (mask : Nat) : Bool :=
  let s := support mask
  match s with
  | [] => false
  | u::_ => s.all (fun v => incidentDegree mask v==2 && (close mask [u] 10).contains v)

-- A cycle-space basis is provided explicitly, one vector for each
-- non-tree edge of a spanning tree.  In a finite cubic graph a nonempty
-- even subgraph is a union of vertex-disjoint cycles; connected ones
-- are exactly the individual cycles.
def basis : List Nat := [18480, 16622, 832, 3077, 20485, 25134]

def span : List Nat := basis.foldl (fun s b => s ++ s.map (fun x => x ^^^ b)) [0]
def spanningTree : List Nat := [0, 1, 2, 3, 5, 6, 9, 11, 14]

def isTree : Bool := spanningTree.length==9 && (close (spanningTree.foldl (fun s i => s+2^i) 0) [0] 10).length==10

def basisOK : Bool :=
  let nonTree := (List.range edges.size).filter (!spanningTree.contains ·)
  basis.length==nonTree.length && (basis.zip nonTree).all (fun (b,i) =>
    nonTree.all (fun j => b.testBit j == (j==i)) && (List.range 10).all (fun v => incidentDegree b v %2==0))

theorem literal_graph : (List.range 10).all (fun v => incidentDegree (2^15-1) v == 3) = true ∧ edges.toList.Nodup := by decide +kernel
theorem literal_basis : isTree = true ∧ basisOK = true := by decide +kernel
theorem literal_count : (span.filter simpleCycle).length = 42 := by decide +kernel

-- A topological K3,3: sides {1,5,8} and {0,4,9}; the only
-- subdivided edge is 1--0, along 1--3--7--6--0.
def left : List Nat := [1,5,8]
def right : List Nat := [0,4,9]
def routes : List (List Nat) := [[1,3,7,6,0],[1,4],[1,9],[5,0],[5,4],[5,9],[8,0],[8,4],[8,9]]
def isPath (p : List Nat) : Bool := p.length≥2 && p.Nodup && (p.zip p.tail).all (fun (u,v) => adjacent u v)
def endpoints (p : List Nat) : Nat × Nat := (p.head!,p.getLast!)
def inside (p : List Nat) : List Nat := p.tail.dropLast

theorem k33_certificate : (left++right).Nodup ∧ routes.all isPath = true ∧
  routes.map endpoints = left.flatMap (fun u => right.map (fun v => (u,v))) ∧
  (routes.flatMap inside).Nodup ∧ (routes.flatMap inside).all (fun v => !(left++right).contains v) = true := by decide +kernel
#print axioms literal_graph
#print axioms literal_basis
#print axioms literal_count
#print axioms k33_certificate
end Nonplanar42

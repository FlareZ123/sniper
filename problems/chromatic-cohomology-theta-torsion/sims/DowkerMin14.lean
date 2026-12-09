import Std

namespace DowkerMin14

-- All numbers are computed from the literal bipartite graph, not a chosen face list.
def rows : Array Nat := #[240, 204, 60, 43, 23, 146, 138, 97, 69]
def edge (i j : Nat) : Bool := (rows[i]!).testBit (7-j)
def graphEdge (u v : Nat) : Bool :=
  if u < 9 && 9 <= v && v < 17 then edge u (v-9)
  else if v < 9 && 9 <= u && u < 17 then edge v (u-9)
  else false

def neighbors (u : Nat) : List Nat := (List.range 17).filter (graphEdge u)
def graphEdges : List (Nat × Nat) := (List.range 9).flatMap fun i =>
  ((List.range 8).filter (edge i)).map fun j => (i,j)

def pairs (n : Nat) : List (Nat × Nat) := (List.range n).flatMap fun i =>
  ((List.range n).filter (fun k => i < k)).map fun k => (i,k)

def squares : List ((Nat × Nat) × (Nat × Nat)) :=
  ((pairs 9).flatMap fun p => (pairs 8).map fun q => (p,q)).filter fun s =>
  edge s.1.1 s.2.1 && edge s.1.1 s.2.2 && edge s.1.2 s.2.1 && edge s.1.2 s.2.2

def hasEdge (s : (Nat × Nat) × (Nat × Nat)) (e : Nat × Nat) : Bool :=
  (s.1.1 == e.1 || s.1.2 == e.1) && (s.2.1 == e.2 || s.2.2 == e.2)

def localSimple (u : Nat) : Bool :=
  (pairs 17).all fun p =>
    if graphEdge u p.1 && graphEdge u p.2 then
      ((List.range 17).filter fun w => w != u && graphEdge w p.1 && graphEdge w p.2).length <= 1
    else true

def reachStep (s : List Nat) : List Nat :=
  (List.range 17).filter fun v => s.contains v || s.any (fun w => graphEdge w v)
def reached : List Nat := (List.range 17).foldl (fun s _ => reachStep s) [0]

 theorem literal_degrees : ((List.range 17).map fun u => (neighbors u).length) =
  [4,4,4,4,4,3,3,3,3,4,4,4,4,4,4,4,4] := by decide
 theorem literal_edges : graphEdges.length = 32 := by decide
 theorem literal_squares : squares.length = 16 := by decide
 theorem literal_two_faces : graphEdges.all (fun e => (squares.filter fun s => hasEdge s e).length == 2) = true := by decide
 theorem literal_simple_links : (List.range 17).all localSimple = true := by decide
 theorem literal_connected : reached = List.range 17 := by decide
 theorem literal_euler : (17 : Int) - (graphEdges.length : Int) + (squares.length : Int) = 1 := by decide

-- The degree patterns of a connected square-surface witness.
theorem part_balance (a b x y : Nat) (h : 4*a + y = 4*b + x) (h4 : x+y=4) :
  (a=b ∧ x=2 ∧ y=2) ∨ (a=b+1 ∧ x=4 ∧ y=0) ∨ (b=a+1 ∧ x=0 ∧ y=4) := by omega

theorem regular_balance (a b : Nat) (h : 4*a = 4*b) : a=b := by omega

theorem part_minimum (a b : Nat) (ha : a>=3) (hb : b>=3) (hn : a+b<=17)
    (h : a=b ∨ a=b+1) : b<=8 ∧ a<=9 := by omega

-- Euler and parity identities underlying the minimal-support argument.
theorem curvature (v e f n3 surplus : Int) (h1 : 4*f=2*e+surplus)
    (h2 : 2*e=4*v-n3) : 4*(v-e+f)=n3+surplus := by omega

theorem even_surplus_budget (s n : Nat) (he : s%2=0) (h : n+s<=4) :
    s=0 ∨ s=2 ∨ s=4 := by omega

#print axioms literal_degrees
#print axioms literal_edges
#print axioms literal_squares
#print axioms literal_two_faces
#print axioms literal_simple_links
#print axioms literal_connected
#print axioms literal_euler
#print axioms part_balance
#print axioms regular_balance
#print axioms part_minimum
#print axioms curvature
#print axioms even_surplus_budget
end DowkerMin14

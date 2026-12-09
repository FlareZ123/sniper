import Std
open Nat
-- The local two-side type cases and the Euler excess of the exceptional
-- complete-bipartite links. The unbounded graph argument is analytic.
def adjacent (n a b : Nat) : Bool :=
  (a < 2 && 2 <= b && b < n+2) || (b < 2 && 2 <= a && a < n+2)
def vertices (n s : Nat) : List Nat := (List.range (n+2)).filter (fun i => s.testBit i)
def pairs (xs : List Nat) : List (Nat × Nat) := xs.flatMap (fun x => (xs.filter (x < ·)).map (fun y => (x,y)))
def edges (n s : Nat) : Nat := ((pairs (vertices n s)).filter (fun p => adjacent n p.1 p.2)).length
def left (n s : Nat) : Nat := ((vertices n s).filter (· < 2)).length
def right (n s : Nat) : Nat := ((vertices n s).filter (2 <= ·)).length
def valid (n s : Nat) : Bool := !(left n s == 2 && 2 <= right n s)
def typeU (n s : Nat) : Bool := left n s <= 1 && right n s <= 1
def typeA (n s : Nat) : Bool := left n s == 2 && right n s <= 1
def typeB (n s : Nat) : Bool := left n s <= 1 && 2 <= right n s
theorem types_C4 : ((List.range 16).all fun s => !valid 2 s || typeU 2 s || typeA 2 s || typeB 2 s) = true := by decide
theorem types_K23 : ((List.range 32).all fun s => !valid 3 s || typeU 3 s || typeA 3 s || typeB 3 s) = true := by decide
theorem u_edge_bound_C4 : ((List.range 16).all fun s => !typeU 2 s || edges 2 s <= 1) = true := by decide
theorem u_edge_bound_K23 : ((List.range 32).all fun s => !typeU 3 s || edges 3 s <= 1) = true := by decide
theorem disjoint_pair_types_C4 : ((List.range 16).all fun s => (List.range 16).all fun t => !(typeA 2 s && typeB 2 t) || (vertices 2 (s &&& t)).length <= 2) = true := by decide
theorem same_side_distinct_pairs_K23 : ((List.range 8).all fun s => (List.range 8).all fun t => !(s != t && (vertices 3 (s*4)).length == 2 && (vertices 3 (t*4)).length == 2) || (vertices 3 ((s &&& t)*4)).length == 1) = true := by decide
theorem euler_all_marked (t : Nat) (h : 2 <= t) : 8*t+5+1 < 7*t + (5+2*t) := by omega
theorem euler_one_missing (t : Nat) (h : 2 <= t) : 8*t+2+1 < (7*t-2) + (4+2*t) := by omega
theorem two_three_coverage (a b : Nat) (ha : 2 <= a) (hb : 2 <= b) : 3 < a+b := by omega
#print axioms types_C4
#print axioms types_K23
#print axioms u_edge_bound_C4
#print axioms u_edge_bound_K23
#print axioms disjoint_pair_types_C4
#print axioms same_side_distinct_pairs_K23
#print axioms euler_all_marked
#print axioms euler_one_missing
#print axioms two_three_coverage

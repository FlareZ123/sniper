import Std

namespace PairGridRigidity44

-- The three cross-neighbor pairs of vertices 5,6,7 after the analytic
-- 4-regular reduction.  The path on the neighbors of 0 is 1-2-3-4.
def pairs : List (Nat × Nat) := [(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def incident (v : Nat) (p : Nat × Nat) : Bool := v == p.1 || v == p.2
def edges (p q r : Nat × Nat) : List (Nat × Nat) :=
  [(0,1),(0,2),(0,3),(0,4),(1,2),(2,3),(3,4),(5,6),(5,7),(6,7),
   (p.1,5),(p.2,5),(q.1,6),(q.2,6),(r.1,7),(r.2,7)]
def adj (es : List (Nat × Nat)) (i j : Nat) : Bool :=
  es.any (fun e => (e.1 == i && e.2 == j) || (e.1 == j && e.2 == i))
def vertices : List Nat := List.range 8
def noK23 (es : List (Nat × Nat)) : Bool :=
  vertices.all (fun i => vertices.all (fun j =>
    if i < j then ((vertices.filter (fun k => adj es i k && adj es j k)).length <= 2) else true))
def valid (p q r : Nat × Nat) : Bool :=
  let ps := [p,q,r]
  ((ps.filter (incident 1)).length == 2) &&
  ((ps.filter (incident 2)).length == 1) &&
  ((ps.filter (incident 3)).length == 1) &&
  ((ps.filter (incident 4)).length == 2) && noK23 (edges p q r)
def candidates : List ((Nat × Nat) × (Nat × Nat) × (Nat × Nat)) :=
  pairs.flatMap (fun p => pairs.flatMap (fun q => pairs.map (fun r => (p,q,r))))

theorem exact_cross_census :
  (candidates.filter (fun t => valid t.1 t.2.1 t.2.2)) =
  [((1,2),(1,4),(3,4)),((1,2),(3,4),(1,4)),
   ((1,4),(1,2),(3,4)),((1,4),(3,4),(1,2)),
   ((3,4),(1,2),(1,4)),((3,4),(1,4),(1,2))] := by decide +kernel

-- Reflection with respect to the 4+4 split 0123 | 4567.
def reflectEdge (e : Nat × Nat) : Nat × Nat :=
  let a := e.1
  let b := e.2
  if (a < 4) == (b < 4) then
    let block := if a < 4 then [0,1,2,3] else [4,5,6,7]
    let c := block.filter (fun x => x != a && x != b)
    (c[0]!, c[1]!)
  else e

theorem canonical_reflection_grid :
  let es := (edges (1,2) (1,4) (3,4)).map reflectEdge
  [0,3,5].all (fun k => adj es 1 k && adj es 4 k) = true := by decide +kernel

theorem k4_reflection_grid :
  let es := ([(0,1),(0,2),(0,4),(1,2),(1,4),(2,4)] : List (Nat × Nat)).map reflectEdge
  [0,1,2].all (fun k => adj es 3 k && adj es 4 k) = true := by decide +kernel

-- Frobenius estimate for any symmetric 4 by 4 Gram matrix with diagonal 6
-- and off-diagonal entries bounded by 2: 4*6^2 + 12*2^2 = 192.
-- At rank at most 3 the trace bound is exactly saturated.
theorem tetrahedron_trace_identity : (4*6 : Nat)^2 = 3*(4*6^2+12*2^2) := by decide

theorem rank_sixteen_trace_identity : (16*6 : Nat)^2 = 6*(16*6^2+16*15*2^2) := by decide

theorem ternary_grid_coefficient_conflict (c b : Int) (hc : 0 ≤ c)
    (hderivative : -16*c + 2*b = 0) (hvalue : -27*c + 3*b ≥ 0) : c = 0 := by omega

#print axioms exact_cross_census
#print axioms canonical_reflection_grid
#print axioms k4_reflection_grid
#print axioms tetrahedron_trace_identity
#print axioms rank_sixteen_trace_identity
#print axioms ternary_grid_coefficient_conflict
end PairGridRigidity44

import Std.Tactic

-- Rows of the 8 by 12 high-vertex / low-neighbour incidence matrix.
theorem no_intermediate_regular_factor
    (z0 z1 z2 z3 z4 z5 z6 z7 z8 z9 z10 z11 k : Int)
    (b0 : 0 ≤ z0 ∧ z0 ≤ 1) (b1 : 0 ≤ z1 ∧ z1 ≤ 1)
    (b2 : 0 ≤ z2 ∧ z2 ≤ 1) (b3 : 0 ≤ z3 ∧ z3 ≤ 1)
    (b4 : 0 ≤ z4 ∧ z4 ≤ 1) (b5 : 0 ≤ z5 ∧ z5 ≤ 1)
    (b6 : 0 ≤ z6 ∧ z6 ≤ 1) (b7 : 0 ≤ z7 ∧ z7 ≤ 1)
    (b8 : 0 ≤ z8 ∧ z8 ≤ 1) (b9 : 0 ≤ z9 ∧ z9 ≤ 1)
    (b10 : 0 ≤ z10 ∧ z10 ≤ 1) (b11 : 0 ≤ z11 ∧ z11 ≤ 1)
    (h0 : z2 + z5 + z9 + z11 = k)
    (h1 : z2 + z5 + z6 + z7 = k)
    (h2 : z0 + z4 + z8 + z11 = k)
    (h3 : z4 + z6 + z9 + z10 = k)
    (h4 : z6 + z7 + z10 + z11 = k)
    (h5 : z1 + z5 + z8 + z10 = k)
    (h6 : z0 + z3 + z8 + z9 = k)
    (h7 : z1 + z3 + z4 + z7 = k) : k = 0 ∨ k = 4 := by
  have hlin : z1 + 3*z10 + 9*z11 + 3*z7 = 4*k := by omega
  have hk : 0 ≤ k ∧ k ≤ 4 := by omega
  have hno2 : k ≠ 2 := by omega
  have hno1 : k ≠ 1 := by
    intro h
    have hz : z1 = 1 := by omega
    have hzero : z5 = 0 ∧ z8 = 0 ∧ z10 = 0 ∧ z3 = 0 ∧ z4 = 0 ∧ z7 = 0 := by omega
    omega
  have hno3 : k ≠ 3 := by
    intro h
    have hz : z1 = 0 := by omega
    have hone : z5 = 1 ∧ z8 = 1 ∧ z10 = 1 ∧ z3 = 1 ∧ z4 = 1 ∧ z7 = 1 := by omega
    omega
  omega

#print axioms no_intermediate_regular_factor

def lowSets : List (List Nat) :=
  [[2,6],[5,7],[0,1],[6,7],[2,3,7],[0,1,5],[1,3,4],
   [1,4,7],[2,5,6],[0,3,6],[3,4,5],[0,2,4]]

def copyEdges (off : Nat) : List (Nat × Nat) :=
  (lowSets.zipIdx).flatMap fun (s,i) => s.map fun v => (off+v,off+8+i)

def graphEdges : List (Nat × Nat) :=
  copyEdges 0 ++ copyEdges 20 ++ (List.range 4).map (fun i => (8+i,28+i))

def colours : List Nat :=
  [6,9,1,5,8,7,1,6,1,2,3,2,5,3,6,4,8,1,2,4,7,4,8,6,5,3,7,9,6,4,5,3,
   4,1,3,4,2,5,3,5,3,2,1,8,9,1,4,8,3,7,2,6,8,5,7,4,5,6,7,9,6,7,6,1,2,2,3,2]

def inA (v : Nat) : Bool := v < 8 || (28 ≤ v && v < 40)

def edgePresent (u v : Nat) : Bool :=
  graphEdges.any (fun (a,b) => (a == u && b == v) || (a == v && b == u))

def conflict (e f : Nat × Nat) : Bool :=
  e.1 == f.1 || e.1 == f.2 || e.2 == f.1 || e.2 == f.2 ||
  edgePresent e.1 f.1 || edgePresent e.1 f.2 ||
  edgePresent e.2 f.1 || edgePresent e.2 f.2

def degree (v : Nat) : Nat :=
  (graphEdges.filter (fun (a,b) => a == v || b == v)).length

def colouredEdges := graphEdges.zip colours

def strongCheck : Bool :=
  colouredEdges.zipIdx.all fun ((e,c),i) =>
    colouredEdges.zipIdx.all fun ((f,d),j) => i == j || c != d || !conflict e f

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_strong_nine : strongCheck = true := by decide

theorem witness_edge_count : graphEdges.length = 68 := by decide
theorem witness_colour_count : colours.length = graphEdges.length := by decide
theorem witness_colours_range : colours.all (fun c => 1 ≤ c && c ≤ 9) = true := by decide
theorem witness_degrees : (List.range 40).all (fun v => degree v == (if v % 20 < 8 then 4 else 3)) = true := by decide
theorem witness_bipartite : graphEdges.all (fun (a,b) => a < 40 && b < 40 && inA a != inA b) = true := by decide
theorem witness_ore : graphEdges.all (fun (a,b) => degree a + degree b ≤ 7) = true := by decide

#print axioms witness_strong_nine
#print axioms witness_edge_count
#print axioms witness_colour_count
#print axioms witness_colours_range
#print axioms witness_degrees
#print axioms witness_bipartite
#print axioms witness_ore

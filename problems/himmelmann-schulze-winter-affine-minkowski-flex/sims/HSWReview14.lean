import Std

namespace HSWReview14

-- Literal point data; the same coordinates are used for geometry and the
-- universal rational parallel drawing theorem.
def pts : Array (Array Int) := #[
  #[0,0,0,0],
  #[0,0,2,0],
  #[0,0,0,2],
  #[0,1,-1,0],
  #[0,1,1,0],
  #[1,0,-1,0],
  #[1,0,-1,2],
  #[1,0,1,-2],
  #[1,0,1,0],
  #[1,1,0,0],
  #[1,1,-2,0],
  #[1,1,0,-2] ]

def p (i k : Nat) : Int := (pts[i]!)[k]!
def c (i k : Nat) : Rat := (p i k : Rat)
def coords : List Nat := List.range 4
def verts : List Nat := List.range 12

def pairList : List (Nat × Nat) := verts.flatMap fun i => (verts.filter fun j => i<j).map fun j => (i,j)

def support (n : Array Int) (i : Nat) : Int := (coords.map (fun k => n[k]! * p i k)).foldl (· + ·) 0

def supports : List (Array Int × Int) := [
  (#[-1,0,0,0], 0),
  (#[0,-1,0,0], 0),
  (#[-2,0,0,-1], 0),
  (#[-1,-1,-1,0], 0),
  (#[-1,-1,-1,-1], 0),
  (#[1,1,1,1], 2),
  (#[1,1,1,0], 2),
  (#[0,2,0,1], 2),
  (#[0,1,0,0], 1),
  (#[1,0,0,0], 1)]

def valid (f : Array Int × Int) : Bool := verts.all fun i => support f.1 i <= f.2

theorem valid_supports : supports.all valid = true := by decide

def equalityFace (f : Array Int × Int) : List Nat := verts.filter fun i => support f.1 i == f.2

def certEdge (i j : Nat) : Bool :=
  let fs := supports.filter fun f => support f.1 i == f.2 && support f.1 j == f.2
  (verts.filter fun k => fs.all fun f => support f.1 k == f.2) == [i,j]

def chosenEdges : List (Nat × Nat) := [(0,1), (0,2), (0,3), (0,5), (0,7), (1,2), (1,4), (1,7), (1,8), (2,3), (2,4), (2,6), (3,10), (3,11), (4,9), (4,11), (5,6), (5,7), (5,10), (6,8), (6,9)]

theorem actual_edges : chosenEdges.all (fun e => certEdge e.1 e.2) = true := by decide

def exposedVertex (i : Nat) : Bool :=
  let fs := supports.filter fun f => support f.1 i == f.2
  (verts.filter fun k => fs.all fun f => support f.1 k == f.2) == [i]

theorem all_vertices : verts.all exposedVertex = true := by decide

-- Each diagonal midpoint has a certificate outside the endpoint corners.
def cornerDiff (i j : Nat) : Bool := p i 0 != p j 0 || p i 1 != p j 1

def badPair (e : Nat × Nat) : Bool := (p e.1 0 != p e.2 0) && (p e.1 1 != p e.2 1)

def mid (e : Nat × Nat) : Bool := pairList.any fun f =>
  cornerDiff f.1 e.1 && cornerDiff f.1 e.2 && cornerDiff f.2 e.1 && cornerDiff f.2 e.2 &&
  coords.all (fun k => p e.1 k + p e.2 k == p f.1 k + p f.2 k)

theorem diagonal_obstruction : pairList.all (fun e => !badPair e || mid e) = true := by decide

def parallel (q : Nat → Nat → Rat) (i j : Nat) : Prop :=
  ∃ s : Rat, ∀ k : Nat, k < 4 → q j k = q i k + s*(c j k - c i k)

-- A universal theorem, not a census of rational coordinate assignments.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem universal_parallel (q : Nat → Nat → Rat)
    (h : ∀ i j, (i,j) ∈ chosenEdges → parallel q i j) :
    ∃ t : Rat, ∀ i k, i < 12 → k < 4 → q i k = q 0 k + t*c i k := by
  obtain ⟨t, hbase⟩ := h 0 1 (by decide)
  refine ⟨t, ?_⟩
  have e0_1_0 := hbase 0 (by decide)
  have e0_1_1 := hbase 1 (by decide)
  have e0_1_2 := hbase 2 (by decide)
  have e0_1_3 := hbase 3 (by decide)
  obtain ⟨s0_2, hp0_2⟩ := h 0 2 (by decide)
  have e0_2_0 := hp0_2 0 (by decide)
  have e0_2_1 := hp0_2 1 (by decide)
  have e0_2_2 := hp0_2 2 (by decide)
  have e0_2_3 := hp0_2 3 (by decide)
  obtain ⟨s1_2, hp1_2⟩ := h 1 2 (by decide)
  have e1_2_0 := hp1_2 0 (by decide)
  have e1_2_1 := hp1_2 1 (by decide)
  have e1_2_2 := hp1_2 2 (by decide)
  have e1_2_3 := hp1_2 3 (by decide)
  obtain ⟨s0_3, hp0_3⟩ := h 0 3 (by decide)
  have e0_3_0 := hp0_3 0 (by decide)
  have e0_3_1 := hp0_3 1 (by decide)
  have e0_3_2 := hp0_3 2 (by decide)
  have e0_3_3 := hp0_3 3 (by decide)
  obtain ⟨s2_3, hp2_3⟩ := h 2 3 (by decide)
  have e2_3_0 := hp2_3 0 (by decide)
  have e2_3_1 := hp2_3 1 (by decide)
  have e2_3_2 := hp2_3 2 (by decide)
  have e2_3_3 := hp2_3 3 (by decide)
  obtain ⟨s1_4, hp1_4⟩ := h 1 4 (by decide)
  have e1_4_0 := hp1_4 0 (by decide)
  have e1_4_1 := hp1_4 1 (by decide)
  have e1_4_2 := hp1_4 2 (by decide)
  have e1_4_3 := hp1_4 3 (by decide)
  obtain ⟨s2_4, hp2_4⟩ := h 2 4 (by decide)
  have e2_4_0 := hp2_4 0 (by decide)
  have e2_4_1 := hp2_4 1 (by decide)
  have e2_4_2 := hp2_4 2 (by decide)
  have e2_4_3 := hp2_4 3 (by decide)
  obtain ⟨s0_7, hp0_7⟩ := h 0 7 (by decide)
  have e0_7_0 := hp0_7 0 (by decide)
  have e0_7_1 := hp0_7 1 (by decide)
  have e0_7_2 := hp0_7 2 (by decide)
  have e0_7_3 := hp0_7 3 (by decide)
  obtain ⟨s1_7, hp1_7⟩ := h 1 7 (by decide)
  have e1_7_0 := hp1_7 0 (by decide)
  have e1_7_1 := hp1_7 1 (by decide)
  have e1_7_2 := hp1_7 2 (by decide)
  have e1_7_3 := hp1_7 3 (by decide)
  obtain ⟨s0_5, hp0_5⟩ := h 0 5 (by decide)
  have e0_5_0 := hp0_5 0 (by decide)
  have e0_5_1 := hp0_5 1 (by decide)
  have e0_5_2 := hp0_5 2 (by decide)
  have e0_5_3 := hp0_5 3 (by decide)
  obtain ⟨s5_7, hp5_7⟩ := h 5 7 (by decide)
  have e5_7_0 := hp5_7 0 (by decide)
  have e5_7_1 := hp5_7 1 (by decide)
  have e5_7_2 := hp5_7 2 (by decide)
  have e5_7_3 := hp5_7 3 (by decide)
  obtain ⟨s2_6, hp2_6⟩ := h 2 6 (by decide)
  have e2_6_0 := hp2_6 0 (by decide)
  have e2_6_1 := hp2_6 1 (by decide)
  have e2_6_2 := hp2_6 2 (by decide)
  have e2_6_3 := hp2_6 3 (by decide)
  obtain ⟨s5_6, hp5_6⟩ := h 5 6 (by decide)
  have e5_6_0 := hp5_6 0 (by decide)
  have e5_6_1 := hp5_6 1 (by decide)
  have e5_6_2 := hp5_6 2 (by decide)
  have e5_6_3 := hp5_6 3 (by decide)
  obtain ⟨s1_8, hp1_8⟩ := h 1 8 (by decide)
  have e1_8_0 := hp1_8 0 (by decide)
  have e1_8_1 := hp1_8 1 (by decide)
  have e1_8_2 := hp1_8 2 (by decide)
  have e1_8_3 := hp1_8 3 (by decide)
  obtain ⟨s6_8, hp6_8⟩ := h 6 8 (by decide)
  have e6_8_0 := hp6_8 0 (by decide)
  have e6_8_1 := hp6_8 1 (by decide)
  have e6_8_2 := hp6_8 2 (by decide)
  have e6_8_3 := hp6_8 3 (by decide)
  obtain ⟨s4_9, hp4_9⟩ := h 4 9 (by decide)
  have e4_9_0 := hp4_9 0 (by decide)
  have e4_9_1 := hp4_9 1 (by decide)
  have e4_9_2 := hp4_9 2 (by decide)
  have e4_9_3 := hp4_9 3 (by decide)
  obtain ⟨s6_9, hp6_9⟩ := h 6 9 (by decide)
  have e6_9_0 := hp6_9 0 (by decide)
  have e6_9_1 := hp6_9 1 (by decide)
  have e6_9_2 := hp6_9 2 (by decide)
  have e6_9_3 := hp6_9 3 (by decide)
  obtain ⟨s3_10, hp3_10⟩ := h 3 10 (by decide)
  have e3_10_0 := hp3_10 0 (by decide)
  have e3_10_1 := hp3_10 1 (by decide)
  have e3_10_2 := hp3_10 2 (by decide)
  have e3_10_3 := hp3_10 3 (by decide)
  obtain ⟨s5_10, hp5_10⟩ := h 5 10 (by decide)
  have e5_10_0 := hp5_10 0 (by decide)
  have e5_10_1 := hp5_10 1 (by decide)
  have e5_10_2 := hp5_10 2 (by decide)
  have e5_10_3 := hp5_10 3 (by decide)
  obtain ⟨s3_11, hp3_11⟩ := h 3 11 (by decide)
  have e3_11_0 := hp3_11 0 (by decide)
  have e3_11_1 := hp3_11 1 (by decide)
  have e3_11_2 := hp3_11 2 (by decide)
  have e3_11_3 := hp3_11 3 (by decide)
  obtain ⟨s4_11, hp4_11⟩ := h 4 11 (by decide)
  have e4_11_0 := hp4_11 0 (by decide)
  have e4_11_1 := hp4_11 1 (by decide)
  have e4_11_2 := hp4_11 2 (by decide)
  have e4_11_3 := hp4_11 3 (by decide)
  simp [c, p, pts] at e0_1_0 e0_1_1 e0_1_2 e0_1_3 e0_2_0 e0_2_1 e0_2_2 e0_2_3 e1_2_0 e1_2_1 e1_2_2 e1_2_3 e0_3_0 e0_3_1 e0_3_2 e0_3_3 e2_3_0 e2_3_1 e2_3_2 e2_3_3 e1_4_0 e1_4_1 e1_4_2 e1_4_3 e2_4_0 e2_4_1 e2_4_2 e2_4_3 e0_7_0 e0_7_1 e0_7_2 e0_7_3 e1_7_0 e1_7_1 e1_7_2 e1_7_3 e0_5_0 e0_5_1 e0_5_2 e0_5_3 e5_7_0 e5_7_1 e5_7_2 e5_7_3 e2_6_0 e2_6_1 e2_6_2 e2_6_3 e5_6_0 e5_6_1 e5_6_2 e5_6_3 e1_8_0 e1_8_1 e1_8_2 e1_8_3 e6_8_0 e6_8_1 e6_8_2 e6_8_3 e4_9_0 e4_9_1 e4_9_2 e4_9_3 e6_9_0 e6_9_1 e6_9_2 e6_9_3 e3_10_0 e3_10_1 e3_10_2 e3_10_3 e5_10_0 e5_10_1 e5_10_2 e5_10_3 e3_11_0 e3_11_1 e3_11_2 e3_11_3 e4_11_0 e4_11_1 e4_11_2 e4_11_3
  intro i k hi hk
  have h_i : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 := by omega
  have h_k : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases h_i with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases h_k with rfl | rfl | rfl | rfl <;> simp [c,p,pts] <;> grind

-- Exact scaled length identity for the rational time t = 3/5.
theorem scaled_flex_delta (x y z w : Rat) :
    (5*x+3*y)^2+(4*y)^2+(5*z)^2+(5*w)^2-25*(x^2+y^2+z^2+w^2)=30*x*y := by
  grind

#print axioms valid_supports
#print axioms actual_edges
#print axioms all_vertices
#print axioms diagonal_obstruction
#print axioms universal_parallel
#print axioms scaled_flex_delta
end HSWReview14

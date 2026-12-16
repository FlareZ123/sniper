import Std

namespace TangentSeven33

def weights : Array Nat := #[0,2,3,5,6,7,11]
def w (i : Fin 7) : Nat := weights[i.val]!
def expected : List (Nat × Nat × Nat × Nat) :=
  [(0,1,4,6),(0,2,3,6),(0,3,5,5),(0,4,4,5),(1,2,2,6),
   (1,2,5,5),(1,3,3,5),(1,3,4,4),(2,2,4,5),(2,3,3,4)]

-- Sorted four-term multisets exhaust all length-four factorizations.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem exact_sorted_factorizations : ∀ a b c d : Fin 7,
    (a.val ≤ b.val ∧ b.val ≤ c.val ∧ c.val ≤ d.val ∧ w a + w b + w c + w d = 19) ↔
    (a.val,b.val,c.val,d.val) ∈ expected := by decide

theorem only_length_four (n l : Nat) (hn : 20 ≤ n)
    (hlo : n*l ≤ 4*n+19) (hhi : 4*n+19 ≤ (n+11)*l) : l=4 := by
  by_cases h : l=4
  · exact h
  · have hcase : l≤3 ∨ 5≤l := by omega
    cases hcase with
    | inl h =>
      have hb := Nat.mul_le_mul_left (n+11) h
      have hb' : (n+11)*l ≤ 3*n+33 := by
        calc
          _ ≤ (n+11)*3 := hb
          _ = 3*n+33 := by omega
      omega
    | inr h =>
      have hb := Nat.mul_le_mul_left n h
      have hb' : 5*n ≤ n*l := by
        calc
          _ = n*5 := by omega
          _ ≤ _ := hb
      omega

theorem generators_minimal_range (n : Nat) (hn : 20 ≤ n) : n+11 < 2*n := by omega

theorem common_divisor_one (n d : Nat) (_h1 : d ∣ n) (h2 : d ∣ n+2) (h3 : d ∣ n+3) : d ∣ 1 := by
  have h := Nat.dvd_sub h3 h2
  have he : n+3-(n+2)=1 := by omega
  rwa [he] at h

def subset (a b : Nat) : Bool := (a &&& b) == a
def bits (a : Nat) : Nat := (List.range 7).countP (fun i => a.testBit i)
def face (fs : List Nat) (a : Nat) : Bool := fs.any (fun b => subset a b)
def erasePair (c : Nat → Bool) (t s : Nat) (a : Nat) : Bool := c a && a != t && a != s
-- Strict supersets of free face t consist exactly of its unique cofacet s.
def freePair (c : Nat → Bool) (t s : Nat) : Bool :=
  c t && c s && subset t s && bits t+1 == bits s &&
  (List.range 128).all (fun a => !(c a && subset t a) || a==t || a==s)

def support (f : Nat × Nat × Nat × Nat) : Nat :=
  (1 <<< f.1) ||| (1 <<< f.2.1) ||| (1 <<< f.2.2.1) ||| (1 <<< f.2.2.2)
def initial : Nat → Bool := face (expected.map support)
def after1 : Nat → Bool := erasePair initial 82 83
def after2 : Nat → Bool := erasePair after1 80 81
def after3 : Nat → Bool := erasePair after2 76 77
def after4 : Nat → Bool := erasePair after3 72 73

def baseFacets : List Nat := [7,19,13,41,49,38,42,26,52,28]
def subdivFacets : List Nat := [67,69,70,19,13,41,49,38,42,26,52,28]

theorem supports : expected.map support = [83,77,41,49,70,38,42,26,52,28] := by decide

theorem exact_collapses : freePair initial 82 83 = true ∧ freePair after1 80 81 = true ∧
    freePair after2 76 77 = true ∧ freePair after3 72 73 = true := by decide

theorem collapse_result : ∀ a : Fin 128, after4 a.val = face subdivFacets a.val := by decide

theorem subdiv_identity : subdivFacets = [67,69,70] ++ baseFacets.tail := by decide

-- Verify the projective-plane triangulation: 6 vertices, 15 edges,
-- 10 triangles; every edge has degree 2.  Vertex 0 has link 1-2-3-5-4-1.
def baseEdges : List Nat := (List.range 64).filter (fun a => bits a == 2)
def baseTriangles : List Nat := (List.range 64).filter (fun a => bits a == 3 && face baseFacets a)
def edgeDeg (a : Nat) : Nat := baseTriangles.countP (fun b => subset a b)

theorem base_pattern : baseEdges.length = 15 ∧ baseTriangles.length = 10 ∧
    baseEdges.all (fun a => edgeDeg a == 2) = true := by decide

theorem base_link : (baseTriangles.filter (fun a => a.testBit 0)).map (fun a => a-1) = [6,12,18,40,48] := by decide

-- All maximal triangles in the six-vertex projective plane cannot
-- simultaneously meet two complementary color classes.
theorem projective_plane_not_two_colorable : ∀ a : Fin 64,
    baseFacets.any (fun f => subset f a.val || subset f (63-a.val)) = true := by decide

#print axioms exact_sorted_factorizations
#print axioms only_length_four
#print axioms generators_minimal_range
#print axioms common_divisor_one
#print axioms supports
#print axioms exact_collapses
#print axioms collapse_result
#print axioms subdiv_identity
#print axioms base_pattern
#print axioms base_link
#print axioms projective_plane_not_two_colorable
end TangentSeven33

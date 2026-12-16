import Std

namespace Cheeger14Director

abbrev Vertex := Fin 14
abbrev Mask := Vertex → Bool
def maskOfNat (n : Nat) : Mask := fun v => n.testBit v.val

/-- Universal hub, cliques 1..4, 5..8, 9..13, and five matching edges. -/
def edges : List (Vertex × Vertex) := [
 (0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(0,13),
 (1,2),(1,3),(1,4),(2,3),(2,4),(3,4),
 (5,6),(5,7),(5,8),(6,7),(6,8),(7,8),
 (9,10),(9,11),(9,12),(9,13),(10,11),(10,12),(10,13),(11,12),(11,13),(12,13),
 (1,5),(2,9),(3,10),(6,11),(7,12)]
def vertices : List Vertex := [0,1,2,3,4,5,6,7,8,9,10,11,12,13]
def mem (m : Mask) (v : Vertex) : Bool := m v
def size (m : Mask) : Nat := vertices.countP (mem m)
def cut (m : Mask) : Nat := edges.countP (fun e => mem m e.1 != mem m e.2)
def spikeMass (m : Mask) : Nat := if mem m 0 then 12 else 0
def admissible (m : Mask) : Prop := 0 < size m ∧ size m ≤ 7
instance (m : Mask) : Decidable (admissible m) := inferInstanceAs (Decidable (0 < size m ∧ size m ≤ 7))

theorem edge_order : ∀ e ∈ edges, e.1 < e.2 := by decide
theorem edge_nodup : edges.Nodup := by decide
theorem edge_count : edges.length = 40 := by decide
theorem vertex_nodup : vertices.Nodup := by decide
theorem vertex_complete : ∀ v : Vertex, v ∈ vertices := by decide

def val (a : Bool) : Nat := if a then 1 else 0
def cross (a b : Bool) : Nat := val (a != b)
def cnt4 (a b c d : Bool) := val a + val b + val c + val d
def cnt5 (a b c d e : Bool) := cnt4 a b c d + val e
def cl4 (a b c d : Bool) := cross a b + cross a c + cross a d + cross b c + cross b d + cross c d
def cl5 (a b c d e : Bool) := cl4 a b c d + cross a e + cross b e + cross c e + cross d e

theorem val_le (a : Bool) : val a ≤ 1 := by cases a <;> decide
theorem cross_diff (a b : Bool) : val a ≤ val b + cross a b ∧ val b ≤ val a + cross a b := by cases a <;> cases b <;> decide
theorem clique4 (a b c d : Bool) : cl4 a b c d = cnt4 a b c d * (4 - cnt4 a b c d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem clique5 (a b c d e : Bool) : cl5 a b c d e = cnt5 a b c d e * (5 - cnt5 a b c d e) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

def pairLB (s t k a b : Nat) := max (a - ((s-k)+b)) (b - ((t-k)+a))

theorem match_one (a b c d e f g h : Bool) : pairLB 4 4 1 (cnt4 a b c d) (cnt4 e f g h) ≤ cross a e := by
  have h1 := cross_diff a e
  have hb := val_le b; have hc := val_le c; have hd := val_le d
  have hf := val_le f; have hg := val_le g; have hh := val_le h
  unfold pairLB cnt4
  omega

theorem match_two (a b c d e f g h i : Bool) : pairLB 4 5 2 (cnt4 a b c d) (cnt5 e f g h i) ≤ cross a e + cross b f := by
  have h1 := cross_diff a e; have h2 := cross_diff b f
  have hc := val_le c; have hd := val_le d
  have hg := val_le g; have hh := val_le h; have hi := val_le i
  unfold pairLB cnt5 cnt4
  omega

def A (m : Mask) := cnt4 (mem m 1) (mem m 2) (mem m 3) (mem m 4)
def B (m : Mask) := cnt4 (mem m 5) (mem m 6) (mem m 7) (mem m 8)
def C (m : Mask) := cnt5 (mem m 9) (mem m 10) (mem m 11) (mem m 12) (mem m 13)
def hubPart (h : Bool) (p : Nat) := if h then 13-p else p
def lower (h : Bool) (a b c : Nat) := hubPart h (a+b+c) + a*(4-a) + b*(4-b) + c*(5-c) + pairLB 4 4 1 a b + pairLB 4 5 2 a c + pairLB 4 5 2 b c

theorem size_eq (m : Mask) : size m = val (mem m 0) + A m + B m + C m := by
  simp only [size, vertices, List.countP_cons, List.countP_nil, A, B, C, cnt4, cnt5, val]
  omega

theorem profile_bounds (m : Mask) : A m ≤ 4 ∧ B m ≤ 4 ∧ C m ≤ 5 := by
  have h1 := val_le (mem m 1); have h2 := val_le (mem m 2); have h3 := val_le (mem m 3); have h4 := val_le (mem m 4)
  have h5 := val_le (mem m 5); have h6 := val_le (mem m 6); have h7 := val_le (mem m 7); have h8 := val_le (mem m 8)
  have h9 := val_le (mem m 9); have h10 := val_le (mem m 10); have h11 := val_le (mem m 11); have h12 := val_le (mem m 12); have h13 := val_le (mem m 13)
  unfold A B C cnt5 cnt4
  omega

theorem cross_hub (h x : Bool) : cross h x = if h then 1-val x else val x := by cases h <;> cases x <;> decide

def hubEdges (m : Mask) := cross (mem m 0) (mem m 1) + cross (mem m 0) (mem m 2) + cross (mem m 0) (mem m 3) + cross (mem m 0) (mem m 4) + cross (mem m 0) (mem m 5) + cross (mem m 0) (mem m 6) + cross (mem m 0) (mem m 7) + cross (mem m 0) (mem m 8) + cross (mem m 0) (mem m 9) + cross (mem m 0) (mem m 10) + cross (mem m 0) (mem m 11) + cross (mem m 0) (mem m 12) + cross (mem m 0) (mem m 13)

theorem hub_eq (m : Mask) : hubEdges m = hubPart (mem m 0) (A m+B m+C m) := by
  have h1 := val_le (mem m 1); have h2 := val_le (mem m 2); have h3 := val_le (mem m 3); have h4 := val_le (mem m 4)
  have h5 := val_le (mem m 5); have h6 := val_le (mem m 6); have h7 := val_le (mem m 7); have h8 := val_le (mem m 8)
  have h9 := val_le (mem m 9); have h10 := val_le (mem m 10); have h11 := val_le (mem m 11); have h12 := val_le (mem m 12); have h13 := val_le (mem m 13)
  unfold hubEdges hubPart A B C cnt5 cnt4
  simp only [cross_hub]
  cases hm : mem m 0 <;> simp <;> omega

def insideA (m : Mask) := cl4 (mem m 1) (mem m 2) (mem m 3) (mem m 4)
def insideB (m : Mask) := cl4 (mem m 5) (mem m 6) (mem m 7) (mem m 8)
def insideC (m : Mask) := cl5 (mem m 9) (mem m 10) (mem m 11) (mem m 12) (mem m 13)
def matchAB (m : Mask) := cross (mem m 1) (mem m 5)
def matchAC (m : Mask) := cross (mem m 2) (mem m 9) + cross (mem m 3) (mem m 10)
def matchBC (m : Mask) := cross (mem m 6) (mem m 11) + cross (mem m 7) (mem m 12)

theorem cut_eq (m : Mask) : cut m = hubEdges m + insideA m + insideB m + insideC m + matchAB m + matchAC m + matchBC m := by
  simp only [cut, edges, List.countP_cons, List.countP_nil, hubEdges, insideA, insideB, insideC, cl4, cl5, matchAB, matchAC, matchBC, cross, val]
  omega

theorem cut_lower (m : Mask) : lower (mem m 0) (A m) (B m) (C m) ≤ cut m := by
  have hA : insideA m = A m * (4-A m) := clique4 _ _ _ _
  have hB : insideB m = B m * (4-B m) := clique4 _ _ _ _
  have hC : insideC m = C m * (5-C m) := clique5 _ _ _ _ _
  have hAB : pairLB 4 4 1 (A m) (B m) ≤ matchAB m := match_one _ _ _ _ _ _ _ _
  have hAC := match_two (mem m 2) (mem m 3) (mem m 1) (mem m 4) (mem m 9) (mem m 10) (mem m 11) (mem m 12) (mem m 13)
  have hBC := match_two (mem m 6) (mem m 7) (mem m 5) (mem m 8) (mem m 11) (mem m 12) (mem m 9) (mem m 10) (mem m 13)
  have hAC' : pairLB 4 5 2 (A m) (C m) ≤ matchAC m := by
    simpa [cnt4,cnt5,A,C,matchAC,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using hAC
  have hBC' : pairLB 4 5 2 (B m) (C m) ≤ matchBC m := by
    simpa [cnt4,cnt5,B,C,matchBC,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using hBC
  rw [cut_eq, hub_eq, hA,hB,hC]
  unfold lower
  omega

-- Only 2*5*5*6 = 300 arithmetic profiles; all literal cut semantics above.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem profile_check : ∀ (h : Bool) (a b : Fin 5) (c : Fin 6),
    let q := val h+a.val+b.val+c.val
    let L := lower h a.val b.val c.val
    0 < q ∧ q ≤ 7 → 7*q ≤ 4*L ∧ (if h then 12 else 0) ≤ L := by decide

theorem every_cut (m : Mask) (hm : admissible m) : 7*size m ≤ 4*cut m ∧ spikeMass m ≤ cut m := by
  obtain ⟨ha,hb,hc⟩ := profile_bounds m
  have hp := profile_check (mem m 0) ⟨A m, by omega⟩ ⟨B m, by omega⟩ ⟨C m, by omega⟩
  dsimp only at hp
  rw [← size_eq m] at hp
  have h := hp hm
  have hl := cut_lower m
  unfold spikeMass
  omega

def tightMasks : List Mask := [maskOfNat 31, maskOfNat 481, maskOfNat 15873]
theorem tight_values (m : Mask) (hm : m ∈ tightMasks) : admissible m ∧ mem m 0 = true ∧ cut m = 12 := by
  simp [tightMasks] at hm
  rcases hm with h | h | h <;> subst m <;> decide
theorem tight_cover (v : Vertex) : ∃ m ∈ tightMasks, mem m v = true := by
  have h : ∀ v : Vertex, tightMasks.any (fun m => mem m v) = true := by decide
  exact List.any_eq_true.mp (h v)
theorem exact_cheeger_witness : admissible (maskOfNat 30) ∧ size (maskOfNat 30) = 4 ∧ cut (maskOfNat 30) = 7 := by decide
theorem strict_gap : 4*12 < 7*7 := by decide

#print axioms edge_order
#print axioms edge_nodup
#print axioms edge_count
#print axioms vertex_nodup
#print axioms vertex_complete
#print axioms clique4
#print axioms clique5
#print axioms match_one
#print axioms match_two
#print axioms size_eq
#print axioms profile_bounds
#print axioms hub_eq
#print axioms cut_eq
#print axioms cut_lower
#print axioms profile_check
#print axioms every_cut
#print axioms tight_values
#print axioms tight_cover
#print axioms exact_cheeger_witness
#print axioms strict_gap
end Cheeger14Director

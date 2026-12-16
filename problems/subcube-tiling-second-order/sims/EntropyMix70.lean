import Std
set_option linter.unusedSimpArgs false
namespace EntropyMix70

abbrev Vertex (d : Nat) := Fin d → Bool

def flip {d : Nat} (v : Vertex d) (i : Fin d) : Vertex d :=
  fun j => if j = i then !v j else v j

def square {d : Nat} (v : Vertex d) (i j : Fin d) (w : Vertex d) : Prop :=
  w = v ∨ w = flip v i ∨ w = flip v j ∨ w = flip (flip v i) j

-- A literal coordinate square agrees with its root off its two directions.
theorem square_off {d : Nat} {v w : Vertex d} {i j k : Fin d}
    (hw : square v i j w) (hki : k ≠ i) (hkj : k ≠ j) : w k = v k := by
  rcases hw with rfl | rfl | rfl | rfl <;> simp [flip,hki,hkj]

-- If a literal coordinate edge is inside a square, its free coordinate
-- is one of the square's free coordinates. This is the geometric charging
-- step in the bound on the number of 2- and 3-tile collision squares.
theorem edge_in_square {d : Nat} {v w : Vertex d} {i j k : Fin d}
    (hw : square v i j w) (hf : square v i j (flip w k)) : k = i ∨ k = j := by
  by_cases hki : k = i
  · exact Or.inl hki
  by_cases hkj : k = j
  · exact Or.inr hkj
  · have h1 := square_off hw hki hkj
    have h2 := square_off hf hki hkj
    simp [flip,h1] at h2

-- Re-rooting a square at any of its four points leaves the same literal face.
theorem flip_twice {d : Nat} (v : Vertex d) (i : Fin d) : flip (flip v i) i = v := by
  funext k
  by_cases hk : k = i <;> simp [flip,hk]

theorem flip_commute {d : Nat} (v : Vertex d) (i j : Fin d) :
    flip (flip v i) j = flip (flip v j) i := by
  funext k
  simp only [flip]
  split <;> split <;> grind

theorem square_reroot_first {d : Nat} (v w : Vertex d) (i j : Fin d) :
    square (flip v i) i j w ↔ square v i j w := by
  simp only [square, flip_twice]
  grind

theorem square_reroot_second {d : Nat} (v w : Vertex d) (i j : Fin d) :
    square (flip v j) i j w ↔ square v i j w := by
  have hh : flip (flip (flip v j) i) j = flip v i := by
    rw [flip_commute (flip v j) i j, flip_twice]
  simp only [square, hh, flip_twice, flip_commute v j i]
  grind

theorem square_reroot {d : Nat} {v u : Vertex d} {i j : Fin d}
    (hu : square v i j u) : ∀ w, square u i j w ↔ square v i j w := by
  intro w
  rcases hu with rfl | rfl | rfl | rfl
  · rfl
  · exact square_reroot_first v w i j
  · exact square_reroot_second v w i j
  · exact (square_reroot_second (flip v i) w i j).trans (square_reroot_first v w i j)

-- A square through an edge is determined by the other free direction.
-- Thus each fixed original edge is charged by at most d-1 squares.
theorem square_through_edge {d : Nat} {v u : Vertex d} {i j k : Fin d}
    (hu : square v i j u) (hf : square v i j (flip u k)) :
    ∃ l : Fin d, (∀ w, square v i j w ↔ square u k l w) ∧ (i ≠ j → k ≠ l) := by
  rcases edge_in_square hu hf with rfl | rfl
  · exact ⟨j,fun w => (square_reroot hu w).symm,fun h => h⟩
  · refine ⟨i,?_,fun h => Ne.symm h⟩
    intro w
    rw [← square_reroot hu w]
    simp only [square,flip_commute u i k]
    grind

-- Eight random priorities in two disjoint 4-blocks: 70 interleavings.
-- A bit 1 represents block A. Exactly half begin in B. Conditional on an
-- interleaving, 1 of 4 positions is the distinguished vertex's A-rank.
def pop8 (n : Nat) : Nat :=
  ((List.range 8).map (fun i => if n.testBit i then 1 else 0)).sum

def interleavings : List Nat := (List.range 256).filter (fun n => pop8 n == 4)

def Bfirst : List Nat := interleavings.filter (fun n => !(n.testBit 7))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem interleaving_count : interleavings.length = 70 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem Bfirst_count : Bfirst.length = 35 := by decide

-- The exact transfer weight: event distinguished v is first in its own
-- block and the other block is observed earlier has mass 35/(70*4)=1/8.
theorem exposure_weight : 8 * Bfirst.length = 4 * interleavings.length := by
  rw [Bfirst_count, interleaving_count]

-- The binomial moment for a deleted edge: the partner is certain, while
-- every other original-edge neighbor is retained with probability p.
-- Cross-multiplication version, with rational probability p=a/b.
theorem deleted_degree_moment (a b m : Nat) :
    a * b + a*a*m = a * (b+a*m) := by
  rw [Nat.mul_add, Nat.mul_assoc]

-- The exact limiting mixed upper root y=d b_d^2 is determined by
-- y^2+2y=2. This also fixes the pair-of-edges weight y/(1+y/2) algebra.
theorem root_identity (x : Rat) (h : x*x+2*x=2) : (x+1)*(x+1)=3 := by
  grind

theorem root_unique_nonneg (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : x*x+2*x=y*y+2*y) : x=y := by
  have hf : (x-y)*(x+y+2)=0 := by grind
  rcases Rat.mul_eq_zero.mp hf with h0 | h0
  · grind
  · have hxy := Rat.add_nonneg hx hy
    have h2 : (2 : Rat) ≤ x+y+2 := by
      simpa only [Rat.zero_add] using (Rat.add_le_add_right (a:=0) (b:=x+y) (c:=2)).2 hxy
    rw [h0] at h2
    exact False.elim ((by decide : ¬ (2 : Rat) ≤ 0) h2)

#print axioms square_off
#print axioms edge_in_square
#print axioms flip_twice
#print axioms flip_commute
#print axioms square_reroot_first
#print axioms square_reroot_second
#print axioms square_reroot
#print axioms square_through_edge
#print axioms interleaving_count
#print axioms Bfirst_count
#print axioms exposure_weight
#print axioms deleted_degree_moment
#print axioms root_identity
#print axioms root_unique_nonneg
end EntropyMix70

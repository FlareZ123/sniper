import Std

namespace PlanarSixSeven13
abbrev Pt := Rat × Rat

def X (a b : Rat) : List Pt := [(0,0),(a*(b-1),a-b),(-b,a),(-a,a-b+1),(b*(a-1),1-b),(a*b-a-b,1)]
def Y (a b : Rat) : List Pt := [(0,a-b),(b*(a-1),0),(-a,a),(a*(b-1),1-b),(-b,1),(a*b-a-b,a-b+1)]
def dir (a b : Rat) : Fin 5 → Pt
  | 0 => (1,0)
  | 1 => (0,1)
  | 2 => (1,1)
  | 3 => (1,a)
  | _ => (1,b)
def dot (d p : Pt) : Rat := d.1*p.1+d.2*p.2

def square : List (List Nat) := [
 [0,1,2,3,4,5],
 [1,2,3,0,5,4],
 [2,4,1,5,0,3],
 [3,5,0,4,2,1],
 [4,0,5,1,3,2],
 [5,3,4,2,1,0]]

-- For each of the five colors, the row -> column matching.
def matching : Fin 5 → List Nat
  | 0 => [0,3,4,2,1,5]
  | 1 => [1,0,2,5,3,4]
  | 2 => [2,1,0,4,5,3]
  | 3 => [3,2,5,0,4,1]
  | _ => [4,5,1,3,0,2]

theorem matching_permutation (j : Fin 5) : List.Perm (matching j) [0,1,2,3,4,5] := by
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hj with h|h|h|h|h <;> subst j <;> decide

theorem matched_projections (a b : Rat) (j : Fin 5) :
    (X a b).map (dot (dir a b j)) =
      (matching j).map (fun i => dot (dir a b j) ((Y a b)[i]!)) := by
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hj with h|h|h|h|h <;> subst j <;>
    simp [X,Y,dot,dir,matching] <;> grind

theorem equal_projection_multisets (a b : Rat) (j : Fin 5) :
    List.Perm ((X a b).map (dot (dir a b j))) ((Y a b).map (dot (dir a b j))) := by
  rw [matched_projections]
  have h := (matching_permutation j).map (fun i => dot (dir a b j) ((Y a b)[i]!))
  simpa [Y] using h

-- At least one of the first two points of X is missing from Y.  Thus the
-- construction cannot collapse even at exceptional parameter values.
theorem distinct_multisets (a b : Rat) (ha : a≠0) (ha1 : a≠1)
    (hb : b≠0) (hb1 : b≠1) (hab : a≠b) : ¬ List.Perm (X a b) (Y a b) := by
  intro h
  have h0 := h.mem_iff.mp (show ((0,0):Pt) ∈ X a b by simp [X])
  have h1 := h.mem_iff.mp (show ((a*(b-1),a-b):Pt) ∈ X a b by simp [X])
  simp [Y] at h0 h1
  have he : b=a+1 := by
    rcases h0 with h|h|h|h|h <;> grind
  rcases h1 with h|h|h|h|h|h <;> grind

-- Degree and component-size arithmetic used by the 6- and 7-point graph
-- pinning proof.  The integer r counts left vertices of a component.
theorem three_regular_split (n r : Nat) (hn : n=6 ∨ n=7)
    (hsmall : 3≤r) (hlarge : 3≤n-r) (hproper : r<n) :
    r=3 ∨ n-r=3 := by omega

theorem two_disjoint_three_cycles_impossible_seven (r : Nat)
    (h : 7=3+3+r) (hr : r=0 ∨ 2≤r) : False := by omega

theorem bad_triple_count (B : Nat) (h : 3*B≤15) : B≤5 ∧ B<10 := by omega

end PlanarSixSeven13
#print axioms PlanarSixSeven13.matching_permutation
#print axioms PlanarSixSeven13.matched_projections
#print axioms PlanarSixSeven13.equal_projection_multisets
#print axioms PlanarSixSeven13.distinct_multisets
#print axioms PlanarSixSeven13.three_regular_split
#print axioms PlanarSixSeven13.two_disjoint_three_cycles_impossible_seven
#print axioms PlanarSixSeven13.bad_triple_count

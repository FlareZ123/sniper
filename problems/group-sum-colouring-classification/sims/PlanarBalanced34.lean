import Std

namespace PlanarBalanced34

/-- The ceiling is represented by its two integer inequalities. -/
theorem leaf_slots (D j x : Nat) (hD : 3 ≤ D) (hj : 2 ≤ j)
    (hx : 1 ≤ x) (hlo : x ≤ j-1) (hhi : j-1 ≤ (D-2)*x) :
    x+2 ≤ j+1 ∧ j+1 ≤ D*x - 2*(x-1) := by
  have h : D = (D-2)+2 := by omega
  have hp : D*x = (D-2)*x+2*x := by
    calc
      D*x = ((D-2)+2)*x := congrArg (fun z => z*x) h
      _ = (D-2)*x+2*x := Nat.add_mul ..
  omega

/-- Boundary ports of a connected piece of a tree after one edge is cut. -/
theorem one_cut_ports (v d p : Nat) (hv : 1 ≤ v)
    (hdeg : 3*v ≤ d+p) (htree : d = 2*(v-1)+1) : v+1 ≤ p := by
  omega

/-- A nonempty middle component between two cut edges has a port. -/
theorem two_cut_ports (v d p : Nat) (hv : 1 ≤ v)
    (hdeg : 3*v ≤ d+p) (htree : d = 2*(v-1)+2) : v ≤ p := by
  omega

/-- In a planar bipartite graph of minimum degree three, 3y ≤ e ≤ 2n−4. -/
theorem planar_imbalance (x y j e : Nat) (hj : 2 ≤ j)
    (hy : x+j ≤ y) (hdeg : 3*y ≤ e) (hplanar : e+4 ≤ 2*(x+y)) :
    3*j+8 ≤ x+y := by
  omega

/-- At D=4 the balanced doubled-tree order cannot exceed the unbalanced lower bound. -/
theorem compare_cap_four (j x a b e : Nat) (hj : 2 ≤ j)
    (hx : 1 ≤ x) (hceil : 2*(x-1) ≤ j-2)
    (hgap : a+j ≤ b) (hmin : 3*b ≤ e) (hmax : e ≤ 4*a) :
    2*(j+2*x) ≤ a+b := by
  omega

/-- At D=5 the balanced doubled-tree order cannot exceed the unbalanced lower bound. -/
theorem compare_cap_five (j x a b e : Nat) (hj : 2 ≤ j)
    (hx : 1 ≤ x) (hceil : 3*(x-1) ≤ j-2)
    (hgap : a+j ≤ b) (hmin : 3*b ≤ e) (hmax : e ≤ 5*a) :
    2*(j+2*x) ≤ a+b := by
  omega

/-- For D≥6 the balanced order is at most 3j+2. -/
theorem compare_cap_large (D j x : Nat) (hD : 6 ≤ D) (hj : 2 ≤ j)
    (hx : 1 ≤ x) (hceil : (D-2)*(x-1) ≤ j-2) :
    2*(j+2*x) ≤ 3*j+2 := by
  have h : 4 ≤ D-2 := by omega
  have hp := Nat.mul_le_mul_right (x-1) h
  omega

/-- After rotating the cyclic origin, a cut interval and its one-port translate
    meet in all four intersections of their two splits. -/
def left (L i : Nat) : Prop := i < L
def shifted (L i : Nat) : Prop := 1 ≤ i ∧ i ≤ L

theorem translated_split_crosses (P L : Nat) (hL : 2 ≤ L)
    (hR : L+2 ≤ P) :
    (∃ i, i < P ∧ left L i ∧ shifted L i) ∧
    (∃ i, i < P ∧ left L i ∧ ¬ shifted L i) ∧
    (∃ i, i < P ∧ ¬ left L i ∧ shifted L i) ∧
    (∃ i, i < P ∧ ¬ left L i ∧ ¬ shifted L i) := by
  refine ⟨⟨1, ?_, ?_, ?_⟩, ⟨0, ?_, ?_, ?_⟩,
          ⟨L, ?_, ?_, ?_⟩, ⟨L+1, ?_, ?_, ?_⟩⟩ <;>
    first | omega | (simp only [left, shifted] <;> omega)

#print axioms leaf_slots
#print axioms one_cut_ports
#print axioms two_cut_ports
#print axioms planar_imbalance
#print axioms compare_cap_four
#print axioms compare_cap_five
#print axioms compare_cap_large
#print axioms translated_split_crosses

end PlanarBalanced34

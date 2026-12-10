import Std
def succRing (n i : Nat) : Nat := if i+1=n then 0 else i+1
def succDrop (n i : Nat) : Nat := if i+1=n then 2 else i+1
theorem rotate_ear (n : Nat) (hn : 4 ≤ n) :
  succRing n 0 = 1 ∧ succRing n 1 = 2 ∧
  succRing n (n-1) = 0 ∧ succDrop n (n-1) = 2 := by
  simp [succRing,succDrop]; omega
theorem rotate_other (n i : Nat) (hi : 2 ≤ i) (hj : i+1<n) :
  succRing n i = succDrop n i ∧ 3 ≤ succRing n i ∧ succRing n i < n := by
  have hne : i+1 ≠ n := by omega
  simp [succRing,succDrop,hne]; omega
inductive Walk {V : Type} (adj : V → V → Prop) : V → V → Prop where
 | refl (v : V) : Walk adj v v
 | edge {u v : V} : adj u v → Walk adj u v
 | trans {u v w : V} : Walk adj u v → Walk adj v w → Walk adj u w
theorem lift_walk {V W : Type} {a : V → V → Prop} {b : W → W → Prop}
    (f : V → W) (h : ∀ u v, a u v → Walk b (f u) (f v))
    {u v : V} (p : Walk a u v) : Walk b (f u) (f v) := by
  induction p with
  | refl v => exact Walk.refl _
  | edge e => exact h _ _ e
  | trans p q hp hq => exact Walk.trans hp hq
theorem ear_replacement {V : Type} {a : V → V → Prop} {u x y v : V}
    (h1 : a u x) (h2 : a x y) (h3 : a y v) : Walk a u v :=
  Walk.trans (Walk.edge h1) (Walk.trans (Walk.edge h2) (Walk.edge h3))
theorem one_leaf_component (I L : Nat) (h : 3*I+L=2*(I+L)-1) (hl : L=1) : I=0 := by omega
theorem forest_cut_three (v c : Nat) (hc : 1 ≤ c) (hv : c ≤ v) (h : v+2*c ≤ 3) : v=1 ∧ c=1 := by omega
theorem two_face_changes (x y : Nat) (hx : 3 ≤ x) (hy : 3 ≤ y) : 6 ≤ x+y := by omega
theorem square_cyclic_cut (n m : Nat) (hn : 8 ≤ n) (hm : 2*m=3*n) : n-4 ≤ m-8 := by omega
#print axioms rotate_ear
#print axioms rotate_other
#print axioms lift_walk
#print axioms ear_replacement
#print axioms one_leaf_component
#print axioms forest_cut_three
#print axioms two_face_changes
#print axioms square_cyclic_cut

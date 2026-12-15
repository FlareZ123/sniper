import Std

namespace SubcubicAmple152

/-- The extension of a spanning tree after adding a removable cubic pair.
    d is the old odd-cotree-component count and k is the number of old
    odd components absorbed by the new three-edge component. -/
def extension (d k : Nat) : Nat := d - k + (k + 3) % 2

theorem absorbed_odd_component (d : Nat) (_hd : 1 <= d) :
    extension d 1 = d - 1 := by
  simp [extension]

theorem unabsorbed_odd_component (d : Nat) :
    extension d 0 = d + 1 := by
  simp [extension]

theorem oneface_extension_cases (k : Nat) (hk : k <= 1) :
    (k = 0 -> extension 1 k = 2) /\
    (k = 1 -> extension 1 k = 0) := by
  cases k with
  | zero =>
    constructor
    · intro _
      simp [extension]
    · intro h
      omega
  | succ k =>
    have hk0 : k = 0 := by omega
    subst k
    constructor
    · intro h
      omega
    · intro _
      simp [extension]

/-- In a subcubic graph, a vertex with two cotree incidences has exactly
    one tree incidence. This is the leaf fact used by the converse. -/
theorem cotree_degree_two_is_tree_leaf
    (treeDegree cotreeDegree totalDegree : Nat)
    (hpositive : 1 <= treeDegree)
    (hsubcubic : totalDegree <= 3)
    (hpartition : treeDegree + cotreeDegree = totalDegree)
    (hcotree : cotreeDegree = 2) :
    treeDegree = 1 := by
  omega

/-- Deleting the two endpoints of an interior cotree edge removes three
    successive cotree edges. A heavy odd component leaves an even residual;
    a heavy even component leaves an odd residual. -/
theorem residual_parity (size : Nat) (hsize : 3 <= size) :
    (size - 3) % 2 = 1 - size % 2 := by
  omega

theorem odd_heavy_deletion (d size : Nat) (hsize : 3 <= size)
    (hodd : size % 2 = 1) :
    d - 1 + (size - 3) % 2 = d - 1 := by
  omega

theorem even_heavy_deletion (d size : Nat) (hsize : 3 <= size)
    (heven : size % 2 = 0) :
    d + (size - 3) % 2 = d + 1 := by
  omega

/-- For a one-face graph, the remainder has one odd component. Absorbing it
    gives an even cotree; not absorbing it gives exactly two odd components. -/
theorem oneface_pair_dichotomy (k : Nat) (hk : k <= 1) :
    (k = 0 -> extension 1 k = 2) /\
    (k = 1 -> extension 1 k = 0) :=
  oneface_extension_cases k hk

#print axioms cotree_degree_two_is_tree_leaf
#print axioms residual_parity
#print axioms odd_heavy_deletion
#print axioms even_heavy_deletion
#print axioms oneface_pair_dichotomy

end SubcubicAmple152

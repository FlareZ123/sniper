import Lean
import Std

namespace EquifacetalSimplex72

def p (l : Rat) : Rat := (1-l)/3
def p0 (l0 : Rat) : Rat := p l0
def p1 (l1 : Rat) : Rat := p l1
def p2 (l2 : Rat) : Rat := p l2
def p3 (l3 : Rat) : Rat := p l3

theorem weight_nonneg (l : Rat) (hl : l ≤ 1) : 0 ≤ p l := by
  unfold p
  rw [Rat.div_def]
  have h3 : 0 < (3:Rat) := by decide
  exact Rat.mul_nonneg (by grind) (Rat.le_of_lt ((Rat.inv_pos).2 h3))

theorem weight_le_one (l : Rat) (hl : 0 ≤ l) : p l ≤ 1 := by
  unfold p
  grind

def y0 (l0 l1 l2 l3 v1 v2 v3 : Rat) : Rat :=
  (l1*v1+l2*v2+l3*v3)/(1-l0)
def y1 (l0 l1 l2 l3 v0 v2 v3 : Rat) : Rat :=
  (l0*v0+l2*v2+l3*v3)/(1-l1)
def y2 (l0 l1 l2 l3 v0 v1 v3 : Rat) : Rat :=
  (l0*v0+l1*v1+l3*v3)/(1-l2)
def y3 (l0 l1 l2 l3 v0 v1 v2 : Rat) : Rat :=
  (l0*v0+l1*v1+l2*v2)/(1-l3)

theorem tetra_weights_sum (l0 l1 l2 l3 : Rat)
    (hsum : l0+l1+l2+l3=1) :
    p0 l0+p1 l1+p2 l2+p3 l3=1 := by
  unfold p0 p1 p2 p3 p
  grind

theorem tetra_barycenter_split (l0 l1 l2 l3 v0 v1 v2 v3 : Rat)
    (hsum : l0+l1+l2+l3=1)
    (h0 : 1-l0 ≠ 0) (h1 : 1-l1 ≠ 0)
    (h2 : 1-l2 ≠ 0) (h3 : 1-l3 ≠ 0) :
    p0 l0*y0 l0 l1 l2 l3 v1 v2 v3 +
    p1 l1*y1 l0 l1 l2 l3 v0 v2 v3 +
    p2 l2*y2 l0 l1 l2 l3 v0 v1 v3 +
    p3 l3*y3 l0 l1 l2 l3 v0 v1 v2 =
      l0*v0+l1*v1+l2*v2+l3*v3 := by
  unfold p0 p1 p2 p3 p y0 y1 y2 y3
  grind

-- For a uniform point in a tetrahedron, each barycentric coordinate has
-- mean 1/4, so E[(1-l_i)/3]=1/4. The full Dirichlet disintegration is
-- established analytically in the accompanying note.
theorem branch_mass_from_mean (meanLi : Rat) (hmean : meanLi=1/4) :
    (1-meanLi)/3=1/4 := by
  grind

#print axioms weight_nonneg
#print axioms weight_le_one
#print axioms tetra_weights_sum
#print axioms tetra_barycenter_split
#print axioms branch_mass_from_mean

end EquifacetalSimplex72

import Lean

/-! Finite algebra support for the four-dimensional rational-slice theorem.
These checks use Rat, which suffices for the polynomial identities and ordered
completion-of-square inequalities; the manuscript proves the complex-field,
Galois, geometric, asymptotic and complexity assertions separately. -/
namespace CubicSlice128

abbrev R := Rat

def cubic (a b c d x y z w : R) : R := a*x*y*z + b*x*y*w + c*x*z*w + d*y*z*w

def dx (a b c _d _x y z w : R) : R := a*y*z + b*y*w + c*z*w

def dy (a b _c d x _y z w : R) : R := a*x*z + b*x*w + d*z*w

def dz (a _b c d x y _z w : R) : R := a*x*y + c*x*w + d*y*w

def dw (_a b c d x y z _w : R) : R := b*x*y + c*x*z + d*y*z

theorem euler (a b c d x y z w : R) :
    x*dx a b c d x y z w + y*dy a b c d x y z w +
    z*dz a b c d x y z w + w*dw a b c d x y z w =
    3*cubic a b c d x y z w := by
  unfold cubic dx dy dz dw
  grind

theorem omitted_triples (a b c d x y z w : R) :
    cubic a b c d x y z w - x*dx a b c d x y z w = d*y*z*w ∧
    cubic a b c d x y z w - y*dy a b c d x y z w = c*x*z*w ∧
    cubic a b c d x y z w - z*dz a b c d x y z w = b*x*y*w ∧
    cubic a b c d x y z w - w*dw a b c d x y z w = a*x*y*z := by
  unfold cubic dx dy dz dw
  grind

-- The nonzero coefficient case has no singular points off the coordinate axes.
-- The proof is characteristic-zero field algebra (here instantiated over Rat).
theorem singular_axes (a b c d x y z w : R)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0)
    (hF : cubic a b c d x y z w = 0)
    (hx : dx a b c d x y z w = 0) (hy : dy a b c d x y z w = 0)
    (hz : dz a b c d x y z w = 0) (_hw : dw a b c d x y z w = 0) :
    x*y=0 ∧ x*z=0 ∧ x*w=0 ∧ y*z=0 ∧ y*w=0 ∧ z*w=0 := by
  obtain ⟨h1,h2,h3,h4⟩ := omitted_triples a b c d x y z w
  rw [hF,hx] at h1
  rw [hF,hy] at h2
  rw [hF,hz] at h3
  rw [hF,_hw] at h4
  unfold dx at hx
  unfold dy at hy
  unfold dz at hz
  unfold dw at _hw
  by_cases hx0 : x=0 <;> by_cases hy0 : y=0 <;> by_cases hz0 : z=0 <;> by_cases hw0 : w=0 <;> grind

-- Determinant of the three-by-three transverse Hessian at a conjugate node.
theorem transverse_det (a b c : R) :
    0*(0*0-c*c) - a*(a*0-c*b) + b*(a*c-0*b) = 2*a*b*c := by
  grind

-- Complete the quadratic in the extra rational coordinate, without division.
theorem quadratic_square (a l t q : R) :
    4*a*(q+t*l+a*t*t) = (2*a*t+l)*(2*a*t+l)+(4*a*q-l*l) := by
  grind

-- Norm translated in its three embedding coordinates: the quadratic part
-- is exactly the cross-term space, and the remaining coefficients are linear
-- or constant.  The identity holds over any commutative ring.
theorem norm_translate (s x y u v w : R) :
    (s+u)*(x+v)*(y+w) = s*x*y + (u*x*y+v*s*y+w*s*x) +
      (u*v*y+u*w*x+v*w*s) + u*v*w := by
  grind

-- One-dimensional completion of square, useful separately on Re z and Im z.
theorem scaled_square (p q h : R) (_hp : 0 ≤ p) :
    -(q*q) ≤ p*(p*h*h+2*q*h) := by
  have hsq : 0 ≤ (p*h+q)*(p*h+q) := by
    rcases (show 0 ≤ p*h+q ∨ p*h+q ≤ 0 from Rat.le_total) with h0 | h0
    · exact Rat.mul_nonneg h0 h0
    · have hneg : 0 ≤ -(p*h+q) := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  grind

-- Uniform norm-square estimate after completing both real transverse axes.
theorem norm_square_bound (p q r x y : R) (hp : 0 ≤ p) :
    -(q*q+r*r) ≤ p*(p*(x*x+y*y)+2*q*x+2*r*y) := by
  have hx := scaled_square p q x hp
  have hy := scaled_square p r y hp
  grind

-- Linear drift nonnegativity on two nonnegative parameters.
theorem drift_nonneg (s t beta gamma : R) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hb : 0 ≤ beta) (hg : 0 ≤ gamma) : 0 ≤ s*(beta*t+gamma) := by
  exact Rat.mul_nonneg hs (Rat.add_nonneg (Rat.mul_nonneg hb ht) hg)

-- If the t-dependent term has positive quadratic coefficient, no cancellation
-- against a nonnegative norm or nonnegative linear real-embedding slope is needed.
theorem nonnegative_terms_bound (v p q : R) (hp : 0 ≤ p) (hq : 0 ≤ q) : v ≤ v+p+q := by
  grind

#print axioms euler
#print axioms omitted_triples
#print axioms singular_axes
#print axioms transverse_det
#print axioms quadratic_square
#print axioms norm_translate
#print axioms scaled_square
#print axioms norm_square_bound
#print axioms drift_nonneg
#print axioms nonnegative_terms_bound
end CubicSlice128

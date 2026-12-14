import Lean

/-!
Exact algebraic components of the three-free-entry density theorem.

This file proves determinant affinity under a rank-one perturbation,
the cube-average and interpolation identities for a triaffine
polynomial, and rational affine-edge interpolation.  It does NOT claim
to formalize real density, the fixed-block rank reduction, or the
all-dimensions theorem in the accompanying manuscript.
-/

namespace ThreeStars146

def det2 {K : Type} [Lean.Grind.CommRing K] (a b c d : K) : K := a*d-b*c

def det3 {K : Type} [Lean.Grind.CommRing K]
    (a b c d e f g h i : K) : K :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem det2_rank_one_affine {K : Type} [Lean.Grind.CommRing K]
    (a b c d u v s t x : K) :
    det2 (a+x*u*s) (b+x*u*t) (c+x*v*s) (d+x*v*t) =
      det2 a b c d + x*(det2 (a+u*s) (b+u*t) (c+v*s) (d+v*t)
        - det2 a b c d) := by
  simp only [det2]
  grind

theorem det3_rank_one_affine {K : Type} [Lean.Grind.CommRing K]
    (a b c d e f g h i u v w s t z x : K) :
    det3 (a+x*u*s) (b+x*u*t) (c+x*u*z)
      (d+x*v*s) (e+x*v*t) (f+x*v*z)
      (g+x*w*s) (h+x*w*t) (i+x*w*z) =
    det3 a b c d e f g h i + x *
      (det3 (a+u*s) (b+u*t) (c+u*z)
        (d+v*s) (e+v*t) (f+v*z)
        (g+w*s) (h+w*t) (i+w*z) - det3 a b c d e f g h i) := by
  simp only [det3]
  grind

def triAffine {K : Type} [Lean.Grind.CommRing K]
    (a b c d e f g h x y z : K) : K :=
  a+b*x+c*y+d*z+e*x*y+f*x*z+g*y*z+h*x*y*z

theorem cube_average_identity {K : Type} [Lean.Grind.CommRing K]
    (a b c d e f g h x y z u v w : K) :
    triAffine a b c d e f g h (x+u) (y+v) (z+w) +
    triAffine a b c d e f g h (x+u) (y+v) (z-w) +
    triAffine a b c d e f g h (x+u) (y-v) (z+w) +
    triAffine a b c d e f g h (x+u) (y-v) (z-w) +
    triAffine a b c d e f g h (x-u) (y+v) (z+w) +
    triAffine a b c d e f g h (x-u) (y+v) (z-w) +
    triAffine a b c d e f g h (x-u) (y-v) (z+w) +
    triAffine a b c d e f g h (x-u) (y-v) (z-w) =
      8 * triAffine a b c d e f g h x y z := by
  simp only [triAffine]
  grind

-- Boolean-cube interpolation works even in rings of characteristic two.
theorem boolean_cube_interpolation {K : Type} [Lean.Grind.CommRing K]
    (a b c d e f g h x y z : K) :
    triAffine a b c d e f g h x y z =
    triAffine a b c d e f g h 0 0 0 * (1-x)*(1-y)*(1-z) +
    triAffine a b c d e f g h 0 0 1 * (1-x)*(1-y)*z +
    triAffine a b c d e f g h 0 1 0 * (1-x)*y*(1-z) +
    triAffine a b c d e f g h 0 1 1 * (1-x)*y*z +
    triAffine a b c d e f g h 1 0 0 * x*(1-y)*(1-z) +
    triAffine a b c d e f g h 1 0 1 * x*(1-y)*z +
    triAffine a b c d e f g h 1 1 0 * x*y*(1-z) +
    triAffine a b c d e f g h 1 1 1 * x*y*z := by
  simp only [triAffine]
  grind

theorem boolean_vertices_determine {K : Type} [Lean.Grind.CommRing K]
    (a b c d e f g h : K)
    (h000 : triAffine a b c d e f g h 0 0 0 = 0)
    (h001 : triAffine a b c d e f g h 0 0 1 = 0)
    (h010 : triAffine a b c d e f g h 0 1 0 = 0)
    (h011 : triAffine a b c d e f g h 0 1 1 = 0)
    (h100 : triAffine a b c d e f g h 1 0 0 = 0)
    (h101 : triAffine a b c d e f g h 1 0 1 = 0)
    (h110 : triAffine a b c d e f g h 1 1 0 = 0)
    (h111 : triAffine a b c d e f g h 1 1 1 = 0) :
    ∀ x y z, triAffine a b c d e f g h x y z = 0 := by
  intro x y z
  have hi := boolean_cube_interpolation a b c d e f g h x y z
  rw [h000, h001, h010, h011, h100, h101, h110, h111] at hi
  grind

-- The division here is exact Rat arithmetic, and the denominator is
-- proved nonzero from the hypotheses rather than supplied separately.
theorem rational_affine_edge_zero (p q : Rat) (hp : 0 < p) (hq : q < 0) :
    let theta := p / (p-q)
    0 < theta ∧ theta < 1 ∧ (1-theta)*p + theta*q = 0 := by
  dsimp
  have hn : p-q ≠ 0 := by grind
  have hi := Lean.Grind.Field.mul_inv_cancel hn
  have hd : 0 < p-q := by grind
  constructor
  · rw [Lean.Grind.Field.div_eq_mul_inv]
    exact Rat.mul_pos hp (Rat.inv_pos.mpr hd)
  constructor
  · apply (Rat.div_lt_iff hd).mpr
    grind
  · simp only [Lean.Grind.Field.div_eq_mul_inv]
    grind

theorem affine_coordinate_interpolation {K : Type} [Lean.Grind.CommRing K]
    (a b c d e f g h x0 x1 y z theta : K) :
    triAffine a b c d e f g h ((1-theta)*x0+theta*x1) y z =
      (1-theta)*triAffine a b c d e f g h x0 y z +
      theta*triAffine a b c d e f g h x1 y z := by
  simp only [triAffine]
  grind

theorem rational_edge_root (a b c d e f g h x0 x1 y z : Rat)
    (hp : 0 < triAffine a b c d e f g h x0 y z)
    (hq : triAffine a b c d e f g h x1 y z < 0) :
    ∃ theta : Rat, 0 < theta ∧ theta < 1 ∧
      triAffine a b c d e f g h ((1-theta)*x0+theta*x1) y z = 0 := by
  let p := triAffine a b c d e f g h x0 y z
  let q := triAffine a b c d e f g h x1 y z
  have hz := rational_affine_edge_zero p q hp hq
  refine ⟨p/(p-q), hz.1, hz.2.1, ?_⟩
  rw [affine_coordinate_interpolation]
  exact hz.2.2

#print axioms det2_rank_one_affine
#print axioms det3_rank_one_affine
#print axioms cube_average_identity
#print axioms boolean_cube_interpolation
#print axioms boolean_vertices_determine
#print axioms rational_affine_edge_zero
#print axioms affine_coordinate_interpolation
#print axioms rational_edge_root

end ThreeStars146

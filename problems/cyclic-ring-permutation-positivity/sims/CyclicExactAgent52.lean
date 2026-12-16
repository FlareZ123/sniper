import Std

namespace CyclicExactAgent52

def det (x y u v s t : Int) : Int := (u-x)*(t-y)-(s-x)*(v-y)

theorem slice_det (a m x y z u v w : Int) :
    det (a+m*x) u (a+m*y) v (a+m*z) w = m * det x u y v z w := by
  simp [det]
  grind

theorem affine_output_det (x y u v s t a b : Int) :
    det x (y-a-b*x) u (v-a-b*u) s (t-a-b*s) = det x y u v s t := by
  simp [det]
  grind

theorem first_point_change (x y u v s t dx dy m : Int) :
    det (x+m*dx) (y+m*dy) u v s t - det x y u v s t =
      m * (dy*(s-u)-dx*(t-v)) := by
  simp [det]
  grind

theorem axis_swap (x y u v s t : Int) :
    det y x v u t s = - det x y u v s t := by
  simp [det]
  grind

-- Two distinct 2-subsets of the three-element field have full sumset.
-- No claim of formalization of the entire finite search or geometry.
theorem two_shifts : ∀ a b c d e : Fin 3,
    a ≠ b → c ≠ d →
      a+c=e ∨ a+d=e ∨ b+c=e ∨ b+d=e := by decide

theorem triple_shift : ∀ a b c d e f g : Fin 3,
    a ≠ b → c ≠ d → e ≠ f →
      (a+c+e=g ∨ a+d+e=g ∨ b+c+e=g ∨ b+d+e=g) ∧
      (a+c+f=g ∨ a+d+f=g ∨ b+c+f=g ∨ b+d+f=g) := by decide

-- A permutation or constant of F_3 is affine on its three inputs.
theorem three_row_affine : ∀ a b c : Fin 3,
    ((a=b ∧ b=c) ∨ (a≠b ∧ b≠c ∧ a≠c)) → a+b+c=0 := by decide

-- If the missing cells are a noncollinear triple, the third points of the
-- opposite joins are its translate, and each join of two such points
-- meets the third row in the other occupied cell, not a missing or E cell.
theorem missing_triangle : ∀ a b c : Fin 3,
    a+b+c ≠ 0 →
      let e0 := -(b+c); let e1 := -(a+c); let e2 := -(a+b)
      e0 ≠ a ∧ e1 ≠ b ∧ e2 ≠ c ∧ e0+e1+e2 ≠ 0 ∧
      -(e0+e1) ≠ c ∧ -(e0+e1) ≠ e2 ∧
      -(e0+e2) ≠ b ∧ -(e0+e2) ≠ e1 ∧
      -(e1+e2) ≠ a ∧ -(e1+e2) ≠ e0 := by decide

#print axioms slice_det
#print axioms affine_output_det
#print axioms first_point_change
#print axioms axis_swap
#print axioms two_shifts
#print axioms triple_shift
#print axioms three_row_affine
#print axioms missing_triangle
end CyclicExactAgent52

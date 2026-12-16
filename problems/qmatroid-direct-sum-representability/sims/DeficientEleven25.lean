import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Arithmetic and scalar checks for the deficient-triple degree-eleven proof.
The projective geometry, Galois descent, bundle degeneracy and multiplication
kernel correspondence are established in the prose, not formalized here. -/
namespace DeficientEleven25
variable {F : Type} [Field F]

-- Quotient of F^4 by span((a0,a1,0,0)): the first quotient coordinate.
theorem quotient_cancel (a0 a1 c : F) :
    a0 * (c * a1) - a1 * (c * a0) = 0 := by grind

theorem quotient_zero (a0 a1 x0 x1 : F)
    (ha : a0 ≠ 0 ∨ a1 ≠ 0) (h : a0*x1-a1*x0=0) :
    ∃ c : F, x0 = c*a0 ∧ x1 = c*a1 := by
  rcases ha with ha | ha
  · refine ⟨x0/a0, ?_, ?_⟩ <;> grind
  · refine ⟨x1/a1, ?_, ?_⟩ <;> grind

-- A second linear pencil pointwise proportional to the coordinate pencil
-- has a single proportionality scalar; three test directions suffice.
theorem linear_pencil_proportional (r00 r01 r10 r11 : F)
    (h10 : r10 = 0) (h01 : r01 = 0)
    (hs : (r10+r11)-(r00+r01)=0) :
    ∃ c : F, ∀ a0 a1 : F,
      r00*a0+r01*a1=c*a0 ∧ r10*a0+r11*a1=c*a1 := by
  refine ⟨r00, ?_⟩
  intro a0 a1
  constructor <;> grind

-- A conjugate orbit of nonexceptional curves on the del Pezzo surface
-- uses bidegree at most (4,4). If there are >=2 curves, any two intersect
-- in at most eight points in the P^1 x P^1 projection.
theorem conjugate_curve_bound (e a b : Nat)
    (he : 2 ≤ e) (ha : e*a ≤ 4) (hb : e*b ≤ 4) :
    2*a*b ≤ 8 := by
  have h1 := Nat.mul_le_mul_right a he
  have h2 := Nat.mul_le_mul_right b he
  have h3 : a ≤ 2 := by omega
  have h4 : b ≤ 2 := by omega
  have h5 := Nat.mul_le_mul h3 h4
  have h6 : a*b ≤ 4 := h5
  rw [Nat.mul_assoc]
  omega

-- A rank<=1 common divisor of bidegree <=(3,2) that is a norm of
-- two or more positive-bidegree geometric factors has each factor (1,1).
theorem small_norm_factor (e a b : Nat)
    (he : 2 ≤ e) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (h1 : e*a ≤ 3) (h2 : e*b ≤ 2) : e=2 ∧ a=1 ∧ b=1 := by
  have h3 := Nat.mul_le_mul_right a he
  have h4 := Nat.mul_le_mul_right b he
  have h5 := Nat.mul_le_mul_left e hb
  constructor
  · omega
  · constructor <;> omega

-- Norm factors of a (4,2) purity biform, or (4,3) determinant,
-- cannot have two conjugate components meeting in eleven distinct points.
theorem determinant_norm_intersection (e a b : Nat)
    (he : 2 ≤ e) (ha : e*a ≤ 4) (hb : e*b ≤ 3) :
    2*a*b ≤ 4 := by
  have h1 := Nat.mul_le_mul_right a he
  have h2 := Nat.mul_le_mul_right b he
  have h3 : a ≤ 2 := by omega
  have h4 : b ≤ 1 := by omega
  have h5 : a*b ≤ 2 := Nat.mul_le_mul h3 h4
  rw [Nat.mul_assoc]
  omega

-- If both distinct mixed F-factors of a (4,3) form contain the orbit,
-- their mutual intersection has length at most seven. Check the finite
-- positive bidegree budget using the ordinary kernel evaluator.
theorem distinct_factor_intersection :
    ∀ a b c d : Fin 5,
      0 < a.val → 0 < b.val → 0 < c.val → 0 < d.val →
      a.val+c.val ≤ 4 → b.val+d.val ≤ 3 →
      a.val*d.val+c.val*b.val ≤ 7 := by decide

-- Top Chern/Segre intersection arithmetic for the rank-two projection
-- O(2,1) + O(1,1), and the (H+h)^3 calculation on S x P^1.
theorem projection_degree : (2+1)* (1+1)*2 - (2*1+1*1) = (9 : Nat) := by decide

theorem deficient_incidence_degree : 3*(2*2*2-1-1) = (18 : Nat) := by decide

theorem orbit_is_reduced (mult : Nat) (hm : 1 ≤ mult)
    (hdeg : 11*mult ≤ 18) : mult=1 := by omega

theorem null_degree_budget (d : Nat) (h1 : 11 ≤ 2*d) (h2 : d ≤ 9) :
    6 ≤ d ∧ d ≤ 9 ∧ 2*d-11 ≤ 7 := by omega
end DeficientEleven25
#print axioms DeficientEleven25.quotient_cancel
#print axioms DeficientEleven25.quotient_zero
#print axioms DeficientEleven25.linear_pencil_proportional
#print axioms DeficientEleven25.conjugate_curve_bound
#print axioms DeficientEleven25.small_norm_factor
#print axioms DeficientEleven25.determinant_norm_intersection
#print axioms DeficientEleven25.distinct_factor_intersection
#print axioms DeficientEleven25.projection_degree
#print axioms DeficientEleven25.deficient_incidence_degree
#print axioms DeficientEleven25.orbit_is_reduced
#print axioms DeficientEleven25.null_degree_budget

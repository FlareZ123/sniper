import Lean

/-! Independent review supplements for the Rubei interval-matrix correction.
These certify the literal failed cofactor generator, a rational kernel-rank
jump, and the specialization of Bernstein--Blekherman--Sinn's eliminant.
They do not formalize real linear algebra, polyhedral density, or rank-one
shortest paths. -/
namespace RubeiReview34

abbrev Vec3 := Fin 3 → Rat
abbrev Mat23 := Fin 2 → Vec3

def sourceRows : Mat23 := fun i j =>
  if i.val = j.val then 1 else 0

def sourceGenerator : Vec3 := fun j =>
  if j = 0 then -(sourceRows 0 1)
  else if j = 1 then sourceRows 0 0 else 0

def rowDot (M : Mat23) (i : Fin 2) (v : Vec3) : Rat :=
  M i 0 * v 0 + M i 1 * v 1 + M i 2 * v 2

theorem source_rank_two_anchor :
    sourceRows 0 0 * sourceRows 1 1 - sourceRows 0 1 * sourceRows 1 0 = 1 := by
  simp [sourceRows]
  grind

theorem cofactor_vector_not_in_full_kernel :
    rowDot sourceRows 0 sourceGenerator = 0 ∧
    rowDot sourceRows 1 sourceGenerator = 1 := by
  simp [rowDot, sourceGenerator, sourceRows]
  grind

theorem rational_square_not_five (x : Rat) : x ^ 2 ≠ 5 := by
  intro hx
  have hnum := congrArg Rat.num hx
  simp at hnum
  have hs : x.num * x.num = 5 := by simpa [Int.pow_succ] using hnum
  have hmod := congrArg (fun z : Int => z % 3) hs
  rw [Int.mul_emod] at hmod
  have hr : x.num % 3 = 0 ∨ x.num % 3 = 1 ∨ x.num % 3 = 2 := by omega
  rcases hr with h0 | h1 | h2 <;> simp_all

theorem nonsquare_discriminant (a b : Rat) (ha : a ≠ 0) :
    b*b-a*b-a*a ≠ 0 := by
  intro h
  have hinv : a * a⁻¹ = 1 := Rat.mul_inv_cancel a ha
  have heq : (2*b*a⁻¹-1)^2 = 5 := by grind
  exact rational_square_not_five _ heq

theorem elimination_identity (a b d1 d2 d3 d4 : Rat)
    (h1 : a*d2-a*d3+b*d1 = 0)
    (h2 : b*(d4-d2)-a*d3 = 0)
    (h3 : (b-a)*d4+a*d1-a*d3 = 0) :
    (b*b-a*b-a*a)*d2 = 0 := by grind

theorem rational_kernel_collapses (a b d1 d2 d3 d4 : Rat) (ha : a ≠ 0)
    (h1 : a*d2-a*d3+b*d1 = 0)
    (h2 : b*(d4-d2)-a*d3 = 0)
    (h3 : (b-a)*d4+a*d1-a*d3 = 0) :
    d2 = 0 ∧ a*d3 = b*d1 ∧ a*d4 = a*d1 := by
  have hh := elimination_identity a b d1 d2 d3 d4 h1 h2 h3
  have hz := nonsquare_discriminant a b ha
  have hdz : d2 = 0 := (Rat.mul_eq_zero.mp hh).resolve_left hz
  constructor
  · exact hdz
  constructor <;> grind

-- After column order (3,4,1,2), the four-star matrix has diagonal z,w,x,y.
-- BBS Example 3.1's two 2-by-2 and two 3-by-3 determinants specialize
-- respectively to -1, 1, z, and 1-z.
def det2 (a b c d : Rat) : Rat := a*d-b*c
def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def priorEliminant (z : Rat) : Rat :=
  det2 z 1 1 0 * det3 z 1 0 0 1 1 1 0 0 -
  det2 z 1 0 1 * det3 z 1 0 1 0 1 1 1 0

theorem prior_eliminant_specialization (z : Rat) :
    priorEliminant z = z*z-z-1 := by
  unfold priorEliminant det2 det3
  grind

#print axioms source_rank_two_anchor
#print axioms cofactor_vector_not_in_full_kernel
#print axioms nonsquare_discriminant
#print axioms elimination_identity
#print axioms rational_kernel_collapses
#print axioms prior_eliminant_specialization
end RubeiReview34

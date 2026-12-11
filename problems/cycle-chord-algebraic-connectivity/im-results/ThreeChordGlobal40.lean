import Std
open Lean.Grind
namespace ThreeChordGlobal40

-- Polynomial identities, cleared of denominators, in any commutative field.
section Field
variable {F : Type} [Field F]

theorem crossing_square (x y h D : F) :
    D*(x*x+y*y)+h*h+2*D*h*x*y =
      (h+D*x*y)*(h+D*x*y)+D*(x*x+y*y)-D*D*x*x*y*y := by grind
theorem disjoint_square (x y : F) :
    4*(x*x+y*y+x+y) = (2*x+1)*(2*x+1)+(2*y+1)*(2*y+1)-2 := by grind
theorem nested_square (x y : F) :
    4*(x*x+y*y+y-x) = (2*x-1)*(2*x-1)+(2*y+1)*(2*y+1)-2 := by grind
theorem compression_det (a H : F) :
    (2*(a-1))*(2*(a-3))-(4*H)*(4*H) =
      4*((a-1)*(a-3)-4*H*H) := by grind
theorem null_not_orthogonal (a H : F) :
    a*(-H)+(a-1)*H = -H := by grind
theorem inverse_numerator (a H : F) :
    (2*(a-3))*a*a-4*(4*H)*a*H+4*(2*(a-1))*H*H =
      2*a*a*(a-3)-(8*a+8)*H*H := by grind
theorem coefficient_split (a H : F) :
    (a*a*(a-3)-4*(a+1)*H*H)*(a-1) =
      a*a*((a-1)*(a-3)-4*H*H)+4*H*H := by grind
theorem coefficient_difference (a b : F) :
    b*b*(a-1)-a*a*(b-1) = (b-a)*(a*b-a-b) := by grind
end Field

-- Exact lattice/inertia scalar exclusions; integers represent twice offsets.
theorem period_budget (Q R : Nat) (hR : 2 ≤ R)
    (hForest : 3 ≤ 2*Q+R) (hGrid : 2*Q+2*R ≤ 4) : False := by omega
theorem lattice_a (a : Int) (h : 6 ≤ a) (odd : a % 2 = 1) : 7 ≤ a := by omega

-- Exact rational comparisons via positive-denominator integer products.
-- A=2a, B=2H.  The coefficient is num/den.
def num (A B : Int) : Int := A*A*((A-2)*(A-6)-4*B*B)+16*B*B
def den (A B : Int) : Int := 16*(A-2)*((A-2)*(A-6)-4*B*B)
theorem residue_1_value : num 9 0 * 112 = 81 * den 9 0 ∧ 0 < den 9 0 := by decide
theorem residue_3_value : num 7 0 * 80 = 49 * den 7 0 ∧ 0 < den 7 0 := by decide
theorem exclude_r1_small : num 7 1 * 16 = 13 * den 7 1 ∧ 3 * den 7 1 < 4 * num 7 1 ∧ 0 < den 7 1 := by decide
theorem exclude_r1_nonzero : 3 * den 9 2 < 4 * num 9 2 ∧ 0 < den 9 2 := by decide
theorem exclude_large_a : 3 * den 11 0 < 4 * num 11 0 ∧ 0 < den 11 0 := by decide
theorem exclude_r3_large : 2 * den 9 0 < 3 * num 9 0 := by decide
theorem feasible_r1 : 4 * num 9 0 < 3 * den 9 0 := by decide
theorem feasible_r3 : 3 * num 7 0 < 2 * den 7 0 := by decide

#print axioms crossing_square
#print axioms disjoint_square
#print axioms nested_square
#print axioms compression_det
#print axioms null_not_orthogonal
#print axioms inverse_numerator
#print axioms coefficient_split
#print axioms coefficient_difference
#print axioms period_budget
#print axioms lattice_a
#print axioms residue_1_value
#print axioms residue_3_value
#print axioms exclude_r1_small
#print axioms exclude_r1_nonzero
#print axioms exclude_large_a
#print axioms exclude_r3_large
#print axioms feasible_r1
#print axioms feasible_r3
end ThreeChordGlobal40

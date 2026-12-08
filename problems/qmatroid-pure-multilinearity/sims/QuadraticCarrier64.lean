import Std

/- Finite and logical cores of the quadratic-carrier argument.
   No native_decide, external axioms, or unproved assumptions. -/
namespace QuadraticCarrier64

-- A space of rank-one outer products cannot switch both factor lines.
-- The matrix argument reduces pairwise compatibility to this statement.
theorem commonFactor {I A B : Type} (i0 : I) (a : I → A) (b : I → B)
    (h : ∀ i j, a i = a j ∨ b i = b j) :
    (∀ i, a i = a i0) ∨ (∀ i, b i = b i0) := by
  classical
  by_cases ha : ∀ i, a i = a i0
  · exact Or.inl ha
  · right
    obtain ⟨j, hj⟩ := Classical.not_forall.mp ha
    have hb : b j = b i0 := (h j i0).resolve_left hj
    intro i
    by_cases hi : a i = a i0
    · have hne : a i ≠ a j := fun e => hj (e.symm.trans hi)
      exact ((h i j).resolve_left hne).trans hb
    · exact (h i i0).resolve_left hi

-- The two-by-two minor of a sum of two outer products is the product
-- of their column and row minors.  This verifies the F3 arithmetic.
theorem outerMinor : ∀ (a b c d e f g h : Fin 3),
    (a*e+c*g)*(b*f+d*h) - (a*f+c*h)*(b*e+d*g) =
      (a*d-b*c)*(e*h-f*g) := by decide

-- F9 = F3[i], i^2 = -1. Encoding a+3*b = a+b*i.
abbrev H := Fin 9

def re (x : H) : Nat := x.val % 3
def im (x : H) : Nat := x.val / 3
def mkH (a b : Nat) : H := ⟨(a%3)+3*(b%3), by omega⟩
def hadd (x y : H) : H := mkH (re x + re y) (im x + im y)
def hmul (x y : H) : H := mkH (re x * re y + 6 - im x * im y) (re x * im y + im x * re y)
-- Terms im x * im y are <=4, so +6 makes Nat subtraction exact mod 3.
def hscale (a : Nat) (x : H) : H := mkH (a*re x) (a*im x)
def lin (u v x : H) : H := hadd (hscale (re x) u) (hscale (im x) v)

theorem fieldBasics :
    (∀ x : H, hmul x 1 = x ∧ hmul 1 x = x) ∧
    (∀ x y : H, hmul x y = hmul y x) ∧
    (∀ x y z : H, hmul (hmul x y) z = hmul x (hmul y z)) ∧
    (∀ x y z : H, hmul x (hadd y z) = hadd (hmul x y) (hmul x z)) ∧
    (∀ x y : H, x ≠ 0 → y ≠ 0 → hmul x y ≠ 0) := by decide

-- Following normalization of the axes and diagonal, a line-preserving
-- F3-linear map on H^2 is (g,g).  Preservation of a nonrational slope
-- forces g(t)=t*g(1), which in turn fixes g on the basis 1,i.
-- This is the exact finite F9 form of the scalar-line rigidity lemma.
theorem scalarFromSlope : ∀ (u v t : H), im t ≠ 0 →
    lin u v t = hmul t u → ∀ x : H, lin u v x = hmul u x := by decide

-- Pair budget: in PG(2,3) there are 13 points and 13 lines;
-- 13 distinct projective lines in a 13-point set cover all pairs if
-- each line has four points and no pair lies in two lines.
theorem pairBudget : 13 * (4 * 3 / 2) = 13 * 12 / 2 := by decide

-- Cardinality bounds in the balanced ternary carrier proof.
theorem carrierBudget : (3^3 - 1)/2 = 13 ∧ (3^2 - 1)/2 = 4 ∧
    (3^4-1)/(3^2-1) = 10 ∧ 10-4 ≥ 5 := by decide

-- If a two-plane incidence contains at least two occurrences, the
-- projective-subspace count forces four unless it is the maximal 13.
theorem planeMultiplicity (n : Nat) (h : n = 0 ∨ n = 1 ∨ n = 4 ∨ n = 13)
    (h₂ : n ≥ 2) (hmax : n ≠ 13) : n = 4 := by omega

#print axioms commonFactor
#print axioms outerMinor
#print axioms fieldBasics
#print axioms scalarFromSlope
#print axioms pairBudget
#print axioms carrierBudget
#print axioms planeMultiplicity
end QuadraticCarrier64

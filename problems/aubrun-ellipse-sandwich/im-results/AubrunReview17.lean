import Lean
import Std
namespace AubrunReview17
open Lean.Grind Std
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
set_option linter.unusedSectionVars false

-- Completing the square for a symmetric positive-definite 2 by 2 matrix.
def form (a b c x y : R) : R := a*x*x + 2*b*x*y + c*y*y

theorem complete_square (a b c x y : R) :
    a*form a b c x y = (a*x+b*y)^2 + (a*c-b*b)*y^2 := by
  unfold form
  grind

theorem form_nonnegative (a b c x y : R) (ha : 0 < a) (hd : 0 < a*c-b*b) :
    0 ≤ form a b c x y := by
  have h1 := OrderedRing.sq_nonneg (a := a*x+b*y)
  have h2 := OrderedRing.sq_nonneg (a := y)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ a*c-b*b by grind) h2
  have h4 := complete_square a b c x y
  by_cases hn : 0 ≤ form a b c x y
  · exact hn
  · have h5 := OrderedRing.mul_pos ha (show 0 < - form a b c x y by grind)
    grind

theorem form_zero (a b c x y : R) (ha : 0 < a) (hd : 0 < a*c-b*b)
    (hz : form a b c x y = 0) : x=0 ∧ y=0 := by
  have h1 := OrderedRing.sq_nonneg (a := a*x+b*y)
  have h2 := OrderedRing.sq_nonneg (a := y)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ a*c-b*b by grind) h2
  have h4 := complete_square a b c x y
  have hy : y=0 := by
    by_cases hn : y=0
    · exact hn
    · have h5 : 0 < y^2 := by
        by_cases hp : 0 < y
        · have hh := OrderedRing.mul_pos hp hp
          grind
        · have hh : 0 < -y := by grind
          have hh2 := OrderedRing.mul_pos hh hh
          grind
      have h6 := OrderedRing.mul_pos hd h5
      grind
  constructor
  · subst y
    have hax : a*x=0 := by grind
    grind
  · exact hy

-- Exact uniqueness at the normalized zeroth-order sandwich.  The trace
-- condition is the moment inequality, with denominator 2 cleared.  The
-- determinant condition is exactly area(E) <= area(unit disk).
theorem normalized_ellipse_unique (a b c x y : R) (ha : 0 < a) (hc : 0 < c)
    (hd : 1 ≤ a*c-b*b) (hm : a+c+2*form a b c x y ≤ 2) :
    a=1 ∧ b=0 ∧ c=1 ∧ x=0 ∧ y=0 := by
  have hdpos : 0 < a*c-b*b := by grind
  have hq := form_nonnegative a b c x y ha hdpos
  have ht : a+c≤2 := by grind
  have ht0 : 0 ≤ a+c := by grind
  have hb2 := OrderedRing.sq_nonneg (a := b)
  have hac : 1 ≤ a*c := by grind
  have hdiff := OrderedRing.sq_nonneg (a := a-c)
  have hmult := OrderedRing.mul_nonneg (show 0 ≤ 2-(a+c) by grind) (show 0 ≤ 2+(a+c) by grind)
  have hac2 : a*c≤1 := by grind
  have hb : b=0 := by grind
  have heq : a*c=1 := by grind
  have htr2 : (a+c)^2 ≤ 4 := by grind
  have hsquares : (a-c)^2 + 4*(a*c) = (a+c)^2 := by grind
  have hdiff0 : (a-c)^2=0 := by grind
  have hsame : a=c := by grind
  have hone : a=1 := by
    have hpos : 0 < a+1 := by grind
    have hprod : (a-1)*(a+1)=0 := by grind
    grind
  have hc1 : c=1 := by grind
  have hq0 : form a b c x y=0 := by grind
  obtain ⟨hx,hy⟩ := form_zero a b c x y ha hdpos hq0
  exact ⟨hone,hb,hc1,hx,hy⟩

-- Exposing-polynomial algebra, using only unit-circle equations.  The
-- chord factor l is nonnegative on A by the geometric gap construction.
theorem circle_dot_bound (x y s t : R) (h1 : x*x+y*y=1) (h2 : s*s+t*t=1) :
    0 ≤ 1-x*s-y*t := by
  have h3 := OrderedRing.sq_nonneg (a := x-s)
  have h4 := OrderedRing.sq_nonneg (a := y-t)
  grind

theorem circle_dot_equality (x y s t : R) (h1 : x*x+y*y=1) (h2 : s*s+t*t=1) :
    1-x*s-y*t=0 ↔ x=s ∧ y=t := by
  constructor
  · intro h
    have h3 := OrderedRing.sq_nonneg (a := x-s)
    have h4 := OrderedRing.sq_nonneg (a := y-t)
    have h5 : (x-s)^2=0 ∧ (y-t)^2=0 := by grind
    grind
  · rintro ⟨rfl,rfl⟩
    grind

theorem exposing_zero_set (l x y s t : R) (hl : 0≤l)
    (h1 : x*x+y*y=1) (h2 : s*s+t*t=1) :
    0 ≤ l*(1-x*s-y*t) ∧
      (l*(1-x*s-y*t)=0 ↔ l=0 ∨ (x=s ∧ y=t)) := by
  have h3 := circle_dot_bound x y s t h1 h2
  refine ⟨OrderedRing.mul_nonneg hl h3, ?_⟩
  constructor
  · intro h
    by_cases hz : l=0
    · exact Or.inl hz
    · right
      apply (circle_dot_equality x y s t h1 h2).mp
      grind
  · rintro (hz | he)
    · grind
    · have h := (circle_dot_equality x y s t h1 h2).mpr he
      grind

#print axioms complete_square
#print axioms form_nonnegative
#print axioms form_zero
#print axioms normalized_ellipse_unique
#print axioms circle_dot_bound
#print axioms circle_dot_equality
#print axioms exposing_zero_set
end AubrunReview17

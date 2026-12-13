import Std

namespace AlternatingIFS102

/-- The two-step conjugacy is purely algebraic: F(U(F x)) = V x. -/
theorem two_step_conjugacy (F U V : Rat → Rat)
    (h : ∀ x, F (U (F x)) = V x) :
    ∀ x, F (U (V x)) = V (U (F x)) := by
  intro x
  rw [← h x]
  exact h (U (F x))

/-- Equal subdivision branch. -/
def U (s i x : Rat) : Rat := (i + x) / s

/-- Weighted subdivision branch. -/
def V (P p x : Rat) : Rat := P + p * x

/-- The domain and range maps in the two-step IFS. -/
def A (s i Pj pj x : Rat) : Rat := U s i (V Pj pj x)
def B (Pi pi s j x : Rat) : Rat := V Pi pi (U s j x)

theorem domain_map_formula (s i Pj pj x : Rat) :
    A s i Pj pj x = (i + Pj + pj * x) / s := by
  unfold A U V
  grind

theorem range_map_formula (Pi pi s j x : Rat) :
    B Pi pi s j x = Pi + pi * (j + x) / s := by
  unfold B U V
  grind

/-- The explicit r=4 nonuniform choice has four maps with the predicted contractions.
The formula checks one representative pair; the generic formulas above cover all pairs. -/
def p0 : Rat := 1 / 3
def p1 : Rat := 2 / 3
def P0 : Rat := 0
def P1 : Rat := 1 / 3

theorem example_A01 (x : Rat) :
    A 2 0 P1 p1 x = (1 + 2 * x) / 6 := by
  unfold A U V P1 p1
  grind

theorem example_B01 (x : Rat) :
    B P0 p0 2 1 x = x / 6 + 1 / 6 := by
  unfold B U V P0 p0
  grind

#print axioms two_step_conjugacy
#print axioms domain_map_formula
#print axioms range_map_formula
#print axioms example_A01
#print axioms example_B01

end AlternatingIFS102

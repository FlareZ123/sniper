import Std

namespace QuotientCoset119

-- A two-point right coset is represented by x and r x. No group theorem
-- is assumed here beyond the explicit fixed-point-free involution laws.
theorem opposite_of_distinct_in_pair {A : Type} (r : A → A)
    (hn : ∀ x, r x ≠ x)
    (x y : A) (hpair : x = y ∨ x = r y) :
    x ≠ r y ↔ x = y := by
  constructor
  · intro h
    rcases hpair with hxy | hxy
    · exact hxy
    · exact False.elim (h hxy)
  · intro hxy hbad
    exact hn y (hbad.symm.trans hxy)

-- If b commutes with the right involution, distinct targets in the
-- same two-point coset are equivalent to equality of the two first lifts.
theorem two_point_lift_step {A : Type} (r a b : A → A)
    (hn : ∀ x, r x ≠ x)
    (hb : ∀ x, b (r x) = r (b x)) (x y : A)
    (hpair : a x = b y ∨ a x = r (b y)) :
    a x ≠ b (r y) ↔ a x = b y := by
  rw [hb]
  exact opposite_of_distinct_in_pair r hn (a x) (b y) hpair

-- The reverse label map gives the unique next lift along a quotient cycle.
theorem transport_equation {A : Type} (a b bi : A → A)
    (hleft : ∀ x, bi (b x) = x) (hright : ∀ x, b (bi x) = x)
    (x y : A) : a x = b y ↔ y = bi (a x) := by
  constructor
  · intro h
    rw [h, hleft]
  · intro h
    rw [h, hright]

-- Propagation along a path with integer additive gains; later reducing
-- modulo a finite abelian kernel preserves this equality.
def follow : List Int → Int → Int
  | [], x => x
  | d :: ds, x => follow ds (x+d)

theorem follow_sum (ds : List Int) (x : Int) : follow ds x = x + ds.sum := by
  induction ds generalizing x with
  | nil => simp [follow]
  | cons d ds ih => simp [follow, ih, Int.add_assoc]

theorem cycle_zero (ds : List Int) (x : Int) : follow ds x = x ↔ ds.sum = 0 := by
  rw [follow_sum]
  omega

-- Every permutation of a three-element coordinate set is affine. The
-- finite statement enumerates exactly the six possible ordered triples.
theorem three_ports_affine (a b c : Fin 3)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ s : Fin 3, s ≠ 0 ∧ b = a+s ∧ c = a+s+s := by
  revert a b c
  decide

#print axioms opposite_of_distinct_in_pair
#print axioms two_point_lift_step
#print axioms transport_equation
#print axioms follow_sum
#print axioms cycle_zero
#print axioms three_ports_affine
end QuotientCoset119

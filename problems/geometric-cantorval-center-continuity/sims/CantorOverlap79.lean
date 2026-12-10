import Std

namespace CantorOverlap79

-- All geometric estimates are uniform on the rational enclosing interval.
-- h = q*q, b = 1/(1+q), t = h*b are treated as bounded scalars.
theorem separated_branches (q h b t : Rat)
    (hq0 : 1/4 <= q) (hq1 : q <= 7/25)
    (hh0 : 0 < h) (hh1 : h <= 49/625)
    (hb0 : 0 < b) (hb1 : b <= 4/5)
    (ht0 : 0 < t) (ht1 : t <= 196/3125) :
    2*h < 2*q-2*t ∧ 2*h < 1-3*q ∧
    2*h < 2*q-t ∧ t < 2*q ∧
    b-2*q+t < 3/8 ∧ 2*q < 1-q-t ∧
    2*t < 2*q ∧ 2*q < 4*q-2*t ∧ 2*q < 1-q ∧ 2*b < 2 := by
  grind

-- Lower bound for distances between odd-power shifts. We use bounds
-- 2*q*(1-q) >= 3/8, not the coarser 2*(1/4)*(1-7/25).
theorem odd_difference_lower (q : Rat)
    (hq0 : 1/4 <= q) (hq1 : q <= 7/25) :
    3/8 <= 2*q*(1-q) := by
  have h1 : 0 <= q-1/4 := by grind
  have h2 : 0 <= 3/4-q := by grind
  have h3 : 0 <= (q-1/4)*(3/4-q) := Rat.mul_nonneg h1 h2
  grind

-- The exact complementary branch identity. In a pair of decoded values
-- hx and 2q-hy, requiring their difference 2q-hS forces x+y=S.
theorem difference_forces_sum (q h x y S : Rat) (hh : 0 < h)
    (H : (2*q-h*y)-h*x = 2*q-h*S) : x+y=S := by
  grind

theorem sum_branch_pair (q h x y : Rat) (hh : 0 < h)
    (H : h*x+(2*q-h*y)=2*q) : x=y := by
  grind

theorem opposite_pair (q h x : Rat) : h*x + (2*q-h*x) = 2*q := by
  grind

-- No even-index collision: any normalized difference between points
-- with a common prefix is at most b, but the even shift exceeds b.
theorem even_shift_too_large (q b r : Rat)
    (hq : q <= 7/25) (hb : b <= 4/5) (hr : r <= q) :
    b < 2*(1-r) := by
  grind

-- At the decoded sum 2q, the two tails must be in opposite low branches.
-- All hypotheses are interval bounds; no fractal membership assumed.
theorem sum_branch_necessity (q t x y : Rat)
    (hq0 : 1/4 <= q) (hq1 : q <= 7/25) (ht0 : 0 <= t)
    (ht1 : t <= 196/3125)
    (hx : (0 <= x ∧ x <= t) ∨ (2*q-t <= x ∧ x <= 2*q) ∨ 1-q <= x)
    (hy : (0 <= y ∧ y <= t) ∨ (2*q-t <= y ∧ y <= 2*q) ∨ 1-q <= y)
    (H : x+y=2*q) :
    ((0 <= x ∧ x <= t) ∧ (2*q-t <= y ∧ y <= 2*q)) ∨
    ((0 <= y ∧ y <= t) ∧ (2*q-t <= x ∧ x <= 2*q)) := by
  grind

-- Unique possible pair for an odd-index normalized difference.
theorem odd_difference_branch_necessity (q t b x y : Rat)
    (hq0 : 1/4 <= q) (hq1 : q <= 7/25)
    (ht0 : 0 <= t) (ht1 : t <= 196/3125) (hb : b <= 4/5)
    (hx : (0 <= x ∧ x <= t) ∨ (2*q-t <= x ∧ x <= 2*q) ∨ (1-q <= x ∧ x <= b))
    (hy : (0 <= y ∧ y <= t) ∨ (2*q-t <= y ∧ y <= 2*q) ∨ (1-q <= y ∧ y <= b))
    (H0 : 3/8 <= y-x) (H1 : y-x <= 2*q) :
    (0 <= x ∧ x <= t) ∧ (2*q-t <= y ∧ y <= 2*q) := by
  grind

-- Exact symbolic event nesting in the tail alphabet. 0 = zero branch,
-- 1 = minus branch, 2 = plus branch. The event is zero^ell OR
-- zero^(ell-1) followed by minus.
def event (s : Nat → Fin 3) (ell : Nat) : Prop :=
  (∀ i, i+1 < ell → s i = 0) ∧ (ell = 0 ∨ s (ell-1) ≠ 2)

theorem event_nested (s : Nat → Fin 3) (j ell : Nat) (hj : j <= ell)
    (H : event s ell) : event s j := by
  rcases H with ⟨H0,H1⟩
  constructor
  · intro i hi; exact H0 i (by omega)
  · by_cases he : j=ell
    · simpa [he] using H1
    · by_cases hz : j=0
      · exact Or.inl hz
      · right
        have hs : s (j-1)=0 := H0 (j-1) (by omega)
        simp [hs]

theorem all_events_iff_all_zero (s : Nat → Fin 3) :
    (∀ ell, event s ell) ↔ (∀ i, s i=0) := by
  constructor
  · intro H i
    exact (H (i+2)).1 i (by omega)
  · intro H ell
    exact ⟨fun i _ => H i, Or.inr (by simp [H])⟩

end CantorOverlap79
#print axioms CantorOverlap79.separated_branches
#print axioms CantorOverlap79.odd_difference_lower
#print axioms CantorOverlap79.difference_forces_sum
#print axioms CantorOverlap79.sum_branch_pair
#print axioms CantorOverlap79.opposite_pair
#print axioms CantorOverlap79.even_shift_too_large
#print axioms CantorOverlap79.sum_branch_necessity
#print axioms CantorOverlap79.odd_difference_branch_necessity
#print axioms CantorOverlap79.event_nested
#print axioms CantorOverlap79.all_events_iff_all_zero

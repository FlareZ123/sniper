import Std

/-! Exact arithmetic of the crosscap point-push and braid-generator construction.
The continuous geometric and configuration-space lemmas are in the manuscript.
The statements below certify the rational-coordinate collision inequalities and
intersection equations; they do not formalize smooth surfaces or topology. -/
namespace Crosscap59

/-- A positive difference strictly below two cannot equal an even deck shift. -/
theorem no_even_deck_shift (d : Rat) (k : Int) (h0 : 0 < d) (h2 : d < 2) :
    d ≠ 2 * (k : Rat) := by
  intro he
  by_cases hk : k ≤ 0
  · have hq : (k : Rat) ≤ 0 := by exact_mod_cast hk
    grind
  · have hk' : 1 ≤ k := by omega
    have hq : (1 : Rat) ≤ (k : Rat) := by exact_mod_cast hk'
    grind

/-- If both strip lifts have positive transverse coordinate, an identification
uses an even power of the Möbius deck transformation. -/
theorem positive_height_even (k : Int) (y z : Rat) (hy : 0 < y) (hz : 0 < z)
    (h : z = if k % 2 = 0 then y else -y) : k % 2 = 0 := by
  by_cases hn : k % 2 = 0
  · exact hn
  · simp [hn] at h
    grind

/-- Mixed old/new arms with the new arm on the higher-index side do not collide.
All coordinates are normalized by the core period. -/
theorem no_mixed_collision (xold xnew shift : Rat) (k : Int)
    (hord : xold < xnew) (hwidth : xnew - xold < 1)
    (hshift0 : 0 ≤ shift) (hshift1 : shift ≤ 1) :
    xnew + shift - xold ≠ 2 * (k : Rat) := by
  apply no_even_deck_shift
  · grind
  · grind

/-- All intermediate suffix states are legal at a fixed positive height.
The moved arms have indices at least `cut`, so lowering `cut` by one
updates just the next arm in decreasing index order. -/
theorem suffix_no_collision (n cut : Nat) (x : Fin n → Rat) (shift : Rat)
    (hshift0 : 0 ≤ shift) (hshift1 : shift ≤ 1)
    (hord : ∀ i j : Fin n, i < j → x i < x j)
    (hwidth : ∀ i j : Fin n, i < j → x j - x i < 1)
    (i j : Fin n) (hij : i < j) (k : Int) :
    (x j + (if cut ≤ j.val then shift else 0)) -
      (x i + (if cut ≤ i.val then shift else 0)) ≠ 2 * (k : Rat) := by
  have hlt : i.val < j.val := hij
  have h1 := hord i j hij
  have h2 := hwidth i j hij
  by_cases hi : cut ≤ i.val <;> by_cases hj : cut ≤ j.val
  · simp [hi, hj]
    apply no_even_deck_shift <;> grind
  · omega
  · simp [hi, hj]
    apply no_mixed_collision <;> grind
  · simp [hi, hj]
    apply no_even_deck_shift <;> grind

/-- The two relevant lift lines intersect uniquely at the stated point. -/
theorem crossing_exact (xi xj x y : Rat)
    (h1 : y = 1 - 2 * (x - xi)) (h2 : y = 1 - 2 * (xj - x)) :
    x = (xi + xj) / 2 ∧ y = 1 - (xj - xi) := by grind

/-- This intersection lies strictly inside the two initial segments, and in
the upper collar of the strip. -/
theorem crossing_inside (xi xj : Rat) (hij : xi < xj) (hgap : xj - xi < 1) :
    xi < (xi + xj) / 2 ∧ (xi + xj) / 2 < xj ∧
    0 < 1 - (xj - xi) ∧ 1 - (xj - xi) < 1 := by grind

/-- Opposite-slope branches are transverse: determinant of their tangent
vectors (1,-2) and (1,2). -/
theorem transverse_determinant : (1 : Int) * 2 - (-2) * 1 = 4 := by decide

#print axioms no_even_deck_shift
#print axioms positive_height_even
#print axioms no_mixed_collision
#print axioms suffix_no_collision
#print axioms crossing_exact
#print axioms crossing_inside
#print axioms transverse_determinant
end Crosscap59

import Std

namespace Perimeter119

def sqChord (dx dy vx vy t : Rat) : Rat :=
  (dx + t*vx)^2 + (dy + t*vy)^2

-- The exact identity underlying the variable half-perimeter chord.
theorem chord_second_difference (dx dy vx vy t e : Rat) :
    sqChord dx dy vx vy (t+e) + sqChord dx dy vx vy (t-e) -
      2*sqChord dx dy vx vy t = 2*e^2*(vx^2+vy^2) := by
  unfold sqChord
  grind

theorem square_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have h := Rat.pow_nonneg (n := 2) (show 0 ≤ -x by grind)
    grind

theorem square_pos (x : Rat) (hx : x ≠ 0) : 0 < x^2 := by
  by_cases hp : 0 < x
  · exact Rat.pow_pos hp
  · have h := Rat.pow_pos (n := 2) (show 0 < -x by grind)
    grind

theorem chord_not_constant_three (dx dy vx vy t e : Rat)
    (hv : vx ≠ 0 ∨ vy ≠ 0) (he : e ≠ 0) :
    ¬ (sqChord dx dy vx vy (t+e) = sqChord dx dy vx vy t ∧
       sqChord dx dy vx vy (t-e) = sqChord dx dy vx vy t) := by
  have h := chord_second_difference dx dy vx vy t e
  have he2 := square_pos e he
  have hv2 : 0 < vx^2 + vy^2 := by
    have hx := square_nonneg vx
    have hy := square_nonneg vy
    rcases hv with hxne | hyne
    · have hp := square_pos vx hxne
      grind
    · have hp := square_pos vy hyne
      grind
  have hpos := Rat.mul_pos (Rat.mul_pos (show (0:Rat)<2 by decide) he2) hv2
  grind

-- Exact Archimedean scaling selector for rational interval endpoints.
-- The real-variable proof uses the identical ceiling inequalities.
theorem scale_selector (a b p : Rat) (ha : 0 < a) (hp : 0 < p)
    (hgap : p < b-a) : ∃ n : Nat, 0 < n ∧ a ≤ (n:Rat)*p ∧ (n:Rat)*p < b := by
  let k := (a/p).ceil
  have hdiv : 0 < a/p := (Rat.lt_div_iff hp).2 (by grind)
  have hkp : 0 < k := Rat.lt_ceil_iff.mpr (by simpa using hdiv)
  have hn : (↑k.toNat : Int) = k := Int.toNat_of_nonneg (by omega)
  have hcast : (k.toNat:Rat) = (k:Rat) := by
    rw [← Rat.intCast_natCast, hn]
  refine ⟨k.toNat, by omega, ?_, ?_⟩
  · rw [hcast]
    have hl := Rat.mul_le_mul_of_nonneg_right (Rat.le_ceil (x := a/p)) (show 0 ≤ p by grind)
    rw [Rat.div_mul_cancel (show p ≠ 0 by grind)] at hl
    exact hl
  · rw [hcast]
    have hu := Rat.mul_lt_mul_of_pos_right (Rat.ceil_lt (x := a/p)) hp
    have hd := Rat.div_mul_cancel (a := a) (show p ≠ 0 by grind)
    grind

-- If the two original boundary arcs are equal, adding the same chord
-- preserves exact equality and gives the common child perimeter.
theorem child_perimeters (l a b c : Rat) (hab : a=b) (hl : a+b=l) :
    a+c = l/2+c ∧ b+c = l/2+c := by grind

#print axioms chord_second_difference
#print axioms chord_not_constant_three
#print axioms scale_selector
#print axioms child_perimeters
end Perimeter119

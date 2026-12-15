import Lean

def pp (x : Rat) : Rat := if 0 ≤ x then x else 0

theorem pp_square_bound (x e : Rat) :
    pp (x + e) ^ 2 ≤ pp x ^ 2 + 2 * pp x * e + e ^ 2 := by
  by_cases hx : 0 ≤ x <;> by_cases he : 0 ≤ x + e
  · simp [pp, hx, he]; grind
  · simp [pp, hx, he]
    have hs := Rat.mul_nonneg (show 0 ≤ -(x+e) by grind) (show 0 ≤ -(x+e) by grind)
    grind
  · simp [pp, hx, he]
    have hx' : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hx' (show 0 ≤ x + 2*e by grind)
    grind
  · simp [pp, hx, he]
    by_cases h : 0 ≤ e
    · have h' := Rat.mul_nonneg h h
      grind
    · have h' := Rat.mul_nonneg (show 0 ≤ -e by grind) (show 0 ≤ -e by grind)
      grind

def R0 : Rat := 2/3 - 1/(6*128^2)
def err (r b y : Rat) : Rat := r/2*((b-1+1/b+y)/256+b*y^2/256^2)
def margin (b : Rat) : Rat := R0-1/2-(257/128)/(6*b)-5/(6*128)-err (257/128) b 8

theorem drift_b3 : 0 < margin 3 := by unfold margin R0 err; grind
theorem drift_b4 : 0 < margin 4 := by unfold margin R0 err; grind
theorem drift_b5 : 0 < margin 5 := by unfold margin R0 err; grind
theorem drift_b6 : 0 < margin 6 := by unfold margin R0 err; grind

def lowerMargin (r y : Rat) : Rat := R0-1/2+r/4*((2*R0-1)*(1-y)-y^2/3)-5/(6*128)-err r 2 y
def upperMargin (r y : Rat) : Rat := R0-1/2-r/(12*y)-5/(6*128)-err r 2 y

theorem drift_b2_narrow_lo : 0 < lowerMargin (9/5) 1 := by unfold lowerMargin R0 err; grind
theorem drift_b2_narrow_hi : 0 < upperMargin (9/5) 8 := by unfold upperMargin R0 err; grind
theorem drift_b2_small_y : 0 < lowerMargin (257/128) (24/25) := by unfold lowerMargin R0 err; grind
theorem drift_b2_large_y : 0 < upperMargin (257/128) (9/8) := by unfold upperMargin R0 err; grind
theorem drift_b2_end : 0 < upperMargin (257/128) 8 := by unfold upperMargin R0 err; grind

#print axioms pp_square_bound
#print axioms drift_b3
#print axioms drift_b4
#print axioms drift_b5
#print axioms drift_b6
#print axioms drift_b2_narrow_lo
#print axioms drift_b2_narrow_hi
#print axioms drift_b2_small_y
#print axioms drift_b2_large_y
#print axioms drift_b2_end

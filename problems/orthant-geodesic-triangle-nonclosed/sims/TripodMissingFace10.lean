import Std

set_option linter.constructorNameAsVariable false
set_option maxHeartbeats 800000

namespace TripodMissingFace10

inductive Branch where
  | n | a | b
  deriving DecidableEq, Repr

abbrev Point := Branch × Rat

def signedRadius (b : Branch) (r : Rat) : Rat :=
  match b with
  | .n => -r
  | .a => r
  | .b => r

def signed (p : Point) : Rat := signedRadius p.1 p.2

def merge (b c : Branch) (x y : Rat) : Point :=
  if b = c then (b,x+y) else if y ≤ x then (b,x-y) else (c,y-x)

def mix (s : Rat) (p q : Point) : Point :=
  merge p.1 q.1 (s*p.2) ((1-s)*q.2)

def step (s n : Rat) (x : Point) : Point :=
  mix s (mix s (mix s x (.a,1)) (.b,1)) (.n,n)

def den (s : Rat) : Rat := 1+s+s*s

def denC (s : Rat) : Rat := 1+s*s*s

def radiusNC (s n : Rat) : Rat := (n-s-s*s)/den s

def radiusC (s n : Rat) : Rat := (1-s)*(n-s+s*s)/denC s

def radius (s n : Rat) : Rat :=
  if 1+s*s ≤ s*n then radiusNC s n else radiusC s n

-- The literal weighted-tree merge gives the strict signed-radius barrier.
theorem mergeConvex (b c : Branch) (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    signed (merge b c x y) ≤ signedRadius b x + signedRadius c y := by
  by_cases h : y ≤ x <;> cases b <;> cases c <;>
    simp [merge, h, signed, signedRadius] <;> grind

theorem conflictStrict (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    signed (merge .a .b x y) < x+y := by
  by_cases h : y ≤ x <;> simp [merge, h, signed, signedRadius] <;> grind

theorem base_negative (s : Rat) (hs : 1/2 ≤ s) (h1 : s ≤ 1) : 1+s < 7*s*s := by
  have hpos : 0 ≤ s := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hs hpos
  grind

theorem den_pos (s : Rat) (hs : 0 < s) : 0 < den s := by
  have hp := Rat.mul_pos hs hs
  unfold den
  grind

theorem denC_pos (s : Rat) (hs : 0 < s) : 0 < denC s := by
  have hp := Rat.mul_pos (Rat.mul_pos hs hs) hs
  unfold denC
  grind

-- Multiply out the two rational branch formulas at their common switch.
theorem branch_difference_numerator (s n : Rat) :
    (n-s-s*s)*denC s - (1-s)*den s*(n-s+s*s) =
      2*s*s*(s*n-s*s-1) := by
  unfold den denC
  grind

theorem branch_switch_derivative_numerator (s n : Rat)
    (hs : 0 < s) (h1 : s < 1) (hthreshold : s*n = 1+s*s) :
    0 < n-2*s := by
  have hm := Rat.mul_lt_mul_of_pos_right h1 hs
  have hp : 0 < 1-s*s := by grind
  have he : s*(n-2*s) = 1-s*s := by grind
  by_cases h : 0 < n-2*s
  · exact h
  · have hle : n-2*s ≤ 0 := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt hs)
    grind

-- The following two fixed-point verifiers work from the cross-multiplied
-- formulas; the quotient definitions are checked separately below.
theorem fixed_nc_of_equations (s n r : Rat)
    (hs : 0 < s) (h1 : s < 1) (hr : 0 < r)
    (hfirst : 1-s ≤ s*r)
    (he : r*den s = n-s-s*s) :
    step s n (.n,r) = (.n,r) := by
  have hrec : r = s*s*s*r + (1-s)*(n-s-s*s) := by
    unfold den at he
    grind
  have hA : mix s (.n,r) (.a,1) = (.n,s*r-(1-s)) := by
    simp [mix, merge, hfirst]
  unfold step
  rw [hA]
  by_cases hB : 1-s ≤ s*(s*r-(1-s))
  · have hBN : mix s (.n,s*r-(1-s)) (.b,1) =
        (.n,s*(s*r-(1-s))-(1-s)) := by simp [mix, merge, hB]
    rw [hBN]
    simp [mix, merge]
    grind
  · have hBB : mix s (.n,s*r-(1-s)) (.b,1) =
        (.b,(1-s)-s*(s*r-(1-s))) := by simp [mix, merge, hB]
    rw [hBB]
    have hN : ¬ (1-s)*n ≤ s*((1-s)-s*(s*r-(1-s))) := by grind
    simp [mix, merge, hN]
    grind

theorem fixed_c_of_equations (s n r : Rat)
    (hs : 0 < s) (h1 : s < 1) (hr : 0 < r)
    (hfirst : s*r < 1-s)
    (he : r*denC s = (1-s)*(n-s+s*s)) :
    step s n (.n,r) = (.n,r) := by
  have hrec : r = (1-s)*n - s*((1-s)*(1-s)+s*s*r) := by
    unfold denC at he
    grind
  have hA : mix s (.n,r) (.a,1) = (.a,(1-s)-s*r) := by
    have h : ¬ 1-s ≤ s*r := by grind
    simp [mix, merge, h]
  have hprod := Rat.mul_pos hs hr
  have hmul := Rat.mul_lt_mul_of_pos_left hfirst hs
  have hB : ¬ 1-s ≤ s*((1-s)-s*r) := by
    have hlt : s*((1-s)-s*r) < s*(1-s) := by
      apply Rat.mul_lt_mul_of_pos_left _ hs
      grind
    have hp : 0 < 1-s := by grind
    have hlt2 := Rat.mul_lt_mul_of_pos_right h1 hp
    grind
  have hBB : mix s (.a,(1-s)-s*r) (.b,1) = (.b,(1-s)-s*((1-s)-s*r)) := by
    simp [mix, merge, hB]
  have hN : ¬ (1-s)*n ≤ s*((1-s)-s*((1-s)-s*r)) := by grind
  unfold step
  rw [hA, hBB]
  simp [mix, merge, hN]
  grind

theorem radiusNC_positive (s n : Rat) (hs : 0 < s) (h1 : s < 1)
    (hn : 2 < n) : 0 < radiusNC s n := by
  have hsq := Rat.mul_lt_mul_of_pos_right h1 hs
  unfold radiusNC
  apply (Rat.lt_div_iff (den_pos s hs)).2
  grind

theorem radiusC_positive (s n : Rat) (hs : 0 < s) (h1 : s < 1)
    (hn : 2 < n) : 0 < radiusC s n := by
  have hsq := Rat.mul_pos hs hs
  have hpos : 0 < 1-s := by grind
  have hnum : 0 < n-s+s*s := by grind
  have hmul := Rat.mul_pos hpos hnum
  unfold radiusC
  apply (Rat.lt_div_iff (denC_pos s hs)).2
  grind

theorem radiusNC_equation (s n : Rat) (hs : 0 < s) :
    radiusNC s n * den s = n-s-s*s := by
  unfold radiusNC
  exact Rat.div_mul_cancel (Rat.ne_of_gt (den_pos s hs))

theorem radiusC_equation (s n : Rat) (hs : 0 < s) :
    radiusC s n * denC s = (1-s)*(n-s+s*s) := by
  unfold radiusC
  exact Rat.div_mul_cancel (Rat.ne_of_gt (denC_pos s hs))

theorem radiusNC_first (s n : Rat) (hs : 0 < s)
    (ht : 1+s*s ≤ s*n) : 1-s ≤ s*radiusNC s n := by
  have he := radiusNC_equation s n hs
  by_cases h : 1-s ≤ s*radiusNC s n
  · exact h
  · have hlt : s*radiusNC s n < 1-s := by grind
    have hm := Rat.mul_lt_mul_of_pos_right hlt (den_pos s hs)
    have he2 : s*radiusNC s n*den s = s*(n-s-s*s) := by grind
    unfold den at hm
    unfold den at he2
    grind

theorem radiusC_first (s n : Rat) (hs : 0 < s) (h1 : s < 1)
    (ht : s*n < 1+s*s) : s*radiusC s n < 1-s := by
  have he := radiusC_equation s n hs
  have hp : 0 < 1-s := by grind
  have hdiff : s*(n-s+s*s) < denC s := by unfold denC; grind
  have hm := Rat.mul_lt_mul_of_pos_left hdiff hp
  by_cases h : s*radiusC s n < 1-s
  · exact h
  · have hle : 1-s ≤ s*radiusC s n := by grind
    have hm2 := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt (denC_pos s hs))
    have he2 : s*radiusC s n*denC s = (1-s)*(s*(n-s+s*s)) := by grind
    grind

theorem radius_positive (s n : Rat) (hs : 0 < s) (h1 : s < 1)
    (hn : 2 < n) : 0 < radius s n := by
  unfold radius
  split
  · exact radiusNC_positive s n hs h1 hn
  · exact radiusC_positive s n hs h1 hn

/-- The closed-form rational radius is positive and is an exact fixed point
of the three weighted branch merges for all rational parameters in range. -/
theorem exact_fixed_radius (s n : Rat) (hs : 0 < s) (h1 : s < 1)
    (hn : 2 < n) : step s n (.n,radius s n) = (.n,radius s n) := by
  unfold radius
  split
  · rename_i ht
    exact fixed_nc_of_equations s n _ hs h1 (radiusNC_positive s n hs h1 hn)
      (radiusNC_first s n hs ht) (radiusNC_equation s n hs)
  · rename_i ht
    have hlt : s*n < 1+s*s := by grind
    exact fixed_c_of_equations s n _ hs h1 (radiusC_positive s n hs h1 hn)
      (radiusC_first s n hs h1 hlt) (radiusC_equation s n hs)

/-- Three distinct base sample points are affinely independent in the
sum-constant plane (the determinant of two coordinate differences is nonzero). -/
def base1 (s : Rat) : Rat := 8*s*s/den s-1

def base2 (s : Rat) : Rat := 8*s/den s-1

theorem base_det :
    (base1 (2/3)-base1 (1/2))*(base2 (3/4)-base2 (1/2)) -
      (base1 (3/4)-base1 (1/2))*(base2 (2/3)-base2 (1/2)) ≠ 0 := by
  decide +kernel

#print axioms mergeConvex
#print axioms conflictStrict
#print axioms base_negative
#print axioms den_pos
#print axioms denC_pos
#print axioms branch_difference_numerator
#print axioms branch_switch_derivative_numerator
#print axioms fixed_nc_of_equations
#print axioms fixed_c_of_equations
#print axioms radiusNC_positive
#print axioms radiusC_positive
#print axioms radiusNC_equation
#print axioms radiusC_equation
#print axioms radiusNC_first
#print axioms radiusC_first
#print axioms radius_positive
#print axioms exact_fixed_radius
#print axioms base_det

end TripodMissingFace10

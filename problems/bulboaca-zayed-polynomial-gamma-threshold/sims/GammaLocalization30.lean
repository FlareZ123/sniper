import Std

/-! Independent exact algebra for the Bulboaca--Zayed polynomial problem.
All statements are symbolic over Rat; real analysis is in the accompanying proof. -/
namespace GammaLocalization30

abbrev Weights := List (Rat × Nat)
def mass (l : Weights) : Rat := (l.map Prod.fst).sum
def first (l : Weights) : Rat := (l.map (fun p => p.1 * (p.2 : Rat))).sum

theorem mass_nonneg (l : Weights) (h : ∀ p ∈ l, 0 ≤ p.1) : 0 ≤ mass l := by
  induction l with
  | nil => simp [mass]
  | cons p l ih =>
    have hp := h p (by simp)
    have hl := ih (fun q hq => h q (by simp [hq]))
    simp only [mass, List.map_cons, List.sum_cons] at *
    exact Rat.add_nonneg hp hl

theorem weighted_degree_bound (l : Weights) (m : Nat)
    (h : ∀ p ∈ l, 0 ≤ p.1 ∧ p.2 ≤ m) : first l ≤ (m : Rat) * mass l := by
  induction l with
  | nil => simp [first, mass]
  | cons p l ih =>
    have hp := h p (by simp)
    have hk : (p.2 : Rat) ≤ (m : Rat) := Rat.natCast_le_natCast.mpr hp.2
    have hprod := Rat.mul_nonneg hp.1 (show 0 ≤ (m : Rat) - (p.2 : Rat) by grind)
    have hl := ih (fun q hq => h q (by simp [hq]))
    simp only [first, mass, List.map_cons, List.sum_cons] at *
    grind

theorem strict_constant_one_bound (l : Weights) (m : Nat) (hm : 0 < m)
    (h : ∀ p ∈ l, 0 ≤ p.1 ∧ p.2 ≤ m) : first l < (m : Rat) * (1 + mass l) := by
  have h1 := weighted_degree_bound l m h
  have hm' : (0 : Rat) < (m : Rat) := Rat.natCast_pos.mpr hm
  grind

-- For P=s^m+A*s+1, let v=s^m and u=A*s.
-- These are the exact low- and high-side transition bounds for sP'/P.
theorem transition_upper (m v u d : Rat) (hm : 0 ≤ m) (hv : 0 ≤ v)
    (_hu : 0 ≤ u) (hd : 0 ≤ d) (h : v ≤ d*u) :
    m*v+u ≤ (1+m*d)*(v+u+1) := by
  have h1 := Rat.mul_nonneg hm (show 0 ≤ d*u-v by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ 1+m*d by
    have := Rat.mul_nonneg hm hd
    grind) (show 0 ≤ v+1 by grind)
  grind

theorem transition_lower (m v u d : Rat) (hm : 0 ≤ m) (hu : 0 ≤ u)
    (hd : 0 ≤ d) (h : u+1 ≤ d*v) :
    m*(v+u+1) ≤ (1+d)*(m*v+u) := by
  have h1 := Rat.mul_nonneg hm (show 0 ≤ d*v-u-1 by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ 1+d by grind) hu
  grind

def quad (a x : Rat) : Rat := x*x+a*x+1
def deriv (a x : Rat) : Rat := 2*x+a
def num (a x : Rat) : Rat := 2*quad a x-(deriv a x)*(deriv a x)

theorem quad_positive (a x : Rat) (ha : -2 < a) (hx : 1 ≤ x) : 0 < quad a x := by
  have h1 := Rat.mul_pos (show 0 < a+2 by grind) (show 0 < x by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ x-1 by grind) (show 0 ≤ x-1 by grind)
  unfold quad
  grind

theorem quad_endpoint (a : Rat) : deriv a 1 = quad a 1 := by
  unfold quad deriv
  grind

theorem quad_slope_endpoint (a : Rat) : num a 1 = -a*(a+2) := by
  unfold num quad deriv
  grind

theorem quad_numerator_drop (a x y : Rat) (ha : -2 < a) (hx : 1 ≤ x)
    (hxy : x < y) : num a y < num a x := by
  have h := Rat.mul_pos (show 0 < y-x by grind) (show 0 < 2*(x+y+a) by grind)
  unfold num quad deriv
  grind

theorem quad_scaled_increase (a x y : Rat) (hx : 1 ≤ x) (hxy : x < y) :
    y*quad a x < x*quad a y := by
  have hxy1 := Rat.mul_nonneg (show 0 ≤ x-1 by grind) (show 0 ≤ y by grind)
  have h := Rat.mul_pos (show 0 < y-x by grind) (show 0 < x*y-1 by grind)
  unfold quad
  grind

theorem quad_parameter_drop (a b x : Rat) (hab : a < b) (hx : 1 < x) :
    deriv b x * quad a x < deriv a x * quad b x := by
  have hx2 := Rat.mul_pos (show 0 < x-1 by grind) (show 0 < x+1 by grind)
  have h := Rat.mul_pos (show 0 < b-a by grind) (show 0 < x*x-1 by grind)
  unfold quad deriv
  grind

theorem quad_threshold_equivalence (a d : Rat) (ha : -2 < a) (_hd : 0 < d) :
    -a*(a+2) ≤ d*(a+2)*(a+2) ↔ -(2*d) ≤ a*(1+d) := by
  have hp : 0 < a+2 := by grind
  constructor
  · intro h
    by_cases hn : -(2*d) ≤ a*(1+d)
    · exact hn
    · have h' := Rat.mul_pos hp (show 0 < -2*d-a*(1+d) by grind)
      grind
  · intro h
    have h' := Rat.mul_nonneg (Rat.le_of_lt hp) (show 0 ≤ 2*d+a*(1+d) by grind)
    grind

#print axioms weighted_degree_bound
#print axioms strict_constant_one_bound
#print axioms transition_upper
#print axioms transition_lower
#print axioms quad_positive
#print axioms quad_endpoint
#print axioms quad_slope_endpoint
#print axioms quad_numerator_drop
#print axioms quad_scaled_increase
#print axioms quad_parameter_drop
#print axioms quad_threshold_equivalence
end GammaLocalization30

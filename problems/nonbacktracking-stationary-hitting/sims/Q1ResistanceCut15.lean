import Std
set_option autoImplicit false
set_option warningAsError true
set_option linter.unusedVariables false
set_option maxHeartbeats 1500000
namespace Q1ResistanceCut15

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

private theorem mul_mono {a b c d : Rat} (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hab : a ≤ b) (hcd : c ≤ d) : a*c ≤ b*d := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hab hc
  have hb : 0 ≤ b := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hcd hb
  grind

-- Three disjoint bundles: positivity of the necessary-gate polynomial.
theorem triple_poly (v : Rat) (hv : v ≤ 4/15) :
    0 < (1/5+2*v)^2*(1-2*v)-2*v*(1-v)*(4/5-v) := by
  let z := v-1/10
  have hz : z ≤ 1/6 := by grind
  have he : (1/5+2*v)^2*(1-2*v)-2*v*(1-v)*(4/5-v) =
      1/500+z/50+(3-10*z)*z^2 := by grind
  have h1 : 0 ≤ (5/3-10*z)*(z*z) := Rat.mul_nonneg (by grind) (sq_nonneg z)
  have h2 := sq_nonneg (z+3/400)
  grind

theorem triple_gate (v alpha : Rat) (hv0 : 0 ≤ v) (hv : v ≤ 4/15)
    (ha : alpha ≤ 4/5) :
    2*v*(1-v)*(alpha-v) < (1-alpha+2*v)^2*(1-2*v) := by
  have h1 := triple_poly v hv
  have h2 : 0 ≤ (4/5-alpha)*(2*(1/5+2*v)+(4/5-alpha)) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 ≤ (4/5-alpha)*(2*(1/5+2*v)+(4/5-alpha))*(1-2*v) :=
    Rat.mul_nonneg h2 (by grind)
  have h4 : 0 ≤ 2*v*(1-v)*(4/5-alpha) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  grind

-- Monotonicity bridge for geometric cut bounds, denominator cleared.
-- At d>=D>=5 and 0<=beta<=1/2, f(d)<=f(D) for
-- f(x)=(2*(1-beta)+2*beta/D)/x-(4-2*beta)/x^2.
theorem geometric_monotone (D d beta : Rat) (hD : 5 ≤ D) (hd : D ≤ d)
    (hb0 : 0 ≤ beta) (hb : beta ≤ 1/2) :
    0 ≤ (d-D)*((2*(1-beta)*D+2*beta)*d-(4-2*beta)*(d+D)) := by
  have h1 : 0 ≤ (1-2*beta)*(D-3) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ 2*(1-beta)*D+2*beta-2*(4-2*beta) := by grind
  have h3 : 0 ≤ (2*(1-beta)*D+2*beta-(4-2*beta))*(d-D) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h4 : 0 ≤ D*(2*(1-beta)*D+2*beta-2*(4-2*beta)) :=
    Rat.mul_nonneg (by grind) h2
  have h5 : 0 ≤ (2*(1-beta)*D+2*beta)*d-(4-2*beta)*(d+D) := by grind
  exact Rat.mul_nonneg (by grind) h5

-- Port path obstruction: rational bounds in the unit-vector argument.
theorem path_constants :
    (93/100:Rat)^2 < 7/8 ∧ 1-(93/100:Rat)^2 < (37/100)^2 ∧
    1-(3/4:Rat)^2 < (2/3)^2 ∧
    (93/100:Rat)*(3/4)-(37/100)*(2/3) > 9/20 ∧
    (9/20:Rat)*(93/100)-37/100 > 0 := by grind

-- An isolated cut bundle exceeds 8D/25 for k<=7D/10.
theorem isolated_gate (v alpha : Rat) (hv0 : 0 ≤ v) (hv : v ≤ 8/25)
    (ha : alpha ≤ 7/10) : 2*v*(alpha-v) < (1-v)*(1-2*v) := by
  have h1 : 0 ≤ (8/25-v)*(22/5-4*(v+8/25)) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ 2*v*(7/10-alpha) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Small leaf of a two-edge star: x<=.38D, h<=x/2<=.19D.
theorem leaf_gate (x h alpha : Rat) (hx0 : 0 ≤ x) (hx : x ≤ 19/50)
    (hh0 : 0 ≤ h) (hh : h ≤ 19/100) (hha : h ≤ alpha)
    (ha : alpha ≤ 7/10) :
    2*h*(1-h)*(alpha-h) < (1-x)^2*(1-2*h) := by
  have h1 : (31/50:Rat)*(31/50) ≤ (1-x)*(1-x) :=
    mul_mono (by grind) (by grind) (by grind) (by grind)
  have h2 : (31/50:Rat)*(31/50)*(31/50) ≤ (1-x)*(1-x)*(1-2*h) :=
    mul_mono (by grind) (by grind) h1 (by grind)
  have h3 : 0 ≤ (19/100-h)*(7/10-19/100-h) := Rat.mul_nonneg (by grind) (by grind)
  have h4 : 0 ≤ h*(7/10-alpha) := Rat.mul_nonneg hh0 (by grind)
  have h5 : 0 ≤ h*(alpha-h) := Rat.mul_nonneg hh0 (by grind)
  have h6 : h*(alpha-h) ≤ (19/100:Rat)*(51/100) := by grind
  have h7 : 2*h*(alpha-h)*(1-h) ≤ 2*(19/100:Rat)*(51/100) := by
    have h8 : 2*h*(alpha-h)*(1-h) ≤ 2*h*(alpha-h)*1 :=
      Rat.mul_le_mul_of_nonneg_left (by grind) (by grind)
    grind
  grind

-- Singleton bundle with a disjoint partner is impossible for D>=10.
theorem singleton_pair_gate (v alpha : Rat) (hv0 : 0 ≤ v) (hv : v ≤ 1/10)
    (ha : alpha ≤ 7/10) :
    2*v*(1-v)*(alpha-v) < (1-alpha+v)^2*(1-2*v) := by
  have h1 := sq_nonneg (v-7/20)
  have h2 : 0 < 40*v^2-28*v+7 := by grind
  have h3 : 0 ≤ (1-10*v)*(40*v^2-28*v+7) :=
    Rat.mul_nonneg (by grind) (Rat.le_of_lt h2)
  have he : (3/10+v)^2*(1-2*v)-2*v*(1-v)*(7/10-v) =
      1/50+(1-10*v)*(40*v^2-28*v+7)/100 := by grind
  have h4 : 0 ≤ (7/10-alpha)*(2*(3/10+v)+(7/10-alpha)) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h5 : 0 ≤ (7/10-alpha)*(2*(3/10+v)+(7/10-alpha))*(1-2*v) :=
    Rat.mul_nonneg h4 (by grind)
  have h6 : 0 ≤ 2*v*(1-v)*(7/10-alpha) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  grind

-- Central singleton at D=10,13: corner derivatives and corner gate.
def centralMargin (D x y X Y : Rat) : Rat :=
  (D-2)*(1-x*X-y*Y)^2-(X+Y)*(x+y-x*x*X-y*y*Y)

def cornerOK (D x y X Y : Rat) : Prop :=
  x*X+y*Y ≤ 1 ∧ 2*x*x*X+(x*x+y*y)*Y ≤ x+y ∧
    (x*x+y*y)*X+2*y*y*Y ≤ x+y ∧ 0 ≤ centralMargin D x y X Y

theorem central_corner_checks :
    cornerOK 10 2 4 (1/9) (1/9) ∧ cornerOK 10 3 3 (1/9) (1/9) ∧
    cornerOK 13 3 5 (1/12) (1/12) ∧ cornerOK 13 4 4 (1/12) (1/12) := by
  unfold cornerOK centralMargin
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> grind

theorem central_crude_check :
    (13-2:Rat)*(1-2/12-6/13)^2 ≥ (1/12+1/13)*8 := by grind

theorem small_singleton_gate :
    ((16-11:Rat)^2*(16-2) ≥ 2*(11-1)*(16-1)) ∧
    ((19-13:Rat)^2*(19-2) ≥ 2*(13-1)*(19-1)) := by grind

-- P4 exact reduced network: normalized h=H, y=J-g, z=H-y.
theorem theta_z_bounds (H J g : Rat) (hh : 0<H) (hj : H≤J)
    (hg : 0<g) (hg2 : H+J-g>1/2) (hcap : J+g≤1/2)
    (hz : 0<H-J+g) :
    H>2*g ∧ J-g>H/2 ∧ H>1/4+(H-J+g)/2 ∧ H-J+g<1/6 := by grind

-- Rational factor for the stronger nonadjacent-shore obstruction.
theorem theta_ratio_factor (z : Rat) :
    (1/16-z*z/4)*(3/2-2*z) - (7/6)*z*(3/4-z/2)*(3/4-3*z/2) =
      (3-z)*(1-2*z)*(1-6*z)/32 := by grind

theorem theta_ratio_positive (z : Rat) (hz0 : 0<z) (hz : z<1/6) :
    (7/6)*z*(3/4-z/2)*(3/4-3*z/2) < (1/16-z*z/4)*(3/2-2*z) := by
  have h1 : 0 < (3-z)*(1-2*z)*(1-6*z) :=
    Rat.mul_pos (Rat.mul_pos (by grind) (by grind)) (by grind)
  have he := theta_ratio_factor z
  grind

-- Unequal matching: contradiction at B>=.8D, and final scalar bound.
theorem unequal_numeric :
    (9/10:Rat)/(7/20) > 2*(19/50)/((4/5)*(4/5-19/50))+1/8 ∧
    (2:Rat)/(1-2*(7/20))-(81/50)/(1-7/20) <
      (9/10)/(19/50)+(81/50)/(4/5) := by grind

#print axioms triple_poly
#print axioms triple_gate
#print axioms geometric_monotone
#print axioms path_constants
#print axioms isolated_gate
#print axioms leaf_gate
#print axioms singleton_pair_gate
#print axioms central_corner_checks
#print axioms central_crude_check
#print axioms small_singleton_gate
#print axioms theta_z_bounds
#print axioms theta_ratio_factor
#print axioms theta_ratio_positive
#print axioms unequal_numeric
end Q1ResistanceCut15

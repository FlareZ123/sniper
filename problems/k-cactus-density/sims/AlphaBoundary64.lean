import Std

/-! Finite algebra used in the alpha-boundary theorem. The analytic
    uniform expansions and graph reductions are in the manuscript. -/

def hubCost (a p q : Int) : Int := a*(a+1)*p-a*q

theorem hub_two_unique (a p q : Int) (ha : 0 <= a) (hn : a ≠ 2)
    (hp : 0 < p) (hlo : q < 6*p) (hhi : 4*p < q) :
    hubCost 2 p q < hubCost a p q := by
  by_cases h : a <= 1
  · have hh : a = 0 ∨ a = 1 := by omega
    rcases hh with hh | hh
    · subst a
      unfold hubCost
      grind
    · subst a
      unfold hubCost
      grind
  · have h3 : 3 <= a := by omega
    have hpos : 0 < (a-2)*((a+3)*p-q) := by
      apply Int.mul_pos
      · omega
      · have hk : 0 <= (a-3)*p := Int.mul_nonneg (by omega) (by omega)
        grind
    have heq : hubCost a p q - hubCost 2 p q = (a-2)*((a+3)*p-q) := by
      unfold hubCost
      grind
    omega

theorem fixed_total_slope (p q : Int) (_hq : 0 < q)
    (hc : 3*q <= 4*p) (hu : p < q) :
    7*q*(q-p) <= 2*(2*p-q)*(q+p) := by
  have h : 0 <= (4*p-3*q)*(p+3*q) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem slope_beats_rollover (p q : Int) (hq : 0 < q)
    (hc : 3*q <= 4*p) (hu : p < q) :
    q*(q-p) <= 2*(2*p-q)*(q+p)-2*(q+2*p)*(q-p) := by
  have hs := fixed_total_slope p q hq hc hu
  have h : 0 <= 4*(q-p)*(q-p) := by
    apply Int.mul_nonneg <;> omega
  grind

theorem triangular_rollover (h s : Int) : s*(h-1)+s = s*h := by grind

theorem crossing_constant (a b : Int) :
    -3*a*b + 12*a*(b-a) - 15*a*b + 14*a*a = -6*a*b + 2*a*a := by grind

#print axioms hub_two_unique
#print axioms fixed_total_slope
#print axioms slope_beats_rollover
#print axioms triangular_rollover
#print axioms crossing_constant

import Std

namespace TrapezoidQuant39

def sq (x : Rat) : Rat := x*x

theorem sq_nonneg (x : Rat) : 0 <= sq x := by
  rcases Rat.le_total (a := 0) (b := x) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    unfold sq
    grind

theorem mul_le_mul_nn {a b c d : Rat} (ha : a <= b) (hc : c <= d)
    (ha0 : 0 <= a) (hc0 : 0 <= c) : a*c <= b*d := by
  have hb : 0 <= b := Rat.le_trans ha0 ha
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ha hc0)
    (Rat.mul_le_mul_of_nonneg_left hc hb)

theorem small_scale (e : Rat) (_h0 : 0 <= e) (h1 : e <= 1/10000000000) :
    999/1000 <= 1-4*e /\ 1/2 <= 1-4*e /\ 4*e <= 1/1000 := by grind

theorem angular_and_global_budgets :
    sq (1/101) < sq (1/100)/(1+sq (1/100)) /\
    sq (1000/999) < (505/502 : Rat) /\
    sq (1001/1000) < (505/502 : Rat) /\
    3264*(1/10000000000 : Rat) < sq (1/1000) /\
    (1/47 : Rat) < 1/40 := by decide +kernel

theorem support_gap_distance (e d : Rat) (he : e <= 1/10000000000)
    (_hd : 0 <= d) (hb : sq d <= 3264*e) : d < 1/1000 := by
  apply Classical.byContradiction
  intro hn
  have h : 1/1000 <= d := by grind
  have hs := mul_le_mul_nn h h (show (0:Rat) <= 1/1000 by decide +kernel)
      (show (0:Rat) <= 1/1000 by decide +kernel)
  unfold sq at hb
  have h' := Rat.mul_le_mul_of_nonneg_left he (show (0:Rat) <= 3264 by decide +kernel)
  grind

theorem chart_z_budget (h a L x U z : Rat)
    (hh : 12/5 <= h) (ha0 : 0 <= a) (ha : a <= 5)
    (hL0 : 0 <= L) (hL : L <= 5) (hx0 : 0 <= x) (hx : x <= 1/100)
    (hU : U = h-a*x) (hz0 : 0 <= z) (hz : z*U = L*x) :
    47/20 <= U /\ z <= 1/47 := by
  have hax := mul_le_mul_nn ha hx ha0 hx0
  have hLx := mul_le_mul_nn hL hx hL0 hx0
  have hu : 47/20 <= U := by grind
  have hzu := Rat.mul_le_mul_of_nonneg_left hu hz0
  constructor
  · exact hu
  · grind

theorem normal_component_budget (vx vy x c n : Rat)
    (hvx : -1 <= vx) (hvx' : vx <= 1)
    (hvy : -4/5 <= vy) (hvy' : vy <= 4/5)
    (hx : 0 <= x) (hx' : x <= 1/100)
    (hn : 1 <= n) (hc : c*n = vy-x*vx) :
    -5/6 <= c /\ c <= 5/6 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hvx hx
  have h2 := Rat.mul_le_mul_of_nonneg_left hvx' hx
  have hn0 : 0 <= n := by grind
  constructor
  · apply Classical.byContradiction
    intro h
    have hc' : c < -5/6 := by grind
    have t1 := Rat.mul_lt_mul_of_pos_right hc' (show 0 < n by grind)
    have t2 := Rat.mul_le_mul_of_nonneg_left hn (show (0:Rat) <= 5/6 by decide +kernel)
    grind
  · apply Classical.byContradiction
    intro h
    have hc' : 5/6 < c := by grind
    have t1 := Rat.mul_lt_mul_of_pos_right hc' (show 0 < n by grind)
    have t2 := Rat.mul_le_mul_of_nonneg_left hn (show (0:Rat) <= 5/6 by decide +kernel)
    grind

-- Numerators for the two leg-foot parameters. Denominators are 2 and 2(1+z).
theorem B_foot_bounds (ta tc c z : Rat)
    (ha0 : 0 <= ta) (ha : ta <= 1/1000)
    (ht0 : 0 <= tc) (ht : tc <= 1/1000)
    (hc0 : -5/6 <= c) (hc1 : c <= 5/6)
    (hz0 : 0 <= z) (hz : z <= 1/40) :
    let b := (1-ta)*(1-c) - (1-tc)*z*(1+c)
    1/10 < b /\ b < 19/10 := by
  dsimp
  have h1 := mul_le_mul_nn (show (999/1000:Rat) <= 1-ta by grind)
      (show (1/6:Rat) <= 1-c by grind)
      (show (0:Rat) <= 999/1000 by decide +kernel)
      (show (0:Rat) <= 1/6 by decide +kernel)
  have h2 := mul_le_mul_nn (show 1-ta <= (1:Rat) by grind)
      (show 1-c <= (11/6:Rat) by grind)
      (show 0 <= 1-ta by grind) (show 0 <= 1-c by grind)
  have h3 := mul_le_mul_nn (show 1-tc <= (1:Rat) by grind) hz
      (show 0 <= 1-tc by grind) hz0
  have h4 := Rat.mul_nonneg (show 0 <= 1-tc by grind) hz0
  have h5 := mul_le_mul_nn h3 (show 1+c <= (11/6:Rat) by grind)
      h4 (show 0 <= 1+c by grind)
  have h6 := Rat.mul_nonneg h4 (show 0 <= 1+c by grind)
  grind

theorem C_foot_bounds (ta tc c z : Rat)
    (ha0 : 0 <= ta) (ha : ta <= 1/1000)
    (ht0 : 0 <= tc) (ht : tc <= 1/1000)
    (hc0 : -5/6 <= c) (hc1 : c <= 5/6)
    (hz0 : 0 <= z) (hz : z <= 1/40) :
    let b := (1-ta)*(1-c)+(1+tc-(1-tc)*c)*z
    (1/10)*(1+z) < b /\ b < (19/10)*(1+z) := by
  dsimp
  have h1 := mul_le_mul_nn (show (999/1000:Rat) <= 1-ta by grind)
      (show (1/6:Rat) <= 1-c by grind)
      (show (0:Rat) <= 999/1000 by decide +kernel)
      (show (0:Rat) <= 1/6 by decide +kernel)
  have h2 := mul_le_mul_nn (show 1-ta <= (1:Rat) by grind)
      (show 1-c <= (11/6:Rat) by grind)
      (show 0 <= 1-ta by grind) (show 0 <= 1-c by grind)
  have h3 := Rat.mul_nonneg ht0 (show 0 <= 1+c by grind)
  have h4 := Rat.mul_nonneg (show 0 <= 1-tc by grind) (show 0 <= 1+c by grind)
  have h5 : 0 <= 1+tc-(1-tc)*c := by grind
  have h6 : 1+tc-(1-tc)*c <= 2 := by grind
  have h7 := mul_le_mul_nn h6 hz h5 hz0
  have h8 := Rat.mul_nonneg h5 hz0
  grind

theorem area_difference_identity (ta tc z : Rat) :
    sq (1+(1-tc)*z)-sq ta-(1-sq ta)*(1+z) =
      (1-2*tc+sq ta)*z + sq ((1-tc)*z) := by
  unfold sq
  grind

theorem area_strict_gain (ta tc z : Rat) (ht : tc <= 1/1000) (hz : 0 < z) :
    0 < sq (1+(1-tc)*z)-sq ta-(1-sq ta)*(1+z) := by
  rw [area_difference_identity]
  have h1 := sq_nonneg ta
  have h2 := Rat.mul_pos (show 0 < 1-2*tc+sq ta by grind) hz
  have h3 := sq_nonneg ((1-tc)*z)
  grind

-- A positive cleared perimeter difference. The base-length estimate uses
-- h*sqrt(1+x^2)/U >= 1 in the geometric proof.
theorem perimeter_strict_gain (ta tc z b c L : Rat)
    (ha0 : 0 <= ta) (ha : ta <= 1/1000)
    (ht0 : 0 <= tc) (ht : tc <= 1/1000)
    (hz : 0 <= z) (hb : 3 <= b) (hc0 : 0 <= c) (hc : c <= 5)
    (_hL0 : 0 <= L) (hL : L <= 5) :
    0 < b*(1-tc)*(1+z)+c*(ta-tc)-L*(ta+tc) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hb (show 0 <= 1-tc by grind)
  have h2 := Rat.mul_nonneg (show 0 <= b by grind) (show 0 <= 1-tc by grind)
  have h3 := Rat.mul_nonneg h2 hz
  have h4 := Rat.mul_nonneg hc0 ha0
  have h5 := Rat.mul_le_mul_of_nonneg_right hc ht0
  have h6 := Rat.mul_le_mul_of_nonneg_right hL (show 0 <= ta+tc by grind)
  grind

theorem sharp_saving_order (e : Rat) (he : 0 < e) :
    0 < 54*sq e /\ 54*sq e < 96*sq e /\
    0 < 16*e /\ 16*e < 18*e := by
  have h := Rat.mul_pos he he
  unfold sq
  grind

#print axioms sq_nonneg
#print axioms mul_le_mul_nn
#print axioms small_scale
#print axioms angular_and_global_budgets
#print axioms support_gap_distance
#print axioms chart_z_budget
#print axioms normal_component_budget
#print axioms B_foot_bounds
#print axioms C_foot_bounds
#print axioms area_difference_identity
#print axioms area_strict_gain
#print axioms perimeter_strict_gain
#print axioms sharp_saving_order

end TrapezoidQuant39

import CDHSlope69

/-! Rational endgame for all-index strict convexity of the double-zero
branches. The analytic derivative formulas, real integral bounds, and
outward derivative-series boxes are proved/checked in companion artifacts.
This file verifies the finite box implications and the universal tail algebra.
-/
namespace CDH69
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- All numbers are signed endpoints in units 10^-8, (v, L^2Y).
def phaseData : Array ((Int × Int) × (Int × Int)) := #[
  ((-337188193, -337188192), (729780339, 729780340)),
  ((-527654662, -527654661), (1694667033, 1694667034)),
  ((-696139287, -696139286), (2805741548, 2805741549)),
  ((-853191828, -853191827), (4044263484, 4044263485)),
  ((-1002783854, -1002783853), (5399538928, 5399538929)),
  ((-1146949020, -1146949019), (6864168212, 6864168213)),
  ((-1286904489, -1286904488), (8432575540, 8432575541)),
  ((-1423452146, -1423452145), (10100340646, 10100340647)),
  ((-1557155996, -1557155995), (11863835840, 11863835841)),
  ((-1688432051, -1688432050), (13720007205, 13720007206)),
  ((-1817598459, -1817598458), (15666233042, 15666233043)),
  ((-1944905555, -1944905554), (17700227397, 17700227398)),
  ((-2070554896, -2070554895), (19819971621, 19819971622)),
  ((-2194711869, -2194711868), (22023664216, 22023664217)),
  ((-2317514360, -2317514359), (24309683094, 24309683095))]

def toBox (p : Int × Int) : Box := ⟨(p.1 : Rat)/10^8, (p.2 : Rat)/10^8⟩
def vBox (i : Fin 15) : Box := toBox (phaseData[i.val]!).1
def hBoxPhase (i : Fin 15) : Box := toBox (phaseData[i.val]!).2
def numBox (i : Fin 15) : Box := minus (mul (vBox i) (vBox i)) (hBoxPhase i)

theorem finite_box_check : ∀ i : Fin 15, 0 < (numBox i).lo := by decide +kernel

theorem finite_curvature_numerator (i : Fin 15) (v h : Rat)
    (hv : Holds (vBox i) v) (hh : Holds (hBoxPhase i) h) : 0 < v*v-h :=
  lt_le (finite_box_check i) (minus_sound (mul_sound hv hv) hh).1

-- Numerical inequalities used in the real-variable tail bound.
theorem tail_constants : (39/25 : Rat)^2-(22/7 : Rat)^2/12-3/25 > 7/5 := by decide +kernel

theorem time_to_scale : (3/4 : Rat)*(100/36) > 2 := by decide +kernel

theorem tail_endgame (L a numerator : Rat) (hL : 1 ≤ L) (ha : 2*L ≤ a)
    (hn : (7/5 : Rat)*a*a-2*(a+1/4)*L ≤ numerator) : 0 < numerator := by
  have hL0 : 0 ≤ L := by grind
  have ha0 : 0 ≤ a := by grind
  have ha2 : 2 ≤ a := by grind
  have hm := Rat.mul_le_mul_of_nonneg_right ha ha0
  have hm2 := Rat.mul_le_mul_of_nonneg_left hm (by decide +kernel : (0 : Rat) ≤ 7/5)
  have he := Rat.mul_le_mul_of_nonneg_right ha2 hL0
  grind

theorem positive_divisor_endgame (D q numerator : Rat) (hD : 0 < D)
    (hn : 0 < numerator) (heq : 2*D*q = numerator) : 0 < q := by
  by_cases hq : 0 < q
  · exact hq
  ·
    have hq0 : q ≤ 0 := by grind
    have hd : 0 ≤ 2*D := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left hq0 hd
    grind

#print axioms finite_box_check
#print axioms finite_curvature_numerator
#print axioms tail_constants
#print axioms time_to_scale
#print axioms tail_endgame
#print axioms positive_divisor_endgame
end CDH69

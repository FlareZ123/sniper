import Std

set_option maxHeartbeats 0

-- Pure arithmetic in the shadow argument. No graph semantics are assumed formalized.
theorem shadow_capacity (a s e v d : Int) (hd : 0 < d)
    (hc : v + 2 * e + s ≤ a * s)
    (ht : s * s ≤ d * (2 * e + s)) : 4 * v ≤ d * a * a := by
  have h1 := Int.mul_le_mul_of_nonneg_left hc (Int.le_of_lt hd)
  have h2 : d * v + s*s ≤ d * a * s := by grind
  have h3 : 0 ≤ (d*a-2*s)*(d*a-2*s) := by
    by_cases h : 0 ≤ d*a-2*s
    · exact Int.mul_nonneg h h
    · have hneg : d*a-2*s ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos hneg hneg
  have h4 : 4*d*v ≤ d*d*a*a := by grind
  by_cases hn : 4*v ≤ d*a*a
  · exact hn
  · have h5 : d*a*a < 4*v := by omega
    have h6 := Int.mul_lt_mul_of_pos_left h5 hd
    grind

#check shadow_capacity
#print axioms shadow_capacity

-- The two immediate exclusion thresholds, once the projected-order and
-- shadow-capacity inequalities have been supplied by the graph proof.
theorem chordal_exclusion (a v : Int) (ha : 4 ≤ a)
    (horder : a*(a-1) ≤ 2*v) (hshadow : 4*v ≤ a*a) : False := by
  have hp := Int.mul_pos (show 0 < a by omega) (show 0 < a-2 by omega)
  grind

theorem simple_shadow_two_exclusion (a v : Int) (ha : 7 ≤ a)
    (horder : a*(a+1)-6 ≤ 2*v) (hshadow : 4*v ≤ 2*a*a) : False := by
  grind

-- Upper round each rational loss in the A58 previous cubic recurrence
-- to a multiple of 10^(-6). The finite check has only small integers.
def lossCeil (j : Nat) : Nat :=
  (10*(2*j+1)*1000000+27*j*j-1)/(27*j*j)
def lossSum : Nat :=
  (List.range 96).foldl (fun acc i => acc + lossCeil (i+5)) 0

theorem rounded_loss_sum : lossSum = 2377624 := by decide

-- (11/5 + 96*497/750 - lossSum/10^6) > 63/100*(100+2/3).
-- Common denominator 3,000,000; all factors are exact.
theorem finite_threshold :
    3*2200000+96*497*4000-3*lossSum > 63*302*10000 := by decide

-- For j >= 101, a uniform sufficient step inequality:
-- 10/27*(2j+1)/j^2 < 49/1500 = 497/750-63/100.
theorem small_loss (j : Int) (hj : 101 ≤ j) :
    15000*(2*j+1) < 49*27*j*j := by
  have hp := Int.mul_nonneg (show 0 ≤ j by omega) (show 0 ≤ j-101 by omega)
  grind

-- AM-GM polynomial needed to turn a linear lower bound on cube roots
-- into v_j > (j+1)^2/2; 4*(63/100)^3 > 1 is exact.
theorem amgm_cube (j : Int) (hj : 0 ≤ j) :
    27*j*(j+1)*(j+1) ≤ (3*j+2)*(3*j+2)*(3*j+2) := by grind

theorem rational_cube : 100^3 < 4*63^3 := by decide

#print axioms chordal_exclusion
#print axioms simple_shadow_two_exclusion
#print axioms rounded_loss_sum
#print axioms finite_threshold
#print axioms small_loss
#print axioms amgm_cube
#print axioms rational_cube

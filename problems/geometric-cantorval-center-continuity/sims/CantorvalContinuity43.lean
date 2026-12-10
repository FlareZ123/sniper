import Std

/-! Rational checks for the continuity classification. The analytic coding,
Hausdorff convergence and dimension proof are in the companion manuscript. -/
namespace CantorvalContinuity43

theorem endpoint_seed_lower (q : Rat) (hq : 0 < q) (hu : q <= 5/17) :
    2*q*(1+q)*(1+q) < 1 := by
  have h1 : 0 <= 1+q := by grind
  have h2 : 1+q <= 22/17 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right hu h1
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 <= (5/17 : Rat) by grind)
  have h5 : q*(1+q) <= (5/17 : Rat)*(22/17) := by grind
  have h6 := Rat.mul_le_mul_of_nonneg_right h5 h1
  have h7 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 <= (5/17 : Rat)*(22/17) by grind)
  grind

theorem endpoint_seed_upper (q : Rat) (hq : 0 < q) :
    q*q < 2*q*q*(1+q) := by
  have hh : 0 < q*q := Rat.mul_pos hq hq
  have hprod := Rat.mul_pos hh hq
  grind

theorem q0_bound (q : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hs : 4*q-2*q*q <= 1) : q < 5/17 := by
  by_cases hn : q < 5/17
  · exact hn
  · have hge : 5/17 <= q := by grind
    have h1 : 0 <= q-5/17 := by grind
    have h2 : 0 < 4-2*(q+5/17) := by grind
    have h3 := Rat.mul_nonneg h1 (Rat.le_of_lt h2)
    grind

theorem cutoff_exact :
    (4*(69/250 : Rat)-1-2*(69/250 : Rat)^3)*(1+69/250) > (69/250 : Rat)^2 := by grind

theorem cutoff_below_q0 : 4*(69/250 : Rat)-2*(69/250 : Rat)^2 < 1 := by grind

theorem base_derivative_lower (q : Rat) (hq : 1/4 <= q) (hu : q <= 3/10) :
    29*q*q*q < 2-4*q := by
  have hp : 0 <= q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hu hp
  have h2 := Rat.mul_le_mul_of_nonneg_left hu (show 0 <= (3/10 : Rat) by grind)
  have h3 : q*q <= (3/10 : Rat)^2 := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hp
  have h5 := Rat.mul_le_mul_of_nonneg_left hu (show 0 <= (3/10 : Rat)^2 by grind)
  grind

theorem base_derivative_upper (q : Rat) (hq : 1/4 <= q) (hu : q <= 3/10) :
    2-4*q <= 64*q*q*q := by
  have hp : 0 <= q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hq hp
  have h2 := Rat.mul_le_mul_of_nonneg_left hq (show 0 <= (1/4 : Rat) by grind)
  have h3 : (1/4 : Rat)^2 <= q*q := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hp
  have h5 := Rat.mul_le_mul_of_nonneg_left hq (show 0 <= (1/4 : Rat)^2 by grind)
  grind

theorem power_derivative_ratio (q k : Rat) (hq : 0 <= q) (hu : q <= 3/10)
    (hk : 1 <= k) : (k+1)*q <= k := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hu (show 0 <= k+1 by grind)
  grind

theorem all_branches_lower_gap (q b : Rat) (hq : 1/4 <= q) (hu : q <= 3/10)
    (hb : 0 <= b) (hbu : b <= 1) : 1/10 < 2*q-2*q*q*b := by
  have hp : 0 <= q := by grind
  have hh : 0 <= q*q := Rat.mul_nonneg hp hp
  have h1 := Rat.mul_le_mul_of_nonneg_left hbu hh
  have h2 := Rat.mul_le_mul_of_nonneg_right hu hp
  grind

theorem upper_branch_gap (q : Rat) (hu : q <= 3/10) : 1/10 <= 1-3*q := by grind

theorem seed_scaled_difference (h b x : Rat) (hx : x = b-2*h) :
    (b+h*(x-b)) = b-2*h*h := by grind

theorem cutoff_root_error (d e : Rat) (hd : 0 <= d) (he : 0 <= e) (h : 24*d <= e) :
    d <= e/24 := by grind

#print axioms endpoint_seed_lower
#print axioms endpoint_seed_upper
#print axioms q0_bound
#print axioms cutoff_exact
#print axioms cutoff_below_q0
#print axioms base_derivative_lower
#print axioms base_derivative_upper
#print axioms power_derivative_ratio
#print axioms all_branches_lower_gap
#print axioms upper_branch_gap
#print axioms seed_scaled_difference
#print axioms cutoff_root_error
end CantorvalContinuity43

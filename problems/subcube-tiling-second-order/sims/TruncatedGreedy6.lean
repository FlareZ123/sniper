import Std

/-! Rational arithmetic checks for the linear-tail greedy energy extension.
The analytic drift, stopping, and martingale proof are not formalized. -/
namespace TruncatedGreedy6
set_option maxHeartbeats 3000000

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have hh : 0 <= (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem scalar_extension (J W W' S L A : Rat)
    (h : J+S/8 <= W) (hW : W <= W') (hL : 0 <= L)
    (hA : 1/8 <= A) :
    J-L*A+(S+L)/8 <= W' := by
  have hp := Rat.mul_nonneg hL (show 0 <= A-1/8 by grind)
  grind

theorem tail_ratio_monotone (B p a x : Rat)
    (hx : B <= x) (h : 0 <= p*(1+B)-a) :
    a*(1+x) <= (a+p*(x-B))*(1+B) := by
  have hp := Rat.mul_nonneg (show 0 <= x-B by grind) h
  grind

theorem tail_derivative_sum (a b c : Rat) (ha : 12 <= a)
    (hb : -3 <= b) (hc : -3 <= c) : 6 <= a+b+c := by grind

theorem high_degree_charge (b s t : Rat) (hb : 4 <= b)
    (hs : -1 <= s) (ht : -1 <= t) : b/2 <= b+s+t := by grind

theorem degree_weight_charge (b : Rat) (hb : 0 <= b) : b^2 <= (1+b)*b := by grind

theorem square_charge_small (s M : Rat) (hM : 1 <= M) : s^2 <= M*s^2 := by
  have hp := Rat.mul_nonneg (show 0 <= M-1 by grind) (sq_nonneg s)
  grind

theorem square_charge_large (s M : Rat) (hs : 0 <= s) (hM : s <= M) : s^2 <= M*s := by
  have hp := Rat.mul_nonneg hs (show 0 <= M-s by grind)
  grind

theorem linear_tail_stays_linear (b r x : Rat) (hb : 12 < b)
    (hr : -1/8 <= r) (hx : x <= 1/8) :
    7*(1-r) < 1+b-x := by grind

theorem dissipation_absorption (eta h p K : Rat) (heta : 0 <= eta)
    (hh : K*h <= eta/4) (hp : K*p <= eta/4) :
    eta/2 <= eta-K*h-K*p := by grind

theorem variance_product (tau Xi : Rat) (hXi : 0 <= Xi) (htau : tau <= Xi) :
    tau*Xi <= Xi^2 := by
  have hp := Rat.mul_nonneg hXi (show 0 <= Xi-tau by grind)
  grind

theorem linear_cancel (u : Rat) : (1-u)*(1+u)<=1 := by
  have h := sq_nonneg u
  grind

#print axioms scalar_extension
#print axioms tail_ratio_monotone
#print axioms tail_derivative_sum
#print axioms high_degree_charge
#print axioms degree_weight_charge
#print axioms square_charge_small
#print axioms square_charge_large
#print axioms linear_tail_stays_linear
#print axioms dissipation_absorption
#print axioms variance_product
#print axioms linear_cancel
end TruncatedGreedy6

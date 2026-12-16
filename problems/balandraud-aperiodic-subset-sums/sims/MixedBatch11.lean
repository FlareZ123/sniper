import Std

set_option maxHeartbeats 0
namespace MixedBatch11

theorem density_stronger (m M : Int) (hm : 200 <= m)
    (hM : 2*M < (m+2)^2) : 49*M < 25*m^2 := by
  have h : 0 <= (m-200)*(m+4) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem density_even (m p M : Int) (hm : 0 <= m) (hp : 1024 <= p)
    (hM : 2*p^2 <= M) (hD : 2*M < (m+2)^2) : 19*p < 10*m := by
  by_cases hn : 19*p < 10*m
  · exact hn
  · have h : 0 <= (19*p+20-10*(m+2))*(19*p+20+10*(m+2)) := Int.mul_nonneg (by omega) (by omega)
    have hp' : 0 <= p*(p-1024) := Int.mul_nonneg (by omega) (by omega)
    grind

theorem line_cap_cost (x : Int) (hx : 32 <= x) : 15*(2*x+1) <= x^2 := by
  have h : 0 <= x*(x-32) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem binary_three_pair (m h : Int) (hm : 16 <= m) (hh : 8 <= h) :
    m^2+2*m+4 <= 4*h+(m-6)^2+2*h*(m-6) := by
  have h : 0 <= (h-8)*(m-6) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem pure_binary_period_layer (t j : Int) (ht : 1 <= t) (hj : 2 <= j) :
    (t+1)^2 <= t^2+2*j*t := by
  have h : 0 <= (j-2)*t := Int.mul_nonneg (by omega) (by omega)
  grind

theorem lattice_constant : (16:Nat)^2*10*64 < 15^2*9*81 := by decide

theorem residual_weight_constant : (9:Nat)^2*100*4 < 8^2*59*9 := by decide

theorem batch_budget_constant : (8:Nat)*5*49*65536 + 42*25*5*21 + 10*21*49 < 2*21*49*65536 := by decide

-- At p=2^16, m >= 19p/10, log(m_*) < 12 and alpha < 1/72.
theorem alpha_constant : (24:Nat)*72^2*10 < 19*2^16 ∧
    27^12 > 130000*10^12 := by decide

-- (21*25/49)/p + 5/m + (63*25/98 + 150/19)/72 < 236/625,
-- using m>=p>=65536. All positive denominators cleared.
theorem final_collision_constant :
    (21*25*19*72 + 5*49*19*72 + (63*25*19*65536)/2 + 150*49*65536)*625
       < (236:Nat)*49*19*72*65536 := by decide

#print axioms density_stronger
#print axioms density_even
#print axioms line_cap_cost
#print axioms binary_three_pair
#print axioms pure_binary_period_layer
#print axioms lattice_constant
#print axioms residual_weight_constant
#print axioms batch_budget_constant
#print axioms alpha_constant
#print axioms final_collision_constant
end MixedBatch11

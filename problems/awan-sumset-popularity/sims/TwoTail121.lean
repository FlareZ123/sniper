import Std
namespace TwoTail121

theorem first_jump (U sm g J d tm tp : Rat)
    (_hU : 0 ≤ U) (hs : 0 ≤ sm) (hg : 0 ≤ g)
    (hds : 0 ≤ d) (hdm : d ≤ tm) (hdp : d ≤ tp)
    (hm : g*tm ≤ 2*U) (hp : sm*tp ≤ U) (hJ : J ≤ sm+g) :
    J*d ≤ 3*U := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hdm hg
  have h2 := Rat.mul_le_mul_of_nonneg_left hdp hs
  have h3 := Rat.mul_le_mul_of_nonneg_right hJ hds
  grind

theorem remaining_tail (t r : Int) (ht : 1 ≤ t) (htr : t ≤ r) (hr : 3 ≤ r) :
    t ≤ 2 * min t (r-1) := by omega

theorem two_row_cancel (a b m d c : Rat)
    (hd : d = min a b) (hc : c = min b m) :
    min d c = min (min a b) m := by
  rw [hd,hc]
  grind

theorem tail_mask_balance (L t r : Rat)
    (hL : 0 ≤ L) (ht : 0 ≤ t) (hr : 0 ≤ r)
    (htL : t ≤ L) (hrL : r ≤ L) :
    t*t*t+t*r ≤ L*L*L+L*L := by
  have h1 := Rat.mul_le_mul_of_nonneg_right htL ht
  have h2 := Rat.mul_le_mul_of_nonneg_left htL hL
  have h3 : t*t ≤ L*L := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 ht
  have h5 := Rat.mul_le_mul_of_nonneg_left htL (Rat.mul_nonneg hL hL)
  have h6 := Rat.mul_le_mul_of_nonneg_right htL hr
  have h7 := Rat.mul_le_mul_of_nonneg_left hrL hL
  grind

theorem crossover_order (rho : Rat) (h0 : 0 ≤ rho) :
    (1/2-rho)*(9/2) ≤ (1/2)*(9/2-2*rho) := by grind

#print axioms first_jump
#print axioms remaining_tail
#print axioms two_row_cancel
#print axioms tail_mask_balance
#print axioms crossover_order
end TwoTail121

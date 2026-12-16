import Std

theorem pow_bounds :
  (2 : Nat) < 0 + 2 + 1 ∧
  (2 : Nat) * 50^3 < 63^3 ∧
  (2 : Nat)^7 * 100^18 < 131^18 ∧
  (2 : Nat) * 12^9 < 13^9 ∧
  (2 : Nat)^4 * 100^27 < 111^27 ∧
  (2 : Nat)^5 * 1000^18 < 1213^18 ∧
  (2 : Nat)^4 * 15^3 < 38^3 ∧
  (2 : Nat)^10 * 6^9 < 13^9 ∧
  (2 : Nat) * 5^6 < 6^6 := by decide +kernel

theorem incoming_bounds :
  (2 : Rat) * (131/100 - 1) / (2 - 63/50) < 17/20 ∧
  (2 : Rat) * (111/100 - 1) / (2 - 13/12) = 6/25 ∧
  (2 : Rat) * (1213/1000 - 1) / (2 - 13/12) < 7/15 ∧
  (17 : Rat)/20 + 7/15 + (6/25)*(5/3)^2 = 119/60 ∧
  (119 : Rat)/60 < 2 := by decide +kernel

theorem scale_slope :
  (2 : Rat) * (11/100) * (27/4) / (2 - 13/12) * (4/9) = 18/25 ∧
  (17 : Rat)/20 + 7/15 + (18/25)*(25/27) = 119/60 := by decide +kernel

theorem path_constants :
  (4 : Rat)/3 * (38/15 - 1) * (13/6 - 1) /
      ((1 - (38/15)/4)*(1 - (13/6)/4)) < 15 ∧
  (2 : Rat)/3 < 1 - (23/38)*(7/13) ∧
  (39 : Rat)/100 < 1 - (23/38)*(7/13)*(1 + 15/38 + 6/13) := by decide +kernel

theorem margin_min : (13136 : Rat)/100 * 3 - 344 > 7 + 14*3 := by decide +kernel

theorem margin_all (m : Nat) (hm : 3 ≤ m) :
  13136*m - 34400 > 700 + 1400*m := by omega

theorem arbitrary_cutoff (d b : Nat) (h : 13*b ≤ 5*d) : 3*b ≤ 5*(d-2*b) := by omega

theorem pure_cutoff (d b : Nat) (h : 12*b ≤ 5*d) : 2*b ≤ 5*(d-2*b) := by omega

theorem anchor_count_three (b l1 l2 l3 : Nat)
    (_h12 : l1 ≤ l2) (h23 : l2 ≤ l3) (h : l1+l2+l3 < 2*b) : l2 ≤ b := by omega

theorem anchor_count_four (b l1 l2 l3 l4 : Nat)
    (_h12 : l1 ≤ l2) (h23 : l2 ≤ l3) (h34 : l3 ≤ l4)
    (h : l1+l2+l3+l4 < 2*b) : 3*l2 < 2*b := by omega

#print axioms pow_bounds
#print axioms incoming_bounds
#print axioms scale_slope
#print axioms path_constants
#print axioms margin_min
#print axioms margin_all
#print axioms arbitrary_cutoff
#print axioms pure_cutoff
#print axioms anchor_count_three
#print axioms anchor_count_four

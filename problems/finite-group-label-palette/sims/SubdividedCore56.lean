import Std.Tactic
namespace SubdividedCore56
theorem even_cut_budget (delta q : Int) (hd : delta % 2 = 0)
    (hq : 4*q <= delta) (h4 : 4 <= delta) : 2 <= delta - 2*q := by omega
theorem six_cut_budget (delta q : Int) (hd : delta % 2 = 0)
    (hq : 4*q <= delta) (h6 : 6 <= delta) : 4 <= delta - 2*q := by omega
theorem ten_cut_budget (delta q : Int) (hd : delta % 2 = 0)
    (hq : 4*q <= delta) (h10 : 10 <= delta) : 6 <= delta - 2*q := by omega
theorem rigid_two_low_zero (x y nu : Nat) (hx : x <= 1) (hy : y <= 1)
    (hn : nu <= 1) (he : (1+x+y+2*nu)%2 = 0) :
    x+y = 1 ∧ ((1+x+y+2*nu)%4)/2 = (1+nu)%2 := by omega
theorem hub_spin_zero (d nu : Int) (hd : d%2 = 0) :
    (d+2*nu)%2 = 0 ∧ ((d+2*nu)%4)/2 = (d/2+nu)%2 := by omega
theorem hub_spin_switch (d nu : Int) (hd : d%2 = 0) :
    ((d+2+2*nu)%4)/2 = (1+d/2+nu)%2 ∧
    ((d-2+2*nu)%4)/2 = (1+d/2+nu)%2 := by omega
theorem four_rounding (D : Int) (h : D > -4) (h4 : D%4 = 0) : 0 <= D := by omega
theorem leaves5 (t k delta q : Int) (hkt : 0 <= k ∧ k <= t ∧ k <= 2)
    (hc : 5*t <= delta) (hd : delta%2 = 0) (hq : 4*q <= delta) :
    -2 <= delta - 2*q - 4*k := by omega
theorem leaves67 (t k delta q : Int) (hkt : 0 <= k ∧ k <= t ∧ k <= 3)
    (hc : 6*t <= delta) (hd : delta%2 = 0) (hq : 4*q <= delta) :
    -2 <= delta - 2*q - 4*k := by omega
theorem leaves8 (t k delta q : Int) (hkt : 0 <= k ∧ k <= t)
    (hc : 8*t <= delta) (hq : 4*q <= delta) :
    0 <= delta - 2*q - 4*k := by omega
theorem center5_zero (t k delta q : Int) (hkt : 0 <= k ∧ k <= t ∧ k <= 2)
    (hc : 5+3*t <= delta) (hd : delta%2 = 0) (hq : 4*q <= delta) :
    -2 <= delta - 2*q - 4*k := by omega
theorem center5_four (t k delta q eps : Int)
    (hkt : 0 <= k ∧ k <= t ∧ k <= 2) (hc : 5+3*t <= delta)
    (hd : delta%2 = 0) (hq : 4*q <= delta) (he : 2*k <= eps) :
    -2 <= delta - 2*q - 4 - 4*k + eps := by omega
theorem center67_zero (t k delta q : Int) (hkt : 0 <= k ∧ k <= t ∧ k <= 3)
    (hc : 6+4*t <= delta) (hd : delta%2 = 0) (hq : 4*q <= delta) :
    -2 <= delta - 2*q - 4*k := by omega
theorem center67_four (t k delta q eps : Int)
    (hkt : 0 <= k ∧ k <= t ∧ k <= 3) (hc : 6+4*t <= delta)
    (hd : delta%2 = 0) (hq : 4*q <= delta) (he : 2*k <= eps) :
    -2 <= delta - 2*q - 4 - 4*k + eps := by omega
theorem center89_zero (t k delta q : Int) (hkt : 0 <= k ∧ k <= t ∧ k <= 4)
    (hc : 8+6*t <= delta) (hq : 4*q <= delta) :
    0 <= delta - 2*q - 4*k := by omega
theorem center89_four (t k delta q eps : Int)
    (hkt : 0 <= k ∧ k <= t ∧ k <= 4) (hc : 8+6*t <= delta) (hq : 4*q <= delta)
    (he : 2*k <= eps) :
    0 <= delta - 2*q - 4 - 4*k + eps := by omega
theorem center10 (t k delta q eps : Int) (hkt : 0 <= k ∧ k <= t)
    (hc : 10+8*t <= delta) (hq : 4*q <= delta) (he : 0 <= eps) :
    0 <= delta - 2*q - 4 - 4*k + eps := by omega
theorem two_pin (delta q eps : Int) (hd : delta%2 = 0)
    (hc : 6 <= delta) (hq : 4*q <= delta) (he : 2 <= eps) :
    -2 <= delta - 2*q - 8 + eps := by omega
theorem two_leaves_connected (q : Int) (hq : q <= 1) :
    -2 <= 8 - 2*q - 8 := by omega
theorem triple_center_zero_penalty (q eps : Int) (hq : q <= 2) (he : 2 <= eps) :
    -2 <= 8 - 2*q - 8 + eps := by omega
theorem triple_center_four_extra_cut (delta q eps : Int)
    (hd : delta%2 = 0) (hc : 10 <= delta) (hq : 4*q <= delta)
    (he : 4 <= eps) : -2 <= delta - 2*q - 12 + eps := by omega
theorem pair_cut (da db : Int) (ha : 4 <= da) (hb : 4 <= db) :
    6 <= da+db-2 := by omega
theorem leaf_pair_extra (da db e : Int) (ha : 4 <= da) (hb : 4 <= db)
    (he : 0 <= e ∧ e <= 1) (hfree : e = 1 → 6 <= da ∧ 6 <= db)
    (hh : 6 <= da ∨ 6 <= db) : 10 <= da+db-2*e := by omega
theorem triple_extra (dv da db e : Int) (hv : 4 <= dv) (ha : 4 <= da)
    (hb : 4 <= db) (he : 0 <= e ∧ e <= 1)
    (hfree : e = 1 → 6 <= da ∧ 6 <= db)
    (hh : 6 <= da ∨ 6 <= db) : 10 <= dv+da+db-4-2*e := by omega
#print axioms rigid_two_low_zero
#print axioms hub_spin_zero
#print axioms hub_spin_switch
#print axioms four_rounding
#print axioms leaves5
#print axioms leaves67
#print axioms leaves8
#print axioms center5_zero
#print axioms center5_four
#print axioms center67_zero
#print axioms center67_four
#print axioms center89_zero
#print axioms center89_four
#print axioms center10
#print axioms two_pin
#print axioms two_leaves_connected
#print axioms triple_center_zero_penalty
#print axioms triple_center_four_extra_cut
#print axioms pair_cut
#print axioms leaf_pair_extra
#print axioms triple_extra
end SubdividedCore56

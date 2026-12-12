import Std
namespace HighMass102

-- The three quotient bands use strengthened coefficient diameters.
theorem l3_margin (p m : Nat) (hp : 5 <= p) (hm : 80*p^2 <= m) :
    400*p^2*m < 9*(m-3)*(m-4) := by
  have hp2 := Nat.pow_le_pow_left hp 2
  have hm0 : 2000 <= m := by omega
  have h1 : 400*p^2 <= 5*m := by omega
  have h2 := Nat.mul_le_mul_right m h1
  have h3 := Nat.mul_le_mul (show 9*m <= 10*(m-3) by omega)
    (show 9*m <= 10*(m-4) by omega)
  have h4 := Nat.mul_lt_mul_of_pos_right (show 500 < 729 by decide) (Nat.mul_pos (by omega : 0 < m) (by omega : 0 < m))
  grind

theorem l45_margin (p m : Nat) (hp : 5 <= p) (hm : 80*p^2 <= m) :
    72*p^2*(m+6) < m*m := by
  have hp2 := Nat.pow_le_pow_left hp 2
  have hm0 : 2000 <= m := by omega
  have h := Nat.mul_le_mul_right (m+6) hm
  have h' := Nat.mul_lt_mul_of_pos_right (show 72*(m+6)<80*m by omega) (show 0 < m by omega)
  grind

theorem l613_margin (p m : Nat) (hp : 5 <= p) (hm : 80*p^2 <= m) :
    1344*p^2*(m+14) < m^3 := by
  have hp2 := Nat.pow_le_pow_left hp 2
  have hm0 : 2000 <= m := by omega
  have h := Nat.mul_le_mul_right (m+14) hm
  have h' := Nat.mul_le_mul_right m (show m+14 <= 2*m by omega)
  have h'' := Nat.mul_lt_mul_of_pos_right (show 2688 < 80*m by omega) (Nat.mul_pos (by omega : 0 < m) (by omega : 0 < m))
  grind

theorem scalar_gap (p m : Nat) (hm : 80*p^2 <= m) (hp : 5 <= p) :
    13*p*(p-1)+15 < m := by
  have hp2 := Nat.pow_le_pow_left hp 2
  have h := Nat.mul_le_mul_left (13*p) (show p-1 <= p by omega)
  grind

-- The low-quotient digit lift has ample room even with order-3 tails.
theorem digit_low_margin (p m : Nat) (hm : 80*p^2 <= m) :
    80*p^2*m <= m*m := Nat.mul_le_mul_right m hm

theorem digit_mid_margin (p m : Nat) (hm : 80*p^2 <= m) (hp : 3 <= p) :
    1536*p^2*m < m^3 := by
  have h1 := Nat.pow_le_pow_left hp 2
  have hm0 : 720 <= m := by omega
  have h2 := Nat.mul_le_mul_right m hm
  have h3 := Nat.mul_lt_mul_of_pos_right (show 1536 < 80*m by omega) (Nat.pow_pos (show 0 < p by omega) : 0 < p^2)
  have h4 := Nat.mul_lt_mul_of_pos_right h3 (show 0 < m by omega)
  have h5 := Nat.mul_le_mul_right m h2
  grind

theorem digit_high_margin (m p : Nat) (hm : 64 <= m) (hp : p^2 <= m) :
    184320*p^2 < m^4 := by
  have h1 := Nat.pow_le_pow_left hm 3
  have h2 : 184320 < m^3 := by omega
  calc
    184320*p^2 <= 184320*m := Nat.mul_le_mul_left _ hp
    _ < m^3*m := Nat.mul_lt_mul_of_pos_right h2 (by omega)
    _ = m^4 := by grind

-- Bound the product of truncated powers at a large primary.
theorem truncation_product (k p a B : Nat)
    (ha : k < 2*p*a) (hprod : a*B <= k+1) : B <= 2*p := by
  have ha0 : 0 < a := by
    cases a with
    | zero => simp at ha
    | succ a => omega
  apply Nat.le_of_mul_le_mul_left (c:=a) _ ha0
  have h : a*B <= 2*p*a := by omega
  grind

-- Two truncated primaries cannot have any third primary.
theorem no_third (p q ap aq D : Nat) (hp : 0 < p) (hq : 0 < q)
    (ha : p <= ap) (hb : q <= aq) (hD : 3 <= D)
    (h1 : ap*D <= 2*q) (h2 : aq*D <= 2*p) : False := by
  have h3 := Nat.mul_le_mul h1 h2
  have h4 := Nat.mul_le_mul (Nat.mul_le_mul ha hb) (Nat.pow_le_pow_left hD 2)
  have h5 := Nat.mul_lt_mul_of_pos_right (show 4 < 9 by decide) (Nat.mul_pos hp hq)
  grind

theorem first_power (p q d : Nat) (hp : 5 <= p) (hq : q <= 2*p)
    (hd : d <= 2*q) : d < p^2 := by
  have h := Nat.mul_le_mul_left p hp
  grind

theorem unique_multiple (p q u c : Nat) (hp : 0 < p) (hq : p < q)
    (hu : 0 < u) (h : u = c*p*q) (hb : u <= 2*p^2) : c = 1 := by
  have hc : 0 < c := by
    cases c with
    | zero => simp at h; omega
    | succ c => omega
  by_cases hh : c=1
  · exact hh
  · have hc2 : 2 <= c := by omega
    have h1 := Nat.mul_le_mul_right (p*q) hc2
    have h2 := Nat.mul_lt_mul_of_pos_right hq (show 0 < 2*p by omega)
    grind

-- The last boundary is a genuine interior digit.
theorem interior_digit (p q : Nat) (hq : p < q) (h2 : q < 2*p) :
    1 <= q-p ∧ q-p < p := by omega

theorem terminal_error (p q : Nat) (hp : 5 <= p) (hq : p < q) (h2 : q < 2*p) :
    p*(q-1)+p^2+(p-1)*(q+1) < 5*p^2 := by
  have h := Nat.mul_le_mul_left p (show q+1 <= 2*p by omega)
  have h' := Nat.mul_le_mul (show p-1 <= p by omega) (show q+1 <= 2*p by omega)
  have h'' := Nat.mul_lt_mul_of_pos_right (show q-1 < 2*p by omega) (show 0 < p by omega)
  grind

theorem terminal_small : 6*53 < 3*(2000-1)/2 := by decide

#print axioms l3_margin
#print axioms l45_margin
#print axioms l613_margin
#print axioms scalar_gap
#print axioms digit_low_margin
#print axioms digit_mid_margin
#print axioms digit_high_margin
#print axioms truncation_product
#print axioms no_third
#print axioms first_power
#print axioms unique_multiple
#print axioms interior_digit
#print axioms terminal_error
#print axioms terminal_small
end HighMass102

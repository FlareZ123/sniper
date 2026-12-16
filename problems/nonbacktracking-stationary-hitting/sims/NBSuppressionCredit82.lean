import Lean

/- Scalar checks for weighted suppression-credit surgery. The network/graph
   bridges and the conditional spanning-tree theorem remain analytic. -/
namespace NBSuppressionCredit82

private theorem frac_le (a b c d : Rat) (hb : 0 < b) (hd : 0 < d)
    (h : a*d <= c*b) : a/b <= c/d := by
  have hb0 : b ≠ 0 := by grind
  have hd0 : d ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a:=a) hb0
  have h2 := Rat.div_mul_cancel (a:=c) hd0
  have h3 : 0 < b*d := Rat.mul_pos hb hd
  apply Rat.le_of_mul_le_mul_right (c:=b*d) _ h3
  grind

private theorem frac_sub (a b c : Rat) (hb : b ≠ 0) (hc : c ≠ 0) :
    a/b-a/c = a*(c-b)/(b*c) := by
  have hbc : b*c ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a:=a) hb
  have h2 := Rat.div_mul_cancel (a:=a) hc
  have h3 := Rat.div_mul_cancel (a:=a*(c-b)) hbc
  have h4 : (a/b-a/c)*(b*c) = (a*(c-b)/(b*c))*(b*c) := by grind
  have hp := Rat.mul_pos (show 0 < b*b by
    by_cases h : 0 < b
    · exact Rat.mul_pos h h
    · have hn : 0 < -b := by grind
      have hh := Rat.mul_pos hn hn
      grind) (show 0 < c*c by
    by_cases h : 0 < c
    · exact Rat.mul_pos h h
    · have hn : 0 < -c := by grind
      have hh := Rat.mul_pos hn hn
      grind)
  have hsq : 0 < (b*c)*(b*c) := by grind
  have he : (a/b-a/c)*((b*c)*(b*c)) = (a*(c-b)/(b*c))*((b*c)*(b*c)) := by grind
  apply Rat.le_antisymm
  · exact Rat.le_of_mul_le_mul_right (by grind) hsq
  · exact Rat.le_of_mul_le_mul_right (by grind) hsq

-- The worst possible shortage in the old vertexwise variance charge is 13/144.
-- O is the number of omitted incidences; a loopless vertex has O>=1 when charged.
theorem leaf_shortage (O : Rat) (hO : 1 <= O) :
    2/3-1/(O+1) <= 7/12*(1-(9/8)/(O+1))+13/144 := by
  have hp : 0 < O+1 := by grind
  have h0 : O+1 ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a:=1) h0
  have h2 := Rat.div_mul_cancel (a:=9/8) h0
  apply Rat.le_of_mul_le_mul_right (c:=O+1) _ hp
  grind

theorem two_shortage (O : Rat) (hO : 1 <= O) :
    1/2-1/(O+2) <= 5/12*(1-(9/8)/(O+1))+13/144 := by
  have h : (15/32)/(O+1) <= 1/(O+2) :=
    frac_le _ _ _ _ (by grind) (by grind) (by grind)
  have h0 : O+1 ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a:=9/8) h0
  have h2 := Rat.div_mul_cancel (a:=15/32) h0
  have he : (5/12)*((9/8)/(O+1)) = (15/32)/(O+1) := by grind
  grind

theorem branch3_shortage (O : Rat) (hO : 1 <= O) :
    1/3-1/(O+3) <= 35/144*(1-(9/8)/(O+1))+13/144 := by
  have h : (35/128)/(O+1) <= 1/(O+3) :=
    frac_le _ _ _ _ (by grind) (by grind) (by grind)
  have h0 : O+1 ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a:=9/8) h0
  have h2 := Rat.div_mul_cancel (a:=35/128) h0
  have he : (35/144)*((9/8)/(O+1)) = (35/128)/(O+1) := by grind
  grind

theorem branch_shortage (delta O : Rat) (hd : 3 <= delta) (hO : 1 <= O) :
    1/delta-1/(delta+O) <= 35/144*(1-(9/8)/(O+1))+13/144 := by
  have h1 : delta ≠ 0 := by grind
  have h2 : delta+O ≠ 0 := by grind
  have h3 : (3:Rat) ≠ 0 := by grind
  have h4 : O+3 ≠ 0 := by grind
  have hprod := Rat.mul_nonneg (show 0<=delta-3 by grind) (show 0<=delta+3+O by grind)
  have hden : 3*(3+O) <= delta*(delta+O) := by grind
  have hcross := Rat.mul_le_mul_of_nonneg_left hden (show 0<=O by grind)
  have hfrac : O/(delta*(delta+O)) <= O/(3*(3+O)) :=
    frac_le _ _ _ _ (Rat.mul_pos (by grind) (by grind)) (Rat.mul_pos (by grind) (by grind)) hcross
  rw [frac_sub 1 delta (delta+O) h1 h2]
  have ha : 1*(delta+O-delta)=O := by grind
  rw [ha]
  have hb := frac_sub 1 3 (3+O) h3 (by grind)
  have hc : 1*(3+O-3)=O := by grind
  rw [hc] at hb
  have he : O/(3*(3+O)) = 1/3-1/(O+3) := by grind
  rw [he] at hfrac
  exact Rat.le_trans hfrac (branch3_shortage O hO)

-- Endpoint resistance ratio. Each end has rho in [1/6,1/2].
theorem rho_quarter (a b : Rat) (ha : 1/6 <= a) (ha' : a <= 1/2)
    (hb : 1/6 <= b) (hb' : b <= 1/2) :
    (a+b)/4 <= a /\ (a+b)/4 <= b := by grind

-- q is the omission probability; x is the current entering a suppressed target
-- from one end. The analytic network proof gives q/4 <= x <= 1-q/4.
theorem suppression_reserve (q x : Rat) (hq : 0 <= q) (hq' : q <= 1)
    (hx : q/4 <= x) (hx' : x <= 1-q/4) :
    3/8*q <= 2*x*(1-x) := by
  have h1 := Rat.mul_nonneg (show 0<=x-q/4 by grind) (show 0<=1-q/4-x by grind)
  have h2 := Rat.mul_nonneg hq (show 0<=1-q by grind)
  grind

theorem parallel_reserve (q x : Rat) (hq : 1/2 <= q) (_hq' : q <= 1)
    (hx : q/4 <= x) (hx' : x <= 1-q/4) :
    7/32 <= 2*x*(1-x) := by
  have h1 := Rat.mul_nonneg (show 0<=x-1/8 by grind) (show 0<=7/8-x by grind)
  grind

theorem parallel_margin : (13:Rat)/144 + 11/576 = 7/64 := by grind

theorem half_omission_margin : (13:Rat)/144 + 1/288 = 3/32 := by grind

#print axioms frac_le
#print axioms frac_sub
#print axioms leaf_shortage
#print axioms two_shortage
#print axioms branch3_shortage
#print axioms branch_shortage
#print axioms rho_quarter
#print axioms suppression_reserve
#print axioms parallel_reserve
#print axioms parallel_margin
#print axioms half_omission_margin
end NBSuppressionCredit82

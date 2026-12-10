import Std
namespace NBProjectedCores34

theorem cut_charge (r t x : Rat) (hr : 1/2 <= r) (ht : 0 <= t)
    (hx : 0 <= x) : (2*r*t/3)*x >= 12*(t/36)*x := by
  have p := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= r-1/2 by grind) ht) hx
  grind

theorem forest_weight (inv z : Rat) :
    (2*(1/2)*inv/3)*(1/3-z) = (inv/36)*(4-12*z) := by grind

theorem chord_mix (a c l x y p : Rat) (ha : 0<=a) (hp : 0<=p) (hp1 : p<=1) :
    (a*(1-((1-p)*x+p*y))+c)*(((1-p)*x+p*y)-l) >=
      (1-p)*(a*(1-x)+c)*(x-l)+p*(a*(1-y)+c)*(y-l) := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg ha hp) (show 0<=1-p by grind))
    (Rat.mul_nonneg (show 0<= if x<=y then y-x else x-y by split <;> grind)
      (show 0<= if x<=y then y-x else x-y by split <;> grind))
  split at h <;> grind

theorem virtual_correction (c0 c v : Rat) (_hc : 1<=c0) (h : c<=c0)
    (hv : 0<=v) : c*v-(c0-1)*v<=v := by
  have p := Rat.mul_nonneg (show 0<=c0-c by grind) hv
  grind

-- Two exploratory scalar bounds, not needed in the final proof.
theorem omitted_rank_trade (d e r R : Rat) (h : r<=R) (he : e/2<=d) :
    -d*r+e*r/2 >= -d*R+e*R/2 := by
  have p := Rat.mul_nonneg (show 0<=d-e/2 by grind) (show 0<=R-r by grind)
  grind

theorem cut3_lower_checks :
    (3:Rat)/7 > 2/5 ∧ (656:Rat)/1635 > 73/205 ∧ (11:Rat)/29 > 11/35 := by
  decide +kernel

theorem final_margin : (101249320157:Rat)/27736500000000 > 0 := by decide +kernel

#print axioms cut_charge
#print axioms forest_weight
#print axioms chord_mix
#print axioms virtual_correction
#print axioms omitted_rank_trade
#print axioms cut3_lower_checks
#print axioms final_margin
end NBProjectedCores34

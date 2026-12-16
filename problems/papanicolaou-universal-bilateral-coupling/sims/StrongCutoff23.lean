import Lean
namespace StrongCutoff23

theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  rcases Rat.le_total (a:=0) (b:=x) with h | h
  · exact Rat.pow_nonneg (n:=2) h
  · have hn : 0 ≤ -x := Rat.neg_le_neg h
    have hp := Rat.pow_nonneg (n:=2) hn
    have hid : (-x)^2 = x^2 := by grind
    rw [← hid]
    exact hp

theorem r2_over_B3 (r : Rat) (hr : 0 ≤ r) :
    27*r^2 ≤ 4*(1+r)^3 := by
  have hs := sq_nonneg (r-2)
  have hp : 0 ≤ 4*r+1 := Rat.add_nonneg (Rat.mul_nonneg (by grind) hr) (by grind)
  have hprod := Rat.mul_nonneg hs hp
  have hid : 4*(1+r)^3-27*r^2=(r-2)^2*(4*r+1) := by grind
  apply (Rat.le_iff_sub_nonneg _ _).2
  rw [hid]
  exact hprod

theorem B7_over_r6 (r : Rat) (hr : 0 ≤ r) :
    16*r^6 ≤ (1+r)^7 := by
  have hs := sq_nonneg (r-9/2)
  have hq : 0 ≤ (r-9/2)^2+3/4 := Rat.add_nonneg hs (by grind)
  have hr5 : 0 ≤ r^5 := Rat.pow_nonneg (n:=5) hr
  have h1 := Rat.mul_nonneg hr5 hq
  have h2 : 0 ≤ 35*r^4 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg (n:=4) hr)
  have h3 : 0 ≤ 35*r^3 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg (n:=3) hr)
  have h4 : 0 ≤ 21*r^2 := Rat.mul_nonneg (by grind) (Rat.pow_nonneg (n:=2) hr)
  have h5 : 0 ≤ 7*r := Rat.mul_nonneg (by grind) hr
  have h6 : 0 ≤ (1:Rat) := by grind
  have hpos := Rat.add_nonneg h1 (Rat.add_nonneg h2 (Rat.add_nonneg h3 (Rat.add_nonneg h4 (Rat.add_nonneg h5 h6))))
  have hid : (1+r)^7-16*r^6 = r^5*((r-9/2)^2+3/4)+(35*r^4+(35*r^3+(21*r^2+(7*r+1)))) := by grind
  apply (Rat.le_iff_sub_nonneg _ _).2
  rw [hid]
  exact hpos

theorem cutoff_margin :
    (19683/9593 : Rat) > 350/243 + 4375/19683 + 40000000/129140163 := by grind

theorem geometric_ratio : (4000/59049 : Rat) < 1/2 := by grind

#print axioms sq_nonneg
#print axioms r2_over_B3
#print axioms B7_over_r6
#print axioms cutoff_margin
#print axioms geometric_ratio
end StrongCutoff23

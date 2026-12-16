import Std
namespace BinaryRank113

-- All variables are integers. The premises are exactly the quotient
-- occupancy, deletion budget, density and aperiodic layer inequalities.
theorem analytic_tail (m M h q a b c N : Int)
    (hm : 2048 ≤ m) (hh : 0 < h) (hq : 0 < q)
    (_ha : 0 ≤ a) (hc : 0 ≤ c) (hM : M = h*q)
    (hdensity : 100*M < 27*(m*m)) (hbudget : 50*b ≤ 13*m)
    (horigin2 : 7*a < 5*m) (horigin3 : 3 ≤ q → 5*a < 3*m)
    (hroot : a*a < 4*h) (hres : m-a-b ≤ c)
    (hproper : c+1 < q) (hlayer : c*c ≤ 2*N)
    (hbad : 4*N < m*m+2*m+5) : False := by
  have hcpos : 0 < c := by omega
  have hq3 : 3 ≤ q := by omega
  have ha3 := horigin3 hq3
  have hqlo : 7*m < 50*q := by omega
  have hpos : 0 ≤ m := by omega
  have hh2 : h < 2*m := by
    by_cases H : h < 2*m
    · exact H
    · have h1 := Int.mul_nonneg (by omega : 0 ≤ h-2*m) (by omega : 0 ≤ 50*q)
      have h2 := Int.mul_nonneg (by omega : 0 ≤ 2*m) (by omega : 0 ≤ 50*q-7*m)
      have e1 : (h-2*m)*(50*q) = 50*M-100*(m*q) := by rw [hM]; grind
      have e2 : (2*m)*(50*q-7*m)=100*(m*q)-14*(m*m) := by grind
      have hm2 := Int.mul_nonneg hpos hpos
      omega
  have ha09 : 100*a < 9*m := by
    by_cases H : 100*a < 9*m
    · exact H
    · have h1 := Int.mul_nonneg (by omega : 0 ≤ 100*a-9*m) (by omega : 0 ≤ 100*a+9*m)
      have h2 := Int.mul_nonneg (by omega : 0 ≤ m-2048) hpos
      have e1 : (100*a-9*m)*(100*a+9*m)=10000*(a*a)-81*(m*m) := by grind
      have e2 : (m-2048)*m=m*m-2048*m := by grind
      omega
  have hq65 : 13*m < 20*q := by omega
  have hh42 : 50*h < 21*m := by
    by_cases H : 50*h < 21*m
    · exact H
    · have h1 := Int.mul_nonneg (by omega : 0 ≤ 50*h-21*m) (by omega : 0 ≤ 20*q)
      have h2 := Int.mul_nonneg (by omega : 0 ≤ 21*m) (by omega : 0 ≤ 20*q-13*m)
      have e1 : (50*h-21*m)*(20*q)=1000*M-420*(m*q) := by rw [hM]; grind
      have e2 : (21*m)*(20*q-13*m)=420*(m*q)-273*(m*m) := by grind
      have hm2 := Int.mul_nonneg hpos hpos
      omega
  have ha03 : 100*a < 3*m := by
    by_cases H : 100*a < 3*m
    · exact H
    · have h1 := Int.mul_nonneg (by omega : 0 ≤ 100*a-3*m) (by omega : 0 ≤ 100*a+3*m)
      have h2 := Int.mul_nonneg (by omega : 0 ≤ m-2048) hpos
      have e1 : (100*a-3*m)*(100*a+3*m)=10000*(a*a)-9*(m*m) := by grind
      have e2 : (m-2048)*m=m*m-2048*m := by grind
      omega
  have hc71 : 71*m < 100*c := by omega
  have h1 := Int.mul_nonneg (by omega : 0 ≤ 100*c-71*m) (by omega : 0 ≤ 100*c+71*m)
  have h2 := Int.mul_nonneg (by omega : 0 ≤ m-2048) hpos
  have e1 : (100*c-71*m)*(100*c+71*m)=10000*(c*c)-5041*(m*m) := by grind
  have e2 : (m-2048)*m=m*m-2048*m := by grind
  omega

-- Rational estimates which imply the tail's density and budget constants.
theorem density_bound (m : Int) (hm : 2048 ≤ m) :
    400*(m+2)*(m+2) < 405*(m*m) := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ m-2048) (by omega : 0 ≤ m)
  have e : (m-2048)*m=m*m-2048*m := by grind
  have e2 : 400*(m+2)*(m+2)=400*(m*m)+1600*m+1600 := by grind
  omega

theorem budget_one (m : Int) (hm : 2048 ≤ m) :
    259*(m+2) < 260*m := by omega

theorem budget_two_four (m : Int) (hm : 2048 ≤ m) :
    255*(m+2)+4000 < 260*m := by omega

theorem root_constants : 1000000 ≤ 15*259*259 ∧
    2*1000000 ≤ 31*255*255 ∧ 4*1000000 ≤ 63*255*255 := by decide

#print axioms analytic_tail
#print axioms density_bound
#print axioms budget_one
#print axioms budget_two_four
#print axioms root_constants
end BinaryRank113

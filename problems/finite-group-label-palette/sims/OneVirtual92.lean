import Std.Tactic

theorem cutSlack (d tau q : Int) (h : 3*tau ≤ d+q) :
    d - 2*tau ≥ (d-2*q)/3 := by omega
theorem evenDeficit (eta : Int) (he : eta % 2 = 0) (h : 2*eta > -4) :
    eta ≥ 0 := by omega
theorem largeCenterBudget (cx cy wx wy q x y : Int)
    (hc : 0 ≤ cx ∧ 0 ≤ cy ∧ cx+cy ≤ 1)
    (hw : 0 ≤ wx ∧ 0 ≤ wy ∧ wx+wy ≤ 1)
    (hq : q = 2-cx-cy-wx-wy)
    (hx : x ≥ 0) (hy : y ≥ -9*cy) : x+y-2*q > -12 := by omega
theorem exceptionalAnti (d tau e C : Int)
    (hd : 2 ≤ d) (he : 0 ≤ e) (ht : 3*tau ≤ d+1)
    (hc : C = -4) (hbad : 2*e+d-2*tau+C ≤ -4) :
    d=2 ∧ tau=1 ∧ e=0 := by omega
theorem exceptionalOrdinary (d tau e C : Int)
    (hd : 3 ≤ d) (he : 0 ≤ e) (ht : 3*tau ≤ d)
    (hc : C+2*e ≤ -5) (hc2 : C+2*e ≥ -5)
    (hbad : 2*e+d-2*tau+C ≤ -4) : d=3 ∧ tau=1 := by omega
theorem exceptionalCubic (d tau e C : Int)
    (hd : 6 ≤ d) (he : 0 ≤ e) (ht : 3*tau ≤ d)
    (hc : C+2*e = -6)
    (hbad : 2*e+d-2*tau+C ≤ -4) : d=6 ∧ tau=2 := by omega

#print axioms cutSlack
#print axioms evenDeficit
#print axioms largeCenterBudget
#print axioms exceptionalAnti
#print axioms exceptionalOrdinary
#print axioms exceptionalCubic

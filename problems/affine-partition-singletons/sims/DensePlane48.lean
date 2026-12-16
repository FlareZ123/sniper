import Std

namespace DensePlane48

theorem high_slices (q d e D H : Int) (hd : d≤q-3) (he : D=d-e) (hH : H≥q-D) : H≥e+3 := by omega

theorem one_row_budget (q d n D : Int) (hd : d≤q-3) (hD : D=d+n-q) : D<n-1 := by omega

theorem two_row_budget (q d e D : Int) (hd : d≤q-3) (hD : D=d-e) : D<q-2-e := by omega

theorem three_families_budget (q e n H a b c : Int)
    (hH : e+3≤H) (hH4 : H≤4) (hq : q≥17) (hc : 1≤c)
    (hn : n=2*q-e) (hs : a+b+c=n) (hab : a+c≤q) (hbc : b+c≤q) :
    e=1 ∧ c=1 ∧ a=q-1 ∧ b=q-1 ∧ H=4 := by omega

theorem class_four_budget (q D R : Int) (hq : q≥17) (hd : D≤q-3) (hr : R≤12) (hb : D+R≥2*q) : False := by omega

theorem class_five_budget (q D R : Int) (hq : q≥17) (hd : D≤q-3) (hr : R≤20) (hb : D+R≥3*q) : False := by omega

theorem class_six_budget (q D R : Int) (hq : q≥17) (hd : D≤q-3) (hr : R≤30) (hb : D+R≥4*q) : False := by omega

theorem class_seven_budget (q D R : Int) (hq : q≥17) (hd : D≤q-3) (hr : R≤42) (hb : 5*D+2*R≥15*q) : False := by omega

theorem class_eight_budget (q D R : Int) (hq : q≥17) (hd : D≤q-3) (hr : R≤56) (hb : 6*D+R≥12*q) : False := by omega

theorem f17_transversals : (3*17-12 : Nat)=39 ∧ (3*17-13 : Nat)=38 ∧ (3*17-14 : Nat)=37 := by decide

#print axioms high_slices
#print axioms one_row_budget
#print axioms two_row_budget
#print axioms three_families_budget
#print axioms class_four_budget
#print axioms class_five_budget
#print axioms class_six_budget
#print axioms class_seven_budget
#print axioms class_eight_budget
#print axioms f17_transversals
end DensePlane48

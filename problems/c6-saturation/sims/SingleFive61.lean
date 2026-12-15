import Std

/- Integer units are twice the incremental defect.  These checks cover
   the numerical payment inequalities; the graph-to-charge reduction
   is the accompanying analytic proof. -/
namespace SingleFive61

theorem singletonANoC (r : Int) (hr : 2 <= r) (q : Int)
    (hq : q <= r) : 0 <= 2*r - 2 - q := by omega

theorem singletonAWithC (r q : Int) (_hr : 2 <= r)
    (hq : q <= 2*(r-1)) : 0 <= 2*r - 2 - q := by omega

theorem activeBDonor (a b c : Int) (ha : 1 <= a) (_hb : 0 <= b)
    (_hc : 0 <= c) (hd : 3 <= a+b+c) :
    0 <= 4*a + 3*b + 4*c - 8 - b - 2*c := by omega

theorem inactiveBDonor (a b c l : Int) (ha : 1 <= a) (hb : 0 <= b)
    (hc : 0 <= c) (hd : 3 <= a+b+c) (hl0 : 0 <= l) (hl1 : l <= 1)
    (hex : a+b+c = 3 -> a = 1 -> l = 1 -> c = 0 -> False) :
    0 <= 4*a - 2*l + 3*b + 4*c - 8 - b := by
  by_cases hn : 0 <= 4*a - 2*l + 3*b + 4*c - 8 - b
  · exact hn
  exfalso
  have hd0 : a+b+c = 3 := by omega
  have ha0 : a = 1 := by omega
  have hl : l = 1 := by omega
  have hc0 : c = 0 := by omega
  exact hex hd0 ha0 hl hc0

theorem inactiveExceptionalRaw : 4*(1:Int) - 2*1 + 3*2 + 4*0 - 8 = 0 := by decide

theorem doubleA (r l q : Int) (hr : 0 <= r) (hl : l <= 1)
    (hq : q <= r) : 0 <= 4 - 2*l + 2*r - q := by omega

theorem doubleBHigh (b c : Int) (_hb : 0 <= b) (hc : 0 <= c)
    (hd : 2 <= b+c) : 0 <= 4+3*b+4*c-8 := by omega

theorem farC (x y : Int) (hx : 1 <= x) (hy : 1 <= y) :
    0 <= 4*x+4*y-8 := by omega

theorem finalDefect (D ext exceptional : Int)
    (he : exceptional <= 3) (hd : 2*ext >= -exceptional)
    (hD : D = 3+ext) : D >= 2 := by omega

end SingleFive61

#print axioms SingleFive61.singletonANoC
#print axioms SingleFive61.singletonAWithC
#print axioms SingleFive61.activeBDonor
#print axioms SingleFive61.inactiveBDonor
#print axioms SingleFive61.inactiveExceptionalRaw
#print axioms SingleFive61.doubleA
#print axioms SingleFive61.doubleBHigh
#print axioms SingleFive61.farC
#print axioms SingleFive61.finalDefect

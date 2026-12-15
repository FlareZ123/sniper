import Std

namespace CapFrontier121

theorem lastFourLowerMass (L a : Int)
    (hL : 0 <= L) (ha : -2 <= a) (hs : a < 0 -> 1 <= L) :
    0 <= 4 * L + 2 * a := by
  by_cases hn : a < 0
  · have := hs hn
    omega
  · omega

theorem lastFourEntry (old low pay a L top : Int)
    (hOld : 3 <= old) (hLow : 0 <= low) (hPay : pay <= 5)
    (ha : a = old + low - pay) (hL : 0 <= L)
    (hs : a < 0 -> 1 <= L) (htop : 3 <= top) :
    Not (4 * L + 2 * a + top = 1) := by
  have hm := lastFourLowerMass L a hL (by omega) hs
  omega

theorem lastFourPlateau (old low pay a L top : Int)
    (hOld : 2 <= old) (hLow : 1 <= low) (hPay : pay <= 5)
    (ha : a = old + low - pay) (hL : 0 <= L)
    (hs : a < 0 -> 1 <= L) (htop : 3 <= top) :
    Not (4 * L + 2 * a + top = 1) := by
  have hm := lastFourLowerMass L a hL (by omega) hs
  omega

theorem emptyLowMass (a b : Int) (ha : 0 <= a)
    (hfirst : a = 0 -> 0 <= b) (hweak : -2 <= b) :
    0 <= 4*a+2*b := by
  by_cases hz : a = 0
  · have := hfirst hz
    omega
  · omega

theorem capFourEntry (L a b c : Int)
    (hL : 1 <= L) (ha : -2 <= a) (hc : 3 <= c)
    (hb : c - 5 <= b) (mass : 8*L+4*a+2*b+c=1) :
    L=1 ∧ a= -2 ∧ b= -1 ∧ c=3 := by omega

theorem capFourNonnegativePlateau (L a b c : Int)
    (hL : 1 <= L) (ha : -1 <= a) (hb : -2 <= b) (hc : 3 <= c) :
    Not (8*L+4*a+2*b+c = 1) := by omega

theorem capFourNegativePlateau (L a b : Int)
    (hL : 1 <= L) (ha : -2 <= a) (hb : -3 <= b)
    (mass : 8*L+4*a+2*b+3=1) :
    L=1 ∧ ((a= -2 ∧ b= -1) ∨ (a= -1 ∧ b= -3)) := by omega

theorem rejectedPolynomial : (27 : Int) - 18 - 3*12 + 3*8 = -3 := by decide
theorem rejectedContinuation : (81 : Int) - 54 - 3*36 + 2*24 + 2*16 = -1 := by decide

end CapFrontier121
#print axioms CapFrontier121.lastFourEntry
#print axioms CapFrontier121.lastFourPlateau
#print axioms CapFrontier121.emptyLowMass
#print axioms CapFrontier121.capFourEntry
#print axioms CapFrontier121.capFourNonnegativePlateau
#print axioms CapFrontier121.capFourNegativePlateau
#print axioms CapFrontier121.rejectedPolynomial
#print axioms CapFrontier121.rejectedContinuation

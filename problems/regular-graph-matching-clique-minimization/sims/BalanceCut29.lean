import Std
namespace BalanceCut29
-- All rational inequalities used in the minimum-bisection barrier.
theorem squareBound (a x b c : Rat) (hx : 1/2 <= x)
    (hb : b <= (a+1)/2) (hc : b+c <= a) (hx1 : x <= 1) :
    x*b+(1-x)*c <= (a+2*x-1)/2 := by
  have h1 : 0 <= (2*x-1)*((a+1)/2-b) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= (1-x)*(a-b-c) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem smallGap (a x h : Rat) (ha : 1 <= a) (hx : x <= 1)
    (hh : h <= (a+2*x-1)/2) (hg : a-h < 1/8) :
    a < 5/4 ∧ 7/8 < x ∧ a-x < 1/4 := by grind

theorem twoHubs (a x b h : Rat) (hb : x+1/2 <= b)
    (hb2 : b <= (a+1)/2) (hh : h <= (a+2*x-1)/2) :
    1/2 <= a-h := by grind

theorem largeA (a x h : Rat) (ha : 9/4 <= a) (hx : x <= 1)
    (hh : h <= (a+2*x-1)/2) : 5/8 <= a-h := by grind

theorem hubProduct (x y b : Rat) (hx : 1/2 <= x) (hy : 1/2 <= y)
    (hb : x+y <= b) (hb2 : b <= 13/8) :
    (2*x-1)*(2*y-1) <= 25/64 := by
  have h1 : 0 <= (x-y)^2 := by
    by_cases h : x <= y
    · have h' : 0 <= (y-x)*(y-x) := Rat.mul_nonneg (by grind) (by grind)
      grind
    · have h' : 0 <= (x-y)*(x-y) := Rat.mul_nonneg (by grind) (by grind)
      grind
  have h2 : 0 <= (b-x-y)*(b+x+y-2) := Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 <= (13/8-b)*(b-3/8) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem negativeHub (x t : Rat) (hx : 7/8 <= x) (ht : t <= 1/4) :
    3/8 <= (2*x-1)*(1-2*t) := by
  have h1 : 0 <= (2*x-1)*(1/2-2*t) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem vertexOffset (l b t p : Rat) :
    l-1/2+(t+b-b^2)/2-(1+p*(1-2*b))/4 =
    (l-1/2+t/2-(1+p)/4)+b*(1-b+p)/2 := by grind

theorem vertexNonnegative (b p : Rat) (hb : 0 <= b) (hb1 : b <= 1)
    (hp : 0 <= p) : 0 <= b*(1-b+p)/2 := by
  have h : 0 <= b*(1-b+p) := Rat.mul_nonneg hb (by grind)
  grind

def logLower : Rat := 842/1215

theorem strictMargin : 11/16 < logLower := by decide +kernel

theorem allMargins :
    9/16 <= (11/16 : Rat) ∧ 21/32 <= (11/16 : Rat) ∧
    153/256 <= (11/16 : Rat) := by decide +kernel

#print axioms squareBound
#print axioms smallGap
#print axioms twoHubs
#print axioms largeA
#print axioms hubProduct
#print axioms negativeHub
#print axioms vertexOffset
#print axioms vertexNonnegative
#print axioms strictMargin
#print axioms allMargins
end BalanceCut29

import Std
set_option autoImplicit false
namespace SharpHorizontal66
-- Nonnegative integer logarithmic scales.
theorem nearWeight (a b l : Int) (ha : 0<=a) (hb : 0<=b) (hal : a<=l) (hbl : b<=l) :
    l+3*a+3*b-2*min a b<=5*l ∧
    3*l+3*a+3*b-min a b-5*max a b<=3*l := by
  constructor <;> omega
theorem stableWeight (a b l : Int) (ha : 0<=a) (hb : 0<=b) (hal : a<=l) (hbl : b<=l) :
    2*l+3*a+2*b-2*min a b<=5*l ∧
    4*l+3*a+2*b-min a b-5*max a b<=4*l := by
  constructor <;> omega
theorem unstableWeight (a b m l : Int) (ha : 0<=a) (hb : 0<=b) (hm : 0<=m)
    (hal : a<=l) (hbl : b<=l) (hml : m<=l) :
    l+3*a+3*b+m-2*min (min a b) (min b m)-2*max (min a b) (min b m)<=5*l ∧
    3*l+3*a+3*b+m-2*min (min a b) (min b m)-max (min a b) (min b m)-5*max a b<=4*l := by
  constructor <;> omega
theorem nearSection (a b l : Int) (ha : 0<=a) (hb : 0<=b) (hal : a<=l) (hbl : b<=l) :
    l+3*a+2*b-2*min a b<=4*l := by omega
theorem stableSection (a b l : Int) (ha : 0<=a) (hb : 0<=b) (hal : a<=l) (hbl : b<=l) :
    2*l+3*a+b-2*min a b+min 0 (b-a)<=4*l := by omega
theorem unstableSection (a b m l : Int) (ha : 0<=a) (hb : 0<=b) (hm : 0<=m)
    (hal : a<=l) (hbl : b<=l) (hml : m<=l)
    (h : m<=b ∨ m<=l+min 0 (b-a)) :
    l+3*a+2*b+m-2*min a b-2*min b m<=4*l := by omega
theorem oneTail (t m l : Int) (ht : 0<=t) (hm : 0<=m) (htl : t<=l) (hml : m<=l) :
    l+3*t+m-2*min t m<=4*l := by omega
#print axioms nearWeight
#print axioms stableWeight
#print axioms unstableWeight
#print axioms nearSection
#print axioms stableSection
#print axioms unstableSection
#print axioms oneTail
end SharpHorizontal66

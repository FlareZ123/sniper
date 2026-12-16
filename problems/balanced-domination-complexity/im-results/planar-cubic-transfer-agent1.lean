import Std
namespace BalancedDominationCubicPlanarAgent1
theorem swap_sound (a b x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 : Int)
  (h0 : x0+x11+x12+x14=0)
  (h1 : x1+x14+x16+x19=0)
  (h2 : x2+x16+x18+x19=0)
  (h3 : x3+x13+x17+x18=0)
  (h4 : x4+x13+x14+x17=0)
  (h5 : x5+x10+x15+a=0)
  (h6 : x6+x10+x11+x12=0)
  (h7 : x7+x17+x18+x19=0)
  (h8 : x8+x10+x11+x15=0)
  (h9 : x9+x13+x15+x16=0)
  (h10 : x10+x5+x6+x8=0)
  (h11 : x11+x0+x6+x8=0)
  (h12 : x12+x0+x6+b=0)
  (h13 : x13+x3+x4+x9=0)
  (h14 : x14+x0+x1+x4=0)
  (h15 : x15+x5+x8+x9=0)
  (h16 : x16+x1+x2+x9=0)
  (h17 : x17+x3+x4+x7=0)
  (h18 : x18+x2+x3+x7=0)
  (h19 : x19+x1+x2+x7=0)
  : x5=b /\ x12=a /\ 2*x0 = -a-b := by omega
theorem mixed_forbidden (a b t : Int) (ha : -1 <= a /\ a <= 1)
    (hb : -1 <= b /\ b <= 1) (h : 2*t = -a-b) :
    (a=0 ↔ b=0) := by omega
#print axioms swap_sound
#print axioms mixed_forbidden
end BalancedDominationCubicPlanarAgent1

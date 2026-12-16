import Std
namespace DesaiSupportAgent71

theorem quotientThirdCancellation (g1 g2 g3 f1 f2 f3 c h3 : Rat)
    (hc : c = g1 - f1) (h2 : c^2 = g2 - f2 - c*f1)
    (hh3 : h3 = g3 - f3 - c*f2 - c^2*f1) :
    h3 - c^3 = g3 - f3 - c*g2 := by
  grind

theorem scaledSecondCorrection (A h g1 g2 f1 f2 G1 G2 F1 F2 : Rat)
    (hg1 : A^2*h*g1 = G1) (hg2 : A^4*h*g2 = G2)
    (hf1 : A*f1 = F1) (hf2 : A^3*f2 = F2) :
    A^4*h^2*(g2+g1*f1-g1^2-f2) = h*G2+A*h*G1*F1-G1^2-A*h^2*F2 := by
  rw [← hg1, ← hg2, ← hf1, ← hf2]
  grind

theorem supportCritical (e C B K z : Rat)
    (hs : K <= C - B/2 + 5)
    (hk : K >= e/4 - z/4)
    (hc : C <= e/3-z/4) : B <= e/6+10 := by
  grind

#print axioms quotientThirdCancellation
#print axioms scaledSecondCorrection
#print axioms supportCritical
end DesaiSupportAgent71

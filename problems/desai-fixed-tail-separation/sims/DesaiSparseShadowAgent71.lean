import Std
namespace DesaiSparseShadowAgent71

theorem quadraticCoefficient (u d : Rat) (hd : d = u/4-3/2) :
    d+5*u/4+u*d/4-u^2/32 = (u^2+36*u-48)/32 := by
  grind

theorem cubicCoefficient (u d : Rat) (hd : d = u/4-3/2) :
    25*u^2/32-u*d^2/4+u^2*d/16-u^3/384 = -u*(u^2-336*u+216)/384 := by
  grind

theorem incompatible (u : Rat) (h0 : u ≠ 0)
    (h2 : u^2+36*u-48 = 0) (h3 : u*(u^2-336*u+216)=0) : False := by
  have hq : u^2-336*u+216 = 0 := by grind
  have hu : u = 22/31 := by grind
  rw [hu] at h2
  grind

-- Polynomial identity supplies an independent rational Bezout certificate.
theorem bezout (u : Rat) :
    (31*u-10394)*(u^2+36*u-48)+(-31*u-1138)*(u^2-336*u+216) = 253104 := by
  grind

#print axioms quadraticCoefficient
#print axioms cubicCoefficient
#print axioms incompatible
#print axioms bezout
end DesaiSparseShadowAgent71

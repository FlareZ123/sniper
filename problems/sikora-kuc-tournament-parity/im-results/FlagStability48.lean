import Std

namespace FlagStability48

-- Algebra for the finite-feature stability proof. The actual compactness,
-- sphere integral and tournament representation are proved in prose.
theorem weightedDeficit (p s d r z delta Q : Rat)
    (hr : r+z=d+1-delta) (hz : z=d*Q) :
    d*s+p-(p*r+s*z)=p*delta+d*(s-p)*(1-Q) := by
  grind

theorem twoPairsUniform (a b c d : Rat)
    (hc : 0<c) (hd : 0<d) (ha : 0<=a) (hb : 0<=b)
    (h1 : a*c=b*d) (h2 : a*d=b*c) : a=b := by
  have h3 : a*a*c*d=b*b*c*d := by grind
  have h4 : 0<c*d := Rat.mul_pos hc hd
  have h5 : a*a=b*b := by grind
  by_cases hab : a=b
  · exact hab
  · have hs : 0 < a+b := by grind
    have he : (a-b)*(a+b)=0 := by grind
    grind

theorem varianceFour (a b c d : Rat) :
    4*(a^2+b^2+c^2+d^2)-(a+b+c+d)^2 =
      (a-b)^2+(a-c)^2+(a-d)^2+(b-c)^2+(b-d)^2+(c-d)^2 := by
  grind

theorem absorb (R C e : Rat) (hR : 0<=R) (_hC : 0<=C)
    (hsmall : C*R<=1/2) (h : R<=C*R^2+e) : R<=2*e := by
  have hh : 0<=R*(1/2-C*R) := Rat.mul_nonneg hR (by grind)
  grind

#print axioms weightedDeficit
#print axioms twoPairsUniform
#print axioms varianceFour
#print axioms absorb
end FlagStability48

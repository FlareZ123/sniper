import Lean

namespace MinimaCardinality55

def BNum (h : Int) : Int := (h+1)*(h+2)*(h+3)*(h+4)
def Q2 (T s t : Int) : Int :=
  4*s*s+6*s*t+4*t*t-6*T*(s+t)+3*T*T-5

theorem finite_difference_factor (h s t : Int) :
    BNum h - BNum (h-s) - BNum (h-t) + BNum (h-s-t)
      = s*t*Q2 (2*h+5) s t := by
  unfold BNum Q2
  grind

theorem critical_difference (T s t : Int) :
    (Q2 T s t + s*(8*s+6*t-6*T)) -
    (Q2 T s t + t*(6*s+8*t-6*T)) =
      2*(s-t)*(4*(s+t)-3*T) := by
  grind

theorem critical_other_branch (T s t : Int) :
    (Q2 T s t + s*(8*s+6*t-6*T)) - (Q2 T s t - 2*s*t) =
      2*s*(4*(s+t)-3*T) := by
  grind

theorem critical_diagonal_reduction (T r : Int) :
    784*r*r*Q2 T r r -
      2*(18*T^4+75*T*T-175+(18*T^3-840*T)*r) =
    (392*r*r-84*T*r-12*T*T-70)*(28*r*r-18*T*r+3*T*T-5) := by
  unfold Q2
  grind

theorem odd_critical_numerator (h : Int) :
    (3*(2*h+5)^2-20)^2 % 2 = 1 := by
  grind

theorem odd_not_3072_multiple (h H : Int)
    (he : (3*(2*h+5)^2-20)^2 = 3072*H) : False := by
  have hh := odd_critical_numerator h
  rw [he] at hh
  omega

end MinimaCardinality55

#print axioms MinimaCardinality55.finite_difference_factor
#print axioms MinimaCardinality55.critical_difference
#print axioms MinimaCardinality55.critical_other_branch
#print axioms MinimaCardinality55.critical_diagonal_reduction
#print axioms MinimaCardinality55.odd_critical_numerator
#print axioms MinimaCardinality55.odd_not_3072_multiple

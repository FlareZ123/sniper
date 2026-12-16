import Std

/-! Algebraic components of the zonoid variational regularity argument.
The measure estimates and integration are supplied in the paper. -/
open Std Lean.Grind

section
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

theorem cap_rearrange (m k dh : R)
    (h : m <= k * (dh - m)) : (1+k)*m <= k*dh := by
  grind

theorem absorb_near_error (a b m t err outer : R)
    (h : 4*a*b*m*t <= err+outer)
    (he : err <= 2*a*b*m*t) : 2*a*b*m*t <= outer := by
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem cusp_factor_three (a b m t q : R)
    (h : q = a*b) : a*(6*t*m*b) - 2*t*m*q = 4*a*b*m*t := by
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem two_plane_exponent (alpha beta : R)
    (h : beta*(3*alpha+1)=alpha*alpha) :
    beta*(3*alpha+1) = alpha^2 := by grind

theorem three_plane_exponent (alpha beta gamma : R)
    (hb : beta*(3*alpha+1)=alpha^2)
    (hg : gamma*(3*alpha*beta+(1+alpha)*(alpha+beta))=alpha^2*beta)
    (ha : 0 < alpha) :
    gamma*(7*alpha^2+5*alpha+1)=alpha^3 := by
  have h : (gamma*(7*alpha^2+5*alpha+1)-alpha^3)*alpha = 0 := by
    grind
  have hn : alpha ≠ 0 := by grind
  have hz : gamma*(7*alpha^2+5*alpha+1)-alpha^3 = 0 := by
    by_cases hpos : 0 < gamma*(7*alpha^2+5*alpha+1)-alpha^3
    · have hmul := OrderedRing.mul_pos hpos ha
      grind
    · by_cases hneg : gamma*(7*alpha^2+5*alpha+1)-alpha^3 < 0
      · have hmul := OrderedRing.mul_neg_of_neg_of_pos hneg ha
        grind
      · grind
  grind

end

#print axioms cap_rearrange
#print axioms absorb_near_error
#print axioms cusp_factor_three
#print axioms two_plane_exponent
#print axioms three_plane_exponent

import Std
set_option autoImplicit false
namespace Q1TwinSeparator82

-- All divisions in the proof are by positive denominators; these are the
-- cleared scalar identities, rather than a formalization of the network.
def fnum (D E : Rat) : Rat := E-D
def fden (D E : Rat) : Rat := (D-1)*E-D

theorem monotone_cross (D E F : Rat) :
    fnum D F*fden D E-fnum D E*fden D F=D*(D-2)*(F-E) := by
  unfold fnum fden
  grind

theorem tangent_cross (D E F : Rat) :
    fnum D E*fden D F*fden D F - fnum D F*fden D E*fden D F
      - D*(D-2)*(E-F)*fden D E = -D*(D-2)*(D-1)*(E-F)*(E-F) := by
  unfold fnum fden
  grind

theorem degree_three_impossible (D E : Rat) (hD : 3 < D) (hE : 0 < E) :
    fnum D E*(2*D-3) < 2*fden D E := by
  unfold fnum fden
  have hp : 0 < D*(2*D-5) := Rat.mul_pos (by grind) (by grind)
  grind

theorem inverse_target (s D E : Rat) :
    fnum D E*(D*s-D-s)-2*fden D E =
      (D*s-3*D-s+2)*E-D*(D*s-D-s-2) := by
  unfold fnum fden
  grind

theorem edge_sum_clearing (s D M : Rat)
    (hM : M*(s-2)=D*D*(s-1)-2*D) :
    (M-D)*(s-2)=D*(D*s-D-s) := by grind

theorem inverse_den_positive (s D : Rat) (hs : 4 <= s) (hD : s < D) :
    0 < D*s-3*D-s+2 := by
  have hp := Rat.mul_nonneg (show 0 <= s-4 by grind) (show 0 <= D-1 by grind)
  grind

theorem budget_factor (s D M : Rat)
    (hM : M*(s-2)=D*D*(s-1)-2*D) :
    (s-2)*((D-s)*D*(D*s-D-s-2)-(M-s*D-s)*(D*s-3*D-s+2)) =
      (D-s)*(D-s+2)*(D*s-D-s+2) := by
  grind

theorem budget_strict (s D M : Rat) (hs : 4 <= s) (hD : s < D)
    (hM : M*(s-2)=D*D*(s-1)-2*D) :
    (M-s*D-s)*(D*s-3*D-s+2) < (D-s)*D*(D*s-D-s-2) := by
  have h1 : 0 < D-s := by grind
  have h2 : 0 < D-s+2 := by grind
  have h3 : 0 < (D-1)*(s-1) := Rat.mul_pos (by grind) (by grind)
  have h4 : 0 < D*s-D-s+2 := by grind
  have hp := Rat.mul_pos (Rat.mul_pos h1 h2) h4
  have he := budget_factor s D M hM
  by_cases hn : (M-s*D-s)*(D*s-3*D-s+2) < (D-s)*D*(D*s-D-s-2)
  · exact hn
  · have hnon : ((D-s)*D*(D*s-D-s-2)-(M-s*D-s)*(D*s-3*D-s+2)) <= 0 := by grind
    have hx := Rat.mul_nonneg (show 0 <= s-2 by grind) (show 0 <= -((D-s)*D*(D*s-D-s-2)-(M-s*D-s)*(D*s-3*D-s+2)) by grind)
    grind

#print axioms monotone_cross
#print axioms tangent_cross
#print axioms degree_three_impossible
#print axioms inverse_target
#print axioms edge_sum_clearing
#print axioms inverse_den_positive
#print axioms budget_factor
#print axioms budget_strict
end Q1TwinSeparator82

import Std

theorem global_energy_margin :
  (4.48 : Rat)*(1-(22/7)*(0.18)^2)/4 - (0.445)^2*(1/0.194-0.194)
    = (45825569 : Rat)/1940000000 := by grind

theorem margin_positive : (0 : Rat) < 45825569/1940000000 := by grind

theorem cap_remainder_identity (s u : Rat) (hs : s != 0) :
  (s-u)^2/(2*s*s)-(1/2-u) = u*(2*s*s-2*s+u)/(2*s*s) := by grind

#print axioms global_energy_margin
#print axioms margin_positive
#print axioms cap_remainder_identity

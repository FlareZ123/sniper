import Std
theorem cube_coeff_shift (h x : Int) (hh : h = x+4) :
  4*h^6 - 48*h^5 + 264*h^4 - 912*h^3 + 2304*h^2 - 4224*h + 3908 =
  4*x^6 + 48*x^5 + 264*x^4 + 752*x^3 + 1344*x^2 + 1152*x + 324 := by
  subst h
  grind
theorem mix_shift (h x : Int) (hh : h = x+34) :
  h^3 - 40*h^2 + 222*h - 330 = x^3 + 62*x^2 + 970*x + 282 := by
  subst h
  grind
theorem mix_pos (x : Nat) : 0 < x^3 + 62*x^2 + 970*x + 282 := by omega
theorem cube_pos (x : Nat) : 0 < 4*x^6 + 48*x^5 + 264*x^4 + 752*x^3 + 1344*x^2 + 1152*x + 324 := by omega
theorem mix_numerator (h : Int) :
  (h-6)*(h-4)*(h-3) - 3*(9*h^2 - 56*h + 86) = h^3 - 40*h^2 + 222*h - 330 := by
  grind
#print axioms cube_coeff_shift
#print axioms mix_shift
#print axioms mix_pos
#print axioms cube_pos
#print axioms mix_numerator

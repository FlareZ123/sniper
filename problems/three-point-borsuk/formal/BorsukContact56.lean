import Std

namespace BorsukContact56

abbrev l : Rat := 9817 / 50000
abbrev u : Rat := 1 - 4*l
abbrev zmax : Rat := 1003 / 1200
abbrev s : Rat := 1 - 3*l
abbrev low : Rat := 1 + ((1-zmax)*(1-s)^2-s^2)/(2*l*(s-l))
abbrev up : Rat := (-l-low*(1-2*l))/l

theorem weight_threshold : 1 - (9/8 : Rat)*zmax > (l/(1-l))^2 := by decide +kernel
theorem weight_range : 0 < l ∧ l ≤ (1/5 : Rat) ∧ u < 1 := by decide +kernel
theorem negative_numerator : (1-zmax)*(1-2*l)^2-(2*l)^2 < 0 := by decide +kernel
theorem negative_low : low < 0 := by decide +kernel
theorem upper_threshold : 0 < -l-low*(1-2*l) ∧ up + 1/4 ≤ (27/100 : Rat) := by decide +kernel
theorem frame_threshold : (2*(1-low)*l+low)/u ≥ (9/10 : Rat) := by decide +kernel
theorem mean_threshold : 40*((1/5 : Rat)-l) ≤ (3/20 : Rat) := by decide +kernel
theorem equal_weight_constants : let L : Rat := (9/2)*(1-64/75)-1;
    -1-3*L+1/4 = 27/100 ∧ 2+3*L = 49/50 := by decide +kernel
theorem strict_certificates : (-145859/591680 : Rat) < 0 ∧
    (-18437167/1244160000 : Rat) < 0 ∧ (-1518379/19440000 : Rat) < 0 := by decide +kernel

#print axioms weight_threshold
#print axioms weight_range
#print axioms negative_numerator
#print axioms negative_low
#print axioms upper_threshold
#print axioms frame_threshold
#print axioms mean_threshold
#print axioms equal_weight_constants
#print axioms strict_certificates
end BorsukContact56

import Std
namespace ConeQuintic27
-- Denominator-cleared constants in the signed spectral proof.
theorem radial_coeff : (75 : Nat) ≥ 2*19 := by decide
theorem radial_gap : (4*75*139+16*75*19 : Nat) = (139^2+5*75^2+20*19^2)+9834 := by decide
theorem radial_mass : (139+5*75+20*19 : Nat) = 894 := by decide
theorem radial_threshold : (894^2*11 : Nat) = 894*9834 := by decide
theorem radial_size : (894 : Nat) < 82*11 := by decide
theorem low_positive_degree : (4^2*3 : Nat) < 7^2 := by decide
theorem low_mass : (7^2 : Nat) > 3*4^2 := by decide
theorem low_threshold : (121*7 : Nat) < 27*32 := by decide
theorem negative_size (n : Nat) (h : n ≤ 22) : 4*n ≤ 88 := by omega
theorem negative_five_support (n : Nat) (h : n ≤ 22) : 4*n-15 ≤ 73 := by omega
theorem positive_size_even (n : Nat) (h : n % 2 = 0) (hn : n < 82) : n ≤ 80 := by omega
theorem far_pair_ball : 1+5+5*4=26 := by decide
#print axioms radial_coeff
#print axioms radial_gap
#print axioms radial_mass
#print axioms radial_threshold
#print axioms radial_size
#print axioms low_positive_degree
#print axioms low_mass
#print axioms low_threshold
#print axioms negative_size
#print axioms negative_five_support
#print axioms positive_size_even
#print axioms far_pair_ball
end ConeQuintic27

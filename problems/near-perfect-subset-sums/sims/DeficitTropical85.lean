import Std
namespace Agent85Tropical
theorem two_pole_parity (j d a : Int) (hj : j % 2 = 1)
    (hd : d % 2 = 0) :
    2 + (j+d-2*a) ≠ 0 ∧ 2 - (j+d-2*a) ≠ 0 ∧
    -2 + (j+d-2*a) ≠ 0 ∧ -2 - (j+d-2*a) ≠ 0 := by omega
theorem odd_slope (j a : Int) (hj : j % 2 = 1) : j - 2*a ≠ 0 := by omega
#print axioms two_pole_parity
#print axioms odd_slope
end Agent85Tropical

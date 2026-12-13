import Std
namespace BHMHighTail42

def evenCap (h : Nat) : Nat := (h + 1) * (2 * h + 1)
def oddCap (h : Nat) : Nat := (h + 1) * (2 * h + 3)

theorem even_capacity_increment (h : Nat) :
    evenCap (h + 1) = evenCap h + (4 * (h + 1) + 1) := by
  simp only [evenCap, Nat.add_mul, Nat.mul_add]
  omega

theorem odd_capacity_increment (h : Nat) :
    oddCap (h + 1) = oddCap h + (4 * (h + 1) + 3) := by
  simp only [oddCap, Nat.add_mul, Nat.mul_add]
  omega

def evenEnvelope (x : Rat) : Rat := x + 4*x/(1-x)^2 + x/(1-x)
def oddNoDiameterEnvelope (x : Rat) : Rat := 3*x + 4*x/(1-x)^2 + 3*x/(1-x)

theorem even_envelope_margin : evenEnvelope (2/15) < 1 := by decide +kernel

theorem odd_no_diameter_margin : oddNoDiameterEnvelope (1/8) < 3/2 := by decide +kernel

theorem even_first : evenCap 1 = 6 := by decide +kernel
theorem odd_no_diameter_first : oddCap 1 = 10 := by decide +kernel

-- In the diamond case one spine has exactly j distance-(L-j) pairs,
-- and the extra vertex contributes at most one long pair.
theorem diamond_group_coeff (h : Nat) :
    (2*h+1) + 2*(2*h+2) = 6*h+5 := by omega

theorem diamond_slope_bound :
    2*(3/(1-(1/8 : Rat))^2 + (5/2)/(1-(1/8 : Rat))) = 664/49 := by decide +kernel

theorem diamond_gap :
    (64/93 + 664/49 - 30/31 : Rat) * (1/16) < 5/6 := by decide +kernel

theorem diamond_gap_slope_positive : (0 : Rat) < 64/93 + 664/49 - 30/31 := by decide +kernel

theorem diamond_return_bound (d m : Nat) (hm : 1 <= m) (hr : 32*m <= d) :
    31*d <= 32*(d-1) := by omega

theorem minority_ratio_lower (d m : Nat) (hm : 1 <= m) (hmd : m <= d) :
    d-m+1 <= d := by omega

#print axioms even_capacity_increment
#print axioms odd_capacity_increment
#print axioms even_envelope_margin
#print axioms odd_no_diameter_margin
#print axioms even_first
#print axioms odd_no_diameter_first
#print axioms diamond_group_coeff
#print axioms diamond_slope_bound
#print axioms diamond_gap
#print axioms diamond_gap_slope_positive
#print axioms diamond_return_bound
#print axioms minority_ratio_lower
end BHMHighTail42

import Std

/-! Exact scalar and centered-string checks for the all-length multiplicity
three theorem. Probability, coefficient identities, and the finite polynomial
certificate interpretation are in the manuscript. -/
namespace HookTriple97
set_option exponentiation.threshold 300

-- Numerators after clearing denominators in the block recursion contraction.
def Contract (A B C D E F m : Nat) : Prop :=
  A * F * D^(m-1) * E^(m-1) + (B-A)*C^(m-1)*F^m < B*D^(m-1)*E^m

theorem pair_small : Contract 2 5 17 100 58 100 2 := by unfold Contract; decide
theorem pair_large : Contract 2 3 1 2 87 100 2 := by unfold Contract; decide
theorem triple_small : Contract 1 500 17 100 1 2 3 := by unfold Contract; decide
theorem triple_large : Contract 1 250 1 2 7 10 3 := by unfold Contract; decide

-- Denominator 512*100^27. The leading part is bounded by the h=27 value
-- for both the small and the large h regime.
def leadNum : Nat :=
  6*28*512*67^27 + 16*28*(27*67^26*100+351*67^25*100^2)+48*100^27

theorem endpoint_small :
  5*(leadNum + 2*28*27*26*512*58^25*100^2 +
    28*27*26*25*512*50^24*100^3) < 512*100^27 := by decide

theorem endpoint_large :
  5*(leadNum*100^230 + 2*258*257*256*512*87^255*100^2 +
    258*257*256*255*512*70^254*100^3) < 512*100^257 := by decide

theorem decay_small (h : Nat) (hh : 27 ≤ h) :
  67*(h+2) < 100*(h-1) ∧
  58*(h+2) < 100*(h-1) ∧ h+2 < 2*(h-2) := by omega

theorem decay_large (h : Nat) (hh : 257 ≤ h) :
  87*(h+2) < 100*(h-1) ∧ 7*(h+2) < 10*(h-2) := by omega

theorem small_group_bounds (r h : Nat) (hr : 512 ≤ r) (hh : 2*h ≤ r) :
  200*r ≤ 67*(3*r-1) ∧ 100*r ≤ 34*(3*r-1) ∧
  5*(r-1) ≤ 2*(3*r-1-h) ∧ 1000 ≤ 3*r-1-h := by omega

theorem large_group_bounds (r h : Nat) (hr : 512 ≤ r) (hh : 2*h ≤ 3*r-1) :
  3*(r-1) ≤ 2*(3*r-1-h) ∧ 500 ≤ 3*r-1-h := by omega

theorem leading_factor (r : Int) (hr : 512 ≤ r) : 3*(r+2)^2 ≤ 4*r^2 := by
  have he : 4*r^2-3*(r+2)^2 = r*(r-13)+(r-12) := by grind
  have hp := Int.mul_nonneg (show 0 ≤ r by omega) (show 0 ≤ r-13 by omega)
  omega

theorem pair_factor (r : Int) (hr : 2 ≤ r) :
  12*r*(r-1) ≤ 2*(3*r-1)*(3*r-2) := by
  have he : 2*(3*r-1)*(3*r-2)-12*r*(r-1) = 6*r*(r-1)+4 := by grind
  have hp := Int.mul_nonneg (show 0 ≤ 6*r by omega) (show 0 ≤ r-1 by omega)
  omega

theorem triple_factor (r : Int) (hr : 2 ≤ r) :
  4*r*r*(r-1) ≤ (3*r-1)*(3*r-2)*(3*r-3) := by
  have he : (3*r-1)*(3*r-2)*(3*r-3)-4*r*r*(r-1) =
      (r-1)*((r-2)*(23*r+19)+44) := by grind
  have hp := Int.mul_nonneg (show 0 ≤ r-2 by omega) (show 0 ≤ 23*r+19 by omega)
  have hq := Int.mul_nonneg (show 0 ≤ r-1 by omega) (show 0 ≤ (r-2)*(23*r+19)+44 by omega)
  omega

-- Centered interval convolution counts for a positive half-width a.
def triangle (a j : Int) : Int := max 0 (2*a+1-max j (-j))

theorem double_string_curvature (a : Int) (ha : 1 ≤ a) :
  triangle a 0 - triangle a 2 = 2 := by unfold triangle; omega

theorem triple_string_curvature (a : Int) (ha : 1 ≤ a) :
  triangle a (-a) + triangle a (1-a) - triangle a (a+1) - triangle a (a+2) = 4 := by
  unfold triangle
  omega

theorem central_curvature (a b C : Int) (_ha : 1 ≤ a) (hb : 0 ≤ b)
    (hC : 4*a+b+6*b ≤ C) : 4*(a+b) ≤ C := by omega

theorem central_second_difference (p c0 c1 c2 e : Int) :
  2*(2*c0+2*c1-2*p) - ((c0+2*c1+c2+e+2*p)+(c0+2*c1+c2-e+2*p)) =
    2*(c0-c2)-8*p := by omega

#print axioms pair_small
#print axioms pair_large
#print axioms triple_small
#print axioms triple_large
#print axioms endpoint_small
#print axioms endpoint_large
#print axioms decay_small
#print axioms decay_large
#print axioms small_group_bounds
#print axioms large_group_bounds
#print axioms leading_factor
#print axioms pair_factor
#print axioms triple_factor
#print axioms double_string_curvature
#print axioms triple_string_curvature
#print axioms central_curvature
#print axioms central_second_difference
end HookTriple97

import Std

namespace RankTwoFibers87

private theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by omega
    have H := Int.mul_nonneg hn hn
    grind

-- The surviving four-bin extraction and the missing-point budget.
-- n0,...,n3 are transpose-layer sizes, n3 is full-bin count.
theorem variance_defect (n0 n1 n2 n3 m v D o : Int)
    (hm : m = n0+n1+n2+n3) (hv : v = m-4*n3)
    (ho : o ≤ 4)
    (hcredit : 4*(n0*n0+n1*n1+n2*n2+n3*n3)+12*D ≤ m*m+2*m-15+4*o) :
    v*v+36*D ≤ 6*m+3 := by
  have h01 := sq_nonneg (n0-n1)
  have h02 := sq_nonneg (n0-n2)
  have h12 := sq_nonneg (n1-n2)
  have hid : 12*(n0*n0+n1*n1+n2*n2+n3*n3)-3*(m*m)-v*v =
      4*((n0-n1)*(n0-n1)+(n0-n2)*(n0-n2)+(n1-n2)*(n1-n2)) := by
    grind
  omega

-- In the entirely full-bin case the restricted double of the restricted
-- double is forced to be full, by the strict pigeonhole inequality.
theorem complete_bin_margin (d q r : Int) (hd : 4 ≤ d)
    (hq : 12*q ≤ 12*(d*d)+8*d+1) (hr : 2*r ≥ d*d+2*d-4) :
    q+1 < 2*r := by omega

-- Half-support period lift, scaled by eight.
theorem half_credit_identity (b h a : Int) :
    8*h+(b-a)*(b-a)+4*h*(b-a)-(b*b+4*b+8) =
       2*b*(2*h-a-2)+a*a-4*h*a+8*h-8 := by grind

theorem large_odd_half_period (b h a : Int) (hh : 16 ≤ h) (hb : 2*h-1 ≤ b)
    (_ha0 : 0 ≤ a) (ha : a ≤ h) :
    0 ≤ 2*b*(2*h-a-2)+a*a-4*h*a+8*h-8 := by
  have hx : 0 ≤ h-a := by omega
  have hy : 0 ≤ 2*b+3*h-a := by omega
  have h1 := Int.mul_nonneg hx hy
  have h2 := Int.mul_nonneg (show 0 ≤ b-(2*h-1) by omega) (show 0 ≤ h-2 by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ h-16 by omega) (show 0 ≤ h+14 by omega)
  grind

private theorem finite_period_compare (b h a A : Int) (hb : 32 ≤ b)
    (ha : a ≤ A) (hA : A ≤ 2*h-2)
    (hc : 0 ≤ 64+4*h-a-A)
    (hval : -16 ≤ 64*(2*h-A-2)+A*A-4*h*A+8*h-8) :
    -16 ≤ 2*b*(2*h-a-2)+a*a-4*h*a+8*h-8 := by
  have H := Int.mul_nonneg (show 0 ≤ b-32 by omega) (show 0 ≤ 2*h-a-2 by omega)
  have K := Int.mul_nonneg (show 0 ≤ A-a by omega) hc
  grind

theorem small_odd_half_period (b h a : Int) (hb : 32 ≤ b)
    (hc : (h=3 ∧ a≤4) ∨ (h=5 ∧ a≤7) ∨ (h=7 ∧ a≤9) ∨
          (h=9 ∧ a≤10) ∨ (h=11 ∧ a≤12) ∨ (h=13 ∧ a≤13) ∨ (h=15 ∧ a≤14)) :
    -16 ≤ 2*b*(2*h-a-2)+a*a-4*h*a+8*h-8 := by
  rcases hc with ⟨rfl,ha⟩|⟨rfl,ha⟩|⟨rfl,ha⟩|⟨rfl,ha⟩|⟨rfl,ha⟩|⟨rfl,ha⟩|⟨rfl,ha⟩
  all_goals exact finite_period_compare b _ a _ hb ha (by decide) (by omega) (by decide)

-- Translate-intersection inequality with two half-layer lower bounds.
theorem logarithmic_obstruction (m q W Z Y B : Int)
    (hq : 48*q ≤ 3*(m*m)+8*m+4)
    (hhalf : 16*(W+Z) ≥ m*m+8*m-32)
    (hunion : W+Z-B ≤ Y) (hproper : Y+1 ≤ q) :
    4*m-13 ≤ 12*B := by omega

#print axioms variance_defect
#print axioms complete_bin_margin
#print axioms half_credit_identity
#print axioms large_odd_half_period
#print axioms small_odd_half_period
#print axioms logarithmic_obstruction
end RankTwoFibers87

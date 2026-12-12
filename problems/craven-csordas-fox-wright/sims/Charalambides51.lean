import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace Charalambides51

/-- Upper tail of a geometric law, scaled by a billion; each step rounds up. -/
def scale : Nat := 1000000000

def tailStep (q : Nat) : Nat := (64*q + 64)/65

def fUpper (j : Nat) : Nat :=
  let den := 15360 + j*j
  (scale*j*j + den - 1)/den

/-- Returns the upper tail and numerator accumulator after `n` bins.
    The bin width is 1/16, so f(j/16)=j²/(15360+j²). -/
def sweep : Nat → Nat → Nat → Nat → Nat × Nat
  | 0, _, q, s => (q,s)
  | n+1, j, q, s => sweep n (j+1) (tailStep q) (s + q*fUpper j)

def finalSweep := sweep 640 1 scale 0

def upperNumerator : Nat := finalSweep.2 + 65*scale*finalSweep.1
def upperDenominator : Nat := 3*65*scale*scale

/-- The ceiling recurrence gives an upper bound on the next tail. -/
theorem tail_rounds_up (q : Nat) : 64*q ≤ 65*tailStep q := by
  unfold tailStep
  omega

theorem ceil_bound (a d : Nat) (hd : 0 < d) : a ≤ d*((a+d-1)/d) := by
  have h := Nat.mod_add_div (a+d-1) d
  have hm := Nat.mod_lt (a+d-1) hd
  omega

theorem f_rounds_up (j : Nat) : scale*j*j ≤ (15360+j*j)*fUpper j := by
  unfold fUpper
  exact ceil_bound _ _ (by omega)

/-- All 640 bins and the unbounded tail are included in this exact check.
    The numerator/denominator is an upper bound on the analytic integral I. -/
theorem integral_upper_certificate : 14*upperNumerator < upperDenominator := by
  decide

/-- Lower bound for log(17/9) from the first two positive atanh terms. -/
theorem logarithm_lower_certificate :
    (8*3*13^2 + 2*4^3)*126 > (79 : Nat)*(3*13^3) := by decide

/-- e^(1/3) < 7/5 via terms through degree 3 plus geometric tail
    whose ratios from the fourth term onward are at most 1/15. -/
theorem exponential_upper_certificate :
    ((162+54+9+1)*168+15)*5 < (7 : Nat)*27216 := by decide

/-- Final strict comparison at the zeros of J_0. -/
theorem sign_margin_certificate : (23*2*8*16 + 30*5*8 : Nat) < 3*30*5*16 := by decide

theorem bessel_oscillation_certificate : (6 : Nat)^4 > 2*5^4 := by decide

theorem lower_root_offset_certificate : (16 : Nat)^2 < 2*12^2 := by decide

#eval finalSweep
#eval upperNumerator
#eval upperDenominator
#print axioms tail_rounds_up
#print axioms ceil_bound
#print axioms f_rounds_up
#print axioms integral_upper_certificate
#print axioms logarithm_lower_certificate
#print axioms exponential_upper_certificate
#print axioms sign_margin_certificate
#print axioms bessel_oscillation_certificate
#print axioms lower_root_offset_certificate
end Charalambides51

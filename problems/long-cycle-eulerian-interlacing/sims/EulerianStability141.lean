import Lean

/-! Exact scalar gates for the 51/20 perturbation-radius theorem.
    These do not formalize the complex pole identity, infinite sums, or the
    permutation/necklace bijection. -/
namespace EulerianStability141

def v : Rat := 4/5
def M : Rat := 51/20
def L (r : Rat) : Rat := 2*(r/(1-r)^2+2*r/(1-r))

theorem endpoint_error : M*(5/8 : Rat)^2 = 255/256 := by decide +kernel
theorem first_increment_lower : (2 : Rat)-2*M*(5/8 : Rat)^2 = 1/128 := by decide +kernel
theorem first_increment_upper : (2 : Rat)+2*M*(5/8 : Rat)^2 < 4 := by decide +kernel

theorem discrete_d2 : (1/2-1/3 : Rat)/v^2 < 7/25 := by decide +kernel
theorem discrete_d3 : (1/4-1/9 : Rat)/v^3 < 7/25 := by decide +kernel
theorem discrete_d4 : (1/8-1/27 : Rat)/v^4 < 7/25 := by decide +kernel
theorem discrete_d5_tail : 2*(5/8 : Rat)^5 < 7/25 := by decide +kernel
theorem discrete_increment_lower : (1 : Rat)-M*(7/25) > 7/25 := by decide +kernel
theorem discrete_increment_upper : (1 : Rat)+M*(7/25) < 43/25 := by decide +kernel
theorem high_increment_bound : M*(25/256 : Rat) < 1/4 := by decide +kernel

theorem central_margin : M/5 < (4/5 : Rat) := by decide +kernel
theorem small_mode_margin : (1/128 : Rat) - 4*(2/10000+L (1/10000)) > 0 := by decide +kernel
theorem medium_mode_margin : (7/25 : Rat) - (43/25)*(2/50+L (1/100)) - (57/25)/100 > 0 := by decide +kernel
theorem large_mode_margin : (3/4 : Rat) - (5/4)*(2/7) - (43/25)*L (1/50) - (57/25)/50^3 > 0 := by decide +kernel

theorem small_mode_tail_exponent : (128/9 : Rat) > 14 := by decide +kernel
theorem medium_mode_tail_exponent : (128/25 : Rat) > 5 := by decide +kernel
theorem two_pow14 : (2 : Nat)^14 > 10000 := by decide +kernel
theorem exp5_series_lower : (1+5+25/2+125/6+625/24+3125/120+15625/720 : Rat) > 100 := by decide +kernel
theorem exp4_series_lower : (1+4+16/2+64/6+256/24+1024/120+4096/720+16384/5040 : Rat) > 50 := by decide +kernel

-- Algebra of the near-optimal obstruction: 4x-a*x+a-1=0
-- when a=(4x-1)/(x-1). This is only the scalar identity.
theorem obstruction_identity (x a : Rat) (h : a*(x-1)=4*x-1) : 4*x-a*x+a-1=0 := by
  grind

#print axioms endpoint_error
#print axioms small_mode_margin
#print axioms medium_mode_margin
#print axioms large_mode_margin
#print axioms obstruction_identity
end EulerianStability141

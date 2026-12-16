import Lean

/-! Exact scalar checks for the integer polynomial-model continuation and winding
anchor. The complex analytic and determinant bridges are in the manuscript. -/
namespace FiskDegreeBand15

theorem ceilDiv_upper (a d : Nat) (hd : 0 < d) :
    a ≤ d * ((a + d - 1) / d) := by
  have h := Nat.div_add_mod (a+d-1) d
  have h' := Nat.mod_lt (a+d-1) hd
  omega

theorem residual_real_imag
    (tr ti pr pi ur ui vr vi d ar ai : Int)
    (hr : tr*(d+ur)-ti*ui = ar)
    (hi : tr*ui+ti*(d+ur) = ai) :
    ((tr-pr)*(d+ur)-(ti-pi)*ui =
      ar-(pr*(d+vr)-pi*vi)-(pr*(ur-vr)-pi*(ui-vi))) ∧
    ((tr-pr)*ui+(ti-pi)*(d+ur) =
      ai-(pr*vi+pi*(d+vr))-(pr*(ui-vi)+pi*(ur-vr))) := by
  constructor <;> grind

theorem product_error_expansion (a b e f : Int) :
    (a+e)*(b+f)-a*b = a*f+b*e+e*f := by grind

-- Actual h=1/(N+4) for all N>=196 belongs to the single dyadic band.
theorem inverse_degree_band (N : Nat) (h : 196 ≤ N) :
    1048576 ≤ 5243*(N+4) := by omega

theorem truncation_band :
    5243*200 ≥ 1048576 ∧ 5243*199 < 1048576 ∧
    5243*(4+389/2) ≤ 1048576 := by decide

-- At the final bulk endpoint z <= 9/256, p=sqrt(z/2)<=2/15.
theorem gauge_arithmetic :
    9*225 < 4*512 ∧ 2*7 < 15 ∧ 19*3 < 2*30 ∧
    (256+2*9)*64 < 81*256 ∧
    2*(8*9*15+9*2*256) < 3*256*15 := by decide

-- Quarter-turn center c and possible winding w: the actual endpoint branch
-- is in (-1,2) quarter-turn units, while the certified half-plane is (c-1,c+1).
theorem anchor_no_shift (c w : Int) (hc1 : -1 ≤ c) (hc2 : c ≤ 2)
    (h1 : c-1 < 2+4*w) (h2 : -1+4*w < c+1) : w=0 := by omega

-- The analogous terminal interval for the original far sector z>=12.
theorem far_anchor_no_shift (c w : Int) (hc1 : -11 ≤ c) (hc2 : c ≤ -8)
    (h1 : c-1 < -8+4*w) (h2 : -11+4*w < c+1) : w=0 := by omega

-- For even order 2k with odd k, the atom minor dominates in the far sector.
theorem far_subset_ratio (k : Nat) (hk : 1 ≤ k) :
    2^(k-1) < 4*k*k^(2*k) := by
  by_cases h : k=1
  · subst k; decide
  · have hk2 : 2 ≤ k := by omega
    have a : 2^(k-1) ≤ 2^(2*k) := Nat.pow_le_pow_right (by decide) (by omega)
    have b : 2^(2*k) ≤ k^(2*k) := Nat.pow_le_pow_left hk2 _
    have hp : 0 < k^(2*k) := Nat.pow_pos (by omega)
    have hc : k^(2*k) < 4*k*k^(2*k) := by
      have hh : 1 < 4*k := by omega
      simpa using Nat.mul_lt_mul_of_pos_right hh hp
    exact Nat.lt_of_le_of_lt (Nat.le_trans a b) hc

#print axioms ceilDiv_upper
#print axioms residual_real_imag
#print axioms product_error_expansion
#print axioms inverse_degree_band
#print axioms truncation_band
#print axioms gauge_arithmetic
#print axioms anchor_no_shift
#print axioms far_anchor_no_shift
#print axioms far_subset_ratio
end FiskDegreeBand15

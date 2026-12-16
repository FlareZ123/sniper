import Std

/-! Algebraic checks for the independently reviewed endpoint limit and the
higher-shift root-cluster theorem. The analytic residue, convergence, and
Rouche arguments are proved in the accompanying manuscript, not assumed to be
formalized here. -/
namespace ShiftedPower102
open Lean.Grind

variable {F : Type} [Lean.Grind.Field F]

-- The first-pair equations eliminate the quadratic coefficient exactly.
theorem pair_double_root_identity (w B D R Rp : F)
    (hp : 1 - w + B*w^2 - D*w^3 + R = 0)
    (hd : -1 + 2*B*w - 3*D*w^2 + Rp = 0) :
    w - 2 = D*w^3 + 2*R - w*Rp := by
  grind

-- The signed limiting polynomial 1-x^j+B*x^(j+1) and its derivative,
-- multiplied by x, have a simultaneous zero exactly at the critical equations.
-- Here u=x^j and v=B*x; the analytic proof handles their positivity.
theorem cluster_double_root_forward (j u v : F)
    (hp : 1-u+v*u=0)
    (hd : -j*u+(j+1)*v*u=0) :
    u=j+1 ∧ (j+1)*v=j := by
  have hu : u ≠ 0 := by intro h; rw [h] at hp; grind
  constructor <;> grind

theorem cluster_double_root_reverse (j u v : F)
    (hu : u=j+1) (hv : (j+1)*v=j) :
    1-u+v*u=0 ∧ -j*u+(j+1)*v*u=0 := by grind

-- In the tie trinomial, a nonzero multiple zero would have x=(J-1)/J.
theorem tie_multiple_root_relation (J x u e : F)
    (hu : u ≠ 0) (he : e ≠ 0)
    (hd : e*u*((J-1)-J*x)=0) : J*x=J-1 := by grind

-- At the log-concavity endpoint put s=sqrt(2), a=1-c=1/s, c=1-a.
-- Cross-multiplied versions avoid any hidden division hypotheses.
theorem endpoint_m3 (s a c : F) (hs : s*s=2)
    (ha : s*a=1) (hc : c=1-a) : (3-c)*c^2 = (4*s-5)*a^3 := by
  grind

theorem endpoint_log_m2_derivative (s a c : F) (hs : s*s=2)
    (ha : s*a=1) (hc : c=1-a) :
    2 = (4*s)*a*(c*(2-c)) := by grind

-- (log m3)' = -1/(3-c) + 2/c + 3/(1-c).
theorem endpoint_log_m3_derivative (s a c : F) (hs : s*s=2)
    (ha : s*a=1) (hc : c=1-a) :
    7*(-c*a + 2*(3-c)*a + 3*(3-c)*c) =
      (24+36*s)*(3-c)*c*a := by
  grind

theorem endpoint_correction_exponent (s : F) (hs : s*s=2) :
    (9+3*s)*(4*s) = 24+36*s := by grind

-- The Newton identities imply a useful independent upper bound on the
-- first two elementary symmetric coefficients when the third is small.
-- The sole inequality p3 >= p2^2 is the weighted Cauchy-Schwarz step
-- for normalized nonnegative roots (sum=1).
theorem moment_upper (p2 p3 e2 e3 : Rat)
    (h2 : 2*e2=1-p2) (h3 : 6*e3=1-3*p2+2*p3)
    (hc : p2*p2≤p3) (he : 0≤e3) : e2≤1/4+3*e3 := by
  by_cases h : e2≤1/4
  · grind
  · have hlt : 1/4<e2 := by grind
    have hsq : 0≤(4*e2-1)*(4*e2-1) := by
      exact Rat.mul_nonneg (by grind) (by grind)
    have hid : 2*(1-3*p2+2*(p2*p2)) =
        (4*e2-1)*(4*e2-1) + (4*e2-1) := by grind
    have hlower : 2*(1-3*p2+2*(p2*p2)) ≤ 12*e3 := by grind
    grind

-- Uniform tail ratio inequality used for the rescaled first pair.
theorem tail_ratio_bound (a : Rat) (ha : 12/5≤a) :
    3*(3*a+2) ≤ 2*a*(2*a+1) := by
  have hx : 0≤a-12/5 := by grind
  have hh : 0≤(a-12/5)*(a-12/5) := Rat.mul_nonneg hx hx
  grind

#print axioms pair_double_root_identity
#print axioms cluster_double_root_forward
#print axioms cluster_double_root_reverse
#print axioms tie_multiple_root_relation
#print axioms endpoint_m3
#print axioms endpoint_log_m2_derivative
#print axioms endpoint_log_m3_derivative
#print axioms endpoint_correction_exponent
#print axioms moment_upper
#print axioms tail_ratio_bound
end ShiftedPower102

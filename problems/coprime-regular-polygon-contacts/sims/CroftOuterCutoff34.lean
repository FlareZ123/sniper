import Std

/-!
# Unbounded arithmetic cutoff for the orientation-failure search

The stronger analytic implication rho_K < 99/(40K) gives 99*j > 40*K*h
for a potential failure. Together with h >= 1, n+h=K*j, and an odd integer
K outside the certified range K <= 501, this forces n >= 102611.
The earlier rho_K < 3/K bound and its n >= 84503 consequence are also proved.  Every inequality below is proved for
unbounded natural numbers; no bounded search is used in the cutoff proof.

External: the analytic rho_K bound, the reduction from a genuine persistence
failure to these arithmetic conditions, and the separate certificate for
K <= 501.  The sharpness witness concerns these arithmetic hypotheses only,
not an actual geometric counterexample or a failure of persistence.
-/

namespace CroftOuterCutoff34

/-- The strict ratio inequality gives the required integer denominator bound;
`167*h+1 <= j` is derived, not assumed. -/
theorem denominator_lower_bound (K h j : Nat)
    (hK : 503 ≤ K) (_hh : 1 ≤ h) (hratio : K*h < 3*j) :
    167*h+1 ≤ j := by
  have hscale : 503*h ≤ K*h := Nat.mul_le_mul_right h hK
  omega

/-- The first outer side count not excluded by the stronger analytic cutoff. -/
theorem outer_side_lower_bound (K h j n : Nat)
    (hK : 503 ≤ K) (hh : 1 ≤ h) (hratio : K*h < 3*j)
    (hn : n+h=K*j) : 84503 ≤ n := by
  have hj := denominator_lower_bound K h j hK hh hratio
  have hscale : 503*j ≤ K*j := Nat.mul_le_mul_right j hK
  omega

/-- Any odd K outside the old K<=501 certificate lies in the preceding range. -/
theorem outside_old_certificate_lower_bound (K h j n : Nat)
    (hK : 501 < K) (hodd : K%2=1) (hh : 1 ≤ h)
    (hratio : K*h < 3*j) (hn : n+h=K*j) : 84503 ≤ n := by
  have h503 : 503 ≤ K := by omega
  exact outer_side_lower_bound K h j n h503 hh hratio hn

/-- The precise finite-domain extension: every potential arithmetic failure
with n<=84502 has K<=501 and therefore lies in the previously certified range.
The prior certificate itself is not assumed or asserted in this theorem. -/
theorem small_outer_side_in_old_range (K h j n : Nat)
    (hodd : K%2=1) (hh : 1 ≤ h) (hratio : K*h < 3*j)
    (hn : n+h=K*j) (hnsmall : n ≤ 84502) : K ≤ 501 := by
  by_cases hK : K ≤ 501
  · exact hK
  · have houtside : 501 < K := by omega
    have hlower := outside_old_certificate_lower_bound K h j n houtside hodd hh hratio hn
    omega

/-- Arithmetic sharpness only: the endpoint 84503 can occur under exactly the
hypotheses used above.  This does not claim a persistence counterexample. -/
theorem cutoff_arithmetically_sharp :
    503%2=1 ∧ 1 ≤ (1 : Nat) ∧ 503*1 < 3*168 ∧ 84503+1=503*168 := by
  decide

/-- Stronger denominator bound from rho_K < 99/(40K), with no denominator
lower bound supplied as a hypothesis. -/
theorem denominator_lower_bound_99_40 (K h j : Nat)
    (hK : 503 ≤ K) (_hh : 1 ≤ h) (hratio : 40*K*h < 99*j) :
    203*h+1 ≤ j := by
  have hscale : 503*h ≤ K*h := Nat.mul_le_mul_right h hK
  have hr : 40*(K*h) < 99*j := by simpa only [Nat.mul_assoc] using hratio
  omega

/-- The stronger analytic estimate excludes every arithmetic failure below
outer side count 102611, uniformly in the unbounded parameters. -/
theorem outer_side_lower_bound_99_40 (K h j n : Nat)
    (hK : 503 ≤ K) (hh : 1 ≤ h) (hratio : 40*K*h < 99*j)
    (hn : n+h=K*j) : 102611 ≤ n := by
  have hj := denominator_lower_bound_99_40 K h j hK hh hratio
  have hscale : 503*j ≤ K*j := Nat.mul_le_mul_right j hK
  omega

theorem outside_old_certificate_lower_bound_99_40 (K h j n : Nat)
    (hK : 501 < K) (hodd : K%2=1) (hh : 1 ≤ h)
    (hratio : 40*K*h < 99*j) (hn : n+h=K*j) : 102611 ≤ n := by
  have h503 : 503 ≤ K := by omega
  exact outer_side_lower_bound_99_40 K h j n h503 hh hratio hn

/-- Strongest covered-domain implication: n<=102610 forces K<=501 under the
new necessary ratio inequality. The separate old-range certificate and its
geometric interpretation remain outside this arithmetic theorem. -/
theorem small_outer_side_in_old_range_99_40 (K h j n : Nat)
    (hodd : K%2=1) (hh : 1 ≤ h) (hratio : 40*K*h < 99*j)
    (hn : n+h=K*j) (hnsmall : n ≤ 102610) : K ≤ 501 := by
  by_cases hK : K ≤ 501
  · exact hK
  · have houtside : 501 < K := by omega
    have hlower := outside_old_certificate_lower_bound_99_40 K h j n houtside hodd hh hratio hn
    omega

/-- Arithmetic sharpness of the stronger endpoint, not a geometric failure. -/
theorem cutoff_99_40_arithmetically_sharp :
    503%2=1 ∧ 1 ≤ (1 : Nat) ∧ 40*503*1 < 99*204 ∧ 102611+1=503*204 := by
  decide

end CroftOuterCutoff34

#print axioms CroftOuterCutoff34.denominator_lower_bound
#print axioms CroftOuterCutoff34.outer_side_lower_bound
#print axioms CroftOuterCutoff34.outside_old_certificate_lower_bound
#print axioms CroftOuterCutoff34.small_outer_side_in_old_range
#print axioms CroftOuterCutoff34.cutoff_arithmetically_sharp
#check CroftOuterCutoff34.small_outer_side_in_old_range

#print axioms CroftOuterCutoff34.denominator_lower_bound_99_40
#print axioms CroftOuterCutoff34.outer_side_lower_bound_99_40
#print axioms CroftOuterCutoff34.outside_old_certificate_lower_bound_99_40
#print axioms CroftOuterCutoff34.small_outer_side_in_old_range_99_40
#print axioms CroftOuterCutoff34.cutoff_99_40_arithmetically_sharp
#check CroftOuterCutoff34.small_outer_side_in_old_range_99_40

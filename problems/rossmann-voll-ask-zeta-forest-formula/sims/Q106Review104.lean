import Std

/-! Arithmetic part of the prime-zeta singularity isolation. All variables
are positive integer common-denominator encodings of gaps/phases except
rn,rd, which represent a rational zeta singularity rho = rn/rd.  The
analytic fact that only integer k can survive all large prime ell is proved
separately by denominator exclusion below. -/
namespace Q106Review104

/-- At the least gap among pairs with minimal gap times phase, an integer
resonance with a real zeta singularity 0 < rho <= 1 is the designated pair. -/
theorem minimal_gap_isolation
    (G T G0 T0 rn rd k : Nat)
    (hG0 : 0 < G0) (hT0 : 0 < T0) (hrd : 0 < rd)
    (hk : 0 < k) (hr : rn <= rd)
    (hm : G0 <= G)
    (hp : G*T = G0*T0)
    (hres : rn*T = k*rd*T0) :
    G = G0 ∧ T = T0 ∧ rn = rd ∧ k = 1 := by
  have hcross : rn*G0 = (k*rd)*G := by
    apply Nat.mul_right_cancel hT0
    calc
      (rn*G0)*T0 = rn*(G0*T0) := Nat.mul_assoc ..
      _ = rn*(G*T) := by rw [hp]
      _ = G*(rn*T) := by ac_rfl
      _ = G*(k*rd*T0) := by rw [hres]
      _ = ((k*rd)*G)*T0 := by ac_rfl
  have hkrd : rd <= k*rd := by
    simpa using Nat.mul_le_mul_right rd (show 1 <= k by omega)
  have hupper : (k*rd)*G <= rd*G0 := by
    rw [← hcross]
    exact Nat.mul_le_mul_right G0 hr
  have hG : G <= G0 := by
    apply Nat.le_of_mul_le_mul_left _ hrd
    exact Nat.le_trans (Nat.mul_le_mul_right G hkrd) hupper
  have heq : G = G0 := Nat.le_antisymm hG hm
  have ht : T = T0 := by
    rw [heq] at hp
    exact Nat.mul_left_cancel hG0 hp
  have hrk : rn = k*rd := by
    rw [heq] at hcross
    exact Nat.mul_right_cancel hG0 hcross
  have hk1 : k = 1 := by
    have hle : k*rd <= 1*rd := by rw [←hrk, Nat.one_mul]; exact hr
    have := Nat.le_of_mul_le_mul_right hle hrd
    omega
  exact ⟨heq, ht, by simpa [hk1] using hrk, hk1⟩

/-- A rational multiplier a/b can be integral after multiplication by a
large prime ell only when b divides a, assuming b is coprime to ell.
The primality/size argument gives this coprimality in the analytic proof. -/
theorem denominator_exclusion (a b ell m : Nat)
    (hcop : b.Coprime ell) (hm : a*ell = b*m) : b ∣ a := by
  apply Nat.Coprime.dvd_of_dvd_mul_right hcop
  exact ⟨m, hm⟩

/-- The same cancellation used in the S-smooth half-gap argument.
If r=rn/rd<1 and a candidate cancellation is integral at b=u*n,
then it is already integral at u, whenever gcd(rd,n)=1. -/
theorem half_gap_denominator (rn rd u n v : Nat)
    (hcop : rd.Coprime n) (hv : (rn*u)*n = rd*v) : rd ∣ rn*u := by
  exact denominator_exclusion (rn*u) rd n v hcop hv

/-- In that integral case the new smooth part is strictly smaller. -/
theorem half_gap_decrease (rn rd u v : Nat) (hu : 0 < u)
    (hr : rn < rd) (hv : rn*u = rd*v) : v < u := by
  have hh : rn*u < rd*u := Nat.mul_lt_mul_of_pos_right hr hu
  rw [hv] at hh
  have hh' : v*rd < u*rd := by simpa [Nat.mul_comm] using hh
  exact Nat.lt_of_mul_lt_mul_right hh'

/-- The pointwise nonnegative second-logarithmic-coefficient identity.
The symmetry of digit pairs U,V supplies both mixed terms. -/
theorem rank_defect_identity (a b c : Int) (ha : c <= a) (hb : c <= b) :
    0 <= a*b+c*c-a*c-b*c := by
  have hp : 0 <= (a-c)*(b-c) := Int.mul_nonneg (by omega) (by omega)
  have he : a*b+c*c-a*c-b*c = (a-c)*(b-c) := by
    simp only [Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm c b]
    omega
  rw [he]
  exact hp

#print axioms minimal_gap_isolation
#print axioms denominator_exclusion
#print axioms half_gap_denominator
#print axioms half_gap_decrease
#print axioms rank_defect_identity
end Q106Review104

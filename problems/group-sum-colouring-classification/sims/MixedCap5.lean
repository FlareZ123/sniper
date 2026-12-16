import Std

namespace MixedCap5

-- All variables are literal integer counts, not real approximations.
theorem residue_count_error (k t q r : Int)
    (_hk : 0 < k) (hr : 0 ≤ r ∧ r < k)
    (h : t - 1 = k*q+r) : -k ≤ k*q-t ∧ k*q-t ≤ 0 := by
  omega

theorem two_residue_error (k t q r e : Int)
    (hk : 0 < k) (hr : 0 ≤ r ∧ r < k)
    (he : 0 ≤ e ∧ e ≤ 1)
    (h : t - 1 = k*q+r) :
    -2*k ≤ k*(2*q+e)-2*t ∧ k*(2*q+e)-2*t ≤ 2*k := by
  have hcases : e = 0 ∨ e = 1 := by omega
  rcases hcases with h0 | h1
  · subst e
    rw [Int.add_zero]
    have heq : k*(2*q) = 2*(k*q) := by ac_rfl
    rw [heq]
    omega
  · subst e
    rw [Int.mul_add, Int.mul_one]
    have heq : k*(2*q) = 2*(k*q) := by ac_rfl
    rw [heq]
    omega

theorem survive_perturbation (m n m' n' H : Int)
    (hg : H < m-n) (hm : 0 ≤ m'-m ∧ m'-m ≤ H)
    (hn : 0 ≤ n'-n ∧ n'-n ≤ H) : n' < m' := by omega

theorem survive_replacement (m n m' n' C : Int)
    (hg : 2*C < m-n) (hm : -C ≤ m'-m ∧ m'-m ≤ C)
    (hn : -C ≤ n'-n ∧ n'-n ≤ C) : n' < m' := by omega

theorem high_low_ratio (d a : Int) (h : 2*a ≤ d ∨ (a = 2 ∧ 3 ≤ d))
    (ha : 0 ≤ a) : 3*a ≤ 2*d := by omega

theorem level_separation (c E i j : Nat) (hij : i < j) (hj : j ≤ E) :
    c+(E-j) < c+(E-i) := by omega

-- Capacity-cut congruence: a p-divisible cut at deficit at most one
-- has no deficit at all, so is divisible by the entire cap parameter.
theorem low_marker_exclusion (p k x z s : Int)
    (hp : 2 ≤ p) (hpk : p ∣ k)
    (hs : 0 ≤ s ∧ s ≤ 1) (hz : z = k*x-s) (hpz : p ∣ z) : k ∣ z := by
  have hpx : p ∣ k*x := by
    rcases hpk with ⟨u, hu⟩
    exact ⟨u*x, by rw [hu, Int.mul_assoc]⟩
  have hps : p ∣ s := by
    have hdiff : s = k*x-z := by omega
    rw [hdiff]
    exact Int.dvd_sub hpx hpz
  have hzero : s = 0 := by
    rcases hps with ⟨t, ht⟩
    by_cases h : 0 < t
    · have h1 : p*1 ≤ p*t := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      rw [Int.mul_one] at h1
      omega
    · have h1 : p*t ≤ p*0 := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      rw [Int.mul_zero] at h1
      omega
  rw [hzero, Int.sub_zero] at hz
  rw [hz]
  exact ⟨x, rfl⟩

theorem repair_budget (s t : Nat) (hs : s ≤ 10*t*t) :
    s*s ≤ 100*(t*t)*(t*t) := by
  have h := Nat.mul_le_mul hs hs
  calc
    s*s ≤ (10*t*t)*(10*t*t) := h
    _ = 100*(t*t)*(t*t) := by ac_rfl

#print axioms residue_count_error
#print axioms two_residue_error
#print axioms survive_perturbation
#print axioms survive_replacement
#print axioms high_low_ratio
#print axioms level_separation
#print axioms low_marker_exclusion
#print axioms repair_budget
end MixedCap5

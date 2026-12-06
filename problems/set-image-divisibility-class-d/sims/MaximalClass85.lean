import Std

/-! Arithmetic for the maximal-class power-fibre theorem.
    No group-theoretic hypotheses are asserted as axioms: the analytic
    manuscript derives the two exact count formulas from group theory. -/
namespace MaximalClass85

def IsPower (p x : Nat) : Prop := ∃ k : Nat, x = p ^ k

theorem power_scale_iff (p a x : Nat) (hp : 1 < p) (hx : 0 < x) :
    IsPower p (p ^ a * x) ↔ IsPower p x := by
  constructor
  · rintro ⟨k, hk⟩
    have hpos : 0 < p ^ a := Nat.pow_pos (by omega)
    have ha : a ≤ k := by
      by_cases hn : a ≤ k
      · exact hn
      have hlt : p ^ k < p ^ a := Nat.pow_lt_pow_right hp (by omega)
      have hle : p ^ a ≤ p ^ a * x := by
        simpa using Nat.mul_le_mul_left (p ^ a) (show 1 ≤ x by omega)
      omega
    have he : a + (k-a) = k := by omega
    have hk' : p ^ a * x = p ^ a * p ^ (k-a) := by
      rw [← Nat.pow_add, he, hk]
    exact ⟨k-a, Nat.mul_left_cancel hpos hk'⟩
  · rintro ⟨k, rfl⟩
    exact ⟨a+k, (Nat.pow_add p a k).symm⟩

theorem not_power_one_plus_mul (p c : Nat) (hp : 1 < p) (hc : 0 < c) :
    ¬ IsPower p (1 + p*c) := by
  rintro ⟨k, hk⟩
  cases k with
  | zero => simp at hk; have : 0 < p*c := Nat.mul_pos (by omega) hc; omega
  | succ k =>
    have hm : (1+p*c) % p = 1 := by
      rw [Nat.add_mod, Nat.mod_eq_of_lt hp, Nat.mul_mod_right]
      simp [Nat.mod_eq_of_lt hp]
    have hz : (p^(k+1)) % p = 0 := by
      rw [Nat.pow_succ, Nat.mul_mod_left]
    rw [hk] at hm
    exact (by omega : False)

theorem not_power_two_layers (p a b c : Nat) (hp : 1 < p) (hab : a < b)
    (hc : 0 < c) : ¬ IsPower p (p^a + c*p^b) := by
  have he : b = a + 1 + (b-a-1) := by omega
  have hh : p^a + c*p^b = p^a * (1+p*(c*p^(b-a-1))) := by
    conv => lhs; rw [he, Nat.pow_add, Nat.pow_succ]
    simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [hh, power_scale_iff p a _ hp (by omega)]
  apply not_power_one_plus_mul p _ hp
  exact Nat.mul_pos hc (Nat.pow_pos (by omega))

-- Large maximal class: m is the number of zero-power outside branches.
-- The internal root counts at identity and each nonidentity central target
-- are p^a; outside cosets have cardinality p^b with b>a.
theorem large_class_obstruction (p a b m : Nat) (hp : 1 < p) (hab : a < b)
    (hm : m ≤ p) :
    ¬ (IsPower p (p^a + m*(p-1)*p^b) ∧
       IsPower p (p^a + (p-m)*p^b)) := by
  rintro ⟨h0,h1⟩
  by_cases hz : m = 0
  · subst m
    simp only [Nat.sub_zero] at h1
    exact not_power_two_layers p a b p hp hab (by omega) h1
  · exact not_power_two_layers p a b (m*(p-1)) hp hab
      (Nat.mul_pos (by omega) (by omega)) h0

-- At small order the nonidentity central fibre count is k*p^a, and the
-- identity count is (p^2-(p-1)*k)*p^a. Class D permits k=0 or k=p only.
theorem branch_coefficients (p k : Nat) (hp : 1 < p) (hk : k ≤ p+1) :
    ((k = 0 ∨ IsPower p k) ∧ IsPower p (p^2-(p-1)*k)) ↔
    (k = 0 ∨ k = p) := by
  have hpp : p^2 = p*p := by simp [Nat.pow_succ]
  constructor
  · rintro ⟨h,hr⟩
    rcases h with hz | ⟨j,hj⟩
    · exact Or.inl hz
    · have hJ : j ≤ 1 := by
        by_cases hn : j ≤ 1
        · exact hn
        have hl : p^2 ≤ p^j := Nat.pow_le_pow_right (by omega) (by omega)
        have hsq : p+1 < p^2 := by
          rw [hpp]
          have hmul := Nat.mul_le_mul_left p (show 2 ≤ p by omega)
          omega
        omega
      have hj' : j = 0 ∨ j = 1 := by omega
      rcases hj' with hj0|hj1
      · subst j
        simp at hj
        subst k
        simp only [Nat.mul_one] at hr
        have he : p^2-(p-1) = 1+p*(p-1) := by
          rw [hpp, Nat.mul_sub_left_distrib, Nat.mul_one]
          have hmul := Nat.mul_le_mul_left p (show 1 ≤ p by omega)
          simp only [Nat.mul_one] at hmul
          omega
        rw [he] at hr
        exact False.elim (not_power_one_plus_mul p (p-1) hp (by omega) hr)
      · right; simpa [hj1] using hj
  · rintro (hk0|hkp)
    · subst k
      exact ⟨Or.inl rfl, ⟨2, by simp⟩⟩
    · subst k
      refine ⟨Or.inr ⟨1, by simp⟩, ⟨1, ?_⟩⟩
      rw [hpp, Nat.mul_sub_right_distrib, Nat.one_mul, Nat.pow_one]
      have hm := Nat.mul_le_mul_right p (show 1 ≤ p by omega)
      simp only [Nat.one_mul] at hm
      omega

theorem small_class_criterion (p a k : Nat) (hp : 1 < p) (hk : k ≤ p+1) :
    ((k*p^a = 0 ∨ IsPower p (k*p^a)) ∧
      IsPower p ((p^2-(p-1)*k)*p^a)) ↔ (k = 0 ∨ k = p) := by
  have hpos : 0 < p^a := Nat.pow_pos (by omega)
  have hrpos : 0 < p^2-(p-1)*k := by
    have hmul := Nat.mul_le_mul_left (p-1) hk
    have hcap : (p-1)*(p+1) = p^2-1 := by
      rw [Nat.mul_sub_right_distrib, Nat.mul_add, Nat.mul_add, Nat.one_mul,
        Nat.mul_one, Nat.pow_succ, Nat.pow_one]
      omega
    rw [hcap] at hmul
    have hp2 : 0 < p^2 := Nat.pow_pos (by omega)
    omega
  rw [Nat.mul_comm k, Nat.mul_comm (p^2-(p-1)*k),
    power_scale_iff p a _ hp hrpos]
  have haux : (p^a*k = 0 ∨ IsPower p (p^a*k)) ↔ (k=0 ∨ IsPower p k) := by
    by_cases hz : k=0
    · simp [hz]
    · have hk' : 0 < k := by omega
      have hprod : 0 < p^a*k := Nat.mul_pos hpos hk'
      simp [hz, Nat.ne_of_gt hprod, power_scale_iff p a k hp hk']
  rw [haux, branch_coefficients p k hp hk]

-- If the root image is cyclic of order p, the identity and nonidentity
-- fibre counts have these coefficients. This works without primality.
theorem not_power_residue (p r c : Nat) (_hp : 1 < p) (hr : 0 < r)
    (hrp : r < p) (hc : 0 < c) : ¬ IsPower p (r+p*c) := by
  rintro ⟨k,hk⟩
  cases k with
  | zero =>
    simp at hk
    have hm : p ≤ p*c := by
      simpa using Nat.mul_le_mul_left p (show 1 ≤ c by omega)
    omega
  | succ k =>
    have hm : (r+p*c) % p = r := by
      rw [Nat.add_mod, Nat.mod_eq_of_lt hrp, Nat.mul_mod_right]
      simp [Nat.mod_eq_of_lt hrp]
    have hz : (p^(k+1)) % p = 0 := by
      rw [Nat.pow_succ, Nat.mul_mod_left]
    rw [hk] at hm
    omega

theorem weighted_power_pair (p a b : Nat) (hp : 1 < p)
    (h : IsPower p (p^a + (p-1)*p^b)) : a = b := by
  by_cases hab : a < b
  · exact False.elim (not_power_two_layers p a b (p-1) hp hab (by omega) h)
  by_cases hba : b < a
  · have he : a = b+1+(a-b-1) := by omega
    have hh : p^a + (p-1)*p^b = p^b*((p-1)+p*p^(a-b-1)) := by
      conv => lhs; rw [he, Nat.pow_add, Nat.pow_succ]
      simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_comm]
    rw [hh, power_scale_iff p b _ hp (by omega)] at h
    exact False.elim (not_power_residue p (p-1) _ hp (by omega) (by omega)
      (Nat.pow_pos (by omega)) h)
  omega

theorem weighted_fibre_uniform (p x y n : Nat) (hp : 1 < p)
    (hx : IsPower p x) (hy : IsPower p y) (hs : x+(p-1)*y = p^n) :
    x=y ∧ x*p = p^n := by
  obtain ⟨a,rfl⟩ := hx
  obtain ⟨b,rfl⟩ := hy
  have he := weighted_power_pair p a b hp ⟨n,hs⟩
  subst b
  constructor
  · rfl
  · rw [← hs, Nat.mul_comm (p-1)]
    calc
      p^a*p = p^a*(1+(p-1)) := by congr 1; omega
      _ = p^a + p^a*(p-1) := by simp [Nat.mul_add]

#print axioms power_scale_iff
#print axioms not_power_one_plus_mul
#print axioms not_power_two_layers
#print axioms large_class_obstruction
#print axioms branch_coefficients
#print axioms small_class_criterion
#print axioms not_power_residue
#print axioms weighted_power_pair
#print axioms weighted_fibre_uniform
end MaximalClass85

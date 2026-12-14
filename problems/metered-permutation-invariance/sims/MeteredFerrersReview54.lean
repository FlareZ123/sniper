import Std

/- Exact leading-tail minimization used by the streamed Ferrers transfer. -/
def tailCorrection (h G : Nat) (u : Int) : Int :=
  if h = G then (h : Int) * u else (h : Int) * min 0 u

theorem tail_run_lower_bound (h r : Nat) (u : Int) (hr : r ≤ h) :
    (h : Int) * min 0 u ≤ (r : Int) * u := by
  by_cases hu : 0 ≤ u
  · rw [Int.min_eq_left hu]
    exact Int.mul_nonneg (Int.natCast_nonneg r) hu
  · have hu' : u < 0 := Int.lt_of_not_ge hu
    rw [Int.min_eq_right (Int.le_of_lt hu')]
    have hrI : (r : Int) ≤ (h : Int) := Int.ofNat_le.mpr hr
    exact Int.mul_le_mul_of_nonpos_right hrI (Int.le_of_lt hu')

theorem tail_run_attains_min (h : Nat) (u : Int) :
    ∃ r : Nat, r ≤ h ∧ (r : Int) * u = (h : Int) * min 0 u := by
  by_cases hu : 0 ≤ u
  · refine ⟨0, Nat.zero_le _, ?_⟩
    rw [Int.min_eq_left hu]
    simp
  · have hu' : u < 0 := Int.lt_of_not_ge hu
    refine ⟨h, Nat.le_refl _, ?_⟩
    rw [Int.min_eq_right (Int.le_of_lt hu')]

theorem unsaturated_tail_minimum_exact (h G : Nat) (hG : h < G) (u : Int) :
    (∀ r : Nat, r ≤ h → tailCorrection h G u ≤ (r : Int) * u) ∧
    (∃ r : Nat, r ≤ h ∧ (r : Int) * u = tailCorrection h G u) := by
  constructor
  · intro r hr
    simp [tailCorrection, Nat.ne_of_lt hG]
    exact tail_run_lower_bound h r u hr
  · obtain ⟨r, hr, heq⟩ := tail_run_attains_min h u
    exact ⟨r, hr, by simpa [tailCorrection, Nat.ne_of_lt hG] using heq⟩

theorem saturated_tail_exact (h G : Nat) (hG : h = G) (u : Int) :
    tailCorrection h G u = (h : Int) * u := by
  simp [tailCorrection, hG]


/- The full-layer age-mask rotation is the bijection M = 2*S + b:
   S records the survivor ages, and b records whether the oldest car
   occupied a visible site. -/
theorem age_mask_rotation_bijection (t M : Nat) (ht : 0 < t) (hM : M < 2 ^ t) :
    M / 2 < 2 ^ (t - 1) ∧ (M % 2 = 0 ∨ M % 2 = 1) ∧
      M = 2 * (M / 2) + M % 2 := by
  have hpow : 2 ^ (t - 1) * 2 = 2 ^ t := by
    rw [← Nat.pow_succ]
    congr 1
    omega
  constructor
  · apply (Nat.div_lt_iff_lt_mul (by decide : 0 < 2)).2
    simpa [hpow] using hM
  constructor
  · exact Nat.mod_two_eq_zero_or_one M
  · exact (Nat.div_add_mod M 2).symm

theorem age_mask_rotation_unique (M a b : Nat) (hb : b ≤ 1)
    (h : M = 2 * a + b) : a = M / 2 ∧ b = M % 2 := by
  have hb2 : b < 2 := by omega
  constructor
  · rw [h, Nat.mul_add_div (by decide : 0 < 2) a b]
    simp [Nat.div_eq_of_lt hb2]
  · rw [h, Nat.mul_add_mod]
    simp [Nat.mod_eq_of_lt hb2]

#print axioms tail_run_lower_bound
#print axioms tail_run_attains_min
#print axioms unsaturated_tail_minimum_exact
#print axioms saturated_tail_exact
#print axioms age_mask_rotation_bijection
#print axioms age_mask_rotation_unique

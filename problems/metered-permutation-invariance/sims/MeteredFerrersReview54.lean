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

#print axioms tail_run_lower_bound
#print axioms tail_run_attains_min
#print axioms unsaturated_tail_minimum_exact
#print axioms saturated_tail_exact

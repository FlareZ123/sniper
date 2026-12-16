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


/- Exact linear identity for the signed score, using T 1 = n - R. -/
theorem sub_sub_same (x y z : Int) : x - y - (x - z) = z - y := by
  apply (Int.sub_eq_iff_eq_add').2
  calc
    x - y = (x - z + z) - y := by rw [Int.sub_add_cancel]
    _ = (x - z) + (z - y) := by rw [Int.add_sub_assoc]

theorem signed_score_identity (n A D a b aNext : Int)
    (hnext : aNext = n * a - b) :
    A * a - D * b = D * aNext - (D * n - A) * a := by
  rw [hnext, Int.mul_sub, Int.sub_mul]
  rw [← Int.mul_assoc]
  exact (sub_sub_same (D * n * a) (D * b) (A * a)).symm

/- Positive lower and upper signed scores imply strict cross-multiplied
   adjacent-meter ratio ordering. -/
theorem signed_ratio_cross
    (D c x10 x10n x11 x11n : Int)
    (hD : 0 < D) (hx10 : 0 < x10) (hx11 : 0 < x11)
    (h10 : 0 < D * x10n - c * x10)
    (h11 : D * x11n - c * x11 < 0) :
    x11n * x10 < x10n * x11 := by
  have h10' : c * x10 < D * x10n := Int.lt_of_sub_pos h10
  have h11neg : 0 < c * x11 - D * x11n := by
    have hn : 0 < -(D * x11n - c * x11) := Int.neg_pos.mpr h11
    simpa [Int.neg_sub] using hn
  have h11' : D * x11n < c * x11 := Int.lt_of_sub_pos h11neg
  have hlo := Int.mul_lt_mul_of_pos_right h10' hx11
  have hhi := Int.mul_lt_mul_of_pos_right h11' hx10
  have hDcmp : D * (x11n * x10) < D * (x10n * x11) := by
    calc
      D * (x11n * x10) = (D * x11n) * x10 := by rw [← Int.mul_assoc]
      _ < (c * x11) * x10 := hhi
      _ = c * (x11 * x10) := by rw [Int.mul_assoc]
      _ = c * (x10 * x11) := by rw [Int.mul_comm x11 x10]
      _ = (c * x10) * x11 := by rw [Int.mul_assoc]
      _ < (D * x10n) * x11 := hlo
      _ = D * (x10n * x11) := by rw [Int.mul_assoc]
  exact (Int.mul_lt_mul_left hD).mp hDcmp

#print axioms signed_score_identity
#print axioms signed_ratio_cross


/- The n=28 spatial-prefix detail k(M)=min(K,|M|) obeys the
   insertion-growth hypotheses required by the Ferrers consistency lemmas. -/
theorem prefix_detail_insertion_bound (K b h : Nat) (hh : h ≤ b) :
    min K (b + 1) ≤ min K b + 1 ∧
      (min K b < min K (b + 1) → h < min K (b + 1)) := by
  by_cases hbK : b < K
  · have h1 : min K b = b := Nat.min_eq_right (by omega)
    have h2 : min K (b + 1) = b + 1 := Nat.min_eq_right (by omega)
    rw [h1, h2]
    constructor <;> omega
  · have h1 : min K b = K := Nat.min_eq_left (by omega)
    have h2 : min K (b + 1) = K := Nat.min_eq_left (by omega)
    rw [h1, h2]
    constructor
    · omega
    · intro hx
      omega

#print axioms prefix_detail_insertion_bound


/- A strict cross-product ratio inequality propagates a non-strict base
   comparison to a strict next-step comparison. -/
theorem adjacent_ratio_propagates
    (a b aNext bNext : Int)
    (hb : 0 < b) (hbNext : 0 < bNext)
    (hbase : b ≤ a)
    (hcross : bNext * a < aNext * b) : bNext < aNext := by
  have hleft : bNext * b ≤ bNext * a :=
    Int.mul_le_mul_of_nonneg_left hbase (Int.le_of_lt hbNext)
  have hprod : bNext * b < aNext * b := Int.lt_of_le_of_lt hleft hcross
  exact (Int.mul_lt_mul_right hb).mp hprod

#print axioms adjacent_ratio_propagates


/- If there are no visible holes, a saturated hidden tail would force
   the queue to occupy all n sites, impossible while p≤t<n. -/
theorem saturated_tail_no_visible_holes_impossible
    (n t L G p b h : Nat)
    (hn : n = L + G) (hp : p = b + h)
    (hb : b = L) (hh : h = G)
    (hpt : p ≤ t) (htn : t < n) : False := by
  omega

#print axioms saturated_tail_no_visible_holes_impossible

#print axioms tail_run_lower_bound
#print axioms tail_run_attains_min
#print axioms unsaturated_tail_minimum_exact
#print axioms saturated_tail_exact
#print axioms age_mask_rotation_bijection
#print axioms age_mask_rotation_unique

import Std

/- Exact common-completion row algebra for the streamed Ferrers transfer.
   W is the row with every hidden-tail preference assigned score v;
   u = w_last - v is the correction for each car in the leading occupied
   tail run. Moving the oldest visible car redirects d visible preferences,
   and (only at the last visible hole) the r leading-tail preferences. -/

def ferrersTailMin (h G : Nat) (u : Int) : Int :=
  if h = G then (h : Int) * u else (h : Int) * min 0 u

def ferrersPartialRow (W : Int) (r : Nat) (u : Int) : Int :=
  W + (r : Int) * u

theorem ferrers_tail_run_lower (h r : Nat) (u : Int) (hr : r ≤ h) :
    (h : Int) * min 0 u ≤ (r : Int) * u := by
  by_cases hu : 0 ≤ u
  · rw [Int.min_eq_left hu]
    exact Int.mul_nonneg (Int.natCast_nonneg r) hu
  · have hu' : u < 0 := Int.lt_of_not_ge hu
    rw [Int.min_eq_right (Int.le_of_lt hu')]
    have hrI : (r : Int) ≤ (h : Int) := Int.ofNat_le.mpr hr
    exact Int.mul_le_mul_of_nonpos_right hrI (Int.le_of_lt hu')

theorem ferrers_tail_run_attains (h : Nat) (u : Int) :
    ∃ r : Nat, r ≤ h ∧ (r : Int) * u = (h : Int) * min 0 u := by
  by_cases hu : 0 ≤ u
  · refine ⟨0, Nat.zero_le _, ?_⟩
    rw [Int.min_eq_left hu]
    simp
  · have hu' : u < 0 := Int.lt_of_not_ge hu
    refine ⟨h, Nat.le_refl _, ?_⟩
    rw [Int.min_eq_right (Int.le_of_lt hu')]

theorem ferrers_partial_row_lower_unsaturated
    (W u : Int) (h G r : Nat) (hG : h < G) (hr : r ≤ h) :
    W + ferrersTailMin h G u ≤ ferrersPartialRow W r u := by
  simp [ferrersTailMin, Nat.ne_of_lt hG, ferrersPartialRow]
  exact ferrers_tail_run_lower h r u hr

theorem ferrers_partial_row_attains_unsaturated
    (W u : Int) (h G : Nat) (hG : h < G) :
    ∃ r : Nat, r ≤ h ∧
      ferrersPartialRow W r u = W + ferrersTailMin h G u := by
  obtain ⟨r, hr, heq⟩ := ferrers_tail_run_attains h u
  refine ⟨r, hr, ?_⟩
  simp [ferrersPartialRow, ferrersTailMin, Nat.ne_of_lt hG, heq]

theorem ferrers_partial_row_saturated
    (W u : Int) (h G r : Nat) (hG : h = G) (hr : r = h) :
    ferrersPartialRow W r u = W + ferrersTailMin h G u := by
  simp [ferrersPartialRow, ferrersTailMin, hG, hr]

/- For an oldest-visible insertion at hole j, let d be the number of
   preferences redirected from that hole and let delta=w_(j-1)-w_j.
   Exactly r additional preferences are redirected iff j is the last hole. -/
def ferrersVisibleOldestRow (W u delta : Int) (d r : Nat) (last : Bool) : Int :=
  W + (r : Int) * u +
    ((d : Int) + if last then (r : Int) else 0) * delta

def ferrersVisibleOldestBase (W delta u : Int) (d : Nat) (h G : Nat)
    (last : Bool) : Int :=
  W + (d : Int) * delta +
    ferrersTailMin h G (if last then u + delta else u)

theorem ferrers_visible_oldest_row_rewrite
    (W u delta : Int) (d r : Nat) (last : Bool) :
    ferrersVisibleOldestRow W u delta d r last =
      W + (d : Int) * delta +
        (r : Int) * (if last then u + delta else u) := by
  by_cases hl : last
  · simp [ferrersVisibleOldestRow, hl]
    calc
      W + (r : Int) * u + ((d : Int) + (r : Int)) * delta
          = W + (r : Int) * u +
              ((d : Int) * delta + (r : Int) * delta) := by rw [Int.add_mul]
      _ = W + (d : Int) * delta +
              ((r : Int) * u + (r : Int) * delta) := by ac_rfl
      _ = W + (d : Int) * delta + (r : Int) * (u + delta) := by rw [Int.mul_add]
  · simp [ferrersVisibleOldestRow, hl]
    ac_rfl

theorem ferrers_visible_oldest_lower_unsaturated
    (W u delta : Int) (d h G r : Nat) (hG : h < G) (hr : r ≤ h)
    (last : Bool) :
    ferrersVisibleOldestBase W delta u d h G last ≤
      ferrersVisibleOldestRow W u delta d r last := by
  rw [ferrers_visible_oldest_row_rewrite]
  by_cases hl : last
  · simp [ferrersVisibleOldestBase, ferrersTailMin, Nat.ne_of_lt hG, hl]
    exact ferrers_tail_run_lower h r (u + delta) hr
  · simp [ferrersVisibleOldestBase, ferrersTailMin, Nat.ne_of_lt hG, hl]
    exact ferrers_tail_run_lower h r u hr

theorem ferrers_visible_oldest_attains_unsaturated
    (W u delta : Int) (d h G : Nat) (hG : h < G) (last : Bool) :
    ∃ r : Nat, r ≤ h ∧
      ferrersVisibleOldestRow W u delta d r last =
        ferrersVisibleOldestBase W delta u d h G last := by
  let slope := if last then u + delta else u
  obtain ⟨r, hr, heq⟩ := ferrers_tail_run_attains h slope
  refine ⟨r, hr, ?_⟩
  rw [ferrers_visible_oldest_row_rewrite]
  simp [ferrersVisibleOldestBase, ferrersTailMin, Nat.ne_of_lt hG, slope] at heq ⊢
  exact heq

/- If the oldest car is in the tail, the visible part is unchanged and the
   tail occupancy rises from h to h+1. -/
def ferrersTailOldestBase (W u : Int) (h G : Nat) : Int :=
  W + ferrersTailMin h G u

#print axioms ferrers_tail_run_lower
#print axioms ferrers_tail_run_attains
#print axioms ferrers_partial_row_lower_unsaturated
#print axioms ferrers_partial_row_attains_unsaturated
#print axioms ferrers_partial_row_saturated
#print axioms ferrers_visible_oldest_row_rewrite
#print axioms ferrers_visible_oldest_lower_unsaturated
#print axioms ferrers_visible_oldest_attains_unsaturated

theorem ferrers_visible_oldest_saturated
    (W u delta : Int) (d h G : Nat) (hG : h = G)
    (last : Bool) :
    ferrersVisibleOldestRow W u delta d h last =
      ferrersVisibleOldestBase W delta u d h G last := by
  rw [ferrers_visible_oldest_row_rewrite]
  simp [ferrersVisibleOldestBase, ferrersTailMin, hG]

theorem ferrers_tail_oldest_lower_unsaturated
    (W u : Int) (h G r : Nat) (hG : h + 1 < G) (hr : r ≤ h + 1) :
    ferrersTailOldestBase W u (h + 1) G ≤ W + (r : Int) * u := by
  simp [ferrersTailOldestBase, ferrersTailMin, Nat.ne_of_lt hG]
  exact ferrers_tail_run_lower (h + 1) r u hr

theorem ferrers_tail_oldest_attains_unsaturated
    (W u : Int) (h G : Nat) (hG : h + 1 < G) :
    ∃ r : Nat, r ≤ h + 1 ∧
      W + (r : Int) * u = ferrersTailOldestBase W u (h + 1) G := by
  obtain ⟨r, hr, heq⟩ := ferrers_tail_run_attains (h + 1) u
  refine ⟨r, hr, ?_⟩
  simp [ferrersTailOldestBase, ferrersTailMin, Nat.ne_of_lt hG, heq]

theorem ferrers_tail_oldest_saturated
    (W u : Int) (h G r : Nat) (hG : h + 1 = G) (hr : r = h + 1) :
    W + (r : Int) * u = ferrersTailOldestBase W u (h + 1) G := by
  simp [ferrersTailOldestBase, ferrersTailMin, hG, hr]

#print axioms ferrers_visible_oldest_saturated
#print axioms ferrers_tail_oldest_lower_unsaturated
#print axioms ferrers_tail_oldest_attains_unsaturated
#print axioms ferrers_tail_oldest_saturated


/- Initial-state endpoint selection when every visible site is occupied.
   For sign +, the lower signed score uses the largest possible first vacancy
   L+h; for sign -, the lower score uses the smallest possible one L. -/
theorem ferrers_initial_lower_endpoint
    (A D : Int) (L h r : Nat) (hD : 0 ≤ D) (hr : r ≤ h) :
    A - D * ((L + h : Nat) : Int) ≤ A - D * ((L + r : Nat) : Int) := by
  have hrI : (L + r : Nat) ≤ (L + h : Nat) := Nat.add_le_add_left hr L
  have hmul := Int.mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr hrI) hD
  omega

theorem ferrers_initial_upper_endpoint
    (A D : Int) (L r : Nat) (hD : 0 ≤ D) :
    -A + D * (L : Int) ≤ -A + D * ((L + r : Nat) : Int) := by
  have hL : (L : Int) ≤ ((L + r : Nat) : Int) := by exact_mod_cast Nat.le_add_right L r
  have hmul := Int.mul_le_mul_of_nonneg_left hL hD
  omega

#print axioms ferrers_initial_lower_endpoint
#print axioms ferrers_initial_upper_endpoint


theorem ferrers_initial_lower_attains
    (A D : Int) (L h : Nat) :
    ∃ r : Nat, r ≤ h ∧
      A - D * ((L + r : Nat) : Int) =
        A - D * ((L + h : Nat) : Int) := by
  exact ⟨h, Nat.le_refl _, rfl⟩

theorem ferrers_initial_upper_attains
    (A D : Int) (L h : Nat) :
    ∃ r : Nat, r ≤ h ∧
      -A + D * (L : Int) = -A + D * ((L + r : Nat) : Int) := by
  exact ⟨0, Nat.zero_le _, by simp⟩

theorem ferrers_all_visible_tail_unsaturated
    (n t L G p h : Nat) (hn : n = L + G)
    (hp : p ≤ t) (ht : t < n) (hpL : p = L + h) : h < G := by
  omega

#print axioms ferrers_initial_lower_attains
#print axioms ferrers_initial_upper_attains
#print axioms ferrers_all_visible_tail_unsaturated

import Std

namespace Sniper.Agent14.FixedContentStretch

/-- Insert `D` filler slots after every block of `R` old slots. -/
def stretch (R D p : Nat) : Nat := p + D * (p / R)

theorem stretch_strict {R D p q : Nat} (hpq : p < q) :
    stretch R D p < stretch R D q := by
  have hd := Nat.div_le_div_right (c := R) (Nat.le_of_lt hpq)
  have hm := Nat.mul_le_mul_left D hd
  unfold stretch
  omega

/-- The embedding preserves exactly the active-predecessor relation for
    inclusive horizons R and R+D, for arbitrary sparse time patterns. -/
theorem stretch_active_iff {R D p q : Nat} (hR : 0 < R) (hpq : p < q) :
    stretch R D q - stretch R D p < R + D ↔ q - p < R := by
  have hd := Nat.div_le_div_right (c := R) (Nat.le_of_lt hpq)
  have hs : (p+R)/R = p/R+1 := Nat.add_div_right p hR
  constructor
  · intro h
    by_cases hn : q-p < R
    · exact hn
    · have hl : p+R ≤ q := by omega
      have hdl := Nat.div_le_div_right (c := R) hl
      rw [hs] at hdl
      have hm := Nat.mul_le_mul_left D hdl
      rw [Nat.mul_add, Nat.mul_one] at hm
      unfold stretch at h
      omega
  · intro h
    have hl : q ≤ p+R := by omega
    have hdu := Nat.div_le_div_right (c := R) hl
    rw [hs] at hdu
    have hm := Nat.mul_le_mul_left D hdu
    rw [Nat.mul_add, Nat.mul_one] at hm
    unfold stretch
    omega

/-- If D>0, the noninitial embedded times can all be shifted one slot
    later, preserving activity with the first arrival at time zero. -/
theorem shifted_first_active_iff {R D q : Nat} (hR : 0 < R) (hD : 0 < D) :
    stretch R D q + 1 < R + D ↔ q < R := by
  constructor
  · intro h
    have hd := Nat.div_le_div_right (c := R) (show 0 ≤ q by omega)
    have he := @stretch_active_iff R D 0 q hR
    by_cases hq : q = 0
    · omega
    · have hh := he (by omega)
      simp [stretch] at hh
      unfold stretch at h
      omega
  · intro h
    unfold stretch
    rw [Nat.div_eq_of_lt h, Nat.mul_zero, Nat.add_zero]
    omega

/-- Shifting every noninitial time leaves differences among them unchanged. -/
theorem shifted_pair_active_iff {R D p q : Nat} (hR : 0 < R) (hpq : p < q) :
    (stretch R D q + 1) - (stretch R D p + 1) < R + D ↔ q - p < R := by
  have he := @stretch_active_iff R D p q hR hpq
  omega

/-- The suffix rank inequalities give the exact range of preferences
    for a forced staircase after an all-one phase. -/
theorem staircase_rank {n R T j v : Nat} (hRT : R < T) (hT : T ≤ n)
    (hj : 1 ≤ j) (hjk : j ≤ n-T+1)
    (hvhi : v < n+1-(n-T+1-j))
    (hvlo : n+1-(n-T+1-j) ≤ v+(R-1)) :
    j+(T-R)+1 ≤ v ∧ v ≤ T+j-1 := by
  omega

/-- The last forced outcome reaches the virtual failure slot. -/
theorem staircase_terminal {n T : Nat} (hT : T ≤ n) :
    T+(n-T+1) = n+1 := by omega

/-- A tail violation of order q≤n-T+1 is supported strictly above T. -/
theorem small_tail_above_horizon {n T q : Nat} (hT : T ≤ n) (hTp : 0 < T)
    (hq : q ≤ n-T+1) (hq2 : 2 ≤ q) :
    T < n-q+2 ∧ n-(n-q+2)+1 = q-1 := by
  omega

/-- Exact first-free insertion inclusion, the operational kernel of the
    classical suffix projection comparison. -/
def FirstFree (O : Nat → Prop) (a x : Nat) : Prop :=
  a ≤ x ∧ ¬ O x ∧ ∀ z, a ≤ z → z < x → O z

theorem insert_subset {A C : Nat → Prop} {a x y : Nat}
    (hAC : ∀ z, A z → C z) (hx : FirstFree A a x) (hy : FirstFree C a y) :
    x ≤ y ∧ ∀ z, A z ∨ z=x → C z ∨ z=y := by
  have hxy : x ≤ y := by
    by_cases h : x ≤ y
    · exact h
    · exact False.elim (hy.2.1 (hAC y (hx.2.2 y hy.1 (by omega))))
  refine ⟨hxy, ?_⟩
  intro z hz
  rcases hz with hz | rfl
  · exact Or.inl (hAC z hz)
  · by_cases h : z=y
    · exact Or.inr h
    · exact Or.inl (hy.2.2 z hx.1 (by omega))

#print axioms stretch_strict
#print axioms stretch_active_iff
#print axioms shifted_first_active_iff
#print axioms shifted_pair_active_iff
#print axioms staircase_rank
#print axioms staircase_terminal
#print axioms small_tail_above_horizon
#print axioms insert_subset

end Sniper.Agent14.FixedContentStretch

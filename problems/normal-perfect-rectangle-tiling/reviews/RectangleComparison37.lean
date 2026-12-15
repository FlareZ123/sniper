import Std

/-! Independent finite-index maximum principle for the linearized rectangle
strip comparison. Rat is the concrete ordered field in Lean core. This module
checks the entire finite induction and distinctness consequences, not real
minimization, diagonal compactness, or plane geometry. -/
namespace RectangleComparison37

theorem exists_min_up_to (z : Nat → Rat) (N : Nat) :
    ∃ i, i ≤ N ∧ ∀ j, j ≤ N → z i ≤ z j := by
  induction N with
  | zero =>
    refine ⟨0, by omega, ?_⟩
    intro j hj
    have he : j = 0 := by omega
    simp [he]
  | succ N ih =>
    obtain ⟨i, hi, hmin⟩ := ih
    by_cases h : z i ≤ z (N+1)
    · refine ⟨i, by omega, ?_⟩
      intro j hj
      by_cases hjN : j ≤ N
      · exact hmin j hjN
      · have : j = N+1 := by omega
        simpa [this] using h
    · refine ⟨N+1, by omega, ?_⟩
      intro j hj
      by_cases hjN : j ≤ N
      · have hj' := hmin j hjN
        grind
      · have : j = N+1 := by omega
        simp [this]

/-- Full finite tridiagonal comparison, including the endpoint and strict
monotonicity, not merely a one-row implication. Indices run 0,...,N. -/
theorem finite_comparison (z l m : Nat → Rat) (N : Nat) (f : Rat)
    (hN : 0 < N) (hf : 0 < f) (hend : z N = 0)
    (hl : ∀ i, i < N → 0 < l i) (hm : ∀ i, i < N → 0 < m i)
    (h0 : l 0*z 0 + m 0*(z 0-z 1) = f)
    (hrec : ∀ k, k+1 < N →
      l (k+1)*z (k+1) + m k*(z (k+1)-z k) +
      m (k+1)*(z (k+1)-z (k+2)) = 0) :
    (∀ i, i ≤ N → 0 ≤ z i) ∧
    (∀ i, i < N → 0 < z i) ∧
    (∀ i, i < N → z (i+1) < z i) := by
  obtain ⟨i, hi, hmin⟩ := exists_min_up_to z N
  have hnon : 0 ≤ z i := by
    apply Classical.byContradiction
    intro hn
    have hneg : z i < 0 := by grind
    by_cases hiN : i = N
    · rw [hiN, hend] at hneg
      grind
    · have hlt : i < N := by omega
      by_cases hiz : i = 0
      · subst i
        have ha := Rat.mul_pos (hl 0 (by omega)) (show 0 < -z 0 by grind)
        have hb := Rat.mul_nonneg (show 0 ≤ m 0 by have := hm 0 (by omega); grind)
          (show 0 ≤ z 1-z 0 by have := hmin 1 (by omega); grind)
        grind
      · obtain ⟨k, rfl⟩ : ∃ k, i = k+1 := ⟨i-1, by omega⟩
        have ha := Rat.mul_pos (hl (k+1) hlt) (show 0 < -z (k+1) by grind)
        have hb := Rat.mul_nonneg (show 0 ≤ m k by have := hm k (by omega); grind)
          (show 0 ≤ z k-z (k+1) by have := hmin k (by omega); grind)
        have hc := Rat.mul_nonneg (show 0 ≤ m (k+1) by have := hm (k+1) hlt; grind)
          (show 0 ≤ z (k+2)-z (k+1) by have := hmin (k+2) (by omega); grind)
        have hr := hrec k hlt
        grind
  have hnonall : ∀ j, j ≤ N → 0 ≤ z j := by
    intro j hj
    have := hmin j hj
    grind
  have hpos : ∀ j, j < N → 0 < z j := by
    intro j
    induction j with
    | zero =>
      intro hj
      apply Classical.byContradiction
      intro hn
      have hz : z 0 = 0 := by have := hnonall 0 (by omega); grind
      have hb := Rat.mul_nonneg (show 0 ≤ m 0 by have := hm 0 hj; grind)
        (hnonall 1 (by omega))
      clear hrec hmin hnonall hl hm hend hi hnon
      simp [hz] at h0
      grind
    | succ k ih =>
      intro hj
      have hp := ih (by omega)
      apply Classical.byContradiction
      intro hn
      have hz : z (k+1) = 0 := by have := hnonall (k+1) (by omega); grind
      have hb := Rat.mul_pos (hm k (by omega)) hp
      have hc := Rat.mul_nonneg (show 0 ≤ m (k+1) by have := hm (k+1) hj; grind)
        (hnonall (k+2) (by omega))
      have hr := hrec k hj
      clear hrec hmin hnonall hl hm hend hi hnon h0 ih
      simp [hz] at hr
      grind
  have hprop : ∀ k, k+1 < N → z k ≤ z (k+1) → z (k+1) < z (k+2) := by
    intro k hk hstep
    apply Classical.byContradiction
    intro hn
    have ha := Rat.mul_pos (hl (k+1) hk) (hpos (k+1) hk)
    have hb := Rat.mul_nonneg (show 0 ≤ m k by have := hm k (by omega); grind)
      (show 0 ≤ z (k+1)-z k by grind)
    have hc := Rat.mul_nonneg (show 0 ≤ m (k+1) by have := hm (k+1) hk; grind)
      (show 0 ≤ z (k+1)-z (k+2) by grind)
    have hr := hrec k hk
    grind
  have hdecr : ∀ j, j < N → z (j+1) < z j := by
    intro j hj
    apply Classical.byContradiction
    intro hn
    have hstart : z j ≤ z (j+1) := by grind
    have hchain : ∀ k, j+k < N → z (j+k) ≤ z (j+k+1) := by
      intro k
      induction k with
      | zero => simpa using fun _ : j+0 < N => hstart
      | succ k ih =>
        intro hk
        have hh := hprop (j+k) (by omega) (ih (by omega))
        have h1 : j+(k+1) = j+k+1 := by omega
        have h2 : j+(k+1)+1 = j+k+2 := by omega
        rw [h1]
        exact Rat.le_of_lt hh
    let k := N-1-j
    have hk : j+k = N-1 := by dsimp [k]; omega
    have hlast := hchain k (by omega)
    have hlast' : j+k+1 = N := by omega
    rw [hlast', hend] at hlast
    have := hpos (j+k) (by omega)
    grind
  exact ⟨hnonall, hpos, hdecr⟩

/-- Contraction of the entire finite system follows row by row once the
finite maximum principle has supplied its monotonicity. -/
theorem finite_contraction (z l m : Nat → Rat) (N : Nat) (f : Rat)
    (hN : 0 < N) (hf : 0 < f) (hend : z N = 0)
    (hl : ∀ i, i < N → 0 < l i) (hm : ∀ i, i < N → 0 < m i)
    (h0 : l 0*z 0 + m 0*(z 0-z 1) = f)
    (hrec : ∀ k, k+1 < N →
      l (k+1)*z (k+1) + m k*(z (k+1)-z k) +
      m (k+1)*(z (k+1)-z (k+2)) = 0)
    (hlarge : ∀ k, k+1 < N → 16 ≤ l (k+1))
    (hsmall : ∀ k, k < N → m k ≤ 5) :
    ∀ k, k < N → 4*z (k+1) ≤ z k := by
  obtain ⟨hnon, hpos, hdec⟩ := finite_comparison z l m N f hN hf hend hl hm h0 hrec
  intro k hk
  by_cases he : k+1=N
  · rw [he, hend]
    have := hnon k (by omega)
    grind
  · have hi : k+1 < N := by omega
    have hr := hrec k hi
    have h1 := Rat.mul_nonneg (show 0 ≤ m (k+1) by have := hm (k+1) hi; grind)
      (show 0 ≤ z (k+1)-z (k+2) by have := hdec (k+1) hi; grind)
    have h2 := Rat.mul_nonneg (show 0 ≤ l (k+1)-3*m k by
      have := hlarge k hi; have := hsmall k hk; grind) (hnon (k+1) (by omega))
    apply Classical.byContradiction
    intro hn
    have h3 := Rat.mul_pos (hm k hk) (show 0 < 4*z (k+1)-z k by grind)
    grind

/-- Positivity and geometric decrease of an infinite limiting sequence imply
strict gap decrease, without a finite-prefix assumption. -/
theorem strict_gap_decrease (z : Nat → Rat)
    (hp : ∀ n, 0 < z n) (hc : ∀ n, 4*z (n+1) ≤ z n) :
    ∀ n, 0 < z n-z (n+1) ∧ z (n+1)-z (n+2) < z n-z (n+1) := by
  intro n
  have h1 := hp n
  have h2 := hp (n+1)
  have h3 := hp (n+2)
  have h4 := hc n
  have h5 := hc (n+1)
  grind

end RectangleComparison37
#print axioms RectangleComparison37.exists_min_up_to
#print axioms RectangleComparison37.finite_comparison
#print axioms RectangleComparison37.finite_contraction
#print axioms RectangleComparison37.strict_gap_decrease

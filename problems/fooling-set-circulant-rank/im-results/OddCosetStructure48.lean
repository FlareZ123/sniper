import Init

theorem additive_odd_slice_forces_even_g
    {X T : Type}
    (negX : X → X) (negT : T → T) (zeroX : X)
    (g : X → Rat) (h : T → Rat)
    (negX_invol : ∀ x, negX (negX x) = x)
    (negX_zero : negX zeroX = zeroX)
    (g_zero : g zeroX = 0)
    (fooling : ∀ x t, (g x + h t) * (g (negX x) + h (negT t)) = 0)
    (h_nonzero : ∃ t, h t ≠ 0) :
    ∀ x, g x = g (negX x) := by
  rcases h_nonzero with ⟨t, ht⟩
  have hz := fooling zeroX t
  rw [g_zero, negX_zero] at hz
  have hneg : h (negT t) = 0 := by
    rcases mul_eq_zero.mp (by simpa using hz) with hzero | hzero
    · exact (ht hzero).elim
    · exact hzero
  intro x
  have hx := fooling x t
  have hnx := fooling (negX x) t
  rw [negX_invol, hneg] at hnx
  rw [hneg] at hx
  by_cases hg : g x = 0
  · have hgn : g (negX x) = 0 := by
      rcases mul_eq_zero.mp (by simpa [hg] using hx) with hzero | hzero
      · exact (ht hzero).elim
      · exact hzero
    simp [hg, hgn]
  · have hsum : g (negX x) + h t = 0 := by
      rcases mul_eq_zero.mp (by simpa [hg] using hnx) with hzero | hzero
      · exact hzero
      · exact (hg hzero).elim
    have hgn : g (negX x) ≠ 0 := by
      intro hzero
      rw [hzero] at hsum
      exact ht (by simpa using hsum)
    have hsum2 : g x + h t = 0 := by
      rcases mul_eq_zero.mp hx with hzero | hzero
      · exact hzero
      · exact (hgn hzero).elim
    have hxneg : g x = -h t := by
      exact (add_eq_zero_iff_eq_neg.mp hsum2)
    have hnegx : g (negX x) = -h t := by
      exact (add_eq_zero_iff_eq_neg.mp hsum)
    exact hxneg.trans hnegx.symm

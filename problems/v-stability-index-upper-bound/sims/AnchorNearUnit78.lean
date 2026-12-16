import Std

theorem one_bad_staircase (f L : Nat -> Int) (bad : Nat)
    (hf0 : f 0 = L 0)
    (hL : ∀ s, L s <= L (s+1) ∧ L (s+1) <= L s+1)
    (hL2 : ∀ s, L (s+2) <= L s+1)
    (hf : ∀ s, f s <= f (s+1) ∧ f (s+1) <= f s+1)
    (hg : ∀ s, s+1 ≠ bad -> f (s+1) >= L (s+1) ∨ f (s+1) = f s+1) :
    ∀ s, f s >= L s ∨ (s = bad ∧ f s = L s-1 ∧ s > 0 ∧ L s = L (s-1)+1) := by
  intro s
  induction s with
  | zero => exact Or.inl (by omega)
  | succ s ih =>
    have hs := hf s
    have hl := hL s
    by_cases h : s+1 = bad
    · rcases ih with hi | ⟨hb, _, _, _⟩
      · by_cases hfL : f (s+1) >= L (s+1)
        · exact Or.inl hfL
        · right
          refine ⟨h, ?_, by omega, ?_⟩
          · omega
          · simpa only [Nat.add_sub_cancel] using (show L (s+1) = L s+1 by omega)
      · omega
    · rcases hg s h with hgood | hstep
      · exact Or.inl hgood
      · rcases ih with hi | ⟨hb, hd, hp, hj⟩
        · exact Or.inl (by omega)
        · have hh := hL2 (s-1)
          have hEq : s-1+2 = s+1 := by omega
          rw [hEq] at hh
          exact Or.inl (by omega)

theorem flat_has_no_deficit (f L : Nat -> Int) (s bad : Nat)
    (_hs : s > 0) (hflat : L s = L (s-1))
    (h : f s >= L s ∨ (s = bad ∧ f s = L s-1 ∧ s > 0 ∧ L s = L (s-1)+1)) :
    f s >= L s := by omega

theorem forced_flat_step (prev curr low : Int)
    (hprev : low <= prev) (hmono : prev <= curr)
    (hfail : curr < low+1) : curr = prev ∧ curr = low := by omega

theorem exchange_steps (prev curr next : Int)
    (h1 : curr = prev+1) (h2 : next=curr) :
    curr-1=prev ∧ next=(curr-1)+1 := by omega

theorem double_threshold_sum_even (z m : Int) (hz : z%2=0) (hm : m%2=0) :
    (z+1)/2+(z+m+1)/2=z+m/2 := by omega

theorem double_threshold_sum_odd (z m : Int) (hm : m%2=1) :
    (z+1)/2+(z+m+1)/2=z+(m+1)/2 := by omega

theorem exchange_pays (top unitAnchor mergedAnchor K e : Int)
    (ht : top-unitAnchor >= K-1-e) (hm : mergedAnchor=unitAnchor-e) :
    top-mergedAnchor >= K-1 := by omega

#print axioms one_bad_staircase
#print axioms flat_has_no_deficit
#print axioms forced_flat_step
#print axioms exchange_steps
#print axioms double_threshold_sum_even
#print axioms double_threshold_sum_odd
#print axioms exchange_pays

import Std

/-- The arithmetic obstruction in the high-excess branch of WOWII 111.
`j = r - a`, `u = n - t`, and `d = delta + 1`. The last hypothesis
follows from `t >= 2` in the independence-two case. The hypotheses on
`a*d` come from the degree sum over a maximum independent set. -/
theorem highExcess_tight_reduction
    (a n j u d : Int)
    (ha : 2 ≤ a) (hn : a + 2 ≤ n) (hj : 1 ≤ j)
    (hrn : a + j ≤ n) (hu : u ≤ d)
    (hdeg : a*d ≤ n+a+j)
    (htwin : u = d → a*d ≤ n+j+1)
    (htight : n*(j+1) ≤ (a+j)*u)
    (hstrict : a = 2 → a+j < n) : u = d ∧ a = 2 := by
  have ha0 : 0 ≤ a := by omega
  have hn0 : 0 ≤ n := by omega
  have hr0 : 0 ≤ a+j := by omega
  have hj0 : 0 < j := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left htight ha0
  have hud : u = d := by
    apply Classical.byContradiction
    intro hne
    have hl : u ≤ d-1 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hl ha0
    have h1 : a*u ≤ n+j := by grind
    have h3 := Int.mul_le_mul_of_nonneg_left h1 hr0
    have h4 : (n*(a-1))*j ≤ (a+j)*j := by grind
    have h5 := Int.le_of_mul_le_mul_right h4 hj0
    by_cases h : a = 2
    · have h6 := hstrict h
      grind
    · have hge : 2 ≤ a-1 := by omega
      have h6 := Int.mul_le_mul_of_nonneg_left hge hn0
      grind
  have h1 : a*u ≤ n+j+1 := by simpa [hud] using htwin hud
  have h3 := Int.mul_le_mul_of_nonneg_left h1 hr0
  have h4 : n*((a-1)*j) ≤ (a+j)*(j+1) := by grind
  have hp : 0 ≤ (a-1)*j := Int.mul_nonneg (by omega) (by omega)
  have h5 := Int.mul_le_mul_of_nonneg_right hrn hp
  have h6 : (a+j)*((a-1)*j) ≤ (a+j)*(j+1) := Int.le_trans h5 h4
  have h7 := Int.le_of_mul_le_mul_left h6 (by omega : 0 < a+j)
  have haeq : a = 2 := by
    apply Classical.byContradiction
    intro hne
    have hge : 3 ≤ a := by omega
    have h8 := Int.mul_le_mul_of_nonneg_right (show 2 ≤ a-1 by omega) (by omega : 0 ≤ j)
    have hj1 : j = 1 := by grind
    have hn' : 2*n ≤ 2*(a+j) := by grind
    omega
  exact ⟨hud,haeq⟩

#print axioms highExcess_tight_reduction

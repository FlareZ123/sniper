import Std

theorem high_incidence_bound (d : Int) (hd : d >= 3) : d / 2 ≤ d-2 := by omega

theorem degree_defect_identity (d : Int) : d*d = 4+5*(d-2)+(d-2)*(d-3) := by grind

theorem degree_defect_nonneg (d : Int) (hd : d >= 1) : 0 ≤ (d-2)*(d-3) := by
  by_cases h : d ≥ 3
  · exact Int.mul_nonneg (by omega) (by omega)
  · have h' : d=1 ∨ d=2 := by omega
    rcases h' with h' | h' <;> subst d <;> decide

theorem mixed_cycle_count (k l a : Int) (_hk : k>=2) (hl : l>=0)
    (ha : k+2*a≤2*k-2+l) : k-a≥(k+1)/2+1-l := by omega

theorem slack_even (k : Int) (hk : k%2=0) : 2*k-2-(k+2*((k-2)/2))=0 := by omega
theorem slack_odd (k : Int) (hk : k%2=1) : 2*k-2-(k+2*((k-2)/2))=1 := by omega

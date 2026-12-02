import Std

/-- Padded two-event mass compression at r = 297/1000,
    with combined small-block/old-deletion allowance 1/10000. -/
theorem padded_threshold_297 (S B w a m : Nat)
    (hS : S = B + w + a)
    (hw : 1000*w ≤ 297*B)
    (ha : 1000*a ≤ 297*(B+w))
    (hB : 10000*B ≤ 20000*m + S) :
    297*S ≤ 1000*m := by
  omega

/-- Two translated step-two signed intervals with overlapping spans
    cover every target of the appropriate parity in the enlarged interval. -/
theorem interval_bootstrap (R a x : Int)
    (hR : 0 ≤ R) (ha : 0 ≤ a) (hfit : a ≤ R)
    (hl : -R-a ≤ x) (hu : x ≤ R+a)
    (hp : (x+R+a) % 2 = 0) :
    ∃ y : Int, -R ≤ y ∧ y ≤ R ∧ (y+R) % 2 = 0 ∧
      (x = y-a ∨ x = y+a) := by
  by_cases h : x ≤ R-a
  · exact ⟨x+a, by omega, by omega, by omega, Or.inl (by omega)⟩
  · exact ⟨x-a, by omega, by omega, by omega, Or.inr (by omega)⟩

#print axioms padded_threshold_297
#print axioms interval_bootstrap

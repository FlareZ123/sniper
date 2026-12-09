import Std

namespace OrbitInjective59

-- The one-step derivative product in a length-three lift modulo 9.
theorem derivative_triple :
    ∀ a c : Fin 9, a.val % 3 = 1 →
      (a.val * (a.val + 3*c.val) * (a.val + 6*c.val)) % 9 = 1 := by
  decide

-- The higher-level case: all evaluation points are equal modulo 9.
theorem derivative_cube :
    ∀ a : Fin 9, a.val % 3 = 1 → a.val^3 % 9 = 1 := by
  decide

-- Four-step midpoint case, after normalization.
theorem midpoint_two_candidates (n e : Int) (hn : 2 ≤ n)
    (he : e = 1 ∨ e = -1) (hd : (n-e) ∣ 2*n) :
    e = 1 ∧ (n = 2 ∨ n = 3) := by
  have hdiv : (n-e) ∣ 2*e := by
    obtain ⟨k, hk⟩ := hd
    refine ⟨k-2, ?_⟩
    grind
  obtain ⟨k, hk⟩ := hdiv
  have hpos : 0 < n-e := by omega
  have hkne : k ≠ 0 := by
    intro h
    subst k
    simp at hk
    omega
  have hbound : n-e ≤ 2 := by
    by_cases h : k < 0
    · have hmul := Int.mul_le_mul_of_nonneg_left (show k ≤ -1 by omega) (show 0 ≤ n-e by omega)
      simp at hmul
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) (show 0 ≤ n-e by omega)
      simp at hmul
      omega
  omega

-- All possible positive continuations from normalized midpoint 4 or 6.
theorem midpoint_four : ∀ y : Fin 9,
    0 < y.val → y.val ≠ 2 → y.val ≠ 3 → y.val ≠ 4 →
    ((y.val : Int)-4) ∣ 4 → y.val % 2 = 1 → y.val = 5 := by
  decide

theorem midpoint_six : ∀ y : Fin 13,
    0 < y.val → y.val ≠ 3 → y.val ≠ 4 → y.val ≠ 6 →
    ((y.val : Int)-6) ∣ 6 → (2 : Int) ∣ ((y.val : Int)-6) →
    y.val % 3 = 1 → False := by
  decide

theorem six_step_midpoint_next : ∀ y : Fin 13,
    0 < y.val → y.val ≠ 2 → y.val ≠ 3 → y.val ≠ 4 → y.val ≠ 6 →
    ((y.val : Int)-6) ∣ 6 → (2 : Int) ∣ ((y.val : Int)-6) →
    y.val % 3 = 2 → y.val = 8 := by
  decide

theorem six_step_midpoint_final : ∀ y : Fin 17,
    0 < y.val → y.val ≠ 2 → y.val ≠ 3 → y.val ≠ 4 → y.val ≠ 6 → y.val ≠ 8 →
    ((y.val : Int)-8) ∣ 8 → (2 : Int) ∣ ((y.val : Int)-8) →
    y.val % 6 = 4 → y.val % 5 = 2 → False := by
  decide

#print axioms derivative_triple
#print axioms derivative_cube
#print axioms midpoint_two_candidates
#print axioms midpoint_four
#print axioms midpoint_six
#print axioms six_step_midpoint_next
#print axioms six_step_midpoint_final

end OrbitInjective59

import Std

/-!
The geometry (Cartier filtration and the Picard kernel) is in the companion
proof. These lemmas check the dimension recurrence after that geometric
reduction, including the eventual monotonicity and the endpoint arithmetic.
-/
namespace IsotropicStrip39

/-- A natural-valued sequence with downward monotonicity after `N`
    eventually stabilizes, without assuming any finite cutoff for the descent. -/
theorem eventuallyConstant_of_antitone_tail (a : Nat → Nat) (N : Nat)
    (h : ∀ n, N ≤ n → a (n+1) ≤ a n) :
    ∃ M, N ≤ M ∧ ∀ n, M ≤ n → a n = a M := by
  classical
  let P : Nat → Prop := fun v => ∃ n, N ≤ n ∧ a n = v
  have hmin (v : Nat) : P v → ∃ w, P w ∧ ∀ u, P u → w ≤ u := by
    induction v using Nat.strongRecOn with
    | ind v ih =>
      intro hv
      by_cases hsmall : ∃ w, P w ∧ w < v
      · obtain ⟨w, hw, hwv⟩ := hsmall
        exact ih w hwv hw
      · refine ⟨v, hv, ?_⟩
        intro u hu
        by_cases hle : v ≤ u
        · exact hle
        · exact False.elim (hsmall ⟨u, hu, by omega⟩)
  obtain ⟨v, ⟨M, hNM, hv⟩, hleast⟩ := hmin (a N) ⟨N, by omega, rfl⟩
  refine ⟨M, hNM, ?_⟩
  intro n hMn
  have hle : a n ≤ a M := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hMn
    induction k with
    | zero => simp
    | succ k ih =>
      exact Nat.le_trans (h (M+k) (by omega)) (ih (by omega))
  have hge : v ≤ a n := hleast (a n) ⟨n, by omega, rfl⟩
  omega

/-- Exact dimension consequence of a tail filtration: the contribution of the
    final fixed number of layers is periodic, and the low-order quotient can
    only shrink once a fixed leading index is reached. -/
theorem tail_plus_stable_quotient
    (total tail quotient : Nat → Nat) (N p : Nat)
    (hp : 0 < p)
    (hsum : ∀ n, N ≤ n → total n = tail n + quotient n)
    (hperiod : ∀ n, N ≤ n → tail (n+p) = tail n)
    (hmono : ∀ n, N ≤ n → quotient (n+1) ≤ quotient n) :
    ∃ M, N ≤ M ∧ ∀ n, M ≤ n → total (n+p) = total n := by
  obtain ⟨M, hNM, hstable⟩ := eventuallyConstant_of_antitone_tail quotient N hmono
  refine ⟨M, hNM, ?_⟩
  intro n hn
  rw [hsum (n+p) (by omega), hsum n (by omega), hperiod n (by omega),
      hstable (n+p) (by omega), hstable n hn]

/-- If an early leading order is unique, its nonzero indicator cannot revive
    under compatible restriction. This supplies the antitone quotient premise. -/
theorem leading_indicator_antitone (q : Nat → Nat) (N : Nat)
    (hsmall : ∀ n, N ≤ n → q n ≤ 1)
    (hrestrict : ∀ n, N ≤ n → q (n+1) = 1 → q n = 1) :
    ∀ n, N ≤ n → q (n+1) ≤ q n := by
  intro n hn
  have h1 := hsmall (n+1) (by omega)
  by_cases he : q (n+1) = 1
  · have := hrestrict n hn he
    omega
  · omega

/-- For an endpoint offset of degree K.C, the Serre-dual offset has degree zero. -/
theorem endpoint_degree (k b : Int) (h : b = k) : k - b = 0 := by omega

/-- A fixed residue of the primitive isotropic ray is still an endpoint
    after multiplying by the positive Cartier scale, since C.C = 0. -/
theorem endpoint_residue (k b c r : Int) (hb : b = k) (hc : c = 0) :
    k - (b + r*c) = 0 := by simp [hb, hc]

/-- Arithmetic refinement: all attainable positive exceptional degrees are
    multiples of `step`, and their smaller Serre-dual degree is at most
    `step * floor((g-1)/step)`. We use the natural integer `mid = g-1`.
    The hypothesis `step | 2*mid` is automatic from the intersection lattice. -/
theorem small_degree_grid (step mid a b : Nat)
    (hp : 0 < step) (hs : step*a + step*b = 2*mid) :
    min (step*a) (step*b) ≤ step * (mid/step) := by
  have hm : min a b ≤ mid/step := by
    apply (Nat.le_div_iff_mul_le hp).2
    rw [Nat.mul_comm]
    by_cases hab : a ≤ b
    · rw [Nat.min_eq_left hab]
      have h := Nat.mul_le_mul_left step hab
      omega
    · have hba : b ≤ a := by omega
      rw [Nat.min_eq_right hba]
      have h := Nat.mul_le_mul_left step hba
      omega
  by_cases hab : a ≤ b
  · rw [Nat.min_eq_left (Nat.mul_le_mul_left step hab)]
    exact Nat.mul_le_mul_left step (by simpa [Nat.min_eq_left hab] using hm)
  · have hba : b ≤ a := by omega
    rw [Nat.min_eq_right (Nat.mul_le_mul_left step hba)]
    exact Nat.mul_le_mul_left step (by simpa [Nat.min_eq_right hba] using hm)

/-- Eventual periodicity of the correction yields a rational sequence in the
    formal sense of an eventually vanishing second p-step difference when
    a linear RR term is added. No rational-series field is assumed here. -/
theorem linear_plus_periodic_second_difference
    (f correction : Nat → Int) (A B : Int) (N p : Nat)
    (hform : ∀ n, N ≤ n → f n = A * (n : Int) + B + correction n)
    (hperiod : ∀ n, N ≤ n → correction (n+p) = correction n) :
    ∀ n, N ≤ n → f (n+p+p) - 2*f (n+p) + f n = 0 := by
  intro n hn
  rw [hform (n+p+p) (by omega), hform (n+p) (by omega), hform n hn,
      hperiod (n+p) (by omega), hperiod n hn]
  push_cast
  simp only [Int.mul_add]
  omega

#print axioms eventuallyConstant_of_antitone_tail
#print axioms tail_plus_stable_quotient
#print axioms leading_indicator_antitone
#print axioms endpoint_degree
#print axioms endpoint_residue
#print axioms small_degree_grid
#print axioms linear_plus_periodic_second_difference
end IsotropicStrip39

import Std

/-! Scalar proof obligations for the graph-projection theorem.
The finite-field incidence/coefficient and trace arguments are analytic in
modelii-graph-projection-agent30.md. No axioms beyond Lean's standard ones. -/

def foldExponent (q i : Nat) : Nat :=
  if 2 * (i - 1) < q then 2 * (i - 1) else 2 * (i - 1) - (q - 1)

/-- An odd output of the derivative-square reduction comes from a strictly
larger odd input exponent. -/
theorem odd_fold_decreases (q i : Nat) (hq : 4 <= q) (hi : i < q)
    (hout : foldExponent q i % 2 = 1) : foldExponent q i < i := by
  unfold foldExponent at *
  split at hout <;> split <;> omega

/-- Hence an odd coefficient cannot be recursively supplied by a nonzero odd
coefficient of the squared derivative. -/
theorem no_odd_support (q : Nat) (hq : 4 <= q) (S : Nat → Prop)
    (parent : ∀ i, i < q → i % 2 = 1 → S i →
      ∃ j, j < q ∧ j % 2 = 1 ∧ S j ∧ foldExponent q j = i) :
    ∀ i, i < q → i % 2 = 1 → ¬ S i := by
  have aux : ∀ n : Nat, ∀ i : Nat, q - i = n → i < q → i % 2 = 1 → ¬ S i := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro i hni hi hoi hSi
      obtain ⟨j, hj, hoj, hSj, he⟩ := parent i hi hoi hSi
      have hd : foldExponent q j < j := odd_fold_decreases q j hq hj (by rw [he]; exact hoi)
      have hij : i < j := by omega
      have hn : q - j < n := by omega
      exact (ih (q-j) hn j rfl hj hoj) hSj
  intro i hi hoi
  exact aux (q-i) i rfl hi hoi

/-- A common nonzero pair difference in a characteristic-two fiber excludes
three distinct points, abstractly using only cancellation. -/
theorem no_three_common_difference {A : Type} (add : A → A → A)
    (leftCancel : ∀ x y z, add x y = add x z → y = z)
    (x y z d : A) (hyz : y ≠ z)
    (hxy : add x y = d) (hxz : add x z = d) : False := by
  apply hyz
  exact leftCancel x y z (hxy.trans hxz.symm)

/-- An occupied x-fiber with odd size and at most two points has size one. -/
theorem odd_fiber_one (r : Nat) (hr : 0 < r) (ho : r % 2 = 1)
    (hu : r <= 2) : r = 1 := by omega

/-- Small sets force more than half of the maximal common trace-one count
as zero directions, so a rank-two-or-larger trace span is impossible. -/
theorem small_set_zero_budget (q k z : Nat) (hq : q % 4 = 0)
    (hk : k <= q/4) (hz : q/2 + 1 <= k + z) : q/4 < z := by omega

/-- The endpoint of the arc budget is excluded by odd cardinality, since an
even tangent fiber size must divide the total cardinality. -/
theorem arc_bound (q k r d : Nat) (hq : q % 8 = 0) (hqmin : 8 <= q) (hr : r = 1 ∨ r = 2)
    (hdiv : r ∣ k) (hd : d <= q/4 - 1)
    (hs : k = q/2 + d + r) : k <= 3*q/4 := by
  obtain ⟨t, ht⟩ := hdiv
  rcases hr with h | h
  · omega
  · simp [h] at ht
    omega

#print axioms odd_fold_decreases
#print axioms no_odd_support
#print axioms no_three_common_difference
#print axioms odd_fiber_one
#print axioms small_set_zero_budget
#print axioms arc_bound

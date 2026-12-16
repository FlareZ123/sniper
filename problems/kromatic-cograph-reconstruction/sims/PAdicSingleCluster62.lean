import Lean

/-- Arithmetic degree gap for the p-adic simple-residue-root criterion
    in the explicit two-type family. -/
theorem family_degree_gap (r : Nat) (hr : 1 ≤ r) :
    2 * (30 * r + 5 - 1) < 480 * r := by
  omega

theorem family_total_degree (r : Nat) :
    30 * r + 3 * (150 * r) = 480 * r := by
  omega

theorem family_normalized_orders (r : Nat) :
    165 * r = 3 * (55 * r) := by
  omega

theorem family_density_cross_multiplication :
    750 * 165 = 2250 * 55 := by
  omega

theorem family_pole_common_factor (r : Nat) (hr : 1 ≤ r) :
    5 ∣ 10 ∧ 5 ∣ 5 ∧ 5 ∣ (480 * r - 5) := by
  constructor
  · omega
  constructor
  · omega
  · have h : 480 * r - 5 = 5 * (96 * r - 1) := by omega
    rw [h]
    exact ⟨96 * r - 1, rfl⟩

theorem family_gcd_value (r : Nat) (hr : 1 ≤ r) :
    Nat.gcd (Nat.gcd 10 5) (480 * r - 5) = 5 := by
  have hdiv : 5 ∣ (480 * r - 5) := (family_pole_common_factor r hr).2.2
  have h1 : Nat.gcd 10 5 = 5 := by decide
  rw [h1]
  exact Nat.gcd_eq_left_iff_dvd.mpr hdiv

theorem pole_divisor_equiv (k : Nat) :
    10 ∣ 5 * k ↔ 2 ∣ k := by
  omega

theorem allocation_even_degrees (b2 b6 : Nat)
    (hb2 : b2 ≤ 1) (hb6 : b6 ≤ 2)
    (heven : 2 ∣ 4 * b2 + 3 * b6) :
    4 * b2 + 3 * b6 = 0 ∨
    4 * b2 + 3 * b6 = 4 ∨
    4 * b2 + 3 * b6 = 6 ∨
    4 * b2 + 3 * b6 = 10 := by
  omega

theorem old_tests_leave_only_4_or_6 (b2 b6 : Nat)
    (hb2 : b2 ≤ 1) (hpos : 0 < 4 * b2 + 3 * b6)
    (hlt : 4 * b2 + 3 * b6 < 10)
    (heven : 2 ∣ 4 * b2 + 3 * b6) :
    4 * b2 + 3 * b6 = 4 ∨ 4 * b2 + 3 * b6 = 6 := by
  omega

theorem family_root_multiplicity_total : 4 + 2 * 3 = 10 := by
  omega

theorem prime_not_dividing_clique_size : ¬ 3 ∣ 5 := by
  omega

theorem proper_cluster_degree_impossible (k : Nat)
    (hpos : 0 < k) (hlt : k < 10) (hcluster : 10 ∣ k) :
    False := by
  omega

/-- If every root multiplicity is at least two, the degree of the gcd
    with the derivative is at least half the total degree. -/
theorem repeated_root_multiplicity_bound (ms : List Nat)
    (h : ∀ m ∈ ms, 2 ≤ m) :
    ms.sum ≤ 2 * (ms.map (fun m => m - 1)).sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
      have hm : 2 ≤ m := h m (by simp)
      have htail : ∀ x ∈ ms, 2 ≤ x := by
        intro x hx
        exact h x (by simp [hx])
      have ih' := ih htail
      simp only [List.sum_cons, List.map_cons]
      omega

/-- Arithmetic part of A > 2(ρ+s-1), with A=480r, ρ=30r, s=5. -/
theorem family_reduced_core_gap (r : Nat) (hr : 1 ≤ r) :
    480 * r > 2 * (30 * r + 5 - 1) := by
  exact family_degree_gap r hr

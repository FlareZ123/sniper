import Std

/-! Algebraic core of reachable-poset covariance. The concrete finite-poset
    interpretations (maximal deletion, isolated birth, ideal enumeration) are
    established in the companion manuscript. No probability axioms are added. -/
namespace ReachableCovariance

theorem rat_cancel_left {a b c : Rat} (ha : a ≠ 0)
    (h : a * b = a * c) : b = c := by
  have h' := congrArg (fun x : Rat => a⁻¹ * x) h
  simpa only [← Rat.mul_assoc, Rat.inv_mul_cancel _ ha, Rat.one_mul] using h'

theorem diamond_cancel {a z z1 z2 : Rat} (ha : a ≠ 0) (hz : z ≠ 0)
    (_h1 : z1 ≠ 0) (_h2 : z2 ≠ 0)
    (h : (a / z) / z1 = (a / z) / z2) : z1 = z2 := by
  have hz' : a / z ≠ 0 := by
    intro H
    have H' := congrArg (fun x : Rat => x * z) H
    rw [Rat.div_mul_cancel hz, Rat.zero_mul] at H'
    exact ha H'
  have hi : z1⁻¹ = z2⁻¹ := rat_cancel_left hz' h
  have hh := congrArg (fun x : Rat => x⁻¹) hi
  simpa only [Rat.inv_inv] using hh

/-- The sequence C_i plus n-i isolated elements transports every reachable
    state to the antichain without ever crossing a zero-probability edge. -/
theorem isolated_transport {A : Type} (z : Nat → A) (n : Nat)
    (edge : ∀ i, i < n → z (i+1) = z i) : z n = z 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    exact (edge n (by omega)).trans (ih (fun i hi => edge i (by omega)))

theorem sum_map_eq_const {A : Type} (l : List A) (f : A → Rat) (c : Rat)
    (h : ∀ x ∈ l, f x = c) : (l.map f).sum = (l.map (fun _ => c)).sum := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

def ratScale : Nat → Rat → Rat
  | 0, _ => 0
  | n+1, a => a + ratScale n a

theorem const_sum {A : Type} (l : List A) (a : Rat) :
    (l.map (fun _ => a)).sum = ratScale l.length a := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, List.length_cons, ratScale, ih]

theorem ratScale_mul (n : Nat) (a : Rat) : ratScale n a = ratScale n 1 * a := by
  induction n with
  | zero => simp [ratScale, Rat.zero_mul]
  | succ n ih =>
    simp only [ratScale]
    rw [Rat.add_mul, Rat.one_mul, ih]

theorem ratScale_one_eq (n : Nat) : ratScale n 1 = (n : Rat) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [ratScale, ih]
    rw [Rat.add_comm]
    exact (Rat.natCast_add n 1).symm

theorem const_sum_injective {A : Type} (l : List A) (hne : l ≠ []) (a b : Rat)
    (h : (l.map (fun _ => a)).sum = (l.map (fun _ => b)).sum) : a = b := by
  have hl : 0 < l.length := by cases l with | nil => contradiction | cons _ _ => simp
  rw [const_sum, const_sum, ratScale_mul l.length a, ratScale_mul l.length b] at h
  have hz : ratScale l.length 1 ≠ 0 := by
    rw [ratScale_one_eq]
    intro he
    have := Rat.natCast_eq_zero_iff.mp he
    omega
  exact rat_cancel_left hz h

/-- Rank-only normalizers follow already from the scalar old-maxima mass
    identity, without assuming the full q-Weyl identity or covariance.
    `pred C` is the list of maximal deletions (with multiplicity). -/
theorem rank_from_mass {S : Type} (r : S → Nat) (pred : S → List S)
    (z : S → Rat) (A : Nat → S) (q : Nat → Rat)
    (hA : ∀ n, r (A n) = n)
    (hbase : ∀ C, r C = 0 → z C = z (A 0))
    (hp : ∀ C, 0 < r C → pred C ≠ [])
    (hr : ∀ C x, x ∈ pred C → r x + 1 = r C)
    (hq : ∀ n, 0 < n → q n ≠ 0)
    (hm : ∀ C, 0 < r C →
       ((pred C).map z).sum = ((pred C).map (fun _ => q (r C) * z C)).sum) :
    ∀ C, z C = z (A (r C)) := by
  suffices hh : ∀ n C, r C = n → z C = z (A n) by
    intro C
    exact hh (r C) C rfl
  intro n
  induction n with
  | zero => exact hbase
  | succ n ih =>
    intro C hC
    have hpos : 0 < r C := by omega
    have hAp : 0 < r (A (n+1)) := by rw [hA]; omega
    have kC : ∀ x ∈ pred C, z x = z (A n) := by
      intro x hx
      apply ih
      have := hr C x hx
      omega
    have kA : ∀ x ∈ pred (A (n+1)), z x = z (A n) := by
      intro x hx
      apply ih
      have h := hr (A (n+1)) x hx
      rw [hA] at h
      omega
    have sC := (sum_map_eq_const (pred C) z (z (A n)) kC).symm.trans (hm C hpos)
    have sA := (sum_map_eq_const (pred (A (n+1))) z (z (A n)) kA).symm.trans (hm (A (n+1)) hAp)
    have eC := const_sum_injective _ (hp C hpos) _ _ sC
    have eA := const_sum_injective _ (hp (A (n+1)) hAp) _ _ sA
    rw [hC] at eC
    rw [hA] at eA
    exact rat_cancel_left (hq (n+1) (by omega)) (eC.symm.trans eA)

/-- Triangular uniqueness: one weight is assigned to the full state and
    every other term in its normalization comes from a strictly smaller state. -/
theorem triangular_uniqueness {S : Type} (r : S → Nat) (proper : S → List S)
    (a w : S → Rat)
    (hr : ∀ C x, x ∈ proper C → r x < r C)
    (hn : ∀ C, a C + ((proper C).map a).sum = w C + ((proper C).map w).sum) :
    ∀ C, a C = w C := by
  suffices h : ∀ n C, r C = n → a C = w C by
    intro C
    exact h (r C) C rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro C hC
    have hp : ∀ x ∈ proper C, a x = w x := by
      intro x hx
      exact ih (r x) (by have := hr C x hx; omega) x rfl
    have he : (proper C).map a = (proper C).map w := by
      apply List.map_congr_left
      exact hp
    have hh := hn C
    rw [he] at hh
    exact Rat.add_right_cancel _ hh

/-- Support classification: a sum of nonnegative natural terms is positive
    exactly when at least one summand is positive. Coefficients in the
    canonical interval [number of covers, number of ancestors] are positive. -/
theorem positive_weight_support (terms : List (Nat × Nat))
    (h : ∀ t ∈ terms, 0 < t.1) :
    0 < (terms.map (fun t => t.1 * t.2)).sum ↔ ∃ t ∈ terms, 0 < t.2 := by
  induction terms with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, 0 < u.1 := fun u hu => h u (by simp [hu])
    simp only [List.map_cons, List.sum_cons, List.mem_cons]
    constructor
    · intro hz
      by_cases h2 : 0 < t.2
      · exact ⟨t, Or.inl rfl, h2⟩
      · have ht2 : t.2 = 0 := by omega
        rw [ht2, Nat.mul_zero, Nat.zero_add] at hz
        obtain ⟨u, hu, hp⟩ := (ih hs).mp hz
        exact ⟨u, Or.inr hu, hp⟩
    · rintro ⟨u, hu, hp⟩
      rcases hu with rfl | hu
      · have hprod := Nat.mul_pos ht hp
        omega
      · have hsum := (ih hs).mpr ⟨u, hu, hp⟩
        omega

#print axioms rat_cancel_left
#print axioms diamond_cancel
#print axioms isolated_transport
#print axioms rank_from_mass
#print axioms triangular_uniqueness
#print axioms positive_weight_support
end ReachableCovariance

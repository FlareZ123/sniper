import Std
namespace FixedHostRank93

/-- The two-modulus floor lower bound in its multiplication-free form:
    if each of d remainders is <= L-1, their sum is <= d*(L-1). -/
theorem sum_remainder_bound (L : Nat) (rs : List Nat)
    (h : ∀ r ∈ rs, r < L) : rs.sum ≤ rs.length * (L-1) := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have hr : r ≤ L-1 := by
      have := h r (by simp)
      omega
    have ht : ∀ x ∈ rs, x < L := by
      intro x hx
      exact h x (by simp [hx])
    have hb := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- The Euclidean quotient sum plus its remainders equals the total. -/
theorem euclidean_sum (L : Nat) (xs : List Nat) :
    xs.sum = L * (xs.map (· / L)).sum + (xs.map (· % L)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons, Nat.mul_add]
    have hx := Nat.mod_add_div x L
    omega

/-- Universal lower bound on sum of quotients, before ceiling division. -/
theorem quotient_budget (L : Nat) (hL : L > 0) (xs : List Nat) :
    xs.sum ≤ L * (xs.map (· / L)).sum + xs.length * (L-1) := by
  have h : ∀ r ∈ xs.map (· % L), r < L := by
    intro r hr
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp hr
    exact Nat.mod_lt x hL
  have hb := sum_remainder_bound L (xs.map (· % L)) h
  rw [List.length_map] at hb
  rw [euclidean_sum L xs]
  omega

/-- Each admissible digit total in [0,d*(L-1)] is distributable among d slots. -/
theorem distribute_digits (L d S : Nat) (hS : S ≤ d*(L-1)) :
    ∃ ds : List Nat, ds.length = d ∧ ds.sum = S ∧ ∀ x ∈ ds, x ≤ L-1 := by
  induction d generalizing S with
  | zero =>
    have : S = 0 := by simp at hS; omega
    exact ⟨[], by simp [this]⟩
  | succ d ih =>
    let x := min S (L-1)
    have hx : x ≤ L-1 := Nat.min_le_right ..
    have hxs : x ≤ S := Nat.min_le_left ..
    have ht : S-x ≤ d*(L-1) := by
      by_cases hh : S ≤ L-1
      · simp [x, Nat.min_eq_left hh]
      · rw [show x = L-1 by exact Nat.min_eq_right (by omega)]
        rw [Nat.succ_mul] at hS
        omega
    obtain ⟨ds, hl, hs, hd⟩ := ih (S-x) ht
    refine ⟨x::ds, by simp [hl], ?_, ?_⟩
    · simp [hs]; omega
    · intro z hz
      simp only [List.mem_cons] at hz
      rcases hz with rfl | hz
      · exact hx
      · exact hd z hz

/-- The exceptional binary test reduction really uses an odd factor in
    every active support coefficient and a single top-layer bit. -/
theorem socle_bit (u a e : Int) (hu : ∃ k : Int, u = 2*k+1)
    (ha : a = 0 ∨ a = 1) : ∃ k : Int, e*u*a - e*a = 2*e*k := by
  obtain ⟨k, hk⟩ := hu
  rcases ha with rfl | rfl
  · exact ⟨0, by simp⟩
  · refine ⟨k, ?_⟩
    rw [hk]
    simp only [Int.mul_one, Int.mul_add]
    have hh : e * (2*k) = 2*e*k := by ac_rfl
    omega

end FixedHostRank93
#print axioms FixedHostRank93.sum_remainder_bound
#print axioms FixedHostRank93.euclidean_sum
#print axioms FixedHostRank93.quotient_budget
#print axioms FixedHostRank93.distribute_digits
#print axioms FixedHostRank93.socle_bit

import Std

namespace CodePowers76

/-- The factor-count inequality underlying the top-degree band. -/
theorem top_band_factor_count (r d j n : Nat)
    (hd : d < r) (hj : j ≤ d) (hn : n ≤ d - j) :
    j + 1 ≤ r - n := by omega

/-- A positive deficit in every exceptional factor bounds their number. -/
theorem positive_deficits_count (l : List Nat) (h : ∀ x ∈ l, 1 ≤ x) :
    l.length ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ t, 1 ≤ x := fun x hx => h x (by simp [hx])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

/-- Combining the exact count bound with the top-band criterion. -/
theorem top_band_from_deficits (r d j : Nat) (l : List Nat)
    (hd : d < r) (hj : j ≤ d) (h : ∀ x ∈ l, 1 ≤ x)
    (hs : l.sum = d - j) : j + 1 ≤ r - l.length := by
  apply top_band_factor_count r d j l.length hd hj
  simpa [hs] using positive_deficits_count l h

/-- The proper return walk a^(N-q)b has length below N. -/
theorem proper_cycle_length (N q : Nat) (hq : 2 ≤ q) (hN : q < N) :
    N - q + 1 < N ∧ (N - q) + q = N := by omega

/-- A constant internal-residue block is impossible if all factors
    have length below the pure marker. -/
theorem forbidden_block_arithmetic (m : Nat) (hm : 2 ≤ m) :
    m * (m - 2) < (m - 1) * (m - 1) := by
  obtain ⟨n, rfl⟩ : ∃ n : Nat, m = n + 2 := ⟨m - 2, by omega⟩
  have h2 : n + 2 - 2 = n := by omega
  have h1 : n + 2 - 1 = n + 1 := by omega
  rw [h2,h1]
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

/-- Algebraic translation between length sums and minority/b-run sums. -/
theorem mixed_quadratic_threshold (m sa sc nac La Lc : Int)
    (ha : La = sa + m) (hc : Lc = sc + m) :
    m*(m-1) - sa - sc + nac ≤ 0 ↔ nac ≤ La + Lc - m*(m+1) := by
  rw [ha,hc]
  simp only [Int.mul_sub, Int.mul_add, Int.mul_one]
  omega

end CodePowers76
#print axioms CodePowers76.top_band_factor_count
#print axioms CodePowers76.positive_deficits_count
#print axioms CodePowers76.top_band_from_deficits
#print axioms CodePowers76.proper_cycle_length
#print axioms CodePowers76.forbidden_block_arithmetic
#print axioms CodePowers76.mixed_quadratic_threshold

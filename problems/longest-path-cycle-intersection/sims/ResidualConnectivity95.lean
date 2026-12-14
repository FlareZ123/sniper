import Std

namespace LongestPathCycle

/-- `connectedAfter D` means deleting the listed vertices leaves a connected graph. -/
def KConnected {V : Type} (connectedAfter : List V → Prop) (k : Nat) : Prop :=
  ∀ D, D.Nodup → D.length < k → connectedAfter D

/-- Deleting S from a k-connected graph leaves a (k-|S|)-connected graph.
The extra deletion X is disjoint from S, as required in the residual induced graph. -/
theorem residual_connected {V : Type} (connectedAfter : List V → Prop) (k : Nat)
    (hk : KConnected connectedAfter k)
    (S X : List V) (hS : S.Nodup)
    (hX : X.Nodup)
    (hdisj : ∀ a, a ∈ S → ∀ b, b ∈ X → a ≠ b)
    (hsmall : X.length < k - S.length) :
    connectedAfter (S ++ X) := by
  apply hk
  · exact (List.nodup_append).2 ⟨hS, hX, hdisj⟩
  · rw [List.length_append]
    simpa [Nat.add_comm] using Nat.add_lt_of_lt_sub hsmall

/-- Any separator X in the residual graph has at least k-|S| vertices. -/
theorem residual_separator_lower_bound {V : Type}
    (connectedAfter : List V → Prop) (k : Nat)
    (hk : KConnected connectedAfter k)
    (S X : List V) (hS : S.Nodup)
    (hX : X.Nodup)
    (hdisj : ∀ a, a ∈ S → ∀ b, b ∈ X → a ≠ b)
    (hcut : ¬ connectedAfter (S ++ X)) :
    k - S.length ≤ X.length := by
  apply Nat.le_of_not_gt
  intro hsmall
  exact hcut (residual_connected connectedAfter k hk S X hS hX hdisj hsmall)

/-- The two colors' singleton-interior sets are separately large whenever
both are separators between the interiors of an occupied double track. -/
theorem paired_singleton_separator_bounds {V : Type}
    (connectedAfter : List V → Prop) (k : Nat)
    (hk : KConnected connectedAfter k)
    (S redSingles blueSingles : List V)
    (hS : S.Nodup) (hR : redSingles.Nodup) (hB : blueSingles.Nodup)
    (hRS : ∀ a, a ∈ S → ∀ b, b ∈ redSingles → a ≠ b)
    (hBS : ∀ a, a ∈ S → ∀ b, b ∈ blueSingles → a ≠ b)
    (hcutR : ¬ connectedAfter (S ++ redSingles))
    (hcutB : ¬ connectedAfter (S ++ blueSingles)) :
    k - S.length ≤ redSingles.length ∧ k - S.length ≤ blueSingles.length := by
  constructor
  · exact residual_separator_lower_bound connectedAfter k hk S redSingles hS hR hRS hcutR
  · exact residual_separator_lower_bound connectedAfter k hk S blueSingles hS hB hBS hcutB

/-- A list of integer track weights whose excess over its cardinality is
positive must contain a weight greater than one. -/
theorem sum_excess_positive_has_heavy (xs : List Int)
    (h : 0 < xs.sum - (xs.length : Int)) :
    ∃ x, x ∈ xs ∧ 1 < x := by
  have sum_le_length : ∀ ys : List Int,
      (∀ y, y ∈ ys → y ≤ 1) → ys.sum ≤ (ys.length : Int) := by
    intro ys
    induction ys with
    | nil =>
        intro _
        simp
    | cons y ys ih =>
        intro hall
        have hy : y ≤ 1 := hall y (by simp)
        have htail : ∀ z, z ∈ ys → z ≤ 1 := by
          intro z hz
          exact hall z (by simp [hz])
        have hsum := ih htail
        simp only [List.sum_cons, List.length_cons]
        omega
  by_cases hex : ∃ y, y ∈ xs ∧ 1 < y
  · exact hex
  · have hall : ∀ y, y ∈ xs → y ≤ 1 := by
      intro y hy
      by_cases hle : y ≤ 1
      · exact hle
      · have hgt : 1 < y := by omega
        exact False.elim (hex ⟨y, hy, hgt⟩)
    have hbound := sum_le_length xs hall
    omega

/-- Equal-length color classes with equal total weight and positive excess
both contain a heavy singleton group. -/
theorem equal_color_excess_has_heavy (red blue : List Int)
    (hlen : red.length = blue.length)
    (heq : red.sum = blue.sum)
    (hpos : 0 < red.sum - (red.length : Int)) :
    (∃ x, x ∈ red ∧ 1 < x) ∧ (∃ y, y ∈ blue ∧ 1 < y) := by
  constructor
  · exact sum_excess_positive_has_heavy red hpos
  · have hblue : 0 < blue.sum - (blue.length : Int) := by
      rw [← heq, ← hlen]
      exact hpos
    exact sum_excess_positive_has_heavy blue hblue

/-- When each color has exactly one heavy singleton, the common-cycle inequality
and the Dirac circumference bound force positive excess among the doubled groups. -/
theorem two_heavy_cycle_forces_double_excess
    (t d r c D q : Nat)
    (hdt : d ≤ t)
    (hc : 2 * (t + r) ≤ c)
    (hcapacity : D + (t - d) ≤ c)
    (hq : 3 ≤ q)
    (hcycle : 2 * (c - D - (t - d)) + q ≤ c) :
    d + r + 2 ≤ D := by
  omega

/-- Exact doubled-track excess inequality before substituting the Dirac bound. -/
theorem exact_double_excess_cycle_bound
    (t d r c D q : Nat)
    (hdt : d ≤ t)
    (hc : 2 * (t + r) ≤ c)
    (hcapacity : D + (t - d) ≤ c)
    (hcycle : 2 * (c - D - (t - d)) + q ≤ c) :
    2 * D + 2 * t ≥ c + q + 2 * d := by
  omega

#print axioms residual_connected
#print axioms residual_separator_lower_bound
#print axioms paired_singleton_separator_bounds
#print axioms sum_excess_positive_has_heavy
#print axioms equal_color_excess_has_heavy
#print axioms two_heavy_cycle_forces_double_excess
#print axioms exact_double_excess_cycle_bound

end LongestPathCycle

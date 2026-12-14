import Std

-- Scalar and normalized-code parts of the matching-midpoint argument.
-- The graph-to-distance hypotheses are proved in the accompanying manuscript.

theorem midpoint_normalized_coordinate {d₁ d₂ a k b₁ b₂ : Int}
    (hd : d₁ = d₂ + k) (hb : b₁ = b₂ + k) :
    (d₁ - a) - b₁ = (d₂ - a) - b₂ := by omega

theorem midpoint_minimum_transfer {f g : Nat → Int} {a : Nat} {k : Int}
    (h : ∀ i, f i = g i + k) (ha : ∀ i, f a ≤ f i) :
    ∀ i, g a ≤ g i := by
  intro i
  have h₁ := h a
  have h₂ := h i
  have h₃ := ha i
  omega

theorem midpoint_edge_end_coordinates {t L altA altB : Int}
    (ht : 0 ≤ t) (hL : t ≤ L) (hA : L ≤ altA) (hB : L ≤ altB) :
    min t (L - t + altA) = t ∧
    min (L - t) (t + altB) = L - t := by
  constructor
  · apply Int.min_eq_left
    omega
  · apply Int.min_eq_left
    omega

theorem midpoint_edge_cluster_separation {L t r x : Int}
    (ht : 0 < t) (hr : 0 ≤ r) (hx : L + 2*r ≤ x) :
    L - 2*t ≠ x := by omega

theorem midpoint_distinct_edges_no_collision
    {L₁ L₂ t s p q β γ : Int}
    (ht : 0 < t) (hs : 0 < s) (hβ : 0 < β) (hγ : 0 < γ)
    (hp : p = L₁ - 2*t) (hq : q = L₂ - 2*s)
    (hc : min L₂ (p + β) ≤ q)
    (hb : min L₁ (q + γ) ≤ p) : False := by
  have hpc : p + β ≤ q := by
    rcases Int.le_total L₂ (p+β) with h | h
    · rw [Int.min_eq_left h] at hc
      omega
    · rwa [Int.min_eq_right h] at hc
  have hqb : q + γ ≤ p := by
    rcases Int.le_total L₁ (q+γ) with h | h
    · rw [Int.min_eq_left h] at hb
      omega
    · rwa [Int.min_eq_right h] at hb
  omega

theorem midpoint_same_edge_recovery {L t s p : Int}
    (h₁ : p = L - 2*t) (h₂ : p = L - 2*s) : t = s := by omega

theorem midpoint_radius_recovery {r s x y : Int}
    (hx : x = 2*r) (hy : y = 2*s) (h : x = y) : r = s := by omega

theorem midpoint_thread_position {L t s : Int}
    (h : min t (L-t) = min s (L-s))
    (hside : (2*t ≤ L ∧ 2*s ≤ L) ∨ (L ≤ 2*t ∧ L ≤ 2*s)) :
    t = s := by
  rcases hside with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · rw [Int.min_eq_left (by omega : t ≤ L-t), Int.min_eq_left (by omega : s ≤ L-s)] at h
    exact h
  · rw [Int.min_eq_right (by omega : L-t ≤ t), Int.min_eq_right (by omega : L-s ≤ s)] at h
    omega

theorem midpoint_budget {n m k : Int}
    (hk : 2*n-m ≤ k) :
    n-k+2 ≤ (m-n+1)+1 := by omega

#print axioms midpoint_normalized_coordinate
#print axioms midpoint_minimum_transfer
#print axioms midpoint_edge_end_coordinates
#print axioms midpoint_edge_cluster_separation
#print axioms midpoint_distinct_edges_no_collision
#print axioms midpoint_same_edge_recovery
#print axioms midpoint_radius_recovery
#print axioms midpoint_thread_position
#print axioms midpoint_budget

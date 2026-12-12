import Std

namespace Cluster111

-- Coordinates use denominator D = 4(K+1); the origin is a half-integer lattice point.
def K (L : Nat) : Nat := 16 * (L+1)^2
def D (L : Nat) : Nat := 4 * (K L + 1)

theorem K_pos (L : Nat) : 0 < K L := by
  unfold K
  exact Nat.mul_pos (by decide) (Nat.pow_pos (by omega))

theorem K_ge_L (L : Nat) : L ≤ K L := by
  have h : L + 1 ≤ (L+1)^2 := by
    rw [Nat.pow_two]
    exact Nat.le_mul_of_pos_right _ (by omega)
  unfold K
  omega

theorem denominator_pos (L : Nat) : 0 < D L := by simp [D]

theorem quarter_bound (L q : Nat) (hq : q ≤ K L) : 4*q < D L := by
  unfold D
  omega

theorem deleted_between_clusters (L k q : Nat) (hk : 1 ≤ k) (hk' : k ≤ L)
    (_hq : 1 ≤ q) (hq' : q ≤ K L) :
    q < k * D L ∧ k * D L < (L+1)*D L - q := by
  have hD : 0 < D L := denominator_pos L
  have h : q < D L := by have := quarter_bound L q hq'; omega
  have hleft : D L ≤ k*D L := Nat.le_mul_of_pos_left _ (by omega)
  have hright : (k+1)*D L ≤ (L+1)*D L := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul, Nat.one_mul] at hright
  omega

theorem cluster_gap (L q r : Nat) (hq : q ≤ K L) (hr : r ≤ K L) :
    2*((L+1)*D L - r - q) > (2*L+1)*D L := by
  have h := quarter_bound L q hq
  have h' := quarter_bound L r hr
  have hD : 0 < D L := denominator_pos L
  rw [Nat.add_mul, Nat.one_mul, Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  omega

-- Exterior comparison: inject deleted lattice points into the near cluster.
theorem outside_left (x b l u : Int) (hx : x ≤ b) (hb : b < l) (hl : l < u) :
    0 < l-x ∧ l-x < u-x := by omega

theorem outside_right (x b r u : Int) (hx : b ≤ x) (hb : r < b) (hl : u < r) :
    0 < x-r ∧ x-r < x-u := by omega

theorem reciprocal_square_comparison (a b : Nat) (ha : 0 < a) (hab : a ≤ b) :
    0 < a^2 ∧ a^2 ≤ b^2 := by
  rw [Nat.pow_two, Nat.pow_two]
  exact ⟨Nat.mul_pos ha ha, Nat.mul_le_mul hab hab⟩

-- If all K near-cluster zeros are within L+1, the curvature is at least 16.
theorem curvature_numerator_bound (L d : Nat) (hd : d ≤ L+1) : 16*d^2 ≤ K L := by
  unfold K
  rw [Nat.pow_two, Nat.pow_two]
  exact Nat.mul_le_mul_left 16 (Nat.mul_le_mul hd hd)

-- Uniform quantitative count control of the inserted/deleted points.
theorem block_count_bound (L : Nat) (hL : 1 ≤ L) : 2*K L + L ≤ 129*L^2 := by
  have h : L+1 ≤ 2*L := by omega
  have hm := Nat.mul_le_mul h h
  have hl : L ≤ L^2 := by rw [Nat.pow_two]; exact Nat.le_mul_of_pos_right _ (by omega)
  simp only [K, Nat.pow_two] at *
  rw [Nat.mul_assoc, Nat.mul_left_comm L 2 L, ← Nat.mul_assoc] at hm
  omega

theorem geometric_sum_bound (s x : Nat) (hs : s ≤ 2*x) : s + 4*x ≤ 2*(4*x) := by omega

theorem separation_next (n l : Nat) (hn : 1 ≤ n) (hl : l ≤ n) : n+l+2 < 16*n := by omega

theorem sample_outside_earlier (n a l : Nat) (ha : a ≤ n) (hl : l+2 ≤ n/2) :
    n ≤ 2*n - (a+l+2) + (l+2) ∧ n/2 ≤ 2*n-(a+l+2) := by omega

theorem sample_outside_later (n a : Nat) (ha : 16*n ≤ a) : a/2 ≤ a-2*n := by omega

#print axioms K_pos
#print axioms K_ge_L
#print axioms denominator_pos
#print axioms quarter_bound
#print axioms deleted_between_clusters
#print axioms cluster_gap
#print axioms outside_left
#print axioms outside_right
#print axioms reciprocal_square_comparison
#print axioms curvature_numerator_bound
#print axioms block_count_bound
#print axioms geometric_sum_bound
#print axioms separation_next
#print axioms sample_outside_earlier
#print axioms sample_outside_later
end Cluster111

import Std

/-! Supporting arithmetic for A24's logarithmic minimum-length theorem.
    Rank-stock induction and A23's analytic packing are separate. -/
namespace LogMinimum24

/-- The abundant rank interval in the all-b cylinder has at least h+1
    letters of each kind; the binomial lower bound is analytic. -/
theorem abundance_dimensions (h k j : Nat)
    (hh : 1 ≤ h) (hk : 16*(h+2) ≤ k)
    (hj₀ : h+2 ≤ j) (hj₁ : j ≤ 2*h+1) :
    h+1 ≤ j ∧ h+1+j ≤ k-(4*h+10) ∧ j < k := by omega

/-- Sparse output B+5 enters the depth-(4h+10) high-a reserve. -/
theorem sparse_guard (h B ap bp btail : Nat)
    (hB : B < h+2) (hp : ap+bp = 4*h+10)
    (hout : bp+btail = B+5) : h+2 ≤ ap := by omega

/-- A23 near-pure outputs add at most B/2 b's, retaining the rank guard. -/
theorem nonsparse_guard (h B e ap bp btail : Nat)
    (hB : B < h+2) (he : 2*e ≤ B) (hp : ap+bp = 4*h+10)
    (hout : bp+btail = B+e) : h+2 ≤ ap := by omega

/-- Middle header length is no larger than the rank-reserve depth. -/
theorem middle_header (h : Nat) : 2*(h+2) ≤ 4*h+10 := by omega

/-- Number of output middle copies fits h+d binary pair choices. -/
theorem middle_capacity (n h d : Nat) (hn : n ≤ 2^h) :
    n*2^d ≤ 2^(h+d) := by
  rw [Nat.pow_add]
  exact Nat.mul_le_mul_right _ hn

/-- All short-head low digits fit strictly below the suffix length, even
    when the b-lane needs an extra b to avoid z=b^H. -/
theorem relative_low_rank (H h d l j : Nat)
    (hl : H+(h+d+1)+h+1 ≤ l)
    (hj : j ≤ H+(h+d+1)+h-1) : j < l-1 := by omega

/-- The rare shortened input has density at least five sixths. -/
theorem rare_density (h d b l : Nat)
    (hb : b < h+d+2) (hl : 6*(h+d+1) ≤ l) :
    5*l ≤ 6*(l-b) := by omega

/-- Per-type amplification fits the number of literal-capped profiles. -/
theorem cap_amplification (m v d : Nat) (hm : m ≤ 2*v) :
    m*2^d ≤ 2^(d+1)*v := by
  have h := Nat.mul_le_mul_right (2^d) hm
  rw [Nat.pow_succ]
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h

/-- Normalize to suffix length l and restore the fixed prefix with d b's. -/
theorem relative_weight (A B H d l : Nat)
    (hk : l+H = A+B) (hb : B ≤ l) (hd : d ≤ H) :
    2^d * 2^(l-B) * 2^(H-d) = 2^A := by
  rw [← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega

/-- The marker's b can be placed at any of the l-1 positions after
    the compulsory first a, with enough distinct positions. -/
theorem marker_positions (d l : Nat)
    (hl : 1+2*(2^d-1) ≤ l) : 2*(2^d-1) ≤ l-1 := by omega

/-- A high or middle leaf with at least two suffix b's cannot be a prefix
    of the marker suffix, whose whole b-count is at most one. -/
theorem marker_disjoint (leafB tailB markerB : Nat)
    (h : 2 ≤ leafB) (hm : markerB ≤ 1) : leafB+tailB ≠ markerB := by omega

#print axioms abundance_dimensions
#print axioms sparse_guard
#print axioms nonsparse_guard
#print axioms middle_header
#print axioms middle_capacity
#print axioms relative_low_rank
#print axioms rare_density
#print axioms cap_amplification
#print axioms relative_weight
#print axioms marker_positions
#print axioms marker_disjoint
end LogMinimum24

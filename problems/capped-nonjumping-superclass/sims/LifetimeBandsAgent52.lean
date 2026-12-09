import Std

namespace LifetimeBandsAgent52

-- Half-open aligned blocks of a fixed length.  The immediate parent is
-- the aligned block of double length containing this block.
def AlignedMax (lo hi t i : Nat) : Prop :=
  lo ≤ i*t ∧ (i+1)*t ≤ hi ∧
  ¬ (lo ≤ (i/2*2)*t ∧ (i/2*2+2)*t ≤ hi)

-- A third maximal block at a given scale is impossible: both siblings
-- of the middle block would be wholly inside the original interval.
theorem no_three_maximal (lo hi t i j k : Nat)
    (hij : i < j) (hjk : j < k)
    (hi' : AlignedMax lo hi t i) (hj : AlignedMax lo hi t j)
    (hk : AlignedMax lo hi t k) : False := by
  have hlow : i ≤ j/2*2 := by omega
  have hhigh : j/2*2+2 ≤ k+1 := by omega
  exact hj.2.2 ⟨Nat.le_trans hi'.1 (Nat.mul_le_mul_right t hlow),
    Nat.le_trans (Nat.mul_le_mul_right t hhigh) hk.2.1⟩

-- Two aligned blocks with dividing lengths either do not overlap or
-- the smaller is contained in the larger. No real geometry is used.
theorem aligned_nesting (s i j k : Nat)
    (h1 : i*s < (j+1)*(k*s)) (h2 : j*(k*s) < (i+1)*s) :
    j*(k*s) ≤ i*s ∧ (i+1)*s ≤ (j+1)*(k*s) := by
  rw [← Nat.mul_assoc] at h1 h2
  have hlow : j*k < i+1 := Nat.lt_of_mul_lt_mul_right h2
  have hhigh : i < (j+1)*k := Nat.lt_of_mul_lt_mul_right h1
  constructor
  · rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul_right s (by omega)
  · rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul_right s (by omega)

-- In particular, aligned dyadic blocks are nested on overlap.
theorem dyadic_nesting (a b i j : Nat) (hab : a ≤ b)
    (h1 : i*2^a < (j+1)*2^b) (h2 : j*2^b < (i+1)*2^a) :
    j*2^b ≤ i*2^a ∧ (i+1)*2^a ≤ (j+1)*2^b := by
  obtain ⟨k,hk⟩ := Nat.pow_dvd_pow 2 hab
  rw [hk] at h1 h2 ⊢
  simpa [Nat.mul_comm (2^a) k] using aligned_nesting (2^a) i j k
    (by simpa [Nat.mul_comm (2^a) k] using h1)
    (by simpa [Nat.mul_comm (2^a) k] using h2)

-- Both retained endpoints of a nonempty incomplete rank band are
-- within the two-sided localized crossing window of its query.
theorem bracket_local (a k e b : Nat)
    (hak : a < k) (hke : k < e) (hw : e ≤ a+b) :
    k-a < b ∧ e-k < b := by omega

-- An internal grid boundary belongs to only one residue shift.
theorem unique_shift (b h s t : Nat)
    (hs : h % b = s) (ht : h % b = t) : s=t := by omega

-- Exact disjointness of full positive pairs and the positive portion
-- of the incomplete-band products.
theorem rank_split (a k e h : Nat) (hak : a ≤ k) (hke : k ≤ e) :
    (h ≤ k ↔ h ≤ a ∨ (a < h ∧ h ≤ e ∧ h ≤ k)) ∧
    ¬ (h ≤ a ∧ a < h ∧ h ≤ e) := by omega

-- Counting a fixed scale: m disjoint t-query nodes, with at most b
-- rows per node, implies the cap on total row memberships.
theorem scale_capacity (m t p b rows : Nat)
    (hquery : m*t ≤ p) (hrow : rows ≤ m*b) : rows*t ≤ p*b := by
  calc
    rows*t ≤ (m*b)*t := Nat.mul_le_mul_right t hrow
    _ = (m*t)*b := by simp [Nat.mul_comm, Nat.mul_left_comm]
    _ ≤ p*b := Nat.mul_le_mul_right b hquery

-- The average-shift inequality converts the exact selected-crossing
-- cap to a lifetime budget after multiplying by the band width.
theorem lifetime_budget (q b a c r : Nat)
    (hshift : c*b ≤ a) (hr : r ≤ q+2*c) :
    b*r ≤ b*q+2*a := by
  calc
    b*r ≤ b*(q+2*c) := Nat.mul_le_mul_left b hr
    _ = b*q+2*(c*b) := by simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm]
    _ ≤ b*q+2*a := Nat.add_le_add_left (Nat.mul_le_mul_left 2 hshift) _

#print axioms no_three_maximal
#print axioms aligned_nesting
#print axioms dyadic_nesting
#print axioms bracket_local
#print axioms unique_shift
#print axioms rank_split
#print axioms scale_capacity
#print axioms lifetime_budget
end LifetimeBandsAgent52

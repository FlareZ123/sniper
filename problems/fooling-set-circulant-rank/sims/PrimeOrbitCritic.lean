import Std

namespace PrimeOrbitCritic

-- The zero character contributes at most one; every active nonzero Galois
-- orbit contributes exactly d. This is the numerical condition derived in
-- the companion proof, not an axiom about arbitrary matrices.
def admissible (d g r : Nat) : Prop :=
  ∃ k e : Nat, k ≤ g ∧ e ≤ 1 ∧ r = k*d + e

def isMinimum (d g threshold r : Nat) : Prop :=
  admissible d g r ∧ threshold ≤ r ∧
  ∀ s, admissible d g s → threshold ≤ s → r ≤ s

-- If the number of nonzero orbits is even, take half and the zero mode.
theorem even_orbit_min (d h : Nat) :
    isMinimum d (2*h) (h*d+1) (h*d+1) := by
  refine ⟨⟨h, 1, by omega, by omega, rfl⟩, by omega, ?_⟩
  intro s _ hs
  exact hs

-- If the number of nonzero orbits is odd, d is even because p is odd.
-- The preceding attainable count h*(2*t)+1 lies strictly below the threshold.
theorem odd_orbit_min (t h : Nat) (ht : 0 < t) :
    isMinimum (2*t) (2*h+1) (h*(2*t)+t+1) ((h+1)*(2*t)) := by
  have hexpand : (h+1)*(2*t) = h*(2*t)+2*t := by
    rw [Nat.add_mul, Nat.one_mul]
  refine ⟨⟨h+1, 0, by omega, by omega, by omega⟩, by omega, ?_⟩
  intro s hs hthreshold
  obtain ⟨k,e,hk,he,hr⟩ := hs
  have hlarge : h+1 ≤ k := by
    by_cases hn : h+1 ≤ k
    · exact hn
    · have hsmall : k ≤ h := by omega
      have hm := Nat.mul_le_mul_right (2*t) hsmall
      omega
  have hm := Nat.mul_le_mul_right (2*t) hlarge
  omega

-- The exact prime order and uncertainty threshold in the two parity cases.
theorem even_threshold (d h : Nat) :
    ((2*h)*d+2)/2 = h*d+1 := by
  rw [Nat.mul_assoc]
  omega

theorem odd_threshold (t h : Nat) :
    ((2*h+1)*(2*t)+2)/2 = h*(2*t)+t+1 := by
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  omega

-- The involution on the nonzero residues of order 2*m+1 has the disjoint
-- pairs (i+1, 2*m-i), i=0,...,m-1.
theorem pair_indices (m i : Nat) (hi : i < m) :
    1 ≤ i+1 ∧ i+1 ≤ m ∧ m < 2*m-i ∧ 2*m-i < 2*m+1 ∧
    (i+1)+(2*m-i) = 2*m+1 := by omega

theorem pair_cover (m k : Nat) (hk : 0 < k) (hkn : k < 2*m+1) :
    (∃ i, i < m ∧ k = i+1) ∨ (∃ i, i < m ∧ k = 2*m-i) := by
  by_cases h : k ≤ m
  · exact Or.inl ⟨k-1, by omega, by omega⟩
  · exact Or.inr ⟨2*m-k, by omega, by omega⟩

-- Cardinality of a set given by its Boolean membership, using literal
-- opposite-pair enumeration. The diagonal is included separately.
def bit (b : Bool) : Nat := if b then 1 else 0

def pairCount (m : Nat) (s : Nat → Bool) : Nat → Nat
  | 0 => 0
  | k+1 => pairCount m s k + bit (s (k+1)) + bit (s (2*m-k))

theorem pair_count_bound (m : Nat) (s : Nat → Bool)
    (h : ∀ i, i < m → ¬ (s (i+1) = true ∧ s (2*m-i) = true)) :
    ∀ k, k ≤ m → pairCount m s k ≤ k := by
  intro k
  induction k with
  | zero => simp [pairCount]
  | succ k ih =>
    intro hk
    have hprev := ih (by omega)
    have hp := h k (by omega)
    have hbits : bit (s (k+1)) + bit (s (2*m-k)) ≤ 1 := by
      cases ha : s (k+1) <;> cases hb : s (2*m-k) <;> simp_all [bit]
    simp only [pairCount]
    omega

theorem support_bound (m : Nat) (s : Nat → Bool)
    (h : ∀ i, i < m → ¬ (s (i+1) = true ∧ s (2*m-i) = true)) :
    bit (s 0) + pairCount m s m ≤ m+1 := by
  have hcount := pair_count_bound m s h m (by omega)
  have hb : bit (s 0) ≤ 1 := by cases s 0 <;> simp [bit]
  omega

-- Exact real-field degree obstruction in the odd-orbit case: the
-- uncertainty minimum is attained iff d=2 (t=1).
theorem odd_orbit_sharp_iff (t h : Nat) :
    (h+1)*(2*t) = h*(2*t)+t+1 ↔ t = 1 := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms even_orbit_min
#print axioms odd_orbit_min
#print axioms even_threshold
#print axioms odd_threshold
#print axioms pair_indices
#print axioms pair_cover
#print axioms pair_count_bound
#print axioms support_bound
#print axioms odd_orbit_sharp_iff
end PrimeOrbitCritic

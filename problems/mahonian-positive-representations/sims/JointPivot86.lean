import Std

namespace JointPivot86

def Varies (f : Fin 3 → Int) : Prop := ∃ i j, f i < f j

-- All-order slope restriction follows already from one sufficiently long axis.
theorem spike_range (L C c s : Int) (hc : 0 ≤ c ∧ c ≤ C)
    (hCL : C < L) (hlo : 0 ≤ c + L*s) (hhi : c+L*s ≤ C+2*L) :
    0 ≤ s ∧ s ≤ 2 := by
  have hL : 0 ≤ L := by omega
  constructor
  · by_cases h : 0 ≤ s
    · exact h
    · have hb := Int.mul_le_mul_of_nonneg_left (show s ≤ -1 by omega) hL
      omega
  · by_cases h : s ≤ 2
    · exact h
    · have hb := Int.mul_le_mul_of_nonneg_left (show 3 ≤ s by omega) hL
      omega

-- Repeated extreme scores have too many placements at the spike.
theorem repeated_zero_impossible (L C c : Int) (h : C < L) (hc : c ≤ C)
    (hm : L+1 ≤ c+1) : False := by omega

theorem repeated_two_impossible (L C c : Int) (h : C < L) (hc : 0 ≤ c)
    (hm : L+1 ≤ C-c+1) : False := by omega

theorem triple_middle_impossible (p L T : Int) (hp : 0 ≤ p) (hL : L = 2*p+2)
    (hT : 2*T = (L+1)*(L+2)) : p+L+1 < T := by
  have h := Int.mul_le_mul_of_nonneg_left (show 4 ≤ L+2 by omega)
    (show 0 ≤ L+1 by omega)
  omega

-- If the two subgap slopes agree, the multiplicity constraint forces 1.
theorem duplicated_middle_only (s : Int) (h0 : 0 ≤ s) (h2 : s ≤ 2)
    (hz : s ≠ 0) (ht : s ≠ 2) : s = 1 := by omega

-- A range of width two cannot accommodate three independent varying
-- integral coordinates. All other coordinates are absorbed in `base`.
theorem no_three_active (E A B : Fin 3 → Int) (base : Int)
    (h : ∀ i j k, 0 ≤ base + E i + A j + B k ∧ base + E i + A j + B k ≤ 2)
    (he : Varies E) (ha : Varies A) (hb : Varies B) : False := by
  obtain ⟨i0,i1,hi⟩ := he
  obtain ⟨j0,j1,hj⟩ := ha
  obtain ⟨k0,k1,hk⟩ := hb
  have hl := (h i0 j0 k0).1
  have hu := (h i1 j1 k1).2
  omega

-- The quadratic coefficients of the rank-averaged contribution vanish.
theorem mean_coefficients (u0 u1 u2 : Int)
    (h1 : 2*u1-2*u0 = 0) (h2 : u0-2*u1+u2 = 0) :
    u0 = u1 ∧ u1 = u2 := by omega

-- Hence a varying pivot coordinate is active on both comparison signs.
theorem variation_iff_of_constant_sum (A B : Fin 3 → Int) (c : Int)
    (h : ∀ i, A i + B i = c) : Varies A ↔ Varies B := by
  constructor
  · rintro ⟨i,j,hij⟩
    exact ⟨j,i,by have hi := h i; have hj := h j; omega⟩
  · rintro ⟨i,j,hij⟩
    exact ⟨j,i,by have hi := h i; have hj := h j; omega⟩

-- If a single sign admits at most one effective pivot, and both signs
-- have identical activity predicates, their union has at most one.
theorem common_active (p : Nat) (P Q : Fin p → Prop)
    (hP : ∀ i j, P i → P j → i = j) (hEQ : ∀ i, P i ↔ Q i)
    (i j : Fin p) (hi : P i ∨ Q i) (hj : P j ∨ Q j) : i = j := by
  apply hP i j
  · rcases hi with h | h
    · exact h
    · exact (hEQ i).2 h
  · rcases hj with h | h
    · exact h
    · exact (hEQ j).2 h

-- Cleared top and next-to-top coefficients in the common denominator.
theorem top_cancel (q : Int) : 1-(1+q)+q = 0 := by omega
theorem next_cancel (q : Int) : q-(1+q)+1 = 0 := by omega

#print axioms spike_range
#print axioms repeated_zero_impossible
#print axioms repeated_two_impossible
#print axioms triple_middle_impossible
#print axioms duplicated_middle_only
#print axioms no_three_active
#print axioms mean_coefficients
#print axioms variation_iff_of_constant_sum
#print axioms common_active
#print axioms top_cancel
#print axioms next_cancel
end JointPivot86

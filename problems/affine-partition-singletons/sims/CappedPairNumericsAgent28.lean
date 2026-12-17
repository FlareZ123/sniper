import Std
namespace CappedPairNumericsAgent28

/-- An external point's 18-line pencil partitions the support mass. -/
theorem mass_lower_from_external_pencil (b N : Nat) (m : Fin 18 -> Nat)
    (hline : forall i, b <= m i)
    (hsum : (Finset.univ.sum fun i : Fin 18 => m i) = N) : 18 * b <= N := by
  have hs : (Finset.univ.sum fun i : Fin 18 => b) <= (Finset.univ.sum fun i : Fin 18 => m i) := by
    apply Finset.sum_le_sum
    intro i hi
    exact hline i
  simpa [hsum] using hs

/-- If the plane is full support, the 289 positive points already exceed 18b. -/
theorem mass_lower_full_support (b N : Nat) (hb : b <= 16) (hN : 289 <= N) :
    18 * b <= N := by omega

theorem mass_lower_external_or_full (b N : Nat) (hb : b <= 16)
    (h : 18 * b <= N \\/ 289 <= N) : 18 * b <= N := by
  rcases h with h | h
  · exact h
  · exact mass_lower_full_support b N hb h

/--
For a positive point in an inclusion-minimal b-blocker, removing one copy would
lower every line in its pencil by one. Thus at least one pencil line has mass b.
The premise hminimal is precisely the negation of the possibility of that removal.
-/
theorem minimality_forces_minimum_line (b : Nat) (m : Fin 18 -> Nat)
    (hminimal : not (forall i, b <= m i - 1))
    (hblocking : forall i, b <= m i) : exists i, m i = b := by
  by_contra hnone
  have hstrict : forall i, b < m i := by
    intro i
    have hne : m i != b := by
      intro heq
      exact hnone ⟨i, heq⟩
    omega
  have hremoved : forall i, b <= m i - 1 := by
    intro i
    omega
  exact hminimal hremoved

/--
A minimal subblocker of a blocker of mass 18b+k remains in the same narrow
mass band, provided the elementary lower bound N >= 18b is available.
-/
theorem minimal_subblocker_stays_in_band (b k n : Nat)
    (hk : k <= 9) (hlower : 18 * b <= n) (hupper : n <= 18 * b + k) :
    exists k0, k0 <= 9 /\\ n = 18 * b + k0 := by
  refine ⟨n - 18 * b, ?_, ?_⟩
  · omega
  · omega

/-- The discriminant degree squeeze in the capped weighted-blocker lemma. -/
theorem discriminant_degree_ge_nine (c d r : Nat)
    (hc : 0 < c)
    (hlo : 16 * c <= 17 * c + d - r)
    (hhi : 17 * c + d - r <= 2 * c * (d - 1)) : 9 <= d := by
  have h16 : 16 * c <= 2 * c * (d - 1) := Nat.le_trans hlo hhi
  by_cases hd : 9 <= d
  · exact hd
  have hd8 : d <= 8 := by omega
  have hd1 : d - 1 <= 7 := by omega
  have h14 : 2 * c * (d - 1) <= 14 * c := by
    calc
      2 * c * (d - 1) <= 2 * c * 7 := Nat.mul_le_mul_left (2 * c) hd1
      _ = 14 * c := by omega
  omega

/-- Equality in the degree squeeze forces exactly c+9 distinct roots. -/
theorem degree_nine_root_count (c r : Nat)
    (hc : 0 < c)
    (hlo : 16 * c <= 17 * c + 9 - r)
    (hhi : 17 * c + 9 - r <= 2 * c * 8) :
    r = c + 9 /\\ 17 * c + 9 - r = 16 * c := by
  have heq : 17 * c + 9 - r = 16 * c := by omega
  exact ⟨by omega, heq⟩

/-- The b=2 repeated-point branch contradicts the incidence upper bound. -/
theorem repeated_double_point_impossible (D : Nat) (hD : 2 <= D)
    (h : 778 + 17 * D <= 756) : False := by omega

/-- The b=3,...,7 incidence polynomial is strictly positive. -/
theorem b3_to7_excess_polynomial (b D : Nat) (hb : 3 <= b) (hb7 : b <= 7) :
    17 * b * (18 - b) + 234 - 648 + (17 * b + 9) * D > 0 := by
  interval_cases b <;> omega

#print axioms mass_lower_from_external_pencil
#print axioms mass_lower_full_support
#print axioms mass_lower_external_or_full
#print axioms minimality_forces_minimum_line
#print axioms minimal_subblocker_stays_in_band
#print axioms discriminant_degree_ge_nine
#print axioms degree_nine_root_count
#print axioms repeated_double_point_impossible
#print axioms b3_to7_excess_polynomial
end CappedPairNumericsAgent28

import Std

namespace RegularResidues85

/-- Cross-multiplied ordinary residue sum for a polynomial of degree at most two
at the three simple nodes 0, a, c. -/
theorem ordinary_small_degree (A B C a c : Int) :
    (a-c)*C + c*(A*a*a+B*a+C) - a*(A*c*c+B*c+C) = A*a*c*(a-c) := by
  grind

/-- The signed residue at a half-turn cannot vanish for a monic polynomial
of degree <= 2 nonzero at 0, when the other two nodes are odd. -/
theorem signed_small_degree (A B C a c : Int)
    (hA : A = 0 ∨ A = 1) (ha : a % 2 = 1) (hc : c % 2 = 1)
    (hac : a ≠ c) (hC : C ≠ 0)
    (h : (a-c)*C - c*(A*a*a+B*a+C) + a*(A*c*c+B*c+C) = 0) : False := by
  have h0 := ordinary_small_degree A B C a c
  have hf : (a-c)*(2*C-A*a*c)=0 := by grind
  have he : 2*C=A*a*c := by
    rcases Int.mul_eq_zero.mp hf with h' | h'
    · omega
    · omega
  rcases hA with hA | hA
  · subst A
    omega
  · subst A
    have hp : (a*c)%2 = 1 := by
      rw [Int.mul_emod]
      simp [ha,hc]
    have he' : (2*C)%2 = (a*c)%2 := by grind
    omega

/-- Perturbing by a multiple of a large modulus does not turn a nonzero
small doubled difference into a multiple of that modulus. -/
theorem half_regular_perturbation (m d r : Int)
    (hm : 0 < m) (hd : d ≠ 0) (hlo : -m < 2*d) (hhi : 2*d < m) :
    ¬ m ∣ 2*(d+m*r) := by
  intro h
  have h' : m ∣ 2*d := by
    have hm' : m ∣ m*(2*r) := ⟨2*r,rfl⟩
    have he : 2*(d+m*r)-m*(2*r)=2*d := by grind
    rw [← he]
    exact Int.dvd_sub h hm'
  obtain ⟨q,hq⟩ := h'
  have : q = 0 := by
    by_cases hn : q = 0
    · exact hn
    · have hcases : q ≤ -1 ∨ 1 ≤ q := by omega
      rcases hcases with hh | hh
      · have hmul := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt hm)
        simp at hmul
        omega
      · have hmul := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt hm)
        simp at hmul
        omega
  subst q
  omega

/-- Six indexed occurrences, with lower bounds three on both parts, force
exactly three of each. -/
theorem exact_six_split (regular low : Nat)
    (h : regular + low = 6) (hr : 3 ≤ regular) (hl : 3 ≤ low) :
    regular = 3 ∧ low = 3 := by omega

#print axioms ordinary_small_degree
#print axioms signed_small_degree
#print axioms half_regular_perturbation
#print axioms exact_six_split
end RegularResidues85

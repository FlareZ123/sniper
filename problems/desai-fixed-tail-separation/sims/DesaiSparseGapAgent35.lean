import Std

namespace Agent35SparseGap

-- Clearing the least (set) bit of an odd integer does not create adjacency.
theorem odd_predecessor_disjoint (m : Nat) (hm : m % 2 = 1)
    (hs : m &&& (2*m) = 0) : (m-1) &&& (2*m) = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and, Nat.zero_testBit]
  cases i with
  | zero => simp [Nat.testBit_zero]
  | succ i =>
    have he : (m-1)/2 = m/2 := by omega
    have hb : (m-1).testBit (i+1) = m.testBit (i+1) := by
      rw [Nat.testBit_succ, Nat.testBit_succ, he]
    rw [hb, ← Nat.testBit_and, hs, Nat.zero_testBit]

-- All prefix subtractions up to the low bit preserve disjointness with 2n.
theorem sparse_gap_prefix (m b j : Nat) (hm : m % 2 = 1)
    (hs : m &&& (2*m) = 0) (hj : j ≤ 2^b) :
    ((2^b*m-j) &&& (2^b*(2*m))) = 0 := by
  by_cases hz : j = 0
  · subst j
    simp only [Nat.sub_zero]
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and, Nat.zero_testBit]
    rw [Nat.testBit_two_pow_mul, Nat.testBit_two_pow_mul]
    by_cases hi : b ≤ i
    · simp [hi, ← Nat.testBit_and, hs]
    · simp [hi]
  · have hpos : 0 < m := by omega
    have hsplit : 2^b*m-j = 2^b*(m-1)+(2^b-j) := by
      have hm' : m = (m-1)+1 := by omega
      have he : 2^b*m = 2^b*(m-1)+2^b := by
        calc
          2^b*m = 2^b*((m-1)+1) := congrArg (fun x => 2^b*x) hm'
          _ = 2^b*(m-1)+2^b := by rw [Nat.mul_add, Nat.mul_one]
      omega
    have hsmall : 2^b-j < 2^b := by omega
    rw [hsplit]
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and, Nat.zero_testBit]
    rw [Nat.testBit_two_pow_mul_add _ hsmall, Nat.testBit_two_pow_mul]
    by_cases hi : b ≤ i
    · have hp := odd_predecessor_disjoint m hm hs
      simp [hi, Nat.not_lt_of_ge hi, ← Nat.testBit_and, hp]
    · simp [hi]

-- Uniform scalar margins used in the transformed-degree estimate.
theorem coarse_eight : (47:Nat)*997272 < 48828125 := by decide
theorem coarse_length : (263:Nat)*1994544 < 11*47830853 := by decide
-- (E+3)(1-eta)/(2 eta) - 1 > (9/4)(E+3)(E+2), after clearing.
theorem midpoint_length (E : Nat) (he : 8 ≤ E) :
    (E+3)*(10*E+12) > 9*(E+3)*(E+2)+4 := by
  have h : (E+3)*(E-6) > 4 := by
    have h₁ : 2 ≤ E-6 := by omega
    have h₂ : 11 ≤ E+3 := by omega
    have h₃ : 22 ≤ (E+3)*(E-6) := Nat.mul_le_mul h₂ h₁
    omega
  have h' : (E+3)*(E-6) = (E+3)*E-6*(E+3) := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_comm (E+3) 6]
  rw [h'] at h
  have heq : (E+3)*(10*E+12)+6*(E+3) = 9*(E+3)*(E+2)+(E+3)*E := by grind
  omega

theorem cubic_factor (t : Int) :
    6*t^4-5*t^3-3*t^2+6*t-2 = (t+1)*(2*t-1)*(3*t^2-4*t+2) := by grind

theorem variance_scalar (L : Nat) (hL : 20 ≤ L) : 3*(L+3)^2 ≤ 4*L^2 := by
  have hh : L^2 ≥ 20*L := by
    simpa [Nat.pow_two] using Nat.mul_le_mul_right L hL
  have he : 3*(L+3)^2 = 3*L^2+18*L+27 := by grind
  rw [he]
  omega

theorem fluctuation_scalar : (45:Nat)^2 < 4*512 := by decide
theorem reflection_scalar : (2000:Nat)*3^32 < 4^32 := by decide
theorem epsilon_scalar : (781:Nat)*15 < 2*6000 := by decide
theorem mass_scalar : (324:Nat)*50 < 16303 := by decide
-- Final bound coefficient 171396000/86983897 is strictly below two.
theorem final_scalar : (171396000:Nat) < 2*86983897 := by decide

#print axioms odd_predecessor_disjoint
#print axioms sparse_gap_prefix
#print axioms coarse_eight
#print axioms coarse_length
#print axioms midpoint_length
#print axioms cubic_factor
#print axioms variance_scalar
#print axioms fluctuation_scalar
#print axioms reflection_scalar
#print axioms epsilon_scalar
#print axioms mass_scalar
#print axioms final_scalar

end Agent35SparseGap

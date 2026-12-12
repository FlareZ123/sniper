import Std

namespace NearTight34

-- The three residues c-nr, c-(n-1)r, c-(n-2)r are distinct
-- when 0<r<d and d!=2r.  This version formulates the equivalent
-- no-multiple-in-the-short-interval assertion in integers.
theorem no_small_multiple (r d k : Int)
    (hr : 0 < r) (hd : r < d) (hne : Not (d = 2*r))
    (hk : k*d = 2*r) : False := by
  have hdpos : 0 < d := by omega
  have hkpos : 0 < k := by
    by_cases h : 0 < k
    · exact h
    · have h1 : k <= 0 := by omega
      have := Int.mul_nonpos_of_nonpos_of_nonneg h1 (Int.le_of_lt hdpos)
      omega
  have hklt : k < 2 := by
    by_cases h : k < 2
    · exact h
    · have h1 : 0 <= k-2 := by omega
      have hh := Int.mul_nonneg h1 (Int.le_of_lt hdpos)
      rw [Int.sub_mul] at hh
      omega
  have : k = 1 := by omega
  subst k
  simp at hk
  omega

theorem three_residue_count (D : Nat) (hD : 5 <= D) :
    2*D < (D-1)+(D-1)+(D-2) := by omega

theorem three_residue_count_strong (D : Nat) (hD : 6 <= D) :
    2*D+1 < (D-1)+(D-1)+(D-2) := by omega

-- Every interior low unit contributes an additional exponent at each level.
theorem negative_low_coeff (m j : Int) (_hj : 1 <= j) (hn : j < m) :
    j-m < 0 := by omega

theorem four_terms_from_positive_sum (m : Int) (hm : 3 <= m) :
    1+1-m <= 0 := by omega

theorem positive_fourth_term (m p : Int) (hm : 3 <= m)
    (hp : 0 < 1+1-m+p) : m-1 <= p ∧ 1 < p := by omega

theorem nonbinomial_tight (D n f s : Nat) (hD : 4 <= D) (hn : n=D-2)
    (hs : 4 <= s) (hf : 3*n+s <= f) (ht : f < 3*D-1) :
    s=4 ∧ f=3*n+4 := by omega

theorem binomial_degree_four (n : Nat) (hn : n=2) :
    11 <= 2+3+4+2 ∧ 12 <= (n+3)+(n+2)+(n+1) := by omega

theorem binomial_five_or_more (D n : Nat) (hD : 5 <= D) (hn : n=D-2) :
    5*D-9 = 2+3+4+5+5*(n-3)+2 := by omega

theorem binomial_single_residue_five (D n : Nat) (hD : 6 <= D) (hn : n=D-2) :
    5*D-9 <= (n+3)+(n+2)+(n+1)+n+(n-1) := by omega

theorem strongest_combined (D f : Nat) (hD : 5 <= D) (hf : 5*D-9 <= f) :
    3*D-1 <= f := by omega

-- For the unique near-tight extra exponent, the coefficient at 2t
-- is -m(m-1)/2+(m-1)e.  Use twice this coefficient, avoiding division.
theorem twice_bad_coefficient (m e : Int)
    (hm : 3 <= m) (he : e = 0 ∨ e = 1) :
    -m*(m-1)+2*(m-1)*e < 0 := by
  rcases he with h | h <;> subst e
  · have hh : 0 < m*(m-1) := Int.mul_pos (by omega) (by omega)
    simp [Int.neg_mul]
    omega
  · have hh : 0 < (m-2)*(m-1) := Int.mul_pos (by omega) (by omega)
    calc
      -m*(m-1)+2*(m-1)*1 = -((m-2)*(m-1)) := by grind
      _ < 0 := by omega

-- If the forbidden coefficient at degree d must occupy one of the
-- near-tight allowed exponents, the only possibility is d=r+t.
theorem forced_middle (t r d : Nat) (ht : 0<t) (htr : t<r)
    (hrd : r<d) (hne : Not (d=2*r))
    (h : d=0 ∨ d=2*d ∨ d=r ∨ d=r+t ∨ d=2*r ∨ d=r+d ∨ d=t) :
    d=r+t := by omega

theorem forbidden_double (t r d : Nat) (ht : 0<t) (htr : t<r)
    (_hrd : r<d) (hh : r<2*t) (hd : d=r+t) :
    ¬ (2*t=0 ∨ 2*t=2*d ∨ 2*t=r ∨ 2*t=r+t ∨ 2*t=2*r ∨ 2*t=r+d ∨ 2*t=t) := by omega

#print axioms no_small_multiple
#print axioms negative_low_coeff
#print axioms four_terms_from_positive_sum
#print axioms positive_fourth_term
#print axioms nonbinomial_tight
#print axioms binomial_degree_four
#print axioms binomial_five_or_more
#print axioms binomial_single_residue_five
#print axioms strongest_combined
#print axioms twice_bad_coefficient
#print axioms forced_middle
#print axioms forbidden_double
end NearTight34

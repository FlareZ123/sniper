import Std

namespace EvenBinaryCover24

-- The elementary arithmetic of the quotient-Parseval inequality.
-- M = |G/H|, a = |A|, e = total excess, S = sum of squared quotient excesses.
theorem exclude_20_26 (M S : Int) (hM : 256 ≤ M) (hS : S ≤ 64)
    (hP : 4*(20*M-400) ≤ M*S-64) : False := by
  have hm : 0 ≤ M := by omega
  have h := Int.mul_le_mul_of_nonneg_left hS hm
  omega

theorem excess16_needs88 (M S : Int) (hM : 256 ≤ M)
    (hP : 4*(24*M-576) ≤ M*S-256) : 88 ≤ S := by
  by_cases hn : 88 ≤ S
  · exact hn
  · have hh : S ≤ 87 := by omega
    have h := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ M by omega)
    omega

theorem excess16_unprojected (S : Int) (hS : S ≤ 64)
    (hP : 4*(24*512-576) ≤ 512*S-256) : False := by omega

-- e >= (k-1) + choose(k,2), after clearing denominators.
theorem multiplicity_at_most_five (k : Int) (he : (k-1)*(k+2) ≤ 32) : k ≤ 5 := by
  by_cases hn : k ≤ 5
  · exact hn
  · have hk : 6 ≤ k := by omega
    have hh := Int.mul_nonneg (show 0 ≤ k-6 by omega) (show 0 ≤ k+7 by omega)
    have heq : (k-6)*(k+7) = (k-1)*(k+2)-40 := by grind
    omega

theorem multiplicity_at_most_three (k : Int) (he : (k-1)*(k+2) ≤ 16) : k ≤ 3 := by
  by_cases hn : k ≤ 3
  · exact hn
  · have hk : 4 ≤ k := by omega
    have hh := Int.mul_nonneg (show 0 ≤ k-4 by omega) (show 0 ≤ k+5 by omega)
    have heq : (k-4)*(k+5) = (k-1)*(k+2)-18 := by grind
    omega

-- If a fivefold representation has a parallelogram, the base excess 14
-- is increased by at least three. In the Sidon case only two extra units remain.
theorem fivefold_no_parallelogram (extra : Nat) (he : 14+extra ≤ 16) : extra ≤ 2 := by omega

theorem high_peak_projection (x S : Nat) (hx : 4 ≤ x) (hx' : x ≤ 7)
    (hS : S ≤ x*x + 4*(16-x)) : S ≤ 85 := by
  have hh : x=4 ∨ x=5 ∨ x=6 ∨ x=7 := by omega
  rcases hh with h|h|h|h <;> subst x <;> omega

-- For projected excess e=16, entries <=6. Sum of squares >=88 is
-- possible only for the partition 6+6+4 (zero entries ignored).
theorem cap6_partition (n1 n2 n3 n4 n5 n6 : Nat)
    (hs : n1+2*n2+3*n3+4*n4+5*n5+6*n6=16)
    (hq : 88 ≤ n1+4*n2+9*n3+16*n4+25*n5+36*n6) :
    n1=0 ∧ n2=0 ∧ n3=0 ∧ n4=1 ∧ n5=0 ∧ n6=2 := by
  have h6 : n6=2 := by omega
  subst n6
  have h5 : n5=0 := by omega
  have h4 : n4=1 := by omega
  omega

-- All possible Walsh values of a distribution supported at three points
-- with masses 6, 6, 4 are nonzero, even without imposing character relations.
theorem partition_nonzero_walsh (x y z : Int)
    (hx : x=1 ∨ x= -1) (hy : y=1 ∨ y= -1) (hz : z=1 ∨ z= -1) :
    6*x+6*y+4*z ≠ 0 := by
  rcases hx with h|h <;> rcases hy with j|j <;> rcases hz with k|k <;> subst x <;> subst y <;> subst z <;> omega

-- Equality in the quotient-Parseval chain forces every nontrivial B
-- coefficient to have squared magnitude 4 when all E coefficients are nonzero.
-- The resulting B Parseval total is too small for 22 points in the projection.
theorem B_parseval_contradiction (Q : Nat) (hQ : 22 ≤ Q)
    (hP : 256*Q = 22*22 + 255*4) : False := by omega

-- Literal total-size cases at order 512 for even factors.
theorem size46_even_cases (a b : Nat) (hle : a ≤ b) (hs : a+b=46)
    (ha : a%2=0) (hb : b%2=0) (hp : 512 ≤ a*b) :
    (a=20 ∧ b=26) ∨ (a=22 ∧ b=24) := by
  have hA : a ≤ 23 := by omega
  have hcases : a=0 ∨ a=2 ∨ a=4 ∨ a=6 ∨ a=8 ∨ a=10 ∨ a=12 ∨ a=14 ∨ a=16 ∨ a=18 ∨ a=20 ∨ a=22 := by omega
  rcases hcases with h|h|h|h|h|h|h|h|h|h|h|h <;> subst a <;> omega

#print axioms exclude_20_26
#print axioms excess16_needs88
#print axioms excess16_unprojected
#print axioms multiplicity_at_most_five
#print axioms multiplicity_at_most_three
#print axioms fivefold_no_parallelogram
#print axioms high_peak_projection
#print axioms cap6_partition
#print axioms partition_nonzero_walsh
#print axioms B_parseval_contradiction
#print axioms size46_even_cases

end EvenBinaryCover24

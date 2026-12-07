import Std
namespace BivariateStability99

-- A residue representation of 1 by p positive and q negative interior
-- exponents has signed value s and a correction by a multiple z of d.
-- The bounds on s from the interior exponents imply -p ≤ z ≤ q.
theorem endpoint_correction (d p q s z : Int) (hd : 1 < d)
    (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hs : -q*(d-1) ≤ s ∧ s ≤ p*(d-1))
    (he : s+z*d=1) : -p ≤ z ∧ z ≤ q := by
  constructor
  · by_cases h : -p ≤ z
    · exact h
    · have hz : z ≤ -p-1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hz (show 0 ≤ d by omega)
      rw [Int.sub_mul, Int.neg_mul, Int.one_mul] at hm
      have hu := hs.2
      rw [Int.mul_sub, Int.mul_one] at hu
      omega
  · by_cases h : z ≤ q
    · exact h
    · have hz : q+1 ≤ z := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hz (show 0 ≤ d by omega)
      rw [Int.add_mul, Int.one_mul] at hm
      have hl := hs.1
      rw [Int.mul_sub, Int.mul_one, Int.neg_mul] at hl
      omega

-- After balancing lengths with zero exponent endpoints, a relation lifted
-- from a residue word of length p+q uses no more than p+q factors per side.
theorem balance_count (p q z : Int) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hz : -p ≤ z ∧ z ≤ q) :
    max (p+max z 0) (q+max (-z) 0) ≤ p+q := by omega

-- Repeated sumset expansion of size at least 3, while both ±1 remain
-- excluded, forces the short-word length at most floor(d/3).
theorem triple_growth_bound (d ell B : Nat) (he : 1 ≤ ell)
    (hB : 1+3*(ell-1) ≤ B) (hcap : B+2 ≤ d) : 3*ell ≤ d := by omega

theorem double_growth_bound (d ell B : Nat) (he : 1 ≤ ell)
    (hB : 1+2*(ell-1) ≤ B) (hcap : B+2 ≤ d) : 2*ell+1 ≤ d := by omega

-- The three-generator unit relation forces the mixed count difference to
-- be a nonzero inverse residue, whose absolute minimum is s.
theorem mixed_difference_lower (k a b s : Int) (ha : 0 ≤ a ∧ a ≤ k)
    (hb : 0 ≤ b ∧ b ≤ k) (h : s ≤ a-b ∨ a-b ≤ -s) : s ≤ k := by omega

-- If both a and d-a are allowed, a positive inverse t with t*a=h*d+1
-- can be split into t-h copies of a and h copies of d-a.  Their lengths
-- are strictly below t whenever t≥2 and 0<h<t.
theorem complementary_shortening (t h : Nat) (hh : 1 ≤ h) (ht : h<t) :
    max (t-h) h < t := by omega

theorem proper_divisor_nonextremal (D L f : Nat) (hL : 2*L ≤ D)
    (hf : D/2-2 ≤ f) (hD : 10 ≤ D) : max 1 (L/2) < f := by omega

theorem even_nonunit_middle (m t : Nat) (hm : m%2=1)
    (ht : t=m-1 ∨ t=m+1) : t%2=0 := by omega

#print axioms endpoint_correction
#print axioms balance_count
#print axioms triple_growth_bound
#print axioms double_growth_bound
#print axioms mixed_difference_lower
#print axioms complementary_shortening
#print axioms proper_divisor_nonextremal
#print axioms even_nonunit_middle
end BivariateStability99

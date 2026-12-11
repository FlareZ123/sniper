import Std
namespace MoorePrime55

-- The strict negative interval between 1-p and 0 contains no number
-- congruent to either of the two allowed residues 0 and 1 modulo p.
theorem no_small_negative_mod (p u : Int) (_hp : 1 < p)
    (hl : 1-p < u) (hh : u < 0)
    (hm : u % p = 0 ∨ u % p = 1) : False := by
  have hnon : 0 ≤ u+p := by omega
  have hlt : u+p < p := by omega
  have h := Int.emod_eq_of_lt hnon hlt
  have h' : (u+p)%p = u%p := by simp
  omega

-- If no opposite pair is entirely integral and the center (when present)
-- is nonintegral, the number q of quadratic factors satisfies d <= 4q.
theorem quadratic_count (d q : Nat)
    (h : (d+1)/2 ≤ 2*q) : d ≤ 4*q := by omega

-- Algebraic trace form, including the harmless m<=16 upper bound.
theorem trace_class (p j m e : Nat) (hp : 50 < p)
    (he : e ≤ 1) (hj : 0 < j) (h : j+e = m*p)
    (hb : j < 16*(p-1)) : 1 ≤ m ∧ m ≤ 16 := by
  constructor
  · by_cases hz : m = 0
    · simp [hz] at h
      omega
    · omega
  · by_cases hm : 17 ≤ m
    · have hprod := Nat.mul_le_mul_right p hm
      omega
    · omega

-- The modular first-order cancellation used in the unit-t branch.
-- Over a field the same cancellation holds for every nonzero m.
theorem cancel_trace (H ell m : Int) (hm : m ≠ 0)
    (h : H*m = (-2*ell)*m) : H = -2*ell := by
  exact Int.eq_of_mul_eq_mul_right hm h

end MoorePrime55
#print axioms MoorePrime55.no_small_negative_mod
#print axioms MoorePrime55.quadratic_count
#print axioms MoorePrime55.trace_class
#print axioms MoorePrime55.cancel_trace

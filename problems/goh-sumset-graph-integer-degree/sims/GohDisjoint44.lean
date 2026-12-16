import Std
import Lean

namespace GohDisjoint44

-- At a difference in B-B, component disjointness forces e=f=0.
-- At a difference in C-C with r>g the row-deficit bound does the same.
theorem high_self_difference_zero (r e f g : Nat)
    (hr : g < r) (he : 0 < e → r + f ≤ g)
    (hf : 0 < f → r + e ≤ g) : e = 0 ∧ f = 0 := by
  omega

-- At every other difference, truncated mixed multiplicities sum to
-- at most max(k,2g); both directions can be nonzero only below g.
theorem mixed_pointwise (r e f g k : Nat)
    (he : 0 < e → r + f ≤ g)
    (hf : 0 < f → r + e ≤ g) :
    min k e + min k f ≤ max k (2*g) := by
  by_cases ee : e = 0
  · simp [ee]; omega
  by_cases ff : f = 0
  · simp [ff]; omega
  have h1 := he (by omega)
  have h2 := hf (by omega)
  omega

theorem parity_mass (b0 b1 : Nat) :
    3*(b0+b1) ≤ 2*(2*max b0 b1+b0) := by
  omega

-- Integer polynomial identity behind the special index-two exclusion.
theorem index_two_identity (s q : Int) :
    (34*s-23*q)^2 + 15*q^2 = 68*(17*s^2-23*s*q+8*q^2) := by
  grind

theorem index_two_positive (s q : Int) (hq : 0 < q) :
    0 < 17*s^2-23*s*q+8*q^2 := by
  have h := index_two_identity s q
  have h1 : 0 ≤ (34*s-23*q)^2 := by exact Int.pow_nonneg_of_even (by decide)
  have h2 : 0 < q^2 := by rw [Int.pow_succ, Int.pow_one]; exact Int.mul_pos hq hq
  omega

end GohDisjoint44
#print axioms GohDisjoint44.high_self_difference_zero
#print axioms GohDisjoint44.mixed_pointwise
#print axioms GohDisjoint44.parity_mass
#print axioms GohDisjoint44.index_two_identity
#print axioms GohDisjoint44.index_two_positive

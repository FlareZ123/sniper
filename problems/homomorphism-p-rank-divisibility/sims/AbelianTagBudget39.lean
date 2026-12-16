import Std

namespace AbelianTagBudget39

-- The centralizer contains the commuting elementary groups W and A.
-- The source epimorphism count pays for their surplus intersection loss.
theorem surplus_budget (a rc w w' j extra basisExtra : Nat)
    (hprod : w+j≤rc+w') (ha : rc+extra≤a) (hb : basisExtra≤extra) :
    j+basisExtra+w≤a+w' := by omega

theorem effective_weight (c binom a w w' j basisExtra : Nat)
    (hc : binom≤c) (hwp : w'≤w)
    (hcost : j+basisExtra+w≤a+w') :
    c-binom+j+basisExtra ≤ c-binom+a-(w-w') := by omega

-- The label budget directly yields the one-unit orbit bound.
theorem lower_orbit (r L delta w' b beff v m : Nat)
    (hd : delta+m≤L) (hlabel : w'≤m+v+1)
    (hweight : b≤beff) :
    r+b ≤ (r+beff+v+L+1)-(w'+delta) := by omega

-- The affine orbit equality can hold at the global lower endpoint only
-- if the effective weight is a minimizing basis weight.
theorem minimizing_basis (b bI beff : Nat)
    (hmin : b≤bI) (hcost : bI≤beff) (heq : beff≤b) : bI=b := by omega

-- A smaller residue cannot realize an equality orbit with the sharp
-- radical bound, independent of the original source's tag multiplicity.
theorem residue_exclusion (s n Q v D : Nat)
    (hres : s+Q<n) (hbudget : n*(v+1)≤D+s)
    (hbound : D≤n*v+Q) : False := by
  rw [Nat.mul_add, Nat.mul_one] at hbudget
  omega

-- Concrete repeated-prime witness criterion: at height 1/2, type A has
-- weight 2 at both heights and type B weights 8 and 26.  The normalized
-- two-type assignment sum is odd; an independent third type of weight 6
-- gives the same conclusion after normalizing by 2^3.
theorem repeated_prime_witness : (((2*26+8*2)*6)/8 : Nat)%2 = 1 := by decide

theorem repeated_prime_symmetric_failure : (6*(2^3)/8 : Nat)%2 = 0 := by decide

#print axioms surplus_budget
#print axioms effective_weight
#print axioms lower_orbit
#print axioms minimizing_basis
#print axioms residue_exclusion
#print axioms repeated_prime_witness
#print axioms repeated_prime_symmetric_failure
end AbelianTagBudget39

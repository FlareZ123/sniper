import Std

namespace SaturatedWalk43

/-- Integer digits with half-capacity bounds add inside the original capacity. -/
theorem half_capacity_add (M q m : Int) (hM : 0 ≤ M)
    (hq : -M ≤ 2*q ∧ 2*q ≤ M) (hm : -M ≤ 2*m ∧ 2*m ≤ M) :
    -M ≤ q+m ∧ q+m ≤ M := by omega

/-- Half of any integer capacity at least two retains one third of it. -/
theorem half_retains_third (M : Nat) (hM : 2 ≤ M) :
    M ≤ 3*(M/2) := by omega

/-- A reserve chosen as a maximum dominates all its compact-lift digits. -/
theorem reserve_slack (A N q m : Int) (hA : 0 ≤ A)
    (hN : 2*A ≤ N) (hm : -A ≤ m ∧ m ≤ A)
    (hq : -N ≤ 2*q ∧ 2*q ≤ N) : -N ≤ q+m ∧ q+m ≤ N := by omega

/-- Bounded consecutive partial sums give twice that bound on increments. -/
theorem partial_increment (x y e : Rat) (he : 0 ≤ e)
    (hx : -e ≤ x ∧ x ≤ e) (hy : -e ≤ y ∧ y ≤ e) :
    -(2*e) ≤ y-x ∧ y-x ≤ 2*e := by
  constructor <;> grind

/-- Uniform physical slack implies genuine integer-digit slack. -/
theorem physical_slack (v e C : Rat) (M m : Int)
    (hv : 0 < v) (he : 0 ≤ e) (hM : 0 ≤ M)
    (hC : C ≤ (M : Rat)*v) (hsmall : 4*e ≤ C)
    (hm : -(2*e) ≤ (m : Rat)*v ∧ (m : Rat)*v ≤ 2*e) :
    -M ≤ 2*m ∧ 2*m ≤ M := by
  have hpos : 0 < v := hv
  have h1 : (2*(m : Rat))*v ≤ (M : Rat)*v := by grind
  have h2 : (-(M : Rat))*v ≤ (2*(m : Rat))*v := by grind
  have h3 : 2*(m : Rat) ≤ (M : Rat) := Rat.le_of_mul_le_mul_right h1 hpos
  have h4 : -(M : Rat) ≤ 2*(m : Rat) := Rat.le_of_mul_le_mul_right h2 hpos
  exact ⟨by exact_mod_cast h4, by exact_mod_cast h3⟩

/-- The parity baseline plus a doubled free digit always admits one selector
    per pair, even for an odd number of pairs. -/
theorem one_per_pair_digit (M p q : Int) (hM : 1 ≤ M)
    (hp : -1 ≤ p ∧ p ≤ 1) (hpar : p%2 = M%2)
    (hq : -(M-1) ≤ 2*q ∧ 2*q ≤ M-1) :
    -(M) ≤ p+2*q ∧ p+2*q ≤ M ∧ (p+2*q)%2 = M%2 := by omega

/-- A permissible parity digit is exactly a difference of nonnegative plus
    and minus counts whose total is the number of pairs. -/
theorem parity_counts (M m : Int) (hM : 0 ≤ M)
    (hm : -M ≤ m ∧ m ≤ M) (hp : m%2 = M%2) :
    ∃ P N : Int, 0 ≤ P ∧ 0 ≤ N ∧ P+N=M ∧ P-N=m := by
  refine ⟨(M+m)/2, (M-m)/2, ?_⟩
  omega

/-- Exact opposite pairs permit all digits between minus and plus capacity. -/
theorem opposite_pair_counts (M m : Int) (hM : 0 ≤ M)
    (hm : -M ≤ m ∧ m ≤ M) :
    ∃ P N : Int, 0 ≤ P ∧ P ≤ M ∧ 0 ≤ N ∧ N ≤ M ∧ P-N=m := by
  by_cases h : 0 ≤ m
  · exact ⟨m, 0, by omega⟩
  · exact ⟨0, -m, by omega⟩

/-- A finite sign flip changes a term's signed endpoint by exactly twice
    its negative old value; other terms may be kept fixed. -/
theorem sign_flip_delta (P a s : Rat) (hs : s=1 ∨ s= -1) :
    P+(-s)*a = (P+s*a)-2*s*a := by
  rcases hs with h | h <;> grind

#print axioms half_capacity_add
#print axioms half_retains_third
#print axioms reserve_slack
#print axioms partial_increment
#print axioms physical_slack
#print axioms one_per_pair_digit
#print axioms parity_counts
#print axioms opposite_pair_counts
#print axioms sign_flip_delta

end SaturatedWalk43

import Std

namespace Anchored107

-- All symbolic identities have integral coefficients, hence specialize to any field.
theorem triangle (a b c : Int) : a - b = (a - c) + (c - b) := by omega
theorem garnir (a b c d : Int) :
    (a-b)*(c-d) = (a-c)*(b-d) - (a-d)*(b-c) := by grind

-- A path of L edges alternately colored A=0, X=1 has equal colors
-- at its endpoints exactly when L is odd. The following scalar checks
-- encode the parity decisions in the path reroutings.
theorem odd_prefix (l : Nat) (hl : 2 <= l) (he : l % 2 = 0) :
    (l-1)%2 = 1 := by omega

theorem remove_first_bad (l a : Nat) (hl : 1 <= l)
    (ha : a <= 1) (hbad : l%2 = a) :
    (l-1)%2 = (1+a)%2 := by omega

theorem paired_buffer_case (l a c : Nat)
    (ha : a <= 1) (hc : c <= 1) (hbad : l%2 = a) :
    (l%2 = (1+a+c)%2) ↔ c = 1 := by omega

theorem x_to_a_restore (l : Nat) (he : l%2 = 0) (hl : 2 <= l) :
    ((l-1)+1)%2 = 0 ∧ 1%2 = 1 := by omega

theorem dummy_capacity (s t r : Nat) (ht : t < s)
    (hr : t <= r) (hrs : r <= s) :
    s-r <= s-t ∧ 1 <= s-t := by omega

#print axioms triangle
#print axioms garnir
#print axioms odd_prefix
#print axioms remove_first_bad
#print axioms paired_buffer_case
#print axioms x_to_a_restore
#print axioms dummy_capacity
end Anchored107

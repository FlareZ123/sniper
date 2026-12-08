import Std

namespace MultiForkLeadingTerm57

/-- The first L path denominators for a one-source substitution are units;
the last one has exponent -(2k+L). -/
theorem first_and_second_path_exponents (k L M R i : Nat)
    (hM : M = 2*k+L+1) (hR : M ≤ R) (hi : i < L) :
    0 < R - 2*k - i /\ 0 < R + 1 - 2*k - L := by omega

theorem j2_minus_j1_valuation (k L M R : Nat)
    (hM : M = 2*k+L+1) :
    (2*k+2*R-2) - (R+4*k+L-1) = R-M := by omega

theorem j0_minus_j1_valuation (D k L R : Nat) :
    (D+4*k+L+R+1) - (R+4*k+L-1) = D+2 := by omega

#print axioms first_and_second_path_exponents
#print axioms j2_minus_j1_valuation
#print axioms j0_minus_j1_valuation
end MultiForkLeadingTerm57

import Std

namespace Agent62

/-- A consecutive interval of g labels reaches every class modulo g. -/
theorem consecutiveResidues (a g r : Nat) (hg : 0 < g) (hr : r < g) :
    ∃ j, j < g ∧ (a + j) % g = r := by
  have ha := Nat.mod_lt a hg
  by_cases h : a % g ≤ r
  · refine ⟨r - a % g, by omega, ?_⟩
    rw [← Nat.mod_add_mod]
    have he : a % g + (r - a % g) = r := by omega
    rw [he, Nat.mod_eq_of_lt hr]
  · refine ⟨g + r - a % g, by omega, ?_⟩
    rw [← Nat.mod_add_mod]
    have he : a % g + (g + r - a % g) = g + r := by omega
    rw [he, Nat.add_comm, Nat.add_mod, Nat.mod_self, Nat.add_zero,
      Nat.mod_eq_of_lt hr, Nat.mod_eq_of_lt hr]

/-- Two distinct tied maximal types give one of the two product bounds
at 9/10; the padding contribution for s>=2 is at most (9/10)^2. -/
theorem mixedRootNineTenths :
    (2*9^3-10^3)*(9^6+9^2*10^4-10^6)+9^2*10^7 < (10:Nat)^9 ∧
    (2*9^3-10^3)*(2*9^4-10^4)+9^2*10^5 < (10:Nat)^7 := by decide

/-- All s>=4 with n<=2s-1 reduce to this worst-endpoint inequality.
All rational comparisons in this file are cross-multiplied over Nat. -/
theorem oddOrderDiskEndpoint :
    65*28*10^4 < (4096:Nat)*3*(10^4-9^4) := by decide

/-- The s=3, n<=4 case uses beta=9/10. -/
theorem paddingThreeSmall :
    9*28*10^3 < (8:Nat)^3*3*(10^3-9^3) := by decide

/-- The last s=3, n=5 case has K>=32 and beta=93/100. -/
theorem paddingThreeFive :
    (93:Nat)^32+93^3*100^29 < 100^32 ∧
    17*7^3*28*100^3 < (80:Nat)^3*3*(100^3-93^3) := by decide

/-- Distinct block orders are at least 6 and 8 in the minimal mixed case;
if every copy is at least 6 and two additional vertices occur, n=5 gives 32. -/
theorem mixedOrderFive (K n : Nat) (h : 6*n+2 ≤ K) (hn : n=5) : 32 ≤ K := by omega

/-- The consecutive labels for the negative ray at -1 when E is even
and the multiplicity is two are E/2-1 and E/2. -/
theorem negativeRayTwoLabels (k : Nat) (hk : k>0) :
    2*(k-1)+1 = 2*k-1 ∧ 2*k+1 = 2*k+1 ∧
    (k-1)%2 ≠ k%2 := by omega

#print axioms consecutiveResidues
#print axioms mixedRootNineTenths
#print axioms oddOrderDiskEndpoint
#print axioms paddingThreeSmall
#print axioms paddingThreeFive
#print axioms mixedOrderFive
#print axioms negativeRayTwoLabels
end Agent62

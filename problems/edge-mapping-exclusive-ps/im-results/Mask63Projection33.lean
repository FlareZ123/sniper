import Std

namespace Mask63Projection33

-- A saturated vertex with two internal contributions to the two clean rows
-- and a third special row would need three distinct image targets.
theorem no_three_targets (B C D : Nat) (hBC : B ≠ C) (hBD : B ≠ D)
    (hCD : C ≠ D) (x y : Nat) :
    ¬ ((B = x ∨ B = y) ∧ (C = x ∨ C = y) ∧ (D = x ∨ D = y)) := by
  intro h
  rcases h with ⟨hb, hc, hd⟩
  rcases hb with hb | hb <;> rcases hc with hc | hc <;> rcases hd with hd | hd <;> simp_all

-- Each A,B,C,D needs two unmatched tags; 16 residual occurrences, one
-- mutually residual pair, hence 28 tags total. All represented saturated
-- vertices require >=2, and odd ones >=4. Every odd vertex is represented.
theorem projection (nSat nOddSat nOddSites siteU satU : Nat)
    (hSite : 8 ≤ siteU) (hTotal : siteU + satU = 28)
    (hSat : 2 * nSat + 2 * nOddSat ≤ satU)
    (hOdd : 6 ≤ nOddSat + nOddSites) (hFour : nOddSites ≤ 4) :
    nSat + 4 ≤ 12 := by omega

theorem saturated_budget (nSat nOddSat siteU satU : Nat)
    (hSite : 8 ≤ siteU) (hTotal : siteU + satU = 28)
    (hSat : 2 * nSat + 2 * nOddSat ≤ satU) : nSat + nOddSat ≤ 10 := by omega

theorem odd_saturated_budget (nSat nOddSat : Nat)
    (hSat : nSat + nOddSat ≤ 10) (hSub : nOddSat ≤ nSat) : nOddSat ≤ 5 := by omega

theorem clean_mark_excludes_five (nSat nOddSat siteU satU : Nat)
    (hSite : 8 ≤ siteU) (hTotal : siteU + satU = 28)
    (hSat : 2*nSat+2*nOddSat ≤ satU) (hSub : nOddSat ≤ nSat)
    (hMark : nOddSat = nSat → 4*nOddSat + 4 ≤ satU) : nOddSat ≤ 4 := by
  by_cases h : nOddSat ≤ 4
  · exact h
  · have heq : nOddSat = nSat := by omega
    have := hMark heq
    omega

#print axioms no_three_targets
#print axioms projection
#print axioms saturated_budget
#print axioms odd_saturated_budget
#print axioms clean_mark_excludes_five
end Mask63Projection33

import Std

/-
  Arithmetic consequences of the q=4 all-cycle site-hole classification.
  The graph-theoretic classification and incidence-count identities are
  stated as hypotheses in the accompanying research note.
-/

namespace SiteIncidenceBound138

/-- With one mutual pair, a zero-path mutual endpoint costs two extra
    asymmetric incidences. If E<=5, at least two of the four sites have paths. -/
theorem one_mutual_pair_forces_two_path_sites
    (pathSites zeroMutualSites E : Nat)
    (hpathBound : pathSites <= 4)
    (hincidence : 6 + zeroMutualSites <= pathSites + E)
    (hzeroSupport : 2 <= pathSites + zeroMutualSites)
    (hSparse : E <= 5) :
    2 <= pathSites := by
  omega

/-- With two mutual pairs, at least three sites have paths in an e<=5 mask. -/
theorem two_mutual_pairs_force_three_path_sites
    (pathSites zeroMutualSites E : Nat)
    (hpathBound : pathSites <= 4)
    (hincidence : 8 + zeroMutualSites <= pathSites + E)
    (hzeroSupport : 3 <= pathSites + zeroMutualSites)
    (hSparse : E <= 5) :
    3 <= pathSites := by
  omega

/-- With no mutual pairs, if every site has zero paths then E is even and
    at least four. Thus for E<=5 and E!=4, some site has a path. -/
theorem no_mutual_sparse_path_site
    (pathSites E : Nat)
    (hpathBound : pathSites <= 4)
    (hSparse : E <= 5)
    (hallZero : pathSites = 0 -> E % 2 = 0 /\ 4 <= E)
    (hnotFour : E ≠ 4) :
    1 <= pathSites := by
  by_contra h
  have hz : pathSites = 0 := by omega
  obtain ⟨heven, hmin⟩ := hallZero hz
  omega

/-- The incidence lower bound for one mutual pair forces at least four
    unmatched tags in total. -/
theorem one_mutual_pair_tag_bound
    (pathSites zeroMutualSites E siteTags : Nat)
    (hpathBound : pathSites <= 4)
    (hincidence : 6 + zeroMutualSites <= pathSites + E)
    (hzeroSupport : 2 <= pathSites + zeroMutualSites)
    (hSparse : E <= 5)
    (hpathTags : 2 * pathSites <= siteTags) :
    4 <= siteTags := by
  have hp := one_mutual_pair_forces_two_path_sites pathSites zeroMutualSites E hpathBound hincidence hzeroSupport hSparse
  omega

/-- The incidence lower bound for two mutual pairs forces at least six
    unmatched tags in total. -/
theorem two_mutual_pairs_tag_bound
    (pathSites zeroMutualSites E siteTags : Nat)
    (hpathBound : pathSites <= 4)
    (hincidence : 8 + zeroMutualSites <= pathSites + E)
    (hzeroSupport : 3 <= pathSites + zeroMutualSites)
    (hSparse : E <= 5)
    (hpathTags : 2 * pathSites <= siteTags) :
    6 <= siteTags := by
  have hp := two_mutual_pairs_force_three_path_sites pathSites zeroMutualSites E hpathBound hincidence hzeroSupport hSparse
  omega

/-- With no mutual pairs and E!=4, the all-zero-path case is impossible,
    forcing at least two unmatched tags. -/
theorem no_mutual_tag_bound
    (pathSites E siteTags : Nat)
    (hpathBound : pathSites <= 4)
    (hSparse : E <= 5)
    (hallZero : pathSites = 0 -> E % 2 = 0 /\ 4 <= E)
    (hnotFour : E ≠ 4)
    (hpathTags : 2 * pathSites <= siteTags) :
    2 <= siteTags := by
  have hp := no_mutual_sparse_path_site pathSites E hpathBound hSparse hallZero hnotFour
  omega

/-- In the no-mutual case, a zero-path configuration has E=4. -/
theorem no_mutual_zero_path_forces_E_four
    (pathSites E : Nat)
    (hzero : pathSites = 0)
    (hSparse : E <= 5)
    (hallZero : pathSites = 0 -> E % 2 = 0 /\ 4 <= E) :
    E = 4 := by
  obtain ⟨heven, hmin⟩ := hallZero hzero
  omega

/-- At most two mutual pairs can occur in an E<=5 site mask. -/
theorem at_most_two_mutual_pairs
    (B E : Nat)
    (hSparse : E <= 5)
    (hMutualIncidences : 2 * B <= E) :
    B <= 2 := by
  omega

/-- In the no-mutual case, every nonexceptional configuration has at least
    two unmatched tags. The only exception is P=0,E=4. -/
theorem no_mutual_tag_bound
    (pathSites E siteTags : Nat)
    (hSparse : E <= 5)
    (hallZero : pathSites = 0 -> E % 2 = 0 /\ 4 <= E)
    (hNonexceptional : pathSites ≠ 0 ∨ E ≠ 4)
    (hpathTags : 2 * pathSites <= siteTags) :
    2 <= siteTags := by
  by_cases hp : pathSites = 0
  · have heq := no_mutual_zero_path_forces_E_four pathSites E hp hSparse hallZero
    rcases hNonexceptional with hP | hE
    · exact False.elim (hP hp)
    · exact False.elim (hE heq)
  · have hpPos : 1 <= pathSites := by omega
    omega

/-- Four-unit projection with one or more mutual pairs. -/
theorem projection_from_four_tags
    (N oddSites siteTags : Nat)
    (hprojection : 2 * N + siteTags <= 28 + 2 * oddSites)
    (hsiteBudget : 4 <= siteTags)
    (hbase : N <= 14) :
    N <= min 14 (12 + oddSites) := by
  omega

theorem projection_from_six_tags
    (N oddSites siteTags : Nat)
    (hprojection : 2 * N + siteTags <= 28 + 2 * oddSites)
    (hsiteBudget : 6 <= siteTags)
    (hbase : N <= 14) :
    N <= min 14 (11 + oddSites) := by
  omega

theorem projection_from_two_tags
    (N oddSites siteTags : Nat)
    (hprojection : 2 * N + siteTags <= 28 + 2 * oddSites)
    (hsiteBudget : 2 <= siteTags)
    (hbase : N <= 14) :
    N <= min 14 (13 + oddSites) := by
  omega

end SiteIncidenceBound138

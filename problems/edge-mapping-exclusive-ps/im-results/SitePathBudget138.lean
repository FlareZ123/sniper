import Std

/-
  Arithmetic certificate for the paired-path budget strengthening in the
  K=4 exclusive-star frontier. The graph-theoretic source/path lemmas are
  stated as hypotheses; this file checks their arithmetic consequences and
  does not claim to formalize the graph bridges.
-/

namespace SitePathBudget138

/-- Local unit-site ledger: good = 4 - mutualHoles; ordinary transports
    are sinks, clique-row sinks are bounded by path components, each path
    contributes two unmatched tags, and anomalies consume external slots. -/
theorem unit_site_local_budget
    (mutualHoles good transported anomalous sinks paths tags external : Nat)
    (hgood : good + mutualHoles = 4)
    (hpartition : good = transported + anomalous + sinks)
    (htransport : transported <= sinks)
    (hsinks : sinks <= paths)
    (htags : tags = 2 * paths)
    (hanomalous : anomalous <= external) :
    4 <= tags + external + mutualHoles := by
  omega

/-- With at most one mutual hole and at most two external slots, the local
    budget forces a positive even tag count. -/
theorem unit_site_path_nonzero
    (mutualHoles tags external : Nat)
    (hmutual : mutualHoles <= 1)
    (hexternal : external <= 2)
    (hbudget : 4 <= tags + external + mutualHoles)
    (heven : tags % 2 = 0) :
    2 <= tags := by
  omega

/-- If all good residual sources lie on cycles, there are no sinks. Three or
    more good sources cannot all be anomalous when the row has only two
    external slots and no ordinary transport source can be a cycle vertex. -/
theorem no_zero_path_with_three_good_sources
    (good transported anomalous sinks : Nat)
    (hgood : 3 <= good)
    (hpartition : good = transported + anomalous + sinks)
    (htransport : transported <= sinks)
    (hnoPaths : sinks = 0)
    (hanomalous : anomalous <= 2) :
    False := by
  omega

/-- Every positive even unmatched-tag count is at least two. -/
theorem positive_even_tags (tags : Nat)
    (hpositive : 0 < tags) (heven : tags % 2 = 0) :
    2 <= tags := by
  omega

/-- Four-unit projection: A127's slot bound plus at least two unmatched tags
    at each of the four unit sites. -/
theorem four_unit_projection_bound
    (N oddSites siteTags : Nat)
    (hprojection : 2 * N + siteTags <= 28 + 2 * oddSites)
    (hsiteBudget : 8 <= siteTags)
    (hbase : N <= 14) :
    N <= min 14 (10 + oddSites) := by
  omega

/-- Mixed (1,1,2) projection: the two unit sites contribute at least four
    unmatched tags; if the q8 site is odd, A127 contributes two more. -/
theorem mixed_projection_bound
    (N oddSites siteTags : Nat)
    (hprojection : 2 * N + siteTags <= 26 + 2 * oddSites)
    (hsiteBudget : 4 <= siteTags)
    (hbase : N <= 13) :
    N <= min 13 (11 + oddSites) := by
  omega

theorem mixed_projection_bound_q8_odd
    (N oddSites siteTags : Nat)
    (hprojection : 2 * N + siteTags <= 26 + 2 * oddSites)
    (hsiteBudget : 6 <= siteTags)
    (hbase : N <= 13) :
    N <= min 13 (10 + oddSites) := by
  omega

end SitePathBudget138

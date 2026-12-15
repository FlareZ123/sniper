import Std

namespace Ripa

/-- High-run capacity plus isolated low links gives the global bound. -/
theorem capacity_from_runs (m h l r c : Nat)
    (hm : m = h + l) (hr : r ≤ l + 1)
    (hc : c ≤ 3*h + r + 2*l) : c ≤ 3*m + 1 := by
  omega

/-- The nonnegative slack terms of a saturated 21-link covering vanish. -/
theorem equality_deficits (a b c d : Nat) (h : a+b+c+d = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by omega

/-- The 22-link covering has exactly three units of structural slack. -/
theorem deficit_22 (a b c d : Nat) (h : 64 + (a+b+c+d) = 3*22+1) :
    a+b+c+d = 3 := by omega

/-- Singleton and empty low links consume at least one and two units
    respectively from the exact three-unit 22-link structural deficit. -/
theorem low_link_budget (s e sep low high overlap : Nat)
    (hcost : s + 2*e <= low)
    (htotal : sep + low + high + overlap = 3) :
    s + 2*e <= 3 := by omega

/-- If singleton/empty links exhaust the deficit, all other structural
    defects vanish and the low-link cost is exactly three. -/
theorem saturated_low_link_budget (s e sep low high overlap : Nat)
    (hcost : s + 2*e <= low)
    (htotal : sep + low + high + overlap = 3)
    (hsat : s + 2*e = 3) :
    sep = 0 ∧ low = 3 ∧ high = 0 ∧ overlap = 0 := by
  have hs0 : sep = 0 := by omega
  have hl : low = 3 := by omega
  have hh : high = 0 := by omega
  have ho : overlap = 0 := by omega
  exact ⟨hs0, hl, hh, ho⟩

/-- Prefix and suffix cardinalities, with inclusion-exclusion for their union. -/
theorem cut21 (k p s o : Nat) (hk : k ≤ 21)
    (hp : p ≤ 3*k+1) (hs : s ≤ 3*(21-k)+1)
    (hu : p+s = 64+o) :
    3*k ≤ p ∧ p ≤ 3*k+1 ∧ o ≤ p-3*k := by omega

/-- For a 22-link covering, the cut overlap is bounded by the prefix's slack. -/
theorem cut22 (k p s o : Nat) (hk : k ≤ 22)
    (_hp : p ≤ 3*k+1) (hs : s ≤ 3*(22-k)+1)
    (hu : p+s = 64+o) :
    p+3 ≥ 3*k ∧ o+3*k ≤ p+3 := by omega

/-- Each prefix cut of the 21-link search has at most one repeated point. -/
theorem cut21_at_most_one (k p s o : Nat) (hk : k ≤ 21)
    (hp : p ≤ 3*k+1) (hs : s ≤ 3*(21-k)+1)
    (hu : p+s = 64+o) : o ≤ 1 := by
  have h := cut21 k p s o hk hp hs hu
  omega

/-- Every length-two interval has at least five points if the whole chain has 21 links. -/
theorem two_link_interval (a b p s u : Nat) (h : a+b=19)
    (hp : p ≤ 3*a+1) (hs : s ≤ 3*b+1) (hc : 64 ≤ p+s+u) :
    5 ≤ u := by omega

/-- The arithmetic part of the opposite-face obstruction. The geometric
    argument supplies these necessary inequalities for horizontal run counts. -/
theorem opposite_face_counts
    (h1 h2 r1 r2 t1 t2 b : Nat)
    (hb : b+h1+h2=14) (hr : h1+h2+r1+r2 ≤ 7)
    (rr1 : r1 ≤ h1) (rr2 : r2 ≤ h2)
    (tr1 : t1 ≤ r1) (tr2 : t2 ≤ r2) (tt : t1+t2 ≤ 2)
    (pos1 : h1>0 → r1>0) (pos2 : h2>0 → r2>0)
    (zero1 : h1=0 → 16 ≤ b) (zero2 : h2=0 → 16 ≤ b)
    (one1 : h1=1 → 17 ≤ 4+b) (one2 : h2=1 → 17 ≤ 4+b)
    (two1 : h1=2 → 16+2*r1 ≤ 6+r1+b+t1)
    (two2 : h2=2 → 16+2*r2 ≤ 6+r2+b+t2) :
    h1=2 ∧ h2=2 ∧ r1=1 ∧ r2=1 ∧ t1=1 ∧ t2=1 ∧ b=10 := by
  have hh1 : h1 > 0 := by
    by_cases hz : h1=0
    · have := zero1 hz
      omega
    · omega
  have hh2 : h2 > 0 := by
    by_cases hz : h2=0
    · have := zero2 hz
      omega
    · omega
  have hh1' : h1 ≥ 2 := by
    by_cases hz : h1=1
    · have := one1 hz
      omega
    · omega
  have hh2' : h2 ≥ 2 := by
    by_cases hz : h2=1
    · have := one2 hz
      omega
    · omega
  have pr1 := pos1 hh1
  have pr2 := pos2 hh2
  have H : h1+h2 ≤ 5 := by omega
  have H' : h1+h2 = 4 := by
    by_cases h5 : h1+h2=5
    · by_cases h : h1=2
      · have := two1 h
        omega
      · have h' : h2=2 := by omega
        have := two2 h'
        omega
    · omega
  have e1 : h1=2 := by omega
  have e2 : h2=2 := by omega
  have x := two1 e1
  have y := two2 e2
  omega

#print axioms capacity_from_runs
#print axioms equality_deficits
#print axioms deficit_22
#print axioms low_link_budget
#print axioms saturated_low_link_budget

/-- Extending a high run by one link can lower its capacity deficit by at most one:
the new link contributes at most four new grid points against a capacity increment of three. -/
theorem run_deficit_one_link_lower (d newPoints : Nat)
    (hnew : newPoints <= 4) :
    d - 1 <= d + 3 - newPoints := by omega

/-- After a high final link, every new high run needs a preceding low link. -/
theorem separator_defect_future_high_lower (L R futureLow futureRuns : Nat)
    (h : futureRuns <= futureLow) :
    L + 1 - R <= L + futureLow + 1 - (R + futureRuns) := by omega

/-- After a low final link, at most one new high run can start without
    an additional future low link. -/
theorem separator_defect_future_low_lower (L R futureLow futureRuns : Nat)
    (h : futureRuns <= futureLow + 1) :
    L + 1 - R <= L + futureLow + 1 - (R + futureRuns) + 1 := by omega

#print axioms run_deficit_one_link_lower
/-- If the previous link already has four points, the two-link capacity cut
    limits the next link to three new points, so the run deficit cannot drop. -/
theorem run_deficit_four_point_link_lower (d newPoints : Nat)
    (hnew : newPoints <= 3) :
    d <= d + 3 - newPoints := by omega

#print axioms run_deficit_four_point_link_lower
#print axioms separator_defect_future_high_lower
#print axioms separator_defect_future_low_lower

/-- The separator defect also bounds the total number of low links in a
    22-link chain: each high run needs at least one high link. -/
theorem low_link_count_le_twelve (L R : Nat) (hL : L <= 22)
    (hsep : L + 1 - R <= 3) (hruns : R <= 22 - L) :
    L <= 12 := by omega

#print axioms low_link_count_le_twelve
#print axioms cut21
#print axioms cut22
#print axioms two_link_interval
#print axioms opposite_face_counts

end Ripa

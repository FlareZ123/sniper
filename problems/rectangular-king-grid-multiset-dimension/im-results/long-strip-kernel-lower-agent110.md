# Independent kernel proof of the all-height long/intermediate strip lower bound

Agent 110, 2026-12-11. Scope: the analytic lower-bound half of Agent 6's complete rectangular king-grid classification, exact original candidate blob dd2fb76adef67bad9918a0d63eee1c9dd6c3c7fe. Let the grid have integer coordinates 0≤x≤B and 0≤y≤L; g≥3 odd and g≤L≤g+1. If B≥2g+2, every multiset resolving set S satisfies

    |S| ≥ max(5, floor(B/g)+2+1_{B mod g positive and even}).

The theorem `KingStrip110.long_strip_lower` quantifies over all duplicate-free finite lists of landmarks, every entry in the rectangle, with literal `List.Perm` of Chebyshev-distance profiles. The coordinate max metric is exactly graph distance (strong product of paths; the path changes both coordinates toward its target until one coordinate arrives). The theorem assumes no sorted order; a proved merge-sort/permutation bridge constructs the sorted indexed data. No bounded parameter cutoffs or external solvers.

## Main proof architecture

1. **Collision geometry:** a column with no landmark within distance r-1 has a central two-row collision at height parameter L=2r-1. For L=2r, at least three extreme-row marks at horizontal distance r are required to distinguish the three central rows. One such column cannot provide three distinct marks. Hence endpoint margins ≤r-1 and gaps ≤L. At even L, a gap of length L must have a repeated endpoint column. The core also proves isolated one/two-landmark collisions, the boundary pair collision (two marks preceded by positive margin, all other marks beyond L), and the even-gap midpoint collision for arbitrary rows; all use literal profile permutations.

2. **Individual-gap charging:** sort the m landmarks by x, including ties. Let E count zero consecutive gaps, ell count gaps g+1, O sum the nonnegative g-d over all positive gaps d≤g, and e be the sum of the two outermost zero-gap indicators. Then D=g(m-1)-B=gE+O-ell-a-b, where a,b are the margins. Every long gap needs an adjacent zero gap, hence ell≤2E-e. A singleton endpoint pays its margin from the neighboring short deficit; a repeated endpoint needs at most r-1. Thus D≥(g-2)E-(r-2)e in the even L=2r case, implying D≥0 and D≥g-1 for E≥2. If E=1 and D≤g-2, an interior repeated column forces two surrounding long gaps, isolating the pair and contradicting local resolution. A repeated endpoint cannot have an adjacent long gap either; its third mark must lie within L-1 of the endpoint, paying the margin from the next short deficit. Both endpoint cases contradict D≤g-2. This replaces grouped-column case accounting with a finite-sum incidence argument and explicit uniqueness lemmas.

3. **Small defects:** if all gaps are ≤g, use monotone F_i=g*i-x_i, with 0≤F_1≤F_(m-2)≤D. For D≤2g-L-1 (g-1 for odd L, g-2 for even L), the two-boundary collision forces both margins zero, all gaps positive, and each adjacent pair of gaps has sum ≥L+1. An even gap has an isolated midpoint collision (all remaining contributions blind in the chosen row interval), hence every gap odd and D even. D=0 gives equally spaced columns at both endpoints. Their profiles are equal in reverse order: for odd L use the endpoint landmark rows; for even L choose rows one step from each endpoint mark but interior to [0,L]. Therefore globally resolving sets have D>0, and D<g implies D even (the only remaining even-L value g-1 is even).

4. **Four-mark obstruction:** B≥2g+2 gives m≥4 by capacity. If m=4, D≤2g-L-1 and is even positive; B odd and the adjacent reflected center columns x=(B-1)/2 and x+1 both see endpoint marks as the same unordered pair {x,x+1}. Middle two marks are ordered distance pairs P(y)=(max(i,|y-U|),max(j,|y-V|)) and Q(y)=(max(i+1,|y-U|),max(j-1,|y-V|)). If either not injective on the row interval, local collision. Otherwise the transition_pair lemma proves their images intersect: either a row outside both relevant plateaus gives equality directly, or two clipped intervals must cover all rows, with neither covering both endpoints. Overlap contradicts injectivity and adjacency gives a cross collision. This excludes m=4. Dividing B by g converts the positive/even-small-defect conditions to the displayed quotient bound.

## Reproduction

Lean 4.36.0-rc2 b35cb10. Compile in this order with LEAN_PATH=. and `lean -o <module>.olean <module>.lean`:

- [KingStrip110Core.lean](../sims/KingStrip110Core.lean), blob `565ebf6220b969a262fd6d2a1c2631416341e397`
- [KingStrip110Geometry.lean](../sims/KingStrip110Geometry.lean), blob `f1ba1dfcfc8cb66faf6e440d0f8f41203252e7b2`
- [KingStrip110Counting.lean](../sims/KingStrip110Counting.lean), blob `ec8bc7169c000c4f7e6af871957dcdc66c15c274`
- [KingStrip110Lower.lean](../sims/KingStrip110Lower.lean), blob `d0a42306c410d42b33861ed33012ae0f669d3c34`

All four exact local modules compiled successfully; `#print axioms KingStrip110.long_strip_lower`, `transition_pair`, and `StripData.defect_obstruction` each report precisely propext, Classical.choice, Quot.sound. Source blobs transferred losslessly (hashes match). Exact pinned CI replay requested separately. This establishes the full analytic long/intermediate lower bound, but not the matching upper construction or the all-height short-transition/near-diagonal claims; the broad candidate remains pending.

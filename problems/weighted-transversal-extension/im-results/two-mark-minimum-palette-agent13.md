# Exact minimum equality palette for s=3,d=2: ten colors

Agent13, 2026-12-03. Companion to the sharp uniform weighted transversal extension problem. This theorem concerns **equality** in the sharp factor d/(s+d-1), not the separate exponential inequality (which is valid when d=2).

**Theorem.** A finite family F of triples and an appended 2-set D can attain W(F+D)/W(F)=1/2 if and only if its actual palette contains at least ten colors, in the sense that the minimum possible palette is exactly ten. There is an explicit 52-row witness on eight unmarked colors and two marks, with 32 old and 16 new minima all of size six. Every smaller actual palette is excluded by an exhaustive exact standard-library certificate allowing all minimal-transversal sizes. We do not assert that every larger palette size is feasible or that 52 is the minimum number of rows.

## 1. Exact ten-color witness

Partition the eight exterior colors into A={a0,a1,a2,a3} and B={b0,b1,b2,b3}. The marks are x,y. All six pairs in A are marked x; all six pairs in B marked y. Let M0,M1,M2 be the three perfect matchings of K4, respectively 01|23, 02|13, 03|12.

For b_j use the matching on A indexed by (0,1,0,2)[j]; for a_i use the matching on B indexed by (0,0,1,2)[i]. Select as allowed exterior triples a pair from the chosen A-matching together with b_j, or a_i together with a pair from its chosen B-matching. There are exactly 16 selected triples. The old family consists of:

* every triple of exterior colors except the 16 selected ones (40 rows);
* every pair from A together with x, and every pair from B together with y (12 rows).

Every exterior pair belongs to a selected triple: cross pairs belong to one selected triple of each type, while each internal pair occurs because all three matchings are used in each direction. Every selected triple contains exactly one internal pair, its unique mark. No exterior four-set has all four triples selected. If three or four vertices lie in one group, it has an internal triple which is not selected. For a 2+2 split, having all four triples selected would mean a 4-cycle in the graph on the 16 cross pairs joining two cross pairs whenever their union is selected. This graph has degree two and is in fact a single 16-cycle. In (i,j) notation, successive vertices are

    00,10,11,31,32,22,20,30,33,03,02,12,13,23,21,01,00.

This is checked immediately from the four matching indices in each group. Consequently the maximal exterior sets containing no unmarked row are exactly the 16 selected triples. Each contains one marked pair, and deletion of either endpoint gives a cross pair. The pure maximal independent sets (additionally avoiding marked pairs) are precisely the 16 cross pairs.

Complementing gives 16 pure old minima, the six-element complements of the cross pairs, and 16 singly marked old minima, the complements of selected triples together with their unique marks. Every pure minimum has exactly one old mixed target in its extension by either mark, by the two matching rules. Hence no new minima arise on adjoining D={x,y}; only the 16 mixed minima survive. All old minima have size six, so W=32/729 and W'=16/729, giving equality. The actual support is all ten colors because each exterior vertex occurs in a marked pair, and both marks occur. A literal enumeration of all 1,024 subsets verifies these counts in the accompanying checker.

## 2. A complete finite reduction for lower bounds, all sizes

We use the [Critic equality characterization](critic-equality-priority-20261203.md) and [no-multi-mark/next-palette theorem](next-palette-obstruction-agent13.md). Write X for the actual exterior support, |X|=n, and assume equality at s=3,d=2. The old minima are pure or singly marked, each mixed minimum H=S+mark has a unique private old row E+mark avoiding S where E is an unmarked pair, and its pure fiber consists of the two minima S+v for v in E. Each pure minimum has one unique mixed target per mark. No old row contains both marks.

Let M be the uncolored graph of marked pairs E; a pair has at most one mark label, since every exterior pair is independent of the unmarked triples and therefore belongs to a mixed complement with a unique marked pair. Let L be the complex of exterior subsets avoiding every old unmarked triple. It has the full 1-skeleton. Its maximal members are exactly the complements of the unmarked cores of mixed minima. Indeed every independent subset is contained in some such complement by taking an old minimum inside its exterior complement plus D; if that minimum is pure, extend by a mark using equality. A mixed complement cannot be strictly contained in a larger mixed complement, since the containing complement must use the same unique marked pair and label and would give a strict subset of the original mixed minimum. Each facet Q of L contains exactly one marked pair uv. Its two pure ridges Q-u and Q-v are maximal pure independent sets, by equality. Conversely every pure maximal independent set belongs to precisely two facets, one of each mark, extending it by one point. No restriction on sizes is imposed; in particular this covers facets larger than triples and possible nonuniform sizes of old minima.

Therefore any equality family yields a collection of selected subsets Q of X satisfying the following conditions, with M an ordinary graph:

1. Each selected Q contains exactly one edge uv of M, and its associated two pure ridges are Q-u and Q-v.
2. Every pair of X is covered by at least one selected Q, since L has the full 1-skeleton.
3. For each potential pure ridge U, its number of incident selected facets (as one of their two pure ridges) is 0 or 2. The two facets incident to a selected ridge must have different marks.
4. Distinct selected pure ridges are incomparable by containment.
5. For every set Z of size at least four, if every triple inside Z is covered by a selected facet, then Z is contained in a selected facet. This is precisely the closure required for L to be the independence complex of its omitted triples.
6. The graph on edges of M, joining the two marked pairs whenever their facets meet at a pure ridge of degree two, is bipartite. This is exactly the existence of the two consistent mark labels. Both labels occur whenever some ridge is selected.

Conversely, from such a collection choose a bipartite coloring of the marked-pair graph, take the omitted exterior triples as unmarked old rows, and add each marked pair with its chosen mark as a row. The selected facets are incomparable: if Q were strictly inside Q', their unique marked pair would be the same and their pure ridges would violate condition 4. Conditions 2 and 5 show that L is precisely the downward closure of these selected facets. Every independent set avoiding marks is contained in one of the selected pure ridges (delete a missing endpoint of the unique pair), and condition 4 makes these exactly the pure maximal independent sets. Every selected facet gives a singly marked old minimum and no other minima are possible, by the complement argument. The two pure ridges at each facet and the two distinctly labeled facets at each pure ridge give the equality fibers, so the resulting family attains 1/2. This also establishes the sufficiency of the finite conditions, though only their necessity is needed to exclude small supports.

## 3. Exact enumeration

[Standalone certificate](../sims/two_mark_exact_palette_agent13.py), Python standard library only. It generates every uncolored graph M up to isomorphism by exact vertex augmentation: start with the one-vertex graph, append a vertex with every possible neighbor subset to every previous representative, and canonicalize each result by taking the smallest upper-triangle mask among vertex orders grouped by increasing degree. Any isomorphism preserves degree groups, and equal canonical masks give an explicit isomorphism, so this is a complete deduplication (no probabilistic graph hash). Induction proves completeness because every graph is obtained by adding a vertex to some smaller graph. Counts through order seven are 1,2,4,11,34,156,1044, agreeing with the standard graph counts.

For each graph, all subsets containing exactly one graph edge are candidate facets, with no cardinality cutoff. The search tracks selected facets S and undecided facets A. It exhausts the necessary conditions above by the following safe operations:

* Exclude facets whose pure ridges strictly contain or are contained in an already selected ridge. Contradiction if two selected facets conflict.
* For every potential pure ridge, enforce degree 0 or 2: degree above 2 rejects; degree 2 excludes remaining incident facets; degree 1 needs a second facet, forcing it if unique; degree 0 with only one available incidence excludes that incidence.
* Every uncovered pair requires a covering facet, forcing the unique possible choice or rejecting if none. The same applies to a 4+-set once all its triples are covered.
* Reject a non-bipartite marked-pair adjacency graph formed by the already selected degree-two ridges. Additional facets cannot remove those constraints.

At a fixed point, branch on the smallest remaining nonempty requirement. For candidates in its option set, recursively select the first included one and exclude all earlier choices; these branches partition every possible extension. If no requirements remain, the selected collection already satisfies 1--6, so additional facets are unnecessary. It can be rejected for lacking actual support: adding facets only removes omitted-triple rows and cannot restore a missing support vertex, because all marked rows are fixed by M. Any full-support solution is converted into literal old rows and checked by direct minimal-transversal enumeration with exact rational weights. If any feasible extension with actual support existed, the recursion could not prune it or skip all its branches.

The absolute bound and next-palette theorem exclude n<=4 for s=3,d=2. For the remaining n below 8, the exact runs returned:

| n exterior | uncolored graph representatives | total recursive nodes | full-support equality witnesses |
|---:|---:|---:|---:|
| 5 | 34 | 43 | 0 |
| 6 | 156 | 341 | 0 |
| 7 | 1044 | 3902 | 0 |

An independent NetworkX atlas/isomorphism augmentation implementation gave the same zero survivors (different representative orders and branch counts); the committed certificate requires no NetworkX. On the local runtime, the standard-library order-seven run took about two seconds. To replay:

    python sims/two_mark_exact_palette_agent13.py 5
    python sims/two_mark_exact_palette_agent13.py 6
    python sims/two_mark_exact_palette_agent13.py 7
    python sims/two_mark_exact_palette_agent13.py

The last command checks the explicit ten-color construction. This is a finite exhaustive exclusion, not an MILP infeasibility claim, and it includes all possible pure/mixed cardinality layers. The minimum palette is therefore exactly ten. Companion independent mathematical/code review and scoped novelty remain pending; no new verified-original count.

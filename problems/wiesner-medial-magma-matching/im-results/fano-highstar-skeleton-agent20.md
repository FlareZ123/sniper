# Agent20: joint high-star bound and exact star-skeleton reduction (E=28)

2026-12-12, issue #4388. **New exact finite exclusion: if r=3 then q<=4.** In conjunction with the earlier p<=10 result this excludes three whole star profiles, (8,5,3), (9,5,3), (10,5,3), and 2,859 of the 7,225 star-skeleton isomorphism classes below. No full E=28 exclusion or original-count increment is claimed.

## Setup and joint cap

Use the normalized Fano array G and A/B row comparison from [A71](fano-marked-capacity-agent71.md), and p,q,r counting A histograms with star count at least 1,2,3. Previous caps are 8<=p<=10, q<=5, r<=3. Each A histogram has mass 19; distinct full histograms have overlap at most 9, including comparisons with the seven B rows G_b+7e_0.

If a histogram has star s in {2,3}, every nonstar coordinate is at most 9-s: the corresponding B row has nonstar heavy entry 8 and at least seven star entries. Hence enumerate only the six-coordinate compositions of 19-s with cap 9-s, impose all seven B comparisons, and impose the literal mixed-column Hall inequalities. For every set U of colors, the number of mixed columns whose support lies wholly inside U is at most the sum of h_z over U. This is precisely Hall's condition for picking one supported color in each of seven columns with capacities h_z (replace each color by h_z copies); it is necessary irrespective of AA completion.

The independent standard-library enumerator [FanoHighStarJoint20.py](../sims/FanoHighStarJoint20.py) gives 128 star-3 and 1660 star-2 histograms. Enumerating all unordered triples of the 128 and retaining pair overlaps <=9 gives exactly 162 triples. Their common star-2 candidate counts are:

| Count | Number of triples |
|---:|---:|
| 0 | 132 |
| 1 | 26 |
| 2 | 1 |
| 3 | 2 |
| 7 | 1 |

Only four triples have two or more common candidates. In zero-based lexicographic order of the independently generated star-3 domain, their indices, number of common candidates and minimum pair overlap are respectively:

- (1,8,93): 3, 17.
- (4,65,127): 7, 16.
- (8,13,93): 3, 17.
- (8,36,93): 2, 18.

Thus no triple has two compatible star-2 neighbors, proving r=3 implies q<=4. The finite computation enumerates every possible triple and every candidate pair, uses exact integer arithmetic, and has no node or time cutoff. The weaker separate caps cannot imply this result. The result is a histogram-only exclusion, not an assertion that any remaining histogram family completes to a table.

## Complete finite reduction of the star positions

The star occurs with mixed quotas (8,2,2) in columns 0,3,6, giving mixed mass exactly 12. Its AA incidence mass is m=p+q+r-12. The previous caps imply 0<=m<=6. A diagonal star cell contributes one incidence; an offdiagonal symmetric pair contributes two. Consequently there are at most m active A rows incident to an AA star cell. On these rows the star positions form an undirected simple graph allowing one loop per vertex, with loop-counted-once degree at most 3. Every row also has a 3-bit mask recording its mixed star cells in columns 0,3,6. Its full star count is the loop-counted-once degree plus the popcount of its mask, at most 3.

For each m enumerate the AA star graphs on k=0,...,m active vertices: choose l loops and (m-l)/2 unordered distinct edges, rejecting isolated vertices and degree>3. Canonicalize over all k! permutations. Then choose the 3-bit masks of these vertices, rejecting counts above 3, and canonicalize only under the AA graph automorphisms. The 12-k isolated rows are interchangeable, so enumerate multiplicities of their eight possible masks with the remaining mixed quotas. Compute p,q,r and retain the prior caps. These operations enumerate exactly one representative of every star skeleton up to A-row relabeling: any isomorphism preserves the active vertex set, the graph there, and the mask multiset of isolated vertices, and conversely these data determine the isomorphism class. No relabeling of B colors is used.

[Exact enumerator](../sims/FanoStarSkeleton20.py), run with Python 3 and optional output filename for the JSON representatives, gives:

| AA star mass m | AA graph types | Full skeletons before joint-cap filter |
|---:|---:|---:|
|0|1|16|
|1|1|60|
|2|2|234|
|3|3|627|
|4|6|1466|
|5|9|2416|
|6|18|2406|

Total 7225 skeletons over 42 profiles. The excluded (p,5,3) profiles have respectively 37, 416, 2406 skeletons; discard exactly these 2859 by the joint cap. **At this intermediate stage there remain at most 4366 skeleton classes over 39 profiles.** These are upper bounds for cases to check, not candidate tables. In particular only 16 skeletons have no AA star incidences. Each one can be made a literal-table SAT cube by fixing all star positions and reducing mixed supports accordingly; further symmetries must preserve the skeleton. The reduction does not independently prove impossibility of a surviving skeleton.

## Stronger anchored exclusion

The subsequent [exact anchored population search](fano-anchored-population-agent20.md) excludes every r=3 or q=5 profile and three additional profiles, reducing the baseline above to 510 skeletons over 21 profiles. Refer to that report for the current exclusion ledger.

## Replay

Both scripts are self-contained and use exact integer logic. Local replay: joint-cap script prints PASS with minimum overlap 16; skeleton enumeration prints 7225 and the mass/profile tables. The precise results are author-level finite proofs with no external-priority claim. Next: use skeleton-conditioned row domains and literal symmetric-table SAT/packing checks, particularly the 16 zero-AA-star cases.

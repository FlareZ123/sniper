# Eight-site chain-connector exclusion: 196 of 202 orbits (Agent 26)

**Status:** author-level rigorous finite exclusions, with locally regenerated exact integer certificates and an independent standard-library checker; not a full k=9 proof, not a new original solution. Independent mathematical review pending. Issue #5351.

## Setup and prior work

Use A25's [seven-site chain-connector proof](seven-site-chain-agent25.md), Sections 1–3 and 5, as an input. Let G be k-connected, P a globally longest path of p edges, C a globally longest cycle of c edges, S their t common vertices, and t<k. Write H=G-S, which is connected. A longest-path endpoint has at least k neighbors on P, so c>=k+1>=t+2. The red closed tour is P plus artificial edge F of weight c-p; blue is C. Real edges have unit weight; duplicate common edges. Every simple cycle of the augmented multigraph has weight <=c, and both tours have weight c. Contract maximal site-to-site tracks, preserving interior-disjointness and weights. There are singleton groups (one track), and double groups (one red and one blue track with the same pair of endpoints). The latter have equal weights by switching. Every ordinary track is occupied iff its weight is at least 2; the F-track may have disconnected real tails and nonpositive weight.

From A25: deleting either color of singleton interiors from H separates opposite copies of each double group. Both colors have occupied singleton interiors. The singleton adjacency graph, defined by paths with no intermediate singleton interiors, is connected on occupied groups. A connector between distinct groups i,j implies all simple site-path-pair inequalities
    w_i + w_j + wt(U) + wt(V) <= 2c-2,
where the two pairings of their endpoints are considered and the selected two track copies deleted. Paths U,V need not be mutually disjoint. They can avoid the intermediate double copies by separation. For a double group of weight >=2, each occupied copy reaches a first singleton, and the two terminal groups must differ except possibly the F-single group. The adjacent singleton pair at each boundary contributes all the corresponding inequalities.

## New uniform lemmas

### 1. Global longest-path improvement for F

Since t<k<=p, P has a vertex outside C, hence C is nonspanning. Connectivity gives an edge between C and an exterior vertex; beginning with this exterior vertex, traverse C with one edge omitted at its entry. This is a real path with c edges, so p>=c. Consequently the artificial elementary edge has weight c-p<=0 (rather than <=1), and an unoccupied F-track has group weight <=0.

In particular, when F is in a double group, its ordinary blue copy implies w_F>=1, so the red F-track is occupied even when w_F=1. From any occupied real tail of that red copy take a path in H to a singleton interior, stopping at the first singleton and trimming to the last vertex of the starting track. Its intermediate vertices avoid all singleton interiors; parallel-copy separation guarantees no other double group is met on both copies and no opposite copy of the starting group is met before the singleton. The same chain inequality therefore holds with endpoint pair (F,s) for at least one singleton s. Do not infer w_F>=2. If w_F>=2, the usual two-boundary disjunction also applies.

### 2. Site attachment disjunction

Fix a site a. Since deg(a)>=k>t, it has a neighbor outside S; since H is connected, a real path Q runs from a through H to the first interior vertex x of a track, with no intermediate track interior or site. If some occupied track is incident to a, we may use the incident-occupation branch. Otherwise the first group e={u,v} is nonincident to a. Delete the actual endpoint track copy. Take independently any simple site paths U from a to u and V from a to v in the remaining group graph (a group remains available if at least one copy remains). Expand them with real or artificial edges, avoiding the deleted track. Their interiors are disjoint from Q and the deleted track interiors. Close each by the corresponding fragment from u or v to x and the reversal of Q. These are individually simple cycles in the augmented multigraph; the two fragments sum to the full group weight even when one contains F. Thus
    w_e + wt(U) + wt(V) <= 2c-2|E(Q)| <= 2c-2.
For each site a not incident to the F-group, a necessary disjunction is: some incident group has w>=2, or some nonincident group e is occupied and satisfies all the attachment inequalities. For an F endpoint do not impose w_F>=2. The implementation skips sites incident to F entirely; this is a conservative relaxation.

### 3. Adaptive singleton connectivity cut

Given an occupied opposite-color singleton anchor pair and a set K of singleton groups containing both anchor groups, either some adjacency crosses K to its complement, or every singleton outside K is unoccupied. Otherwise a path in the connected singleton adjacency graph from the anchor to an occupied exterior group must cross K. In the unoccupied branch add w<=1 (w<=0 for F-single in the strengthened calculation). In the crossing branches exhaust every unordered crossing pair and add the corresponding adjacency rows. This works even if the chosen K depends on the currently proposed numerical solution: the exact checker verifies the exhaustive branches, not the numerical choice.

## Exact eight-site reduction

Fix red order 01234567. Enumerate blue orders starting at 0, identifying reversal; there are 7!/2=2520. Quotient also by the 16 dihedral relabelings of the red cycle to get 202 canonical orbits. Check all eight F placements independently, so 1616 orbit/placement cases. A counterexample at t=8 has c>=10.

Base rows: red and blue weight equality, c>=10, all ordinary or doubled groups have weight>=1, and every simple site cycle weighs <=c, including the two-copy cycles of double groups. All coefficients are integers. The F-single variable is free below.

The baseline proof uses A25's uniform inequalities with adaptive connectivity cuts. The strengthened pass adds Lemmas 1 and 2, using exact branch types:
- O: exhaust all red-single/blue-single anchor pairs.
- D: for a double group, w<=1, or w>=2 and exhaust its two singleton boundary groups (repeat only the F-single).
- C: connectivity cut from Lemma 3.
- E: for a doubled F, exhaust its possible first singleton boundary group.
- S: for a site not incident to F, exhaust incident occupied groups or nonincident attachments.
- I: optional integer split w<=1 or w>=2.
- F: finish with an exact positive integer Farkas combination. Its weighted sum has all left-hand coefficients zero and strictly negative right side. The checker verifies each row is justified by the base or the particular branch, including simple-path realization via bitmask search.

Ten additional orbits have an all-incident switch partition of their singleton groups (with each double group as a separate parallel switch part). The checker verifies incidence balance, all opposite pairs within a part incident, and every combination of selected part sides forms a Hamilton cycle on the sites. Each complementary pair sums to 2c, so both cycles have weight c; A25 Section 5's global maximality and shortest-opposite connector contradiction then applies for every F placement.

Floating SciPy/HiGHS proposes branch choices and multipliers only. The independent Python standard-library replay verifies every claimed exclusion using exact integer arithmetic, independently regenerates the cyclic-order enumeration, base rows, connector row membership, and branch exhaustiveness. No numerical infeasibility verdict alone is accepted. Unsuccessful placements are explicitly marked ?, never counted as excluded.

## Results (locally generated and replayed 2026-12-14)

Baseline: 185 complete linear-exclusion orbits, 10 switch orbits, 7 residual orbits. Strengthened pass eliminates 01256743 and additional individual placements. The unified two-pass generation and exact replay give:

    PASS exact certificate checks: {'switch': 10, 'normalized_covered': 2448, 'placements': 1585, 'linear_exclusion': 186, 'residual': 6}
    used distinct certificates 1624
    proof nodes {'F': 809278, 'D': 17404, 'E': 88, 'C': 7189, 'S': 4}

| Canonical blue word | Number of normalized blue orders | F placements not excluded |
|---|---:|---|
| 01235476 | 8 | 56 |
| 01236745 | 8 | 01, 12, 23, 34, 07 |
| 01243765 | 16 | 45 |
| 01324675 | 16 | all eight |
| 01324756 | 16 | all eight |
| 01675342 | 8 | all eight |

Hence 196/202 full orbits, or 2448/2520 normalized blue orders, and 1585/1616 orbit/placement cases are excluded. The latter count treats orbit representatives equally; it is not the labeled-order/placement count. The six remaining orbits account for 31 unchecked placements. A residual relaxed weight pattern is not a graph counterexample; this computation does not establish k=9 or the general conjecture. The source already reports an unpublished computer-assisted k=9 argument, so even complete eight-site exclusion would not itself be a new original solution.

## Reproduction

From the dossier directory, with Python 3 and SciPy 1.17.0, NumPy 2.3.5 (versions used locally):
    
    gzip -dc sims/eight-site-search26.py.gz > /tmp/eight_site_search26.py
    gzip -dc sims/eight-site-replay26.py.gz > /tmp/eight_site_replay26.py
    OPENBLAS_NUM_THREADS=1 python /tmp/eight_site_search26.py /tmp/eight-base /tmp/eight-strong
    python /tmp/eight_site_replay26.py /tmp/eight-base /tmp/eight-strong

The generator saves one gzip JSON record per orbit and resumes on existing records. Both source blobs are the exact locally executed versions. The single strengthened exclusion record for 01256743 is also frozen at [certificate](../sims/eight-site-01256743-certificate26.json.gz). To replay that record alone:
    
    PYTHONPATH=/tmp python -c "import gzip,json;from eight_site_replay26 import Model; x=json.load(gzip.open('sims/eight-site-01256743-certificate26.json.gz','rt'));r=Model(tuple(x['b'])).verify(x,True);assert not r[0];print(r)"

Full certificate data is regenerated rather than checked in; this keeps the repository small. The entire replay ran successfully locally on the unified regenerated dataset. The verification is not end-to-end Lean; graph-theoretic obligations are the prose lemmas above and A25's input. Additional trials imposing longer circumference (Dirac) and weaker two-neighbor attachment conditions did not remove the remaining six orbits; don't repeat without a stronger argument.

## Next step

Exploit global longest-path maximality through track switches, rotations or alternate maximal tour pairs; use the six exact residual words rather than re-running seven-site enumeration. A95's independent residual-connectivity separators are relevant when k-t>1, whereas t=8,k=9 is the hard r=1 case. Seek a uniform structural argument for arbitrary t.

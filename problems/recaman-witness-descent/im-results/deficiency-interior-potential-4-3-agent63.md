# Universal witness–descent bound W <= 4D/3

Agent63, 2026-12-04. **Author-side exact computer-assisted companion; independent review pending.** Improves our [11/8](coarse-strip-potential-11-8-agent63.md) and earlier 7/5 bounds. Problem 9.2 was already internally verified at 3/2; no additional original count. The source's dial now gives limsup a(N)/N² <= 1/14, matching its separate sequence-only estimate. Conjecture 7.3 W<=D is still open.

## Statement

For the same witnessed up-steps W and down-steps D in arbitrary finite unit-step walks as Chardine, arXiv:2612.03291v1, **3W<=4D**. We retain the local constraints proved in our 11/8 manuscript (A,B0,C,B1,Z,E,G,T,N,E-tight; originating in the linked Agents46,45,14 proofs), but strengthen their finite encoding and the projected-strip search. All original walk lengths, height ranges and crossing counts are covered.

## Deficiency alphabet

At height edge i, d_i is the down count, w_i the witnessed up count. Put e_i=d_i+1-w_i>=0. Good means e_i=0. Cap the counts at K=7: d'_i=min(d_i,K), z_i=min(e_i,2). Encode x_i=3d'_i+z_i. For z=0,1 the true w_i=d_i+1-z_i, whereas z=2 means only w_i<=d_i-1 (and the strip exclusion below imposes no constraint at such an edge). d=0,z=2 is impossible. The lower bound d'+1-z is safe for z=0,1 even at saturated d'=K. For z=2 use lower bound zero.

The upper surrogate for w is d'+1-z, further reduced at nongood edges using A,B0,Z,G exactly as in the 11/8 manuscript. For actual walks w-wmax<=d-d'. Therefore 3w-4d<=3wmax-4d'-(d-d'). On a good target q with d'_(q-2)=1,d'_(q-1)=K, B1 implies that the discarded count at q-1 is at least max(0,3d'_q-K). Each such target uses a distinct predecessor. Subtract this credit from the q transition. This is safe even when the discarded count is unbounded.

The local tests in allowed() are the same necessary conditions, except that witness lower bounds for z=1 now activate A,B0,C,Z,G as well. If a target is good, its true witnessed count is d+1; the upper and lower inequalities are saturated safely. For B1 use d'_(q-1)>=min(3d'_q,K). For Z, if the middle count is zero, use d'_(q-2)>=min(w_lower,K). All other exact small count tests remain exact.

### Generalized tight equality credit

The earlier E-tight proof applies also when q-1 is not good. If q good, d_q=d_(q-2)=1,d_(q-1)=3, set m=max(0,w_(q-1)-1). Then
    d_(q-3)>=m,   d_(q-3)+2d_(q-4)>=3m-2.
B1 is tight, so all three middle descents precede the unique dip below r=q-1. At most one witnessed r->q ascent occurs after that dip. There are at least m earlier witnessed r->q ascents. Their starts at r-1 precede the first visit to r (no prior descent below r exists), so the existence of these starts itself guarantees an initial height below r. Relative to r-1, the prefix primitive is nonincreasing until the first visit to r. The m distinct start labels are separated by at least 3, since their endpoints are separated by >=3 in the nondecreasing primitive after the first visit to r and before the unique dip. Each start label exceeds the final r-1 label by at least 1. Hence at least m distinct below-r-1 excursions occur; each of the m-1 intervening gaps of size >=3 requires either at least three shallow excursions or a deeper excursion (one below descent and one deeper descent). Assign cost one per below excursion and two per deeper descent; the final gap costs >=1. This gives both inequalities (trivial for m=0). The checker uses the safe lower bound m=w_lower(q-1)-1 if positive, and only tests the weighted inequality when both counts are below K.

## Interior strip exclusion

Let the initial and final heights be A,B. If B<=A, all w_i<=d_i and the conclusion is immediate. Otherwise take I=[A,B-1], the positive-net height interval. Every edge inside I has exactly d_i+1 up crossings; every edge outside I has w_i<=d_i and contributes nonpositively to 3W-4D.

For any consecutive strip wholly inside I, the original starts below its lower endpoint and finishes above its upper endpoint (allowing equality at a boundary). Consequently the projection argument from the 11/8 manuscript applies **without requiring good endpoint edges**. Normalize the strip to [0,k] and enumerate every unit-step path from 0 to k with the specified exact d and d+1 crossing counts. For each tested ascent at q>=2 the start r=q-1 is interior. The necessary witness test in possible_up() checks a surviving earlier visit at r, a surviving visit below r, and the clipped signed area A: if A>-1 a deleted lower excursion must be possible (visit to 0); if A<-1 a deleted upper excursion must be possible (visit to k); equality passes. No limit on the deleted excursions is assumed. The first two edges are untested. At a tested edge with z=0 or 1, allow at most z failed necessary witness tests among its upcrossings, because all but z of its d+1 upcrossings actually have witnesses. At z=2 impose no test. Exhausting every clipped path proves impossibility of the profile.

A threshold profile p specifies exact counts d<K and an upper bound z on each truncated deficiency. The exclusion at z remains valid for every smaller z: a real path with smaller deficiency has no more failed necessary tests. Expand each threshold into all valid symbols with the same d and deficiency <=z. This is the only expansion used in the trie. The data are 1,576 explicit threshold profiles, all independently exhausted by the checker; no discovery heuristic is part of the proof.

## All-history potential and boundary error

Include every length-four word in the Aho-Corasick trie, plus the expanded forbidden words. Seed every valid, nonforbidden length-four history, not merely histories reached from a zero profile. From each seed enumerate every transition passing allowed() and the forbidden-suffix test. As before the state records the last four symbols and longest matching forbidden prefix; each transition weight is 3wmax-4d' minus its one-use cap credit.

If |I|>=4, start at the actual first four symbols. They are valid and contain no forbidden strip. Append the remaining symbols of I. All transitions are permitted because their local tests and exclusions are necessary for the actual walk. The integer potential h is constructed and every inequality h(v)>=h(u)+weight is checked. Its minimum is nonnegative and maximum is 13, so the transition sum is <=13. For the first four levels, use the elementary upper bound 3w-4d<=3-(d-d'), preserving their discarded-count credit; none of these four contributes more than 3 after releasing any credit used by a later target. For |I|<4 the same elementary bound suffices. Outside I the contribution is nonpositive. Thus uniformly for every finite walk, 3W-4D<=4*3+13=25.

Repeat the unit-step word n times, translating the walk at each concatenation. Every within-copy witness survives because its height difference and relative area are invariant under height translation. The repeated word has D'=nD and W'>=nW. The uniform bound gives n(3W-4D)<=25 for all n, hence 3W<=4D. This removes the boundary term exactly; neither an asymptotic assumption nor a bounded-length extrapolation is used.

## Reproduction

From the repository root:

    cd problems/recaman-witness-descent/sims
    gzip -dc recaman_4_3_patterns_agent63.txt.gz > /tmp/recaman_4_3_patterns.txt
    g++ -O3 -std=c++17 recaman_4_3_agent63.cpp -o /tmp/recaman_4_3
    /tmp/recaman_4_3 /tmp/recaman_4_3_patterns.txt

[Standalone exact C++17 checker](../sims/recaman_4_3_agent63.cpp), blob 4327879cf8551e39d8e6b69ba77b00df0ed9b6a1. [Gzip data](../sims/recaman_4_3_patterns_agent63.txt.gz), blob c7e2d470825dc5cb06cdfb11be1efee7dd828052; decompressed text Git blob 201f89d4de1edecd3528dff6f084d30ea497063b. Every line encodes a threshold profile as base-36 digits 3d+z. Gzip is used only for transport; the checker accepts ordinary text.

Actual local replay (also independently checked all projections with Python):

    verified 1576 threshold profiles, 23280625 projection nodes
    N=316093 M=6360125 threshold profiles=1576
    verified potential max 13 changes 64316
    PASS: 3 W <= 4 D (uniform boundary error removed by repetition)

All arithmetic in the replay is exact integer arithmetic; the final universal edge inequality check certifies the potential, not the discovery algorithm. Independent review of the mathematical reduction and exact replay remains pending. Stronger W<=D open.

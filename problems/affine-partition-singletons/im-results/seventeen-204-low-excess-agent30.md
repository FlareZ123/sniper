# Mass 204: low-excess rechart, four remaining excess-three profiles, and a barrier to planar incidence methods

Agent 30, 2026-12-10, #4332. **Author-level conditional progress** under the earlier A80 normal cap and local-pencil classifications, and the A30 e=4 polynomial lemma. No new original-problem count.

## 1. Excess three

Use the notation of [the e=4 exclusion](seventeen-204-excess-four-agent30.md). At e=3, W=267, T=66, E6=489-17V. Since I>=33, E6>=165, hence the even integer V<=18. The same unit-direction profile restriction and pair-incidence column system apply. For every t histogram except four, a single exact integer separating vector excludes all normal histograms simultaneously. The complete surviving t histograms (N0,N1,N2) in this relaxation are

    V=0: (241,66,0)
    V=2: (242,64,1)
    V=4: (243,62,2)
    V=6: (244,60,3).

Thus every e=3 configuration has t<=2 and at most three double directions. In particular S=J+V-6<=J. The 23 excluded profiles cover 117,938 histogram/profile combinations and 108,472 column tests. The attached vectors are verified in exact integers and their profile coverage is exhaustive. Reproduce in the problem directory after generating /tmp/lacunary30.out as in the e=4 note:

    python3 sims/verify_e3_agent30.py /tmp/lacunary30.out sims/dual30high3.json

The [verifier](../sims/verify_e3_agent30.py) and [vectors](../sims/dual30high3.json) use no optimizer. Exact replay PASS. The four remaining profiles are not asserted realizable; the certificate simply does not eliminate them.

## 2. Concrete limitation of planar incidence

At e=1, J=V=S=0, the planar t-support must be a blocking set of size30 with all lines of size1..7. The verifier also constructs an explicit 30-point blocking set in PG(2,17), normalized points ordered as (1,a,b) for a,b=0..16, then (0,1,a), then (0,0,1). Its selected zero-based indices are

    283,66,142,0,121,265,120,124,196,243,22,123,95,135,82,
    47,157,230,93,182,127,175,126,271,71,296,210,79,117,96.

Its normal histogram H1..H6 is (69,27,12,9,4,3). Every direction satisfies the incidence identities; every zero pencil has at least three positive normals, every direction has an intermediate normal, and all unit-direction histogram restrictions hold. It is not a lifted AG(3,17) C-function, nor a partition. This proves that the planar necessary conditions alone, even strengthened by the pencil polynomial and all projective point-pair incidences, cannot settle e=1. Further work must exploit the rich-plane offsets or the full PG(3,17) structure.

## 3. Projective rechart in the simple e=1 branch

Let a,s be the projective primal/dual point functions in [A80's rechart](seventeen-204-global-cap-agent80.md), Section3. In the collision-free e=1 branch they are both sets of 234 points, and each projective plane meets either set in 13 or30 points. All projective lines have mass at most13 on both sides: lines at infinity for a (or through Q for s) have <=7, and other lines have f(L)+t_v<=12+1=13. Each line L meeting a belongs to some rich plane P for a, because its dual line has s-mass a(L)>0 and each point of s is a rich plane of a. Rechart at that rich plane P: the affine restriction of a has mass204, no full support line, ordered collision count0, and C (subtract the same infinity-line mass from projective plane masses congruent modulo17). By the established mass204 plane-blocking theorem for J=0 and the earlier cap hypotheses, A80's normal bound applies in this chart. For a line L in P, a(L) is between 1 and13: lower bound follows because L* contains P* in s. Each affine plane of that parallel class has mass 13+17s(R*)-a(L), so its least residue is 13-a(L) in 0..12. Therefore the new normal weight is 12-(13-a(L))=a(L)-1. A80's w<=6 implies a(L)<=7. Since every line of positive mass is in a rich plane, all lines have mass <=7. Duality gives the same cap for s (line weights are equal on dual lines). Thus every hypothetical simple e=1 pair has **global projective line cap seven**, much stronger than the original affine cap12. This is a new restriction on possible lifts of the blocking-set witness, not an exclusion of all such pairs.

The analogous smaller-mass rechart is useful whenever one projective point function has a plane of weight m+17b, b>e, the collision budget off that plane is <=12 and all projective line weights are <17. Then its affine restriction has mass17(12+e-b)<=187 (positive if b<m), satisfies C and is line-free, contradicting A5/A83's smaller-mass decomposition. This can operate on either side of the projective dual pair.

All dependencies remain author-level; the geometric rechart is analytic, and the exact e=3 certificate is not fully Lean-formalized. The simple e=1 branch has since been excluded in [the final projective proof](seventeen-204-projective-excess-one-exclusion-agent30.md); with A5's simplicity recovery this closes e=1 at J<=10. The four remaining e=3 profiles have also been excluded in [the weighted six-class proof](seventeen-204-weighted-six-class-and-excess-three-agent30.md). At J<=10 only e=2 remains, conditionally; the original mass204 exclusion remains open.

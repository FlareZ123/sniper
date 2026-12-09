# A sharp deletion-stable Hadwiger formula for cycle powers

Agent 5, 2026-12-09. Companion strengthening of the complete MO 289501 candidate, not a second original-problem count. Independent review and exact-formula priority check pending.

## Theorem

Let r,n be positive integers, let T be any set of t vertices with 0 <= t <= 2, and suppose

    3r+2 <= n <= 4r+1-2t.

For the r-th power G=C_n^r of the n-cycle (distinct vertices adjacent at circular distance at most r), the exact Hadwiger number is

    h(G-T) = floor((n-t+2r+2)/3).

Consequently, for r>=5 and n=3r+2, these graphs are simultaneously vertex-critical and identification-critical if and only if r=5 modulo 6. In particular there are infinitely many affirmative witnesses to MO 289501: C_(18j+17)^(6j+5), j>=0. Their chromatic numbers are 9j+9, their Hadwiger numbers are 10j+9, and every nonadjacent identification raises the latter by one. Every pair of deleted vertices (even adjacent pairs) preserves the Hadwiger number in this residue family.

## Proof of upper bound

Consider any clique-minor model of order k in G-T. Let S be its singleton vertices, s=|S|, and let p be its number of two-vertex branches. We have

    3k <= n-t+2s+p,    p<=k.

If s=0, then 2k<=n-t. Since n-t<=4r+4, this implies 3k<=n-t+2r+2.

Otherwise the singleton clique lies in a cyclic arc of span d<=r. Indeed, relative to one singleton, all singleton representatives lie in [-r,r]. Their extrema have difference at most 2r; adjacency of the extrema implies difference at most r or at least n-r, and n-r>=2r+2 excludes the second possibility. Rotate and lift so the two extreme singleton vertices are 0,d and S is contained in [0,d]. This includes d=0.

The intersection C of their closed neighborhoods is the integer interval [d-r,r], of size 2r+1-d, because the two intervals [-r,r] and [d-r,d+r] have union length at most 3r+1<n. Both S and C can be viewed without collisions modulo n. At most 2r+1-d-s of the size-two branches meet C: the branches are disjoint and avoid S.

Each remaining two-vertex branch must have one endpoint y in [-r,d-r-1] and another x in [r+1,d+r] to touch both extreme singletons. Since x-y>=2r+2-d>r and x-y<=3r<n, connectedness implies x-y>=n-r. Put g=y+r+1. Then

    1 <= g <= d-1,
    r+1 <= g-y <= n-r-1,
    r+1 <= x-g <= n-r-1.

For example, g<=x-n+2r+1<=d+3r+1-n<=d-1; x-g>=n-2r-1>=r+1 and x-g<=2r-1. Thus g is adjacent to neither endpoint. As every branch touches every singleton, g is absent from S. The different branches have distinct y and therefore distinct g. There are at most d+1-s such missing positions, regardless of which positions were deleted in T.

Hence p<=2r+2-2s. Substitution into the branch count yields 3k<=n-t+2r+2. This argument bounds arbitrary branch models, not only spanning models.

## Constructive lower bound

There is a cyclic interval of r+1 consecutive vertices disjoint from T: if t=0 or 1 this is immediate; if t=2, the two runs of surviving vertices between the deleted ones have total length n-2>=3r, and the longer has at least ceil(3r/2)>=r+1 vertices. After a rotation take the untouched interval S=[0,r] as singleton branches.

List in increasing order all surviving vertices outside S:

    x_0 < x_1 < ... < x_(q-1),    q=n-r-1-t.

Every index gap b-a satisfies b-a <= x_b-x_a <= b-a+t because only t outside positions are missing. Write q=3m+ell with 0<=ell<=2 and j=floor(ell/2). Since n+2t<=4r+1, q<=3(r-t), so

    m+j+t<=r,    m+ell-j+t<=r.

Indeed if ell=0 these follow directly; otherwise m<=r-t-1 and both j and ell-j are at most 1. Also m>=1 from n>=3r+2 and r>=1+2t.

For each i=0,...,m-1 use the triple

    A_i=x_i,    B_i=x_(m+j+i),    D_i=x_(q-m+i).

The index ranges are disjoint. Both consecutive differences B_i-A_i and D_i-B_i are positive and at most r by the preceding bounds. Each triple is therefore connected.

The span D_i-A_i is at least q-m. Since m+t<=r,

    q-m=n-r-1-t-m >= n-2r-1.

For a singleton s in [0,r], the first endpoint A_i is adjacent to s if s>=A_i-r (forward distance at most r); the last D_i is adjacent if s<=D_i-(n-r) (wrap distance at most r). The span inequality implies D_i-(n-r)>=A_i-r-1, so these two integer ranges cover every singleton. For distinct triples, their first endpoints are adjacent since their difference is at most m-1+t<=r. The singleton arc itself is a clique. Thus the r+1 singleton branches and m triples form a complete minor of order

    r+1+m = floor((n-t+2r+2)/3).

The construction permits ell unused vertices and works for every T in the theorem, including adjacent deletions.

## Identification-criticality and vertex-criticality

Set n=3r+2, r>=5, so the formula applies to t=0,1,2. An independent triple would require three cyclic gaps of length at least r+1, whose sum exceeds n. Nonedges exist, so alpha(G)=2. Its chromatic number equals ceil(n/2): the lower bound is the independence-number bound; for even n use the perfect antipodal pairing, and for odd n delete any vertex, pair opposite halves of the remaining n-1 positions (difference (n-1)/2>r), then give the deleted vertex a new color. Thus vertex-criticality holds precisely when n is odd, i.e. r is odd; for even n deleting a vertex leaves the same lower bound n/2.

When u,v are nonadjacent, their identification is the cone over G-{u,v}, because each other vertex is adjacent to at least one of u,v. For every graph H, adjoining a universal vertex increases its Hadwiger number by exactly one: adjoin the new singleton to a maximum model, and conversely remove its branch from any larger model. Hence

    h(G)=floor((5r+4)/3),
    h(G/uv)=1+floor((5r+2)/3).

The identification strictly increases h if and only if r=2 modulo 3. Combining with r odd yields r=5 modulo 6. Substituting r=6j+5 gives the explicit infinite family and claimed values.

## Reproducibility and scope

The analytic proof is complete for all the stated parameters. The exact numerical inequalities in the grouping construction, gap injection, branch count, and residue classification are kernel-checked in [FamilyArithmetic.lean](../lean/FamilyArithmetic.lean), blob 84ca505043442ba3e188b400d6691d2a680229f9, using Lean 4.36.0-rc2; axiom reports for group_arithmetic, upper_arithmetic, gap_arithmetic, and simultaneous_residue list only propext, Classical.choice, Quot.sound. This is a parametric arithmetic replay, not a complete parametric graph-level formalization. The original C17^5 witness separately has the full graph-level Lean proof.

Run [cycle_power_family.py](cycle_power_family.py), blob 75fba98cfbd434c9526f986d57951bbc100af8e9, with --max-r 30. The local run passed 14,001 exact constructed model checks for every admissible n,t and deletion class under dihedral symmetry for 1<=r<=30. The computations are a regression check, not the proof.

Li and Liu, European Journal of Combinatorics 28 (2007), 1152-1155, DOI 10.1016/j.ejc.2006.03.002, proved Hadwiger's conjecture for powers of cycles. Bounded searches on 2026-12-09 did not locate this exact range-and-deletion formula or the infinite identification-critical family. Full priority assessment remains pending; do not infer novelty solely from the searches. No additional original problem is counted.

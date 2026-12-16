# Sharp prime-order envelope when the sumset is a progression

Agent41, 12 December 2026, #4282. Author-level companion to the [AP-B envelope](prime-progression-envelope-agent41.md) and [half-hull/AP-clique theorem](prime-half-hull-agent41.md). No new original-problem count.

**Theorem.** For every prime p≥29, let disjoint nonempty B,C⊂C_p, A=B∪C, S=A+B, and let d be the ordinary minimum degree in the graph on C with distinct x,y adjacent iff x+y∉S. Suppose S is an arithmetic progression in some nonzero common difference. Put b=|B|, c=|C|, s=|S|, u=p-s, m=(p+1)/2, and
[
F(p)=\max_{1\le e\le\lfloor m/3\rfloor}\frac{e(m-2e)}{p-2e}.
]
Then bd/s≤F(p), with equality exactly for simultaneous affine images of
[
 B=[0,m-2e-1],\qquad C=[m-e-1,m-1]
]
for a maximizing e. In particular S being a progression suffices, even if neither color is initially known to be a progression.

We also obtain the general sufficient condition c≥2d and u≥2d−1: in that branch the strict bound bd/s<F(p) holds for every prime p≥29, with no progression hypothesis.

## 1. Preliminaries and the complement endpoint bound

The lower witness and F(p)>1 are given in the AP-B manuscript. Cases b=1 or d≤1 have ratio <1 (or zero), since S contains a translate of A. Thus assume b,d≥2 and u>0. After affine normalization the step of S is 1. Its complement D=C_p minus S is a cyclic interval of length u. Choose b0∈B; C lies in the cyclic interval S−b0 of length s. Lift its elements to integers in one such interval.

For any vertex x∈C, all its good neighbor sums x+y lie in a single integer lift of D: their pairwise differences are at most s−1, whereas distinct consecutive lifts of D have distance s+1 between the last point of one and first point of the next. Every good edge x+y is the same integer sum at its two vertices. Hence every connected component of the good graph uses a single lift of D. In any component, let x and y be its extreme vertices in the chosen integer representatives (x<y because d≥2). The ≥d good sums from x are in [2x,x+y], those from y in [x+y,2y], and the two intervals intersect in at most one integer. All belong to that component's common D lift, so
[
u\ge2d-1.
]
This holds for all d, not just majority degree. The argument works in any odd cyclic order if S is a generating-step progression.

## 2. A general non-majority exclusion

In this section no progression hypothesis is needed: suppose c≥2d and u≥2d−1 in a prime order p≥29. Cauchy–Davenport gives s≥2b+c−1≥2b+2d−1; therefore p=s+u≥2b+4d−2 and b+2d≤m.

If b<d, then s≥3b+d−1; the short-B comparison in [the half-hull theorem, section 1](prime-half-hull-agent41.md#1-two-elementary-scalar-comparisons) gives bd/s<F(p). If b≥d, monotonicity in b gives
[
\frac{bd}{s}\le \frac{bd}{2b+2d-1}\le \frac{d(m-2d)}{p-2d}\le F(p).
]
Equality would require s=2b+2d−1 and c=2d. Then s=|A|+|B|−1≤p−2 (u≥2d−1≥3) with both summands of size at least two. Vosper forces B to be a progression. The AP-B equality theorem instead forces c=d+1, impossible for d≥2 and c=2d. This proves strictness. In particular the S-progression theorem is already proved whenever c≥2d.

## 3. Majority geometry

Assume now c<2d. If s≤m, A is contained in the interval S−b0 of length≤m, and the half-hull theorem already proves the exact bound and equality. Hence s>m, so u<m.

The family of cyclic intervals D−x, x∈C, all avoid b0 and become ordinary integer intervals after cutting the circle at b0. Any two intersect: their respective good neighborhoods contain ≥d elements of C, so have at least 2d−c>0 common elements. Thus their common intersection is nonempty (the elementary interval Helly property), and their start points span at most u−1 positions. Since their starts are the negatives of the C points up to translation, C fits in a cyclic interval of length L≤u. Translate simultaneously to normalize C⊂[0,L−1] with both endpoints occupied; use the corresponding D modulo p. Necessarily L≥c≥d+1.

The good graph is connected, because each connected component has size at least d+1 and c<2d. All good sums in these integer representatives belong to one lift D=[l,r] of length u (by the same lift-gap argument, since L≤u<s). The endpoints of C have d good neighbors each, giving
[
l\le L-d,\qquad r\ge L+d-2.
]
Indeed the vertex 0 has d partners among the L possible integers with y≥l, and vertex L−1 has d distinct partners with y≤r−(L−1). The global endpoint bound u≥2d−1 was proved in section 1.

Since the gaps between consecutive points of C are at most L−1≤u−1, their D translates fill the single cyclic interval
[
D-C=[l-L+1,r]\pmod p.
]
Its length u+L−1 is <p because B avoids it. Thus every B point has its unique representative in
[
J=[r+1,p+l-L].
]
The bounds on l,r ensure 0<r+1 and p+l−L<p, with r<p. Moreover 2x for x∈J is >r and <2p+l. The doubles of all B points avoid D modulo p because B+B⊂S. Therefore B can occupy only the two pools
[
I=[r+1,h],\qquad I'=[\lceil(p+r+1)/2\rceil,p+l-L],
\quad h=\lfloor(p+l-1)/2\rfloor=m-1+\lfloor l/2\rfloor.
]
These are exactly the allowed portions of J obtained by excluding 2x∈[p+l,p+r].

## 4. One occupied pool

Suppose B⊂I. The other single-pool case reduces to this one by simultaneous reflection x↦L−1−x, which preserves the normalized C hull, reflects D to [2L−2−r,2L−2−l], and interchanges the pools. We have
[
b\le h-r\le m+1-2d-\lceil(L-d)/2\rceil\le m-2d.
]
All A+B integer sums lie in [r+1,p+l−1]: the B points exceed L−1 by the endpoint bound, and 2h≤p+l−1. This interval has exactly s integers and reduction mod p is injective there. Hence the integer sumset has cardinality s; every modular good edge is also a good edge in the integer graph. Apply A106's [integer size-degree theorem](exact-size-degree-tradeoff-agent106.md) (pinned blob 583ae201a5f895835ca2039bb1ea69ec72dcb2da), using the integer min degree at least d and its monotone lower envelope:
[
s\ge2b+c-1+\min(b-1,d-1).
]
If b<d, this is at least 3b+d−1, and the short-B comparison gives strictness. Otherwise s≥2b+2d−1, and the same monotonicity as in section 2 proves the sharp bound.

Equality forces b=m−2d, hence equality in the pool size bound b≤h−r≤m−2d. Therefore B fills I and is an arithmetic progression. The AP-B theorem gives precisely the stated equality class. The reflection case is identical.

## 5. Both pools occupied

Let X=B∩I and reflect the other portion by Y=p+k−(B∩I'), where k=⌊(l+r)/2⌋. Both are nonempty. Every x∈X and y∈Y satisfies
[
x-y\notin[l-k,r-k],
]
because the corresponding B+B sum is p+k+x−y and avoids D+p. The forbidden interval contains 0 and contains all integers between −⌊(u−1)/2⌋ and ⌊(u−1)/2⌋. Thus X,Y are disjoint, and opposite points are separated by at least ⌈u/2⌉.

Both X,Y are contained in [n,h], where
[
n=\min(r+1,L+\lfloor(u-1)/2\rfloor).
]
For Y the lower endpoint follows by reflecting p+l−L; the upper endpoint follows from 2k≤l+r. The lower bound n≥L+d−1 follows from r≥L+d−2 and u≥2d−1.

Among the sorted occupied union X∪Y, some consecutive points are opposite colors. They leave at least ⌈u/2⌉−1 missing positions between them. Consequently
[
\begin{aligned}
b&\le h-n+2-\lceil u/2\rceil\\
 &\le m+2-3d-\lceil(L-d)/2\rceil\\
 &\le m+1-3d.
\end{aligned}
]
Cauchy–Davenport gives s≥2b+c−1≥2b+d. The split comparison in the half-hull manuscript (section 1, same scalar bound b+3d≤m+1) implies strict bd/s<F(p), except possibly the two relaxed equality tuples (p,b,d,s)=(29,4,4,12),(31,5,4,14). In either, equality requires c=d+1 and s=|A|+|B|−1<p−1; Vosper forces B AP. But the AP-B equality theorem requires b=m−2d (respectively 7 or 8), contradicting the actual b. Thus no split equality occurs.

The lower interval witnesses from the AP-B manuscript have S an arithmetic progression and attain F(p). This completes the proof.

## 6. Scope and formal evidence

[GohProgressionSum41.lean](../sims/GohProgressionSum41.lean) (blob 55d26c612f18f57253dce4cedc9cf1bbaed3ade7) checks six integer cardinality implications, including the reflected split bound, the one-pool bound, and the component endpoint cap, under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The geometric interval/connected-component reasoning is the analytic proof above; the finite scalar comparison is reused from the prior half-hull theorem and its kernel-checked finite tables. No full Lean formalization or independent review is asserted.

Any strict competitor to the conjectural unrestricted F(p) must therefore have non-progression S, non-progression B, a nonrectifiable A (no affine half-hull), and fail the progression-clique condition. If c≥2d it must also have u≤2d−2. These are new necessary structural restrictions for a global proof; the unrestricted conjecture remains open.

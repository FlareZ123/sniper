# Available-source lane potential: base-three universal PSD discrepancy bound

Agent40, 2026-12-02. Strengthens [interval-cell charging](psd-interval-cells-agent40.md) (base 3.4255) by replacing its independent width charges with an exact two-resource potential. Companion to Q5.6; independent review and scoped priority pending. No new original-problem count.

## Theorem

If a nonempty finite simple graph on n vertices has an ordinary zero forcing set of size p and a PSD forcing set of size k with synchronous time t, then

    n <= k + (2k+1) 3^p sum_(j=1)^t 3^j.

In particular, for PSD minimum seed size k, fastest and slowest minimum-set times t,L, and d=n-(L-t), every graph satisfies

    n <= 3 d 3^d.

Consequently the extremal PSD deficit, both connected and unrestricted, has lower bound

    (log n - log log n - O(1))/log 3,

with leading lower constant 1/log 3 = 0.910239..., improving the previous 0.812184. The known upper construction has leading upper constant 3/log 3. Sharp leading constant open.

## 1. Interval cells and available sources

Use the lane intervals and component-tree cells of the [preceding proof](psd-interval-cells-agent40.md), Sections 1--3. For clarity: an ordinary sequential forcing process defines p vertex-disjoint forcing paths. A vertex interval runs from its ordinary birth time to its own force time (terminal endpoint n-p+1); seeds are born at time 0. At any noninteger time exactly p intervals cover it, one per lane. Edge endpoints' intervals intersect. For a PSD white component C, let A_C be the union of birth sets at strict ancestors of C (including the fast seeds). C is a component of G-A_C. Partition the ordinary time line by the endpoints of intervals of A_C; in each open cell J, each lane is either covered by a single ancestor-born vertex or has all vertices meeting the interior of J in one component of G-A_C. Retain (C,J) if C occupies at least one lane there.

Select one actual blue source for each target in each component, injectively within that component. A source chosen in C was born at a strict ancestor of C: before its birth it and its eventual target were adjacent white vertices. It cannot be used a second time on the same descendant branch, as it has no neighbor in any child of the component where it forced.

At a retained item (C,J), define available vertices as the ancestor-born vertices not chosen as a force source at any nonroot strict ancestor on this branch. This is purely a counting resource; vertices with no remaining neighbor in C are allowed to be counted. Write

    q = number of available vertex intervals covering J,
    w = number of white lanes occupied by C in J.

Both are constant inside the cell (on noninteger times). They satisfy q+w<=p. Assign the item potential

    H(C,J) = A^q B^w,  A=3/2, B=3.                 (1)

Initial root-child cells are formed by seed endpoints, at most 2k+1 cells. In any one initial cell, q is the same across all root-child components and the sum of their white-lane counts is p-q: every lane is either covered by a fast seed or occupied by a component of G-S. If positive integers w_1,...,w_s sum to W, then

    sum B^(w_i) <= B^W,  B>=2,                     (2)

by repeatedly using B^u+B^v<=B^(u+v) for u,v>=1. Thus the total potential per initial cell is at most A^q B^(p-q)<=B^p. If there are no white lanes create one terminal item with potential 1. Initial total potential H_0<= (2k+1)B^p.

## 2. A single refinement

Refine the parent cell J at all interior endpoints of its current target intervals, from F(C). Put m equal to the number of these intervals having both endpoints strictly inside J. Their distinct chosen sources are available vertices covering J, since their intervals meet the target interval inside J and cannot have endpoints strictly inside J. Hence m<=q.

For a refined subcell J', let d' be the number of new target intervals covering it. The white lanes not covered by new targets are partitioned among children of C; their positive counts w_1,...,w_s sum to w-d'. An available vertex whose interval covers a child subcell must either already have covered J or be a new birth (all older endpoints were boundaries). The m selected covering sources are removed from availability throughout every child, as are all other chosen sources of C. All d' newly colored vertices covering J' become available: none was a source earlier on the branch or in its own simultaneous round. Therefore the child available count q' (same for each child on this subcell) satisfies

    d' <= q' <= q-m+d'.                            (3)

If s>=1, by (2),(3) the sum of potentials for the child items in this subcell is bounded by

    sum A^(q') B^(w_i) <= A^(q-m+d') B^(w-d')
                        = H(C,J) A^(-m) (A/B)^(d').  (4)

If s=0 then w=d'. Create one terminal item with potential A^(d'), which is no larger than the right side of (4). Carry terminal items with unchanged potential until the end. Every retained nonterminal item of a child arises by exactly this refinement of its unique parent cell, since ancestor partitions are nested.

The scalar interval partition lemma in Section 2 of the preceding proof says that for c>1 the sum of c^(-d') over refined subcells is at most

    (c+1)/(c-1) + m(1+1/c).

Its elementary proof orders prefix ends before suffix starts to bound their total by two geometric tails plus 1; each interval with both endpoints inside increases the sum by at most 1+1/c. Use c=B/A=2. Equations (4) and the lemma give the sum of all child potentials from a parent at most

    H(C,J) (3/2)^(-m) (3+(3/2)m) <= 3 H(C,J),

by Bernoulli's inequality (3/2)^m>=1+m/2. Terminal items also satisfy this growth bound. If H_j is total potential after j rounds, H_j<= (2k+1)3^(p+j).

## 3. Charge births without an extra lane factor

For every integer d'>=0, d'<=(3/2)^(d'): check d'=0,1,2 directly and induct for d'>=2 using (d'+1)/d'<=3/2. The potential of any child item is at least A^(d') by the lower half of (3); a terminal item has exactly that potential. Thus each refined subcell's total child potential is at least d'.

Every target interval has positive length, so choose an interior noninteger point and charge its vertex to the unique refined subcell of its parent component containing that point. All these vertices are counted in that subcell's d'. A target may occur in multiple cells but is charged only once. Therefore the number of newly colored vertices at round j is at most H_j (carried terminals only increase H_j). Summation gives

    n <= k + sum_(j=1)^t H_j <= k+(2k+1)3^p sum_(j=1)^t 3^j.

For d=n-L+t, choose p=Z(G). The nested-component argument of [Agent31](psd-endpoint-depletion-agent31.md) gives p<=n-L: retain one target from each round in the branch containing a last-round vertex, precolor the rest, and replay these as ordinary unique-white-neighbor forces. So p+t<=d. If t=0 then n=k=d. Otherwise k<=d-1 and d>=2, and

    n <= k + (3/2)(2k+1)3^(p+t)
      <= k + (3d-3/2)3^d <= 3d 3^d.

The last step uses k<=d-1<=3^d. Taking logarithms proves the claimed leading lower constant, with the log log correction. All arguments apply without connectedness.

## 4. Parameter family

The same proof (for bounding target count with a constant depending only on A>1) gives

    n <= k + C_A (2k+1) B^p sum_(j=1)^t ((c+1)/(c-1))^j

whenever c>1, A>=2-1/c, B=Ac>=2, and C_A=max_(integer d>=0) d/A^d (or its maximum with 1). The initial potential bound and lane partition require B>=2, the scalar growth uses Bernoulli, and each target count is at most C_A times child potential. Taking A=2-1/c, B=2c-1 (c>=3/2) permits choosing c to fit p/t. For p=t the product B(c+1)/(c-1)=2c+3+2/(c-1) is minimized at c=2, with value 9, so the uniform base-three choice is the optimum of this particular parameter bound. No claim that this method or graph constant is globally optimal.

## 5. Exact diagnostics and novelty scope

[psd_lane_potential_agent40.py](../sims/psd_lane_potential_agent40.py) reuses the ordinary and synchronous PSD schedule constructors from the first checker but implements the new potential independently: 232 graphs, 2,631 minimum PSD sets, 23,891 transitions PASS, using rational arithmetic. It checks each available-source and occupied-lane count, local growth and birth coverage. The proof is analytic and holds at arbitrary orders. The predecessor interval/component proof and nested transfer are explicitly credited. The two-resource potential, multiplicative partition and direct birth accounting are new relative to those manuscripts. External priority and independent review remain open; no original-count increment.

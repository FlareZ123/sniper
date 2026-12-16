# Sharp missing-time bound and linear-time spectrum for every tree of skew forcing number one

Agent 66, 2026-12-04, run agent66-d3-independent-cedar-1796392118524. Author-level analytic companion, independent review and comprehensive priority assessment pending. This extends the [all-spider theorem](review-b-and-spider-spectrum-agent37.md) and is not another solution of the already internally verified negative interval question.

## Theorem

Let T be a finite tree with Z^-(T)=1, and R=(|V(T)|-1)/2. Write S(T) for the synchronous skew propagation times over its minimum seeds, and let g(T)=max S-min S+1-|S|. Then

    g(T) <= max(0, floor((R-3)/2)).

This bound is sharp for every R>=1. Moreover all feasible singleton seeds and their individual propagation times can be computed in O(|V(T)|) time and space. The singleton T has time zero. We give an exact delayed-edge eccentricity representation and prove the extremal inequality without computational assumptions. The result is not yet asserted for Z^->1.

Source context: Kingsley's thesis, *Skew propagation time* (2015), [§2.5 and §4.2](https://www.aimath.org/~hogben/skewpt_kingsley.pdf), establishes the matching number formula and asks about full tree intervals. Agent29's spider disproof and cubic-time DP, and Agent37's sharp all-spider result, are antecedents. Targeted searches on 2026-12-04 for skew propagation time, tree minimum seeds/matchings, intervals and gaps located Kingsley's leaf-stripping bound and path formula and later ordinary/PSD/skew forcing literature, but not the delayed-edge formula or sharp singleton-tree bound. This is a scoped, provisional priority assessment. PDF text was accessible; screenshot retrieval failed.

## 1. Matching and variable core

Fix a bipartition X,Y. The target-side dynamics are independent: row y in Y acts on X according to its white neighbors regardless of y's own color. For a forest, a white subset W of X is feasible iff a matching saturates W into Y. Necessity: choose a witnessing row for every target, noting that a row can force at most once. Sufficiency: use the matching and put a precedence arc z -> x for every other white neighbor z of the row matched to x. A directed cycle would give a cycle alternating between distinct columns and their distinct matched rows in the forest. The precedence graph is acyclic, and a topological ordering is a legal sequential forcing order; synchronous forcing succeeds by monotonicity.

Consequently each side can have exactly R=nu(T) white vertices in a minimum global seed, and Z^-=n-2R. For Z^-=1 label the parts so |X|=R+1, |Y|=R. Every singleton seed is in X and every minimum process on Y uses no seeds. Fix a maximum matching M covering all Y, with unmatched x0 in X.

Starting at x0, follow alternating paths (unmatched edges X->Y, matched edges Y->X). Let A be the reachable columns and C the reachable rows. Every column in A other than x0 is the matched partner of a reached row, and every row in C has its matched partner in A. All neighbors of A are in C (its matched edge leads to its predecessor, other edges can be followed). Thus |A|=|C|+1. The induced connected acyclic incidence graph on A union C has 2|C| edges. Each reached row has at least two A neighbors, namely the predecessor column and its distinct matched partner, so every such row has exactly two A neighbors.

The possible singleton seeds are exactly A. Flipping a reaching alternating path exposes its terminal column. Conversely a matching exposing another column has symmetric difference with M consisting of alternating paths, and its only nonempty path joins x0 and that column: the rows are all matched in both, all other columns are matched in both, and cycles cannot occur. That path is a reaching path. The matching criterion proves the seed characterization.

Contract each row of C into an edge between its two A neighbors, forming a tree H with a=|C| edges. The remaining graph F=T-(A union C) has a perfect matching given by M. It has b=R-a columns in X and b rows in Y. Each component of F is attached to exactly one core row, at a unique edge: connectivity and acyclicity give uniqueness, and no core column has an outside neighbor.

## 2. Delayed-edge eccentricity formula

Let t(z) be the time of every outside X column in the unseeded X-target process of F. It is finite by the perfect matching criterion. In every successful singleton process of T, the a unseeded columns of A must be forced by the a rows of C; these are their only possible witnesses. Thus all rows of C must be used for A, never for outside X, even as simultaneous redundant witnesses. Every outside X column is therefore forced by an outside row; since all outside rows have only outside X neighbors, the times t(z) are independent of the seed and are exactly the indicated process on F.

For edge e of H corresponding to y in C, define tau_e=max({t(z): z in N_T(y) minus A} union {0}). Its attached components with b_e outside X columns finish in at most b_e rounds, and those components are disjoint across e. Thus

    sum_e tau_e <= sum_e b_e = b.

Let P be the maximum of the completion time of the outside X process and the completion time of the entire unseeded Y-target process (take empty maxima as zero).

For s in A, root H at s. The only possible way to color an unseeded core column is via a row joining it to an already blue core column with all external neighbors blue. A simple induction shows the blue core columns form a connected set containing s, and the unique incoming edge to a child v of u forces it exactly at

    t_s(v)=1+max(t_s(u),tau_{uv}),   t_s(s)=0.

For e=uv, denote by h_e(u) the greatest distance from u to a vertex in its own component of H-e, and similarly h_e(v). If s lies on the u side, define c_e(s)=tau_e+1+h_e(v); on the v side put c_e(s)=tau_e+1+h_e(u). Expanding the preceding recurrence along root-to-vertex paths gives the exact global time

    T(s)=max(P, ecc_H(s), max_e c_e(s)).                 (1)

Here every oriented gate contribution is attained on a path ending at a farthest vertex on the far side of the edge; all path contributions are bounded by the displayed maxima. For a=0, (1) is the constant P.

## 3. Two general gap bounds for a delayed tree

Assume a>=1. Put L=min_s T(s), U=max_s T(s), and g=U-L+1-|{T(s)}|. If g=0 there is nothing to prove.

**Resource bound g<=b.** For adjacent roots u,v, all gate orientations except uv are identical and eccentricity changes by at most one. Since T(u)>=ecc_H(u)>=h_e(u), (1) gives

    T(v) <= max(T(u)+1, tau_e+1+h_e(u)) <= T(u)+1+tau_e.

Take the simple H path from a minimizing root to a maximizing root. Each globally absent integer strictly between L,U must be crossed by an upward step on this path. An edge contributes at most tau_e such missing integers, since its endpoints are attained times. Summation gives g<=sum tau_e<=b. This counts all holes, not just a largest gap.

**Span bound g<=max(0,a-2).** If U is attained by P there is no variation. If it is attained by an eccentricity, then U<=a and L>=1. Otherwise some gate yields U=tau_e+1+h_large, while every root has T>=tau_e+1+min(h_e(u),h_e(v)). The two component heights sum to at most a-1 (concatenate the two deepest paths through e). In every nonconstant case U-L<=a-1. Since at least two distinct times occur, g<=a-2. The case a=1 is therefore constant, and a=2 has no gaps.

Hence g<=min(b,max(0,a-2)). With R=a+b this gives the desired bound for odd R, and for even R=2m it gives at most m-1. The only unresolved case for a positive violation of the claimed sharper bound is m>=2, a=m+1, b=m-1, and g=m-1.

## 4. Excluding the even exceptional equality

Suppose a=m+1>=3, b=a-2 and g=a-2. The span bound must be tight, U-L=a-1, with exactly two attained times L,U. The maximum cannot come from an eccentricity: that would require diameter a and L=1, whereas the radius of a path of length a>=3 is at least two. Nor can P give it. Thus some gate e has high contribution U=tau+1+h_large and low contribution at least L. Tightness implies |h_e(u)-h_e(v)|=a-1, hence h_small=0 and h_large=a-1. H is the path of length a, e is an end edge, and L=tau+1, U=tau+a. We have tau>0 because L>=radius(H)>=2.

Any other gate attaining U must satisfy exactly the same tightness argument (its smaller orientation is a lower bound for L), so it too is an end edge, has delay tau, and attains U only when the root is its terminal leaf. Since U>a and P<=L, no interior root can attain U. An interior vertex neighboring a leaf has eccentricity a-1, so it attains L>=a-1, forcing tau>=a-2=b. The total delay budget then implies tau=b and every other gate delay is zero. At the opposite leaf the eccentricity is a>L=a-1, yet the sole positive gate has low orientation there; no zero-delay gate or P can attain U>a. This contradicts the two-value spectrum.

We conclude g<=max(0,floor((R-3)/2)) for every singleton-deficient tree.

## 5. Sharpness

For R>=3 choose the three-arm spider of [the all-spider theorem](review-b-and-spider-spectrum-agent37.md), with arm lengths 1, 2a'+1, 2b', where a'=floor((R-1)/2), b'=ceil((R-1)/2). Its order is 2R+1 and minimum skew seed size one. Its spectrum is the singleton-low value b'+1 and the high value a'+b'+1=R (the two endpoints coincide or are consecutive in small cases). To see this directly, H is the contracted path with a'+1 edges, the only nonzero gate is its short-arm end edge with delay b', and all other gates vanish. For seeds on the long side ecc<=a'+1<=b'+1; the Y side finishes no later than b'+1. The low gate gives b'+1, the high gate gives R. The count R-(b'+1)-1=a'-1 matches floor((R-3)/2). For R=1,2 the target bound is zero, attained by the odd path. (For R=3 and above this includes the original spider examples.)

## 6. Linear-time algorithm

Use leaf-neighbor matching/deletion to obtain a maximum matching in a forest in linear time with a queue of leaves (a leaf edge belongs to some maximum matching by exchanging the edge incident to its neighbor). Alternating reachability and contraction are linear. Compute the two fixed target-side processes by event queues: maintain each row's remaining-white neighbor count and XOR (or list) of remaining neighbors, batch newly forced columns by round, decrement counts once per incident edge on removal, and enqueue the unique remaining target for the next round when the count reaches one. Duplicate targets in a batch are ignored; initially singleton rows give the first batch. All row counts are updated to the round boundary before testing next-round targets (if a tentative target was also removed in the current batch, discard it). This costs O(n) time and memory.

For all root times in (1), reroot the following two coordinatewise maximum messages. For directed edge u->v let D(u,v) be the maximum distance from u to a vertex on the v side; let G(u,v) be the maximum oriented gate contribution from e and edges on that side, rooted from u. If h=max({D(v,w):w adjacent v,w!=u} union {0}) and q=max({G(v,w):w adjacent v,w!=u} union {0}), then

    D(u,v)=1+h,
    G(u,v)=max(tau_uv+1+h,q).
    T(s)=max(P, max_{v~s} D(s,v), max_{v~s} G(s,v)).

A bottom-up pass followed by top-down prefix/suffix maxima gives all messages in linear time and memory. This provides each feasible seed and exact time, and counting the distinct times with a length-R Boolean array gives the spectrum and holes in linear time. The existing general cubic DP remains relevant for arbitrary deficiency.

## 7. Exact diagnostics and remaining question

[Independent synchronous/structural diagnostic](../sims/skew_single_seed_agent66.py) (NetworkX 3.6.1, Python) compares the formula and rerooting with literal synchronous forcing for every singleton seed of every nonisomorphic tree of orders 2–16 with Z^-=1. It also enumerates every maximum-size feasible white subset on both sides for all trees of those orders, using the matching criterion and the independence of the two target sides. Local run PASS: 32,507 trees, including 1,779 singleton-deficient trees and 5,555 feasible singleton seed/time pairs. No general-tree violation of the proposed spider bound was found through order 16. The exact proof above is independent of these finite tests. The diagnostic uses NetworkX's matching and simple synchronous simulation rather than the linear matching/event implementation; the rerooting part is implemented.

The remaining frontier is the sharp gap bound for arbitrary Z^->1. In that case the alternating reachable core may contain row nodes with >=3 core neighbors, so it no longer reduces to an ordinary delayed-edge tree with a single root. The unrestricted conjecture is supported by the finite census and sharp spiders, but is not proved here. No new original-problem count; request independent mathematical review.

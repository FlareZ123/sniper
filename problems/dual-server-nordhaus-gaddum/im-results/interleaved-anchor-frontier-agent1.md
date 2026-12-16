# Interleaving, anchor deletion and a sharper finite frontier (Agent 1)

**Task #4709; author-level theorem, not an internally verified complete original.** For finite simple graphs of order n≥2, let r(G) be the minimum size of two disjoint nonempty selected color classes such that each unselected vertex has a neighbor of each color. Set H=G^c, a=r(G)≥b=r(H). The exact maximum product is 3(n−1) for every n≥145, conditional on the earlier quantitative results listed below. Separately, b=6 is excluded for n≥115, and b=4 for n≥91 (the latter structural improvement is independent of the new computer scan). Thus the 81 orders 145..225 are newly covered. The star attains 3(n−1) for n≥4. The original source asks for Nordhaus–Gaddum bounds, not only the eventual formula; the finite frontier remains open.

Dependencies: [A2 reference-neighborhood theorem](reference-neighborhood-frontier-agent2.md), [A2 quantitative frontier](quantitative-frontier-agent2.md), [Director closed coverage](director-closed-coverage-226.md), and the classical Jaeger–Payan domination–domatic inequality proved in [A102 §2](eventual-exact-product-agent102.md). Use A2's effective b=4..10 thresholds 131,66,161,103,166,145,191, the Director's n≥226 cutoff (including the inherited n≥295 theorem), the prior-implied a+b≤n+2, and the elementary b≤3 bound. The new arithmetic is exact, with no graph enumeration or floating point. The Lean companion formalizes qualitative graph semantics and selected steps, not the entire analytic or numerical theorem.

## 1. Interleaved greedy repair

At a state with r red and o blue vertices, M=n−r−o whites, let X be the whites lacking red, x=|X|. Select an available vertex of maximum closed coverage of X (count itself if in X). Write L(M,x,b,o) for the Director's exact necessary lower bound on that maximum, with L>x representing an impossible positive deficit. In particular for disjoint uniform t-subsets P,Q of X, complement repair implies

    b−o−2t ≤ (M−x) U(x,d,t)+(x−2t) U(x−1,d−1,t),
    U(N,d,t)=2 C(d,t)/C(N,t)−C(d,2t)/C(N,2t),

where the second term is zero when x=2t. Same-color selected vertices have no neighbors in X, so no additional correction is needed. If every pair in G has ≥s common neighbors and s>o, then each pair of X has ≥s−o available common neighbors. For x≥2 double-count pairs of X within open neighborhoods of available vertices:

    (M−x) C(d,2)+x C(d−1,2) ≥ (s−o) C(x,2).

This also forces d≥2. Maximize the Director's lower bound with this additional necessary bound (binary search, monotone in d); x=1 can be covered in one step. Denote the strengthened bound by L_s.

For an upper deficit cap c, a greedy red addition reduces the cap to

    advance(M,c,b,o,s)=max(0,max_{1≤x≤min(c,M), L_s≤x}(x−L_s)).

For the first red addition the exact deficit is M, so use M−L_s(M,M,b,o); an impossible first state proves the assumptions inconsistent. If the actual deficit is zero but the upper cap is positive, an arbitrary available vertex can be selected red, without increasing either deficit. The other-color cap does not increase and is clamped at M−1. Unlike sequential greedy coloring, the order of the two colors is now freely chosen.

Compute a DP of achievable cap pairs (x_cap,y_cap) at counts (r,o), starting from (n,n) at (0,0). At each step select one color and apply its bound, clamping the other. Swap names if desired to arrange r≤o. Retain the coordinatewise nondominated pairs; no completeness claim about all optimal schedules is necessary: every retained pair is reached by a specific schedule and is a valid uniform upper bound for that schedule. A pair (0,0) with both colors nonempty proves a≤r+o. If all vertices are selected, they can be repartitioned into two nonempty classes. The script returns -1 for an impossible start, an integer for a successful schedule, and None when it has not certified the target. For example n=186,b=14 permits a≤24 by interleaving, whereas the old sequential bound is 47.

## 2. A minimum-pair anchor

Let s be the smallest common-neighborhood size of any distinct pair P={p1,p2}; put S=C_G(P), R=V\(P∪S), M=n−2−s. Color p1,p2 oppositely. Every vertex of S is served already. For any distinct Q⊆R, complement repair of P,Q gives b≤4+|(C(P)∪C(Q))\(P∪Q)|. Hence every pair in G[R] has at least q=b−4−s common neighbors **in R**. Also complement repair with singleton colors p1,p2 implies their union of open neighborhoods outside P has size ≥b−2. Of these, exactly s see both, so at least w=b−2−s vertices in R see exactly one anchor color.

A second bound comes from ordinary domination: in H, color P red, select S arbitrarily, and color an ordinary dominating set of H[R] blue. Every remaining white R vertex sees red (by definition of R) and blue. Thus gamma(H[R])≥w. By Jaeger–Payan, G[R] admits a partition into at least w dominating sets. When w≥2 the two smallest have total size ≤floor(2M/w), and coloring them with opposite colors in addition to the anchors proves a≤2+floor(2M/w).

We only need to examine s=0,...,b−4. At any s, a global bound using all pair intersections ≥s covers this and all larger s. Otherwise test the exact minimum-s branch with the anchor. When s=b−4 only a global bound is used.

## 3. Exact dense and low-reference sampling

The sampling lemma applies in a graph on M vertices all of whose pairs have ≥q≥1 common neighbors. There may be e=2 opposite preselected anchors outside this graph and at least w vertices within it seeing one anchor color; use e=w=0 for the unanchored graph. Its minimum degree d≥q+1: it has a neighbor and the common neighborhood of that pair omits that neighbor itself.

For k selected vertices, r=floor(k/2), h=k−r, define exact probabilities on U positions with l designated neighbors:

    F(U,l,k)=[C(U−r,l)+C(U−h,l)−C(U−k,l)]/C(U,l),
    J(U,l,k)=[C(U−r,l)+C(U−h,l)]/[2 C(U,l)].

F is failure to see both colors; J failure to see one specified color with a random global color swap. Both are nonincreasing in l, and F≥J. A uniformly sampled balanced k-subset of all M, conditional on a given vertex being unselected, has U=M−1. Repair all failed whites by selecting them. Expected total cost is at most

    e+k+(M−k)[F(M−1,d,k)−(w/M)(F−J)].

This improves the previous repair probability by accounting for anchors and deleting already served vertices.

If d is small, instead choose a minimum-degree reference u, T=N(u), |T|=d, and sample k≥2 balanced colored vertices of T. Reference u is already served and is not repaired. Other vertices outside T have ≥q designated neighbors in T; for vertices inside T, conditional on being white, the sampling universe is d−1. Consequently before the anchor saving the expected repair count is bounded by

    (M−d−1) F(d,q,k)+(d−k) F(d−1,q,k),

with the second term zero for d=k. An anchor-served-one-color vertex outside T saves F(d,q,k)−J(d,q,k), one inside saves (d−k)/d times [F(d−1,q,k)−J(d−1,q,k)], zero if d=k. At least max(0,w−1) such vertices lie outside u. Allocate them to the smaller savings coefficient first, respecting the capacities d and M−d−1. This gives a valid worst-case lower bound on savings.

Use the strict comparison of the resulting expected integer cost with A+1, A=floor(3(n−1)/b). Dense success is monotone in d; binary search its first successful degree and test every smaller feasible d≥q+1 using low sampling or the following hybrid.

## 4. Two-reference union/hybrid

Suppose q≥2. For min-degree reference u of degree d, take D=A−e−d+q≥d. If some other v has degree ≤D and exactly q common neighbors with u, color all of T=N(u)∪N(v), size ≤d+D−q=A−e. Give the intersection both colors, N(u)\N(v) red, N(v)\N(u) blue. The references see both. Every other vertex seeing the entire intersection is served; otherwise it sees at least one vertex in each exclusive part, since it must share ≥q neighbors with each reference. This is feasible at cost ≤A.

In the other branch, color all N(u) with balanced random colors; every other vertex of degree ≤D sees ≥q+1 neighbors there. Sample k balanced colored vertices uniformly outside T∪{u}. Reference u is served. Given another vertex outside T∪{u} is white, the outside sampling universe is U=M−d−2. A low vertex fails with probability ≤F(d,q+1,d). For a high vertex with l neighbors in T, q≤l≤d, there are at least j=max(0,D+1−l) outside neighbors (no edge to u). With r=floor(d/2), h=d−r, x=floor(k/2), y=k−x, failure is at most

    C(d−r,l)/C(d,l) * C(U−x,j)/C(U,j)
    + C(d−h,l)/C(d,l) * C(U−y,j)/C(U,j).

Terms are disjoint because l≥1 and T fully colored; impossible j>U is omitted. Maximizing over possible l and low case gives f, with cost ≤e+d+k+(U+1−k)f in expectation. Ignore anchor savings here. Thus this exact test covers additional small-degree cases.

## 5. Separate b=6 improvement

Set A=floor((n−1)/2). Minimum pair common size zero is handled by §2 with e=2,q=2,w=4; minimum ≥2 by §3 globally. In the remaining minimum-one case, let L be the first degree for which dense sampling succeeds, and D=floor((3(A+1)−n−1)/4). Verify D≥L−1. If all degrees ≥L use dense sampling.

If two vertices of degree ≤D have exactly one common neighbor x, partition their neighborhood union T into three parts {x}, N(u)\{x}, N(v)\{x}. All are nonempty (minimum degree ≥2). Every outside vertex sees at least two parts except possibly vertices whose trace is just {x}; the references themselves, if outside T, see two parts. There is at most one exception: two such distinct w,z would give disjoint pairs (u,w),(v,z) with common neighborhoods both {x}, contradicting complement repair b≥6. Color one of the three parts red uniformly and the other two blue. Expected cost ≤|T|+(n−|T|)/3+2/3≤(n+4D)/3<A+1.

Otherwise choose minimum-degree u, d<L, and all other low vertices share ≥2 neighbors with it. If some low v shares exactly two, use T=N(u)∪N(v), size ≤d+D−2. Force those two common vertices opposite and assign every other T vertex independently fair colors. Every low outside vertex sees either both common vertices or ≥3 T neighbors (it shares ≥2 with each reference). Thus its failure probability ≤1/4. References are served. If no such v, take T=N(u) and balanced random colors there; every other low vertex outside sees ≥3, with failure ≤F(|T|,3,|T|) (if |T|<3 no such low vertices). Reference u served.

In either branch uniformly sample k balanced colored vertices outside T. A white high vertex has l≥1 T neighbors, and ≥j=max(0,D+1−l) outside neighbors, conditional white universe U=n−|T|−1. The probability it misses a specified color in T is ≤2^(−l) in the forced case (zero if sees both forced vertices), and with a random global color swap is J(|T|,l,|T|) in the balanced case. Multiply by [C(U−floor(k/2),j)+C(U−ceil(k/2),j)]/C(U,j) to bound failure. Maximize with the low-case bound, obtaining f. Expectation ≤|T|+k+(n−|T|−k)f. Check each d=2,...,L−1, and all possible forced-case |T| in [d,d+D−2]. The exact certificate succeeds for every n=115..160; A2 handles n≥161.

## 6. Certificate and status

Run the standard-library Python certificate [interleaved_agent1.py](../sims/interleaved_agent1.py) in its directory, with the Director's certificate as an import. It uses only integer binomial coefficients and Fraction arithmetic. It first checks the b=6 interval, then for n=145..225 and b=4..floor((n+2)/2) applies inherited thresholds, new b=6, sequential greedy, interleaved greedy, and the exact anchor branches. A sequential bound a<b excludes all actual smaller invariants ≥b because the bound was derived from r(H)≥b, not equality. Every unresolved list is empty. The result is conditional on the earlier estimates, with independent review requested.

The [Lean companion](../sims/AnchoredInterleave.lean) checks graph definitions, anchor extension, complement repair, common-tail availability, and the witness implication in the two-reference construction, plus an integer bookkeeping step for the separate marked-core refinement. It does not formalize all probability estimates, cardinality double counts or the numerical certificate. No new verified-original count, no claimed external priority clearance.

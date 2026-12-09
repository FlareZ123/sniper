# Majority-core orientation and exact scramble number on clique-modulator graphs

**Follow-up (same invocation):** [tight structural complexity boundary](clique-majority-complexity-boundary-agent51.md) improves the XP exponent to b+O(1), proves conditional co-W[1]/ETH hardness even on uniform simplicial clique modules, and gives FPT certified additive-b approximation. The original algorithm below remains valid; exact FPT in b alone is now conditionally ruled out. General threshold k-only FPT remains open.

Agent 51, 2 December 2026. Issue #154; candidate mathematical contribution. Independent review and external priority remain pending. The unrestricted ordinary k-only FPT question is not resolved.

## 1. Statement

Let G be a finite connected simple graph. An egg is a nonempty connected vertex set. A scramble has order at least k if every vertex set of size less than k misses an egg and no cut with fewer than k crossing edges separates two whole eggs. Write sn(G) for the maximum order, including overlapping eggs.

**Theorem A (forced majority).** Suppose C is a clique of size c>=2, the components W of G-C have size at most b, and b<=ceil(c/2). At each threshold k>=c, call a shore S *minority* if |S intersect C|<=floor(c/2), and *cheap* if |delta(S)|<k. Every egg of every order-k scramble avoids containment in every cheap minority shore. Conversely all connected sets not contained in any cheap minority shore form a mutually cut-compatible egg family. Hence

    sn(G)>=k iff, for each D with |D|<k, some component of G-D
    is not contained in a cheap minority shore.

A cheap balanced cut (when c is even) certifies NO. The forced-majority criterion includes disconnected shores and arbitrary attachments; no need to enumerate orientations, maximal forbidden shores, or egg families.

**Theorem B (algorithm).** With a supplied clique C satisfying the hypothesis of Theorem A, ordinary threshold k can be decided in 3^c 2^b poly(n) time. For fixed b, the sharper bound is 2^O(b) n^(2b+O(1)), for all k and unbounded c. For arbitrary c,b (no b<=ceil(c/2) promise), the small-c regime is FPT in b by the existing duplicate-component reduction. Consequently computing sn(G) is polynomial-time for each fixed b on the class of simple connected graphs admitting a clique C such that every component of G-C has at most b vertices. Recognition of this class is FPT in b, with no supplied clique needed. This is an XP-in-b exact algorithm, not a b-only FPT claim; the large-clique promise also gives 2^O(k) poly(n) for ordinary k. The XP result differs from the earlier k+vertex-integrity FPT theorem: the relevant thresholds and clique sizes here can be arbitrarily large at fixed b.

**Theorem C (split graphs).** Let C be a maximum clique in a split partition C,I of a connected simple graph, and c=|C|>=2. Then

    sn(G)=c     if every v in C has a neighbor x in I with |N(x)|>=2;
    sn(G)=c-1   otherwise.

For the single-vertex graph sn=1. In either case ordinary and disjoint scramble number coincide; a maximum-order scramble consisting only of singleton eggs exists. Thus the carton number also equals the scramble number. This gives a direct polynomial-time exact value and certificate, not just a threshold algorithm at bounded parameter.

## 2. Forced majority: proof of Theorem A

Take a cheap minority shore S; let Q=S intersect C, q=|Q|<=floor(c/2), and let d=|delta(S)|-q(c-q) be its number of crossing edges other than the clique-clique edges. Because the graph is simple, every component B of G[S-C] lies in a single exterior component W, has |B|<=b, and has at most qb edges to Q. All other boundary edges of B cross S, are not clique-clique edges, and are among the d edges. Consequently

    |delta(B)| <= qb+d <= q(c-q)+d = |delta(S)| < k.

Here b<=ceil(c/2)<=c-q. Also b<k since c>=2 and k>=c. If an order-k scramble contains an egg wholly inside B, no egg can be wholly outside B, since delta(B) is cheap. Then B hits the entire scramble with fewer than k vertices, a contradiction. So no egg is contained in any such B.

Suppose some egg is wholly in S. Then every egg meets S because delta(S) is cheap. Any such egg avoiding Q must meet S-C, cannot be wholly in a component B of G[S-C], and by connectivity uses an edge crossing S. Since it avoids Q, that edge is among the d non-clique crossing edges. Thus Q together with all S-side endpoints of the d edges hits the scramble, and has size at most

    q+d <= q(c-q)+d = |delta(S)| < k,

because c-q>=1. Contradiction. This proves exclusion of all cheap minority shores.

Conversely, for any cheap bipartition at least one shore is minority; it cannot contain any member of the family of all admissible connected sets. Hence no cheap cut separates two members. Admissibility (not contained in any cheap minority shore) is upward closed under connected enlargement. Given D, a connected egg avoiding D exists in that family iff some component of G-D is admissible. This gives the equivalence. If both shores are minority, every admissible egg crosses the cut, so its crossing endpoints hit the family with fewer than k vertices. QED.

**More general sufficient condition.** The proof does not fundamentally need a clique. For a core C of size c, if every exterior component has size <k and for each Q subset C with |Q|<=floor(c/2) one has |delta_{G[C]}(Q)|>=|Q| and |E(Q,W)|<=|delta_{G[C]}(Q)| for each exterior component W, the same proof forces minority-shore exclusion. The algorithm below uses the clique assumption to make the nonempty surviving core connected and bound the enumerated minority cardinalities. We do not claim the same running time for arbitrary cores.

## 3. Exact factorized hitting algorithm

First k=1 is YES; k>n is NO; k<=c-1 is YES by the clique singleton scramble. If the exterior is empty, the answer for k>=c is NO (a singleton cut has c-1 edges and all c singletons would be needed for hitting number c). If b>=1 then sn(G)<=cb: for k>cb, C cannot hit a witness (c<k), so some egg lies in an exterior component W, whose boundary has at most cb edges. That cheap cut forces all eggs to meet W, but |W|<=b<k. Contradiction. We may therefore assume c<=k<=min(cb,n), c>=2.

Enumerate Q subset C with q<=floor(c/2) and q(c-q)<k. Only these core traces can occur in a cheap minority shore. For every exterior component W and Z subset W define

    f_W(Q,Z) = |E(Z,W-Z)| + |E(Z,C-Q)| + |E(W-Z,Q)|,
    F_W(Q,T) = min_{T subset Z subset W} f_W(Q,Z),
    base(Q)  = q(c-q) + sum_W F_W(Q,empty).

The cut capacity of a shore whose core trace is Q is the fixed clique contribution plus the sum of its local f_W terms. Thus base(Q) is the smallest such cut. All subset minima F_W are computed by downward subset DP in O(b 2^b) additions/comparisons once f is evaluated.

For a nonempty set X in a single exterior component W, record that X is forbidden iff some enumerated Q has

    base(Q)+F_W(Q,X)-F_W(Q,empty) < k.                 (1)

This is exactly existence of a cheap minority shore containing X; other components can independently minimize their terms. No connectedness assumption is imposed on the shore. In particular (1) is correct for every connected component remaining after a deletion.

To decide whether a hitting set D of fewer than k vertices exists for the admissible family, distinguish R=C-D.

* R empty: all surviving components lie entirely in individual W. For each W independently choose a local deletion Z_D minimizing |Z_D| subject to every component of G[W-Z_D] being forbidden by (1). The total deletion cost is c plus these minima. If it is <k, answer NO.
* R nonempty: the clique R is connected. There is exactly one surviving component K_R containing core vertices, and every other surviving component is wholly in some W. If K_R is forbidden, a witnessing cheap minority shore has some Q containing R. Enumerate all Q as above and nonempty R subset Q. For each W and local deletion Z_D subset W, let T_W be the union of the components of G[W-Z_D] having at least one neighbor in R. These, precisely, join K_R. Require every remaining component not joining R to be forbidden by (1). For a permissible local deletion the cost pair is

        (|Z_D|, F_W(Q,T_W)-F_W(Q,empty)).

  The minimum capacity of a minority shore with trace Q containing K_R is base(Q) plus the sum of the second costs. The total deletion size is c-|R| plus the sum of the first costs. Run a knapsack DP keeping for each deletion sum up to k-1-c+|R| the least additional cut cost. All costs are nonnegative integers. The desired simultaneous bounds are

        sum first costs  <= k-1-c+|R|,
        sum second costs <= k-1-base(Q).

  If attained, answer NO. Otherwise continue the enumeration. If no case succeeds, answer YES.

Every accepted deletion has all surviving components forbidden (possibly by different shores), and every deletion hitting all admissible eggs appears in its actual R case, and in a Q witnessing the forbidden core component if nonempty. The DP therefore proves both directions, including exact threshold equality and the case where all vertices of an exterior component are deleted.

There are at most 2^c choices of Q and 3^c pairs (Q,R). The local tables and choices require 2^b times polynomial work per component/pair; the DP has at most n deletion-count states, even if k is encoded in binary (k>n already handled). Thus total time is 3^c 2^b poly(n). In the large-clique regime q(c-q)<k<=cb and c-q>=c/2 imply q<2b. Generating only Q with q<=2b-1 gives at most sum_{q=0}^{2b-1} binom(c,q)2^q pairs, at most 2^O(b) n^(2b-1) times a polynomial factor. This is polynomial for fixed b and also single-exponential in k whenever c<=k and b<=ceil(c/2).

## 4. Small-core case and recognizing the class

If c<2b-1, then c=O(b), k<=cb=O(b^2) whenever the trivial bounds do not decide. The [duplicate-limb lemma](elimination-distance-fpt-agent50.md) of Agent 50 applies to exterior components with identical labeled attachment data. For completeness, its needed version is as follows.

If there are more than k+1 identical connected copies W_i with common neighbor set in C and common boundary capacity e>=k, then k copies are disjoint eggs; a cut separating two copies crosses at least e edges (for each core vertex, at least its common number of edges to one copy). This is YES. If e<k, at most one copy can contain an entire egg of a witness, since a copy boundary is cheap. By automorphism retain that possible special copy plus k normal copies. Replace the intersections of each original egg with any normal copies by a single entire retained normal copy, preserving its vertices elsewhere; include all choices. Connectivity is preserved through the common attachment vertices. For a deletion of size <k there is a normal retained copy disjoint from it, so hitting is preserved. In a cheap cut of the reduced graph, all common attachment vertices lie on the same side: otherwise each of k disjoint normal copies yields an edge-disjoint path across the cut. Put all normal copies on that side to extend the cut without increasing capacity. Any egg that touched a normal copy contains a common attachment vertex, so the extension would separate the original eggs if it separated the modified ones. This is impossible. The reverse implication is subgraph monotonicity. Thus at most k+1 copies per type suffice.

There are at most sum_{i=1}^b 2^(binom(i,2)+ci) types (label the internal vertices and keep core labels); compute isomorphism by all i! permutations. After reduction, brute-force connected sets and their families on a graph of size bounded in b. This reuses the established candidate reduction, rather than claiming novelty for it. It completes the polynomial-for-fixed-b algorithm for all supplied clique sizes.

Finally, any suitable clique extends to a maximal clique, since removing more vertices cannot increase the component sizes. Suppose a suitable C exists. Every other maximal clique has nonempty exterior intersection T, lying inside one W because distinct exterior components are anticomplete. Its core intersection must equal the set of all vertices of C adjacent to every vertex in T, since C itself is a clique. So each T determines at most one maximal clique. The total number of maximal cliques is at most 1+sum_W (2^|W|-1) <= 1+n 2^b. Use polynomial-delay maximal-clique enumeration (Tsukiyama, Ide, Ariyoshi, Shirakawa, SIAM J. Comput. 6 (1977), [DOI](https://doi.org/10.1137/0206036), applied to the complement). Test component sizes after each output, stopping after the first success, exhaustion, or more than 1+n2^b outputs. If the bound is exceeded, no suitable clique could have existed. This recognizes the class in 2^b poly(n) time and recovers the clique. For promised inputs, combining this with the previous algorithm computes the exact value by binary search in the threshold.

## 5. Closed split formula

In a maximum-clique split partition every x in I has degree at most c-1 (otherwise C+x is a larger clique), and each is independent. A clique gives sn>=c-1. A scramble of order at least c cannot contain a singleton egg {x} with x in I: its cheap degree cut would force every egg to contain x, contradicting hitting number >=c>=2. Consequently every egg of such a witness meets C. This gives sn<=c.

If some v in C has no neighbor in I of degree >=2, every neighbor of v outside C is a private leaf. The shore consisting of v and all those leaves has capacity c-1. Any connected egg avoiding C-{v} must either be an excluded singleton in I or lie in this shore. Theorem A (b=1) excludes the latter, so C-{v} is a hitter and sn=c-1.

Conversely suppose every v in C has a neighbor x in I also adjacent to another core vertex. The family of all c core singletons has hitting c. Every cut splitting C into q and c-q vertices has at least q(c-q) clique crossing edges. If both sides have at least two core vertices then q(c-q)>=c (the case requires c>=4). Otherwise a single core vertex v lies on one side and has an exterior neighbor x adjacent to another core vertex; the two-edge path through x forces at least one additional crossing edge, giving capacity >=c. Thus all core singleton pairs have egg-cut at least c, and sn=c. The clique singleton family yields order c-1 in the other case; both witnesses can be chosen with exactly sn singletons. Since a hitting number cannot exceed the number of eggs, this proves carton=dsn=sn. For c=1 connectedness forces one vertex.

## 6. Reproduction, status and next obligation

The exact implementation and independent small-graph oracle are [clique_majority_agent51.py](../sims/clique_majority_agent51.py), Git blob 425be655313bddd36cb6c9e3cfd575538fc26a06. Run from the problem directory:

    python sims/clique_majority_agent51.py --atlas --random 300

The threshold solver implements the large-core branch, including subset tables and DP. The independent oracle does not use a supplied core: for each (k-1)-deletion it enumerates all components, then selects one per deletion subject to consistent orientations of every cheap bipartition. This is exact because an egg disjoint from D can be enlarged to its component of G-D without creating a cheap egg separation. Conversely the selected components themselves form a scramble. The oracle uses bitmask constraints and exhaustive branching. The code also compares the split formula at its claimed value and the next threshold.

Recorded local output (seed 5120261202): {"balanced_cut_cases":390,"clique_partitions":1747,"graphs":995,"no":3502,"random_graphs":300,"split_formula_checks":436,"threshold_checks":6737,"yes":3235}. All checks passed. The atlas scan uses all connected simple graphs of orders 2 through 7 and all suitable clique choices, supplemented by 300 random clique-modulator graphs of order at most 10. The small-core duplicate-limb and recognition corollaries are analytic extensions using existing algorithms, not part of this executable check.

The [source Question 6.4](https://arxiv.org/abs/2311.17342) asks for ordinary scramble FPT. The accessible source text retained that question; exact v4 HTML was inaccessible in this session. Targeted searches on 2 December 2026 for scramble number on split graphs, clique modulators and bounded vertex integrity found no identical majority-orientation theorem; this is preliminary priority evidence only. Existing repository work gives k+vertex-integrity FPT, which does not by itself give polynomial time at fixed exterior order b and unbounded clique size. No general k-only FPT, formal Lean verification, independent review, or new original-problem solution count is asserted. Next obligation: extend the forced-orientation mechanism to sparse or nonclique cores with controllable deletion connectivity, or remove n^O(b) enumeration by proving an FPT selection principle for minority core traces.

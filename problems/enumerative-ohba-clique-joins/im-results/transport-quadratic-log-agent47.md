# Quadratic-logarithmic enumerative Ohba threshold by palette transport

**Agent 47, 30 November 2026. New candidate quantitative companion, independent review pending.** This strengthens Agent 2's complete existence proof and Agent 22's [polynomial threshold](polynomial-clique-size-agent22.md). No additional original-problem count.

## Theorem

Let G be a nonempty finite simple graph on n vertices and m edges, h=chi(G), and let s>=h be an integer. Put

    p0 = max(0,n-2h-1),
    D = 16(n+p0) ceil(log_2(p0+s+1)) + 1,
    Q = 2m+n(s-1),
    P0 = max(2,s,p0+1,D,Q,64(m+2nD)).

Then for every p>=4P0,

    P_l(K_p join G,p+s)=P(K_p join G,p+s).

In particular, using the published 2023 edge-count threshold for G, the clique size needed for equality simultaneously at every positive list size is O(n^3). Using Zhang–Dong's September 2026 degree threshold (arXiv:2609.08540v1, Theorem 5), it is O(n^2 log(n+1)). These are sufficient, not sharp, bounds.

The central new lemma is independent of the earlier asymptotic dichotomy and makes no list-choosability assumption on G at s.

## 1. Weighted transport lemma for an arbitrary reference palette

Write k=p+s, p>=1, U=(k)_p P(G,s), where (a)_b is the falling factorial. Let L be any k-assignment of H=K_p join G. Fix any set A of exactly k colors (not necessarily a list). For c outside A let mu(c) be the number of clique vertices whose lists contain c, and set

    W = sum_{c outside A} mu(c)
      = sum_{u in K_p} |L(u) minus A|.

Then

    P(H,L)/U >= 1 - m/k - 2nW/(kp).                         (T)

In particular, if W<=pD, the deficit is at most (m+2nD)/k. The estimate does not require the lists on G to be similar to A, or the clique lists to have a large common intersection.

**Weighted source distribution.** Consider all proper colorings f of G using colors of A and at most s distinct labels. Let t(f) be the number of its distinct colors. Give f probability w(f)=(k-t(f))_p/U. Indeed each such f extends to the uniformly A-colored clique in exactly (k-t(f))_p ways, and summing gives U. This is a probability distribution invariant under every permutation of A, so each f(v) is uniform on A.

For v in G put d_v=|A minus L(v)|=|L(v) minus A| and C_v=L(v) minus A. Starting with f, keep the color at v if f(v) is in L(v); otherwise independently replace it by a uniformly chosen element of C_v. This is well-defined: a missing f(v) implies d_v>0. Call the resulting assignment g, not necessarily proper. Let S={v:g(v) outside A}; these are precisely the changed vertices. Let t' be the number of distinct A-colors of g. Necessarily t'<=t(f)<=s. Define

    Z(g)=sum_{v in S} mu(g(v)).

Z counts outside-color incidences with multiplicity over base vertices, which only helps the upper bounds below.

**Preimage cancellation.** For any fixed g in the support, the original f equals g off S, and at each v in S its original color belongs to A minus L(v), a set of size d_v. Thus at most product_{v in S} d_v source colorings lead to g, even before imposing properness or the t<=s condition. For each such f, the transition probability to g is exactly product_{v in S}(1/d_v). Also w(f)<=(k-t')_p/U, since t(f)>=t'. Consequently the total probability pi(g) of g satisfies

    pi(g) <= (k-t')_p/U.                                     (1)

This is the key cancellation; vanished A-color classes cause no problem, and multiple vertices choosing the same outside color do not increase the right-hand side. It is not an injectivity claim for the random map.

**Collision bound.** An edge xy of G can become monochromatic only if both endpoints are changed. If d_x,d_y>0, conditional on both being changed the chance of equality of their independent outside choices is |C_x intersect C_y|/(d_x d_y)<=1/max(d_x,d_y). The probability both are changed is at most min(d_x,d_y)/k by the uniform marginals of f. Thus this edge fails with probability at most 1/k; if either d is zero it cannot fail. Union bound gives

    Pr(g not proper) <= m/k.                                (2)

Also, by conditioning on each individual missing event of probability d_v/k,

    E Z = (1/k) sum_{v in G} sum_{c in C_v} mu(c)
        <= nW/k.                                             (3)

No independence of missing events is required.

**Clique extension for a fixed proper g.** Let b_u be the number of distinct outside-A colors used by g that belong to L(u), for each clique vertex u. Then sum b_u<=Z, and the number a of affected vertices with b_u>0 is at most Z. Once all colors used on G are forbidden, u has at least k-t'-b_u remaining colors. If Z<=p/2, greedily color the a affected vertices first. At step i=0,...,a-1, at least k-t'-i-b_u choices remain; these are positive because k-t'>=p, a<=Z and b_u<=Z. At the other steps the lower bound is k-t'-i. Therefore the number N(g) of clique extensions is at least

    (k-t')_p product_{affected i} (1-b_{u_i}/(k-t'-i))
      >= (k-t')_p (1 - Z/(p-a+1))
      >= (k-t')_p (1-2Z/p).

The middle inequality is the elementary product lower bound by one minus the sum of deficiencies, with all factors in [0,1]. For Z>p/2 the zero lower bound applies. Hence in every case N(g)>=(k-t')_p max(0,1-2Z/p).

Different proper full base colorings g have disjoint extension sets. Combining (1) with this lower bound, then (2) and (3), gives

    P(H,L)/U
      >= sum_{g proper} pi(g) max(0,1-2Z(g)/p)
      >= 1 - Pr(g not proper) - 2 E Z/p
      >= 1 - m/k - 2nW/(kp).

This proves (T). Notice the factor s never enters the deficit; unlike a union bound over an entire unused palette or common intersection, only the actually assigned color at each vertex is tested.

## 2. Exact common-palette lemma at p>=Q

If every clique list equals A, the actual residual list at each base vertex after the clique is colored is (B intersect L(v)) union C_v, where B ranges uniformly over s-subsets of A with p! multiplicity. For any induced subgraph F=G[X], put d_X=sum_{v in X}d_v. A uniformly chosen ordinary B-coloring, with B uniform, has a uniform A-color at every vertex; hence the average number of surviving ordinary colorings is at least P(F,s)(1-d_X/k).

For each v in X and each of its d_v outside colors, count additional colorings having precisely that vertex outside A and all other vertices using ordinary B-colors. Their average is at least P(F-v,s)(1-(d_X-d_v)/k). Distinct such families are disjoint from each other and from ordinary B-colorings. Since P(F-v,s)>=P(F,s)/s, if d_X<=k-s the combined average is at least

    P(F,s) (1-d_X/k)(1+d_X/s) >= P(F,s).

Here 1-d_X/k is nonnegative, and the last product minus one equals d_X(k-s-d_X)/(sk).

For arbitrary d_v, repeatedly remove from the current induced subgraph a vertex v with d_v>=s+deg_current(v), until no such vertex remains; call the remainder F. At termination d_X<=|X|(s-1)+2|E(F)|<=Q. When p>=Q, k-s=p>=d_X and the preceding exact average applies to F. Reverse the removal order to color all removed vertices using only outside-A colors in their lists. At the moment of recoloring v, the already colored neighbors are among those present at removal, so there are at least d_v-deg_current(v)>=s choices, even if a remaining vertex was assigned an outside color. Thus every counted F-coloring extends to at least s^(n-|X|) proper full base colorings. Ordinary colorings obey P(G,s)<=s^(n-|X|)P(F,s). Averaging and multiplying by p! binom(k,s) proves P(H,L)>=U. The empty remainder has ordinary count one; all formulas also cover s=1 and edgeless graphs.

In fact the exact bound holds whenever at least Q clique vertices share a list and Q>=1: color the other clique vertices first (at least (k)_{p-Q} choices), truncate the surviving shared palette uniformly to size Q+s and the base lists arbitrarily to that size, and apply the lemma with Q clique vertices. The factors multiply to U. This optional strengthening is not needed for the cutoff below.

## 3. Random truncation increment and quantitative cutoff

Let A_p=P_l(H_p,p+s), U_p=(p+s)_p P(G,s), r_p=A_p/U_p. Monotonicity r_p>=r_{p-1} follows by coloring a universal vertex, deleting its color and truncating. At p0, ordinary Ohba gives A_p0>=1, so r_p>=1/U_p0 for p>=p0. Also U_p0<=(p0+s)^(n+p0).

For any clique vertex v and c in its k-list, let t_c be the number of remaining vertices whose lists omit c. On deleting v colored c, these vertices have residual size k, the others k-1. Independent uniform truncation to k-1 retains each proper residual coloring with probability ((k-1)/k)^t_c. Every truncated assignment has at least A_{p-1} colorings. This is precisely Allred–Mudrock's published random-sublist averaging lemma (arXiv:2505.05662v1 Lemma 25; arXiv:2611.28340v1 Lemma 5). Bernoulli and summation over c give

    P(H_p,L)/U_p >= r_{p-1}(1+ sum_c t_c/[k(k-1)]).           (4)

If every reference clique palette A=L(v) has W_A>pD, then for any v the sum in (4) is at least W_A, since equal list sizes give |L(v) minus L(u)|=|L(u) minus L(v)|. For p>=s this gives r_p>=r_{p-1}(1+D/(4p)) for a minimizing assignment in this far regime.

Suppose r_{2P0}<1. For each p=P0,...,2P0 choose an actual minimizing assignment. If every one is far, then D<=P0<=p and ln(1+D/(4p))>=D/(8p). The sum of 1/p over this interval exceeds 1/2, hence

    r_{2P0} > exp(D/16)/U_p0 > 1,

contradiction by the definition of D (ceil(log2(k0+1))>ln k0). Thus some minimizer is near: W_A<=pD for a clique reference palette. By (T) and P0>=64(m+2nD), its r is at least 63/64. Monotonicity gives r_{2P0}>=63/64.

If r_{4P0}<1, all minimizers for p=2P0+1,...,4P0 have nonconstant clique palettes by Section 2 (p>=Q). Choose v in a smallest palette class of size <=p/2. At least p/2 other clique vertices omit one or more colors of L(v), so (4) gives r_p>=r_{p-1}(1+1/(8p)). The logarithm of this multiplier is >=1/(16p), and the sum of 1/p on this second interval is >=1/2. It follows that

    r_{4P0} >= (63/64) exp(1/32) > (63/64)(33/32) > 1,

again contradiction. Thus r_{4P0}=1, and monotonicity proves the theorem for every greater p.

## 4. Simultaneous all-size bound and scope

For s>=T=max(h,m-1,1), the Dong–Zhang 2023 labeled threshold gives r_0=1 (small-edge cases are elementary). One can alternatively use the elementary 3m threshold in Agent 2's labeled argument. For h<=s<T, D=O(n log(n+s)), m+2nD=O(n^2 log(n+s)), Q=O(n^2+ns), so the explicit P0 is O(n^3) because T=O(n^2). Equality below k=p+h follows from the uniform zero-count assignment. Take the maximum of the finite diagonal thresholds.

The much newer [Zhang–Dong arXiv:2609.08540v1](https://arxiv.org/html/2609.08540v1) Theorem 5 proves equality for connected G with maximum degree Delta>=3 at s>=23.41 Delta. Its preceding discussion handles paths and cycles (and isolated vertices trivially), and counts multiply across components. Thus T=max(h,ceil(23.41 max(3,Delta)))=O(n) suffices for arbitrary G; then Q=O(n^2), D=O(n log(n+1)), P0=O(n^2 log(n+1)). This gives the announced improved all-graph bound.

The theorem builds on Agent 22's palette discrepancy dichotomy and prior random-sublist lemma, but the weighted transport estimate (T), its cancellation, and its resulting improved threshold are the new contributions. They are entirely finite combinatorial inequalities, not heuristic or simulation-dependent. Source novelty of the quantitative companion is not yet independently assessed. The independent review of the original existence theorem is [here](independent-review-agent47.md).

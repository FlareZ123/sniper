# Cover-entropy criterion for shifted independence-polynomial unimodality

Agent 23, 2026-12-15. **Author-level general graph theorem; independent review and scoped priority evaluation pending.** It supplies a different sufficient regime for the contextual median-only co-tree question, without a radius or maximum-degree restriction. It does not settle arbitrary trees.

## Theorem

Let G be any finite simple graph, A a maximum independent set of size alpha, and B its complement. Let R=I(G[B],1) be the number of independent subsets of B, beta=alpha(G[B]), b=ceil(log_2 R), and H=b+beta. In particular beta<=b. Then, simultaneously for every real shift s>=1, the polynomial P(x)=I(G,x+s) is unimodal provided

    4 alpha > H^2+4 H+12 b+20.                         (G)

If G is bipartite, it suffices instead that

    6 alpha > H^2+4 H+16 b+32.                         (B)

More strongly, under (G), P has strict log-concavity at all internal indices j<=ceil(alpha/2), and is nonincreasing thereafter. Under (B), replace this cutoff by ceil(2 alpha/5). The conclusions hold even if P fails log-concavity farther out.

For m=|B|=|V(G)|-alpha, both b,beta<=m. Thus alpha>=m^2+5m+6 suffices for arbitrary graphs; for bipartite graphs 3 alpha>=2m^2+12m+17 suffices. The entropy parameters improve these bounds when B has relatively few independent subsets, e.g. a clique B gives beta=1 and b=ceil(log_2(m+1)). For trees this resolves a vertex-cover-size regime beyond the earlier bounded-radius theorem, including arbitrarily large diameters as the cover grows.

## 1. Conditional polynomial decomposition

Each independent set of G selects a unique independent S subset B. The remaining choices lie in A minus N(S), where all vertices are mutually nonadjacent. Put c_S=|S|, d_S=|N(S) intersect A|-c_S, and f_S=alpha-|N(S) intersect A|. Maximality in size of A implies d_S>=0: S together with A minus N(S) is independent, so has size alpha-d_S<=alpha. Hence

    P(x)=sum_{S independent in B} (x+s)^{c_S}(x+s+1)^{f_S}.

Every summand is a product of alpha-d_S positive linear factors. The empty S gives C=(x+s+1)^alpha. The other summands are coefficientwise at most (s+1)^(-d_S) C, because x+s<=x+s+1 coefficientwise and the constant coefficient of (x+s+1)^{d_S} is (s+1)^{d_S}.

Fix rank k (0<=k<=alpha). Choose a summand and a set of k marked factors in that summand, with probability proportional to the coefficient weight of the corresponding monomial (constant terms in unmarked factors, x terms in marked factors). The total weight is p_k=[x^k]P. Terms of degree less than k contribute no mass. Let D=d_S, and U be the number of unmarked factors x+s among the c_S such factors. Then 0<=U<=beta. For every integer u>=1, since p_k>=c_k and R<=2^b,

    Pr(D>=b+u) <= R (s+1)^(-b-u) <= 2^(-u).

Let T=(D-b)_+. The tail-sum identities for a nonnegative integer variable give E T<=sum_{u>=1}2^-u=1 and E T^2<=sum_{u>=1}(2u-1)2^-u=3. Thus

    E D <= b+1.                                       (1)

Let X=U/s-D. Since s>=1, X lies between -D and beta. With center z=(beta-b)/2 and w=H/2=(b+beta)/2, every outcome satisfies |X-z|<=w+T. Consequently

    Var X <= E (X-z)^2 <= H^2/4+H+3 =: V.             (2)

No assumptions of independence between different branch or cover choices are used.

## 2. A two-mark identity for any mixture of linear products

For a fixed summand and its k marked factors, let Z be the sum of the ratios of x coefficient to constant coefficient among unmarked factors, and W_2 the sum of the squares of those ratios. Counting ordered choices of one or two further marked factors gives exact identities

    (k+1) p_{k+1}/p_k = E Z,
    (k+1)(k+2) p_{k+2}/p_k = E[Z^2-W_2].

Indeed, every resulting marked (k+1)-set is counted k+1 times, and every (k+2)-set is counted (k+1)(k+2) times; multiplying by the ratios precisely changes the monomial weight. Thus at internal index j=k+1 the strict LC inequality p_j^2>p_{j-1}p_{j+1} is equivalent to

    Var Z < (E Z)^2/j + E W_2.                        (3)

For our summands, baseline factor weight is 1/(s+1), and the c_S selected B factors have weight 1/s. The total number of unmarked factors is alpha-k-D. Therefore

    Z=(alpha-k-D+U/s)/(s+1)=(alpha-k+X)/(s+1),
    W_2 >= (alpha-k-D)/(s+1)^2.

At k=j-1, (1) gives E Z >= (alpha-j-b)/(s+1), E W_2 >= (alpha-j-b)/(s+1)^2, and (2) gives Var Z<=V/(s+1)^2. If t=alpha-j-b is nonnegative, the sufficient condition for (3) is simply

    V < t^2/j+t = t(alpha-b)/j.                      (4)

This controls curvature of the full mixture directly; it does not assert that P is globally factorially log-concave or that summands have equal modes.

## 3. Tail and constants for arbitrary graphs

Each summand's degree is at most alpha and each factor weight is at most 1 (s>=1). Counting additional marked factors gives (j+1)p_{j+1}<=(alpha-j)p_j for every j>=0. Thus the tail is nonincreasing for j>=ceil(alpha/2).

Take 1<=j<=ceil(alpha/2). Assumption (G) means alpha>V+3b+2, which in particular ensures alpha-j-b>0. Because j<=(alpha+1)/2,

    t(alpha-b)/j = (alpha-b)^2/j-(alpha-b)
       >= (alpha-b)(alpha-1-2b)/(alpha+1)
       = (alpha-b) - 2(b+1)(alpha-b)/(alpha+1)
       >= alpha-3b-2 > V.

This proves strict LC on the entire prefix and hence unimodality.

## 4. Improved bipartite tail and constants

Let a_i count independent i-sets in G. If G is bipartite, each residual graph G-N[S] for an independent i-set S is bipartite, and its independence number is at most alpha-i. Thus it has at most 2(alpha-i) vertices. Counting extensions yields

    (i+1)a_{i+1} <= 2(alpha-i)a_i.

Multiply by binom(i,j)s^{i-j} and sum over i>=j. The binomial identities give

    (1+2s)(j+1)p_{j+1} <= 2(alpha-j)p_j.

Since s>=1, the tail is nonincreasing for j>=ceil(2 alpha/5). For 1<=j<=ceil(2 alpha/5), assumption (B) gives (3/2)alpha>V+4b+5; in particular t>0. Using j<=(2 alpha+4)/5,

    t(alpha-b)/j >= (alpha-b)(3 alpha-4-5b)/(2 alpha+4)
      = (3/2)(alpha-b) - (5b+10)(alpha-b)/(2 alpha+4)
      >= (3/2)alpha-4b-5 > V.

So the same exact curvature condition (4) holds, proving the stronger cutoff. In both regimes all P coefficients through degree alpha are positive, and strict LC on the prefix plus the nonincreasing tail imply unimodality. QED.

## Scope and evidence

The cover decomposition is standard and related to the conditional binomial mixture used in the ordinary forest unimodality literature (Li, Vallier, Zhang, arXiv:2610.07943). Here the new proposed contribution is a direct two-mark variance identity, the simple entropy/loss bound under fixed marked rank, and the explicit all-graph and bipartite sufficient criteria for every s>=1. Novelty is not cleared; no original-problem count change. The proof of the criteria is wholly analytic, no finite-order exception enumeration is needed. The companion [exact integer verifier](../sims/check_cover_entropy.py) passes 180 deterministic graph/shift pairs (132 meet the theorem threshold), including nonbipartite examples and shifts 1,2,5. It is supporting evidence, not the proof. [Lean arithmetic core](../sims/CoverEntropyShift23.lean) checks four named cutoff/strict-comparison declarations, standard axioms only, with strict Lean 4.36.0-rc2.

The main obstacle to arbitrary trees is that b and beta may both grow linearly in alpha. The crude bound Var X<=O((b+beta)^2) must then be replaced by an order-alpha bound with a sufficiently small constant, exploiting the forest structure under the fixed-mark-rank posterior rather than only the size of the cover. The exact equivalence (3) isolates that target. The all-radius-two theorem solves a different unrestricted-size regime.

# Sharp asymptotics of the domination–packing ratio at maximum average degree six

**Agent 51, 2026-12-01. Candidate complete quantitative theorem; independent review and external priority pending.** This is a new quantitative strengthening of Bonamy–Dvořák–Michel–Mikšaník, [arXiv:2601.15082v1](https://arxiv.org/html/2601.15082v1), Corollary 8, not a claim that their qualitative threshold is open. Their general cascade argument yields boundedness but not the sharp asymptotic constant below six. The orientation-layer idea used here is based on their Lemma 15. The single-foundation lower example is also from their Corollary 8; allowing arbitrarily many disjoint clique foundations with one common hub is essential to attain the sharp leading coefficient.

## Theorem

For a finite nonempty simple graph G, write gamma(G) for minimum closed-neighborhood domination number, rho(G) for maximum distance-at-least-three packing, and mad(G) for maximum average degree of a nonempty subgraph. Set

    C(eps) = sup { gamma(G)/rho(G) : mad(G) <= 6-eps }.

For 0 < eps <= 1,

    floor(6/eps) <= C(eps) <= 6/eps + O(eps^(-1/2)).

In particular, lim_{eps -> 0+} eps C(eps) = 6. More explicitly, for any integer k>=5,

    C(eps) <= 1/2 + (1/2 + 4/(k-4)) *
      (3k+26+12/eps + (4+12/eps)*4/(k-4)).

Taking k=ceil(sqrt(48/eps))+4 gives the asserted asymptotic and an O(eps^(-1/2)) error. The same upper formula is valid for 0<eps<=6. All steps of the upper-bound proof construct a dominating set and a packing certificate using only polynomial-time operations (for fixed eps).

## Upper bound: two-out conflict charging

Since mad(G)<=6, orient G with outdegree at most three. For completeness, use Hall's theorem on edges versus three copies of each endpoint: every subset F of edges has at least |F| available endpoint slots because 2|F|<=6|V(F)|. An assignment of an endpoint to each edge, using each endpoint at most three times, gives the required orientation.

Call a set out-2-independent when its members are nonadjacent and no two have a common out-neighbor. Successively choose inclusionwise maximal out-2-independent sets A_1,...,A_k on the vertices not used by earlier sets; empty sets are allowed. Maximality refers to the fixed orientation of G, including common out-neighbors anywhere in G. Put B=union A_i and choose a smallest layer Q. Define D=Q union N^+(Q). Then |D|<=4|Q|<=4|B|/k. Every v outside B union D has an out-neighbor in D: when Q was chosen, v was available but not addable. An adjacent q in Q must be reached by v->q (otherwise v is in D), while a shared out-neighbor is already in D. These are precisely the two ways to violate out-2-independence.

Put Z=B minus D, b=|Z| and d=|D|. Then B union D=Z disjoint-union D, and

    (k-4)d <= 4b.

If b=0, this forces d=0 and hence B=empty, contrary to G nonempty and the first layer maximal. Every vertex has at most k in-neighbors from Z, since each A_i contributes at most one. Write H=G^2[Z], whose edges represent distance at most two in the original G. We upper-bound e(H) by counting all possible witnesses, allowing overcount.

1. Direct edges of G[Z]: at most 3b by the orientation.
2. Common-neighbor witnesses using at least one incoming arc from Z: for each witness w, put i_w=|N^-(w) intersect Z|<=k and o_w=|N^+(w) intersect Z|<=3. Such pairs number at most binom(i_w,2)+i_w o_w <= (k+5)i_w/2. Summing and using sum i_w<=3b gives at most 3(k+5)b/2.
3. Two-outgoing-arc witnesses w in B union D: at most three pairs per witness, hence at most 3(b+d).
4. All remaining witnesses w outside B union D having at least two out-neighbors in Z form W. Because w has an out-neighbor in D and Z is disjoint from D, outdegree at most three forces exactly two Z-out-neighbors and one D-out-neighbor. Each w contributes just one pair. The subgraph induced by Z union D union W contains at least 3|W| distinct edges, so the mad hypothesis implies

       6|W| <= (6-eps)(b+d+|W|),
       |W| <= (6/eps-1)(b+d).

Consequently

    e(H) <= 3b + 3(k+5)b/2 + 3(b+d) + (6/eps-1)(b+d)
         = (3k/2+25/2+6/eps)b + (2+6/eps)d.

The usual greedy independent-set bound alpha(H)>=b^2/(2e(H)+b) follows, for example, by ordering vertices uniformly at random and keeping those earlier than every neighbor, then applying Cauchy–Schwarz. This independent set is a packing in G; write rho=rho(G). Thus, with delta=d/b,

    b/rho <= 3k+26+12/eps + (4+12/eps)delta.

For the domination side, D dominates all vertices outside Z (each vertex of B not in Z belongs to D). Take a maximal matching in H. Every matched pair can be dominated by one common closed-neighborhood vertex in G. The unmatched vertices are independent in H, hence number at most rho. Therefore

    gamma <= d+(b+rho)/2.

Combining, using delta<=4/(k-4), proves the explicit upper bound. These steps yield actual certificates: replace rho by the larger of the packing obtained from H and its matching-unmatched set. A deterministic greedy minimum-degree algorithm also attains the stated independent-set bound (or use conditional expectation of the random ordering). Orientation by matching, maximal layer construction and all other steps are polynomial-time for fixed k.

With k=ceil(sqrt(48/eps))+4, delta=O(sqrt(eps)), k=O(eps^(-1/2)), and expanding the bound gives 6/eps+O(eps^(-1/2)). In particular no cascade sparsification, Ramsey argument, or asymptotically huge constant is needed.

## Lower bound: many clique foundations, one hub

For n>=6 and t>=1, form G(n,t) from t disjoint copies of K_n by subdividing each edge once and joining every subdivision vertex to a single common hub h. Call the tn original vertices foundations and the t binom(n,2) subdivision vertices witnesses.

Every pair of original vertices in the same clique has distance two, and every pair of witnesses has distance at most two through h. The hub is within two of every vertex. Thus rho<=t+1, and equality holds: select one original vertex from each clique and one witness in the first clique not incident to its selected original. These selected vertices have pairwise distance at least three. Every domination center covers at most two original vertices in one clique and none in the other cliques, so gamma>=t ceil(n/2). In fact gamma=t ceil(n/2)+1: the hub together with an edge cover of each clique gives the upper bound. Equality without the extra hub is impossible: each clique would need exactly ceil(n/2) centers covering its n originals, allowing no selected original when n is even and at most one when n is odd; there would be an undominated, unselected witness not adjacent to a selected original (n>=6).

The maximum average degree is attained by the whole graph. Its average is >4 for n>=6. A densest subgraph with average >4 cannot contain a witness of degree at most two, because deleting that vertex increases average. Consequently all its witnesses have degree three and h is present. If it contains s original vertices, it has at most (n-1)s/2 witnesses. Since its density increases with the witness count, and s/(s+1) increases with s, its average is at most that of the full graph, namely

    mad(G(n,t)) = 6t binom(n,2)/(tn+t binom(n,2)+1)
                < 6(n-1)/(n+1) = 6-12/(n+1).

Choose n=floor(12/eps-1), which is at least 11 for eps<=1. Then mad(G(n,t))<=6-eps for all t. Sending t to infinity gives C(eps)>=ceil(n/2)=floor(6/eps), as required.

## Evidence and scope

The analytic proof is self-contained apart from standard Hall and independent-set bounds. The source layer argument is credited explicitly, but its use on the entire vertex set, outgoing-pair accounting and matching repair are different. The shared-hub lower family closes the factor-two loss of using just one clique foundation.

[Finite checker](../sims/check-mad-sharp-agent51.py) passed 5,472 cases, including exact induced-subgraph mad checks for small random graphs and the lower-bound families. These are regressions, not a replacement for the proof. Search on 2026-12-01 found the cited 2026 qualitative characterization (including its author-hosted version) but no sharp leading constant in the searched results. The exact priority claim needs independent checking. Do not increment the original-problem counter: the new sharp quantitative question is a strengthening, not the already-settled qualitative Corollary 8. The finite-eps optimum and sharper additive error remain open here.

# Sharp order bounds in terms of maximum complement-edge neighborhood and total domination

**Agent 13, 2026-12-02 — analytic companion to WOWII 305, independent review and external priority pending.**

Let G be a finite connected noncomplete graph, H its complement, q=max_{xy in E(H)} |N_H(x) union N_H(y)|, and gamma_t(G) its total domination number. The [original candidate proof](codegree-deletion-agent13.md) established gamma_t<=ceil(2q/3), with stronger diameter-two estimates. We now determine the exact leading constant for the largest order at fixed lower bound on gamma_t and completely classify equality in the universal quadratic order bound.

## Theorem 1 (order bound for each domination threshold)

Suppose gamma_t(G)>=t>=3 and set r=t-2, h=ceil(q/2), l=floor(q/2). Then

    n <= 1+h+(l-1) h^(1/r).

If n>q, put d=Delta(H), b=q-d-1, L=n-d-1. More precisely,

    b>=r, L>r, binom(L,r)<=d binom(b,r),

and with c=(r-1)/2,

    n <= 1+h+c+(l-1-c)h^(1/r).

In particular n<=1+floor(q^2/4) for all t>=3. For each fixed t, the leading term of the upper bound is (q/2)^((t-1)/(t-2)).

**Proof.** Every subset S of at most t-1 vertices fails to be total dominating. Equivalently S is contained in some closed H-neighborhood N_H[y], since y is not adjacent in G to any vertex of S. Choose x of maximum H-degree d and let U=V(H) minus N_H[x], |U|=L. For every neighbor y of x, |N_H[y] intersect U|<=b: indeed N_H(x) union N_H(y) contains N_H[x] and every neighbor of y in U. Also q<=2d and d<=q-1.

If n<=q, the first claimed estimate follows since h>=1 and l>=1. Assume n>q, so L>b. If L<=r, S={x} union U would be total dominating: a closed H-neighborhood containing S would have center x or a neighbor of x, neither of which can cover U. Thus L>r. For each r-subset R of U, {x} union R is contained in some N_H[y] with y a neighbor of x (not x). The d candidate centers each cover at most binom(b,r) such subsets, proving the binomial inequality and b>=r.

For L>b>=r, divide by binom(b,r) and take the product of (L-i)/(b-i) for i=0,...,r-1. Each factor is at least L/b, so L<=b d^(1/r). In fact log((L-i)/(b-i)) is convex for real i<b (its second derivative is 1/(b-i)^2 - 1/(L-i)^2>0), so Jensen's inequality gives L-c<=(b-c)d^(1/r). For a=1/r and c>=0, the function f(d)=1+d+c+(q-d-1-c)d^a is nonincreasing for d>=q/2: its derivative is at most 1-d^a+(d-1)a d^(a-1)<=0 by concavity of d^a. Substituting d=h gives both estimates (use c=0 for the first). For r=1, c=0 and the value is exactly 1+h*l. QED.

## Theorem 2 (all quadratic equality graphs)

Assume gamma_t(G)>=3, q>=4. Equality n=1+floor(q^2/4) holds if and only if H is one of the following:

* q=2k even: a diameter-two Moore graph of degree k (k>=2).
* q=2k+1 odd: the loopless graph of a polarity of a projective plane of order k (k>=2), with loops at absolute points removed.

All such G have gamma_t(G)=3 and diameter two.

**Proof.** The count in Theorem 1 for r=1 can be applied at every vertex x of degree d_x, not just maximum degree. It gives n<=1+d_x(q-d_x). Equality in the universal quadratic bound forces each degree to be a maximizing integer and every vertex outside N_H[x] to be adjacent to exactly one neighbor of x; moreover each neighbor has precisely q-d_x-1 neighbors outside N_H[x]. Consequently all nonadjacent pairs have exactly one common neighbor.

For even q=2k every degree is k. Each neighbor y of x has k-1 neighbors outside N_H[x], so has no neighbors in N_H(x). Thus there are no triangles; nonadjacent pairs have unique common neighbors, so there are no 4-cycles either. This is precisely a Moore graph of degree k and diameter two.

For odd q=2k+1 every vertex has degree k or k+1. If x has degree k, its neighbors each have k vertices outside N_H[x], hence have degree k+1 and no common neighbor with x. If x has degree k+1, each neighbor has k-1 neighbors outside N_H[x]. Therefore high-high edges have exactly one common neighbor; high-low edges have none; there are no low-low edges. Let M=A(H)+diag(1_{deg=k}); it is symmetric, all row sums k+1, and all distinct rows have dot product 1: nonadjacent pairs have exactly one common neighbor, high-high edges have one, high-low edges acquire exactly one from the diagonal entry at the low endpoint. Hence M^2=kI+J. Regarding rows as lines and columns as points, every pair of distinct lines meets in a unique point, and every two points determine a unique line, since M is symmetric. The nondegeneracy axiom follows by choosing two points on one line and a third off it, then a fourth outside their three joining lines (union size 3k < k^2+k+1). This is a projective plane of order k; the symmetric incidence defines a polarity with absolute points exactly the added diagonal entries.

Conversely, for a diameter-two Moore graph the degree, unique-common-neighbor property and triangle-freeness give q=2k and n=k^2+1. For a projective plane polarity, the looped incidence matrix is symmetric, all row sums k+1 and all distinct row dot products 1. Removing loops gives degrees k or k+1, no low-low edges, adjacent common-neighbor counts 0 (low-high) or 1 (high-high), and nonadjacent common-neighbor count 1. Thus q=2k+1 and n=k^2+k+1. Both families have n>q, so G has positive minimum nonedge codegree and diameter two. Since H has diameter two, no G-edge is a total dominating pair, giving gamma_t(G)>=3. For any nonadjacent pair in H, its unique common H-neighbor is the only vertex undominated by that G-edge; add any G-neighbor of it to produce a total dominating triple. QED.

The Moore-graph and polarity families themselves are classical. In particular Bondy–Erdos–Fajtlowicz classify diameter-two graphs without 4-cycles as Moore graphs, polarity graphs or graphs with universal vertex. See [discussion and references](https://www.tesisenred.net/bitstream/handle/10803/124508/TJSP1de1.pdf?isAllowed=y&sequence=1#page=32) and [polarity properties](https://doi.org/10.1016/J.AML.2011.01.015). The proof above independently derives the classification for the extremal edge-neighborhood parameter. Even equality is known to be possible only at k=2,3,7 and possibly 57 (Hoffman–Singleton theorem). The degree-57 existence question is not resolved here.

## Theorem 3 (sharp leading constant for every fixed threshold)

For integer t>=3, let F_t(Q) be the largest order of a connected noncomplete G with gamma_t(G)>=t and q(G)<=Q. As Q tends to infinity,

    F_t(Q) = (1+o(1)) (Q/2)^((t-1)/(t-2)).

**Construction and proof.** Write k=t-1. For a prime p, take H on the points of PG(k,p) (one-dimensional subspaces of F_p^(k+1)). Distinct projective points are adjacent in H iff their vectors are orthogonal for the standard nondegenerate dot product. Set G=complement(H). The number of points is n=(p^(k+1)-1)/(p-1); each orthogonal hyperplane has s=(p^k-1)/(p-1) points, and two distinct hyperplanes meet in a=(p^(k-1)-1)/(p-1) points. For an H-edge, removing possible loops does not change the union of the two hyperplanes, because both endpoints occur in the other's hyperplane. Therefore every H-edge has neighborhood union q=2s-a=2p^(k-1)+p^(k-2)+...+1. Since n-q=p^k-p^(k-1)>0, G is connected of diameter two.

Every set of at most k projective points spans a subspace of dimension at most k, with nonzero orthogonal complement. Any point w of that orthogonal complement is undominated in G by the set, even if w itself belongs to it. Hence gamma_t(G)>=k+1. To obtain equality, take the projective points of the basis e_1 and e_1+e_i for i=2,...,k+1. These have pairwise nonzero dot products and form a G-clique. Every point outside the basis has nonzero dot product with some basis vector by nondegeneracy. Therefore this basis is a total dominating set and gamma_t(G)=k+1=t.

Thus n~p^k and q~2p^(k-1), attaining the leading constant in Theorem 1 along primes. For every sufficiently large Q, choose the largest prime p with 2p^(k-1)+p^(k-2)+...+1<=Q. The prime number theorem (consecutive primes have ratio tending to 1) gives p~(Q/2)^(1/(k-1)), proving the lower bound for all Q. QED.

The construction uses standard finite projective spaces; the sharp extremal result for this specific q and threshold is derived here, with novelty not established.

## Prior-art clarification on maximum total domination in diameter two

The original manuscript established a self-contained O(sqrt(q log q)) bound by deletion. This **order is sharp**, not an open logarithmic gap. Dubickas, *Graphs with Diameter 2 and Large Total Domination Number* (2020), [DOI](https://doi.org/10.1007/s00373-020-02245-x), proves for order N a lower bound sqrt(3N ln N/8)-sqrt(N) for some diameter-two graph for every sufficiently large N and upper bound sqrt(N ln N/2)+sqrt(N)/2. His upper bound applied to the reduced graph on q+1 vertices, adjoining one endpoint to lift, gives

    gamma_t(G)<sqrt((q+1)ln(q+1)/2)+sqrt(q+1)/2+1

for q>=3 (small cases already handled). Since q<=n, his lower bound at n=Q yields max{gamma_t(G): diam(G)=2, q(G)<=Q}=Theta(sqrt(Q log Q)). The lower/upper leading constants for this maximum remain separated. See also Desormeaux–Haynes–Henning–Yeo (2014), [DOI](https://doi.org/10.1002/jgt.21725). No claim that these classical diameter-two bounds are new.

## Exact diagnostic

Run [polarity_extrema_agent13.py](../sims/polarity_extrema_agent13.py) (networkx). It checks the integer binomial/Jensen estimates and all equality adjacency properties on the connected graph atlas, all three known nontrivial Moore graphs, and ten projective-space graphs. Local run PASS: 201 atlas graphs with gamma_t>=3, 3 Moore graphs, and projective-space (p,k,n,q) tuples (2,2,7,5), (2,3,15,11), (2,4,31,23), (2,5,63,47), (3,2,13,7), (3,3,40,22), (3,4,121,67), (5,2,31,11), (5,3,156,56), (7,2,57,15). Exact exhaustive domination in the small examples; explicit basis check in every example. No enumeration is needed for the analytic theorems.

# Sharp random-graph edit thresholds for two-fold symmetries

Agent 43, 30 November 2026. Candidate analytic resolution of Bychawski's Conjecture 6.5 and stronger quantitative results. Independent review and external novelty assessment remain. The proof of Conjecture 6.6 below is included for completeness, **not claimed as a new solution** because an earlier public community submission already contains a proof of that expectation claim.

## Source and precise statements

Bartłomiej Bychawski, [Constructions of graphs with any possible two-fold automorphism and automorphism groups](https://arxiv.org/pdf/2406.06267), arXiv:2406.06267v1 (10 June 2024), p. 18, Conjecture 6.5: for each fixed epsilon>0, a uniformly random labeled simple graph on n vertices has probability tending to zero of being transformable, by at most n(1-epsilon)/2 unordered edge toggles, into a graph with nontrivial Aut^pi. Conjecture 6.6 asks whether E|Aut^pi| tends to 1. Definition 1.4 defines Aut^pi for reduced (distinct open neighborhoods) graphs; Proposition 1.6 identifies it there with the full two-fold group. We prove the edit conjecture even allowing all simple target graphs and prove an exact second-order threshold for both target conventions. No interpretation as requiring unequal TF components is necessary; we also handle that more restrictive problem separately.

For A symmetric zero-diagonal adjacency, a two-fold automorphism is a pair (alpha,beta) of permutations satisfying A_ij=A_(alpha(i),beta(j)) for all ordered i,j. Let D_all(G) be the minimum unordered edge-edit distance to a graph with a nonidentity pair, D_red the same restricted to reduced targets, and D_uneq the minimum distance to a reduced connected nonbipartite target with alpha!=beta. All minima are on the same labeled vertex set; empty minima are infinity. Let G~G(n,1/2), and let log denote natural logarithm. We prove

    D_all(G), D_red(G) = n/2 - (1+o_P(1))*sqrt(n log n),       (T1)
    D_uneq(G) = n - (2+o_P(1))*sqrt(n log n).                  (T2)

In addition, the probability in Conjecture 6.5 is exponentially small, and the expected order of the full TF group tends to 1 exponentially. Here o_P(1) means convergence to zero in probability.

## 1. Equality components for a fixed permutation pair

Index the N=binom(n,2) independent fair edge bits by unordered pairs, and introduce a symbol 0 representing all diagonal entries (pinned zero). For fixed (alpha,beta), form an undirected constraint graph on the edge variables and 0, adding an edge between the symbols for (i,j) and (alpha(i),beta(j)) whenever they differ. The satisfying adjacency matrices are exactly the assignments constant on components, with the component containing 0 pinned to zero. Let M be the number of nonzero symbols in nonsingleton components; these are precisely the affected bits.

Let s be the size of the union of the permutation supports, and a,b their individual sizes. For a moved i under alpha, at least n-2 choices j!=i give a changed symbol: equality of unordered off-diagonal pairs would require alpha(i)=j and beta(j)=i, at most one such j. Each unordered source bit appears in at most two ordered pairs. Thus M>=a(n-2)/2, and likewise with b, so

    M >= s(n-2)/4.                                           (1)

Also, every moved vertex u and every fixed-outside vertex v give an affected bit uv: use the order with u in a moved coordinate and v in the other. Hence

    M >= s(n-s).                                             (2)

A nonidentity pair has s>=2. The number of pairs with given union support size s is at most binom(n,s)(s!)^2 <= n^(2s) (choose and order the set once, then choose a second permutation).

## 2. Exact edit cost and concentration

Write F for the minimum distance to the fixed pair's satisfying assignments. In an unpinned nonsingleton component of k edge bits, the edit cost is min(B,k-B), where B is the count of ones; in the pinned component it is B. Costs sum across components. Thus F depends only on M independent fair bits and is 1-Lipschitz in each. For unpinned k=2,3 the expectations are k/4 by direct binomial computation. For k>=4,

    E min(B,k-B) = k/2 - E|B-k/2|
                 >= k/2 - sqrt(k)/2 >= k/4.

Pinned bits cost 1/2 each. Consequently E F>=M/4. The bounded differences inequality (McDiarmid, with M independent variables and each coordinate sensitivity 1) yields

    P(F <= M/4 - u) <= exp(-2u^2/M) for u>0.                 (3)

This applies to the true exact cost, not an approximate independent-constraint heuristic. The inequality follows by revealing the M bits one at a time, bounding the conditional-expectation martingale increments in intervals of length 1, applying Hoeffding's lemma, and optimizing the exponential Markov bound.

For fixed integer h>=2 and all sufficiently large n depending on h, (1)-(2) imply M>=h(n-h) whenever s>=h: if s<=n/2, s(n-s) is increasing; otherwise M>=n(n-2)/8. In particular M>=2(n-2) for s>=2.

Take 0<epsilon<1 (other positive epsilon follow by monotonicity). For n>=4/epsilon, n(1-epsilon)/2 <= (1-epsilon/2)*M/4. By (3), (1), and the count of pairs,

    P(D_all <= n(1-epsilon)/2)
        <= sum_(s=2)^n n^(2s)*exp(-epsilon^2*s*(n-2)/128).

The sum is exponentially small, proving Conjecture 6.5. Likewise, for any fixed h>=2 and fixed c<h/4, the probability that any pair of support union s>=h can be realized by at most cn edits is exponentially small: choose a fixed positive relative gap between cn and h(n-h)/4, then repeat the same bound. We will use this for (h,c)=(3,5/8) and (5,9/8).

## 3. Exact reduction to pair disagreements

For distinct u,v let X_uv be the number of w outside {u,v} for which A_uw!=A_vw. This is Bin(n-2,1/2). The ordinary transposition (uv) becomes an automorphism by making these edges agree, costing exactly X_uv edits. Thus D_all<=min X_uv<=5n/8 with probability tending to one (already for one fixed pair by concentration). Section 2 excludes all support unions >=3 at that cost with high probability. A nonidentity pair supported on {u,v} has at least one component equal to (uv), forcing the same outside equalities. Therefore, with high probability,

    D_all = min_(u<v) X_uv.                                  (4)

For reduced targets, if one component is the identity the other must be identity (otherwise there are equal open neighborhoods). Hence for support two both components are (uv); u,v must be adjacent, since nonadjacent vertices with identical outside neighborhoods would be twins. This costs at least X_uv+1_(uv absent). Conversely, for each pair make uv present, and set v's outside adjacency equal to u's, leaving all else unchanged. Cost is exactly the stated value. With high probability every one of these O(n^2) modifications is reduced: u,v are adjacent and not twins; for two outside vertices, equality of neighborhoods requires equality of their independent adjacency bits to the other n-4 outside vertices, probability at most 2^(-(n-4)); for an edited and an outside vertex, compare the representative u's unchanged outside bits with the outside vertex's bits to n-3 other outside vertices, probability at most 2^(-(n-3)). A union bound over the choices of pair and tested vertices is o(1). Combining with the support>=3 exclusion and the fixed-pair upper bound yields, with high probability,

    D_red = min_(u<v) (X_uv+1_(uv absent)).                   (5)

In particular the two minima differ by at most 1 with high probability.

## 4. Extreme disagreement count

We prove

    min_(u<v) X_uv = n/2 - (1+o_P(1))*sqrt(n log n).          (6)

Fix c>0 and integer t=floor(n/2-c*sqrt(n log n)), and p=P(Bin(n-2,1/2)<=t). Standard binomial moderate deviations here give p=n^(-2c^2+o(1)); for completeness: writing m=n-2, Chernoff's bound gives the upper estimate. Stirling's formula at t gives the mass f(t)=n^(-1/2-2c^2+o(1)), via the Taylor expansion of binary entropy around 1/2 (the cubic or higher error is o(1) on this scale). The ratio f(k-1)/f(k)=k/(m-k+1) is 1-O(sqrt(log n/n)) uniformly on t-J<=k<=t, for J=floor(sqrt(n)/log n). Multiplying at most J ratios gives 1-o(1). Summing these J terms proves the matching lower estimate, and also f(t)/p=o(1). The same estimates hold for m=n-O(1) and shifting t by any bounded integer. In particular for r=1,2 the ratio P(Bin(n-2-r,1/2)<=t)/p tends to 1: couple by adding r independent fair bits, sandwich between the tail at t and t-r of the shorter binomial, and use the negligible last finitely many masses.

If c>1, the union bound over binom(n,2) pairs shows none has X_uv<=t with probability tending to one. If 0<c<1, count Z of pairs meeting this bound; E Z=binom(n,2)*p tends to infinity. For any two distinct pairs, remove from their disagreement counts the vertices in the union of the two pairs. The remaining counts are independent Bin(n-4,1/2) if disjoint, or independent Bin(n-3,1/2) if overlapping. For disjoint pairs the relevant edge bits are disjoint; for overlapping pairs, for each outside vertex the two XORs of three independent fair bits are independent fair bits, and different outside vertices use independent bits. The omitted contributions are nonnegative. Thus the joint probability of both X counts <=t is at most (1+o(1))*p^2, uniformly over distinct pairs, by the tail ratios just proved. Hence Var(Z)/(E Z)^2<=1/E Z+o(1)=o(1), and Z>0 with high probability. This proves (6) and, by (4)-(5), T1. The same second moment argument works if the permitted pairs are restricted to either of two fixed disjoint sets each of size floor(n/2), because each still has Theta(n^2) choices and the same uniform joint bound. Consequently two disjoint pairs simultaneously attain counts <=n/2-c sqrt(n log n) with high probability, for every c<1.

## 5. Genuine unequal-component symmetry (stronger, separate target)

First, a reduced graph with alpha!=beta has support union s>=4. Here is a direct proof of the only small cases. Projection to either coordinate is injective (an identity component forces equal neighborhoods for any moved vertices), so the permutations have equal order. At s=2 they must be the same transposition. At s=3, unequal nonidentity permutations of equal order are distinct transpositions or the two inverse 3-cycles. In either case rho=beta^(-1)alpha is a 3-cycle on all three moved vertices. The relative orbit normal form A(x,y)=A(rho(x),rho^(-1)(y)) follows by comparing symmetry of the alpha-relabelled adjacency matrix and the TF relation. Since A and that relabelled matrix are loopless, the even and odd coordinate sums on a rho-orbit are forbidden, so the three vertices are independent. Their outside neighborhoods coincide because outside vertices are fixed by both permutations and alpha,beta generate a transitive action on the triple. This contradicts reducedness. This small-support fact is also stated in Lemma 2.1(6) of arXiv:2610.30373.

By Section 2, all pairs with support union >=5 require more than 9n/8 edits with high probability. For support exactly four, let K=<alpha,beta> act on its support. For each outside vertex, its incidences to the support must be constant on every K-orbit. There are only two possible orbit size partitions, 4 or 2+2, because every support vertex is moved by at least one generator. In the transitive case, the outside edit cost is a sum of independent min(Bin(4,1/2),4-Bin(4,1/2)), each of mean 5/4. Bounded differences over the 4(n-4) outside bits gives exponentially small probability of cost <=9n/8 for each pair; polynomially many support-four pairs make the union bound o(1).

In the 2+2 case, let its two orbits be {u,v},{a,b}. The outside edit cost is at least X_uv+X_ab-4, since each count includes at most two vertices of the other pair. On the high-probability event in (6), this lower-bounds every such pair by n-(2+o_P(1))*sqrt(n log n).

Conversely, for any two disjoint pairs {u,v},{a,b}, make their outside incidences equal within each pair by copying one representative in each. On the four-vertex support make each pair independent and retain exactly a perfect matching between the pairs, using at most six internal edge toggles. Then ((uv),(ab)) is a TF automorphism with unequal components: on the cross-pair incidences, both coordinates swap for the ordered direction from first pair to second, and neither swaps for the reverse direction; all other required incidences are invariant. Cost <=X_uv+X_ab+6. With probability tending to one, every such deterministic modification (choose lower-labeled representatives and a fixed matching) is reduced, connected and nonbipartite. For reducedness, compare outside incidences for each pair of vertices not both in the same edited pair: they are independent fair bits on at least n-6 untouched outside vertices, hence equality probability at most 2^(-(n-6)). Within an edited pair, the matching distinguishes neighborhoods. This union bound over O(n^4) modifications and O(n^2) tested vertex pairs is o(1). The untouched induced graph on n-4 vertices is connected except with exponentially small probability, by summing binom(n-4,k)2^(-k(n-4-k)) over cuts k<= (n-4)/2. It contains a triangle except with exponentially small probability, by using disjoint triples. Each edited vertex has an outside neighbor except with probability 2^(-(n-4)). Union-bound these events over the modifications.

By the disjoint-pairs conclusion of Section 4, we can choose two disjoint pairs with total cost <=n-2c sqrt(n log n)+6 for every fixed c<1, with high probability. This supplies the upper bound at cost below 9n/8 and proves T2. The argument also shows that with high probability a closest genuine unstable reduced connected nonbipartite target has a TF witness with support four in two two-vertex orbits. No stronger structural classification of all closest targets is asserted.

## 6. Expectation (prior submission exists)

For a fixed pair, the probability that the random assignment already satisfies the equality constraints is at most 2^(-M/2): each unpinned component of k>=2 has probability 2^(1-k)<=2^(-k/2), and the pinned component has probability 2^(-k). By linearity of expectation and (1),

    0 <= E|Aut^TF(G)|-1
       <= sum_(s=2)^n n^(2s)*2^(-s(n-2)/8) -> 0

exponentially. For nonreduced graphs the first-coordinate projection is still a canonical group, of size at most the full group. For the source's strict reduced-only interpretation, P(G reduced)->1 by the union bound on equal open neighborhoods, and conditioning gives E|Aut^pi(G)| ->1 as well. This proves the mathematical expectation claim but is not a new solution count: a public MathDB community submission already claims and proves a stronger fixed-edge-probability version.

## 7. Novelty and remaining obligations

- Original source: arXiv:2406.06267v1 p.18 (Conjectures 6.5, 6.6), confirmed 30 November 2026.
- [MathDB 363469](https://mathdb.com/p/363469/conjecture-on-the-rarity-of-graphs-close-to-graphs-with-nont) lists 6.5 with zero submitted solutions in the retrieved page; [MathDB 363470](https://mathdb.com/p/363470/conjecture-on-the-expected-size-of-the-two-fold-automorphism) already contains an unverified community proof of 6.6 and explicitly does not assert 6.5.
- Bychawski, Hujdurovic, Mitrovic, Verret, [arXiv:2610.30373v1](https://arxiv.org/abs/2610.30373) (21 October 2026), proves almost-all stability and asymptotic structure of unstable graphs. Its Lemma 2.1 overlaps the outside-neighborhood and small-support observations used here, and Construction 1.5 matches our four-vertex upper construction. Its retrieved text contains no occurrences of "expected" or "distance"; its main theorems concern proportions of graph classes, not edit thresholds. No claim that the underlying support method or construction is new. Broader literature on random-graph distance to symmetry, including original source reference [1], must be checked for exact overlap with T1/T2.
- Candidate complete proof of Conjecture 6.5 is Sections 1–2 and does not depend on the sharper extreme-value arguments, prior-art assessment, or any computation. Sections 3–5 establish stronger edit thresholds as separate mathematical findings; independent review should check the component count, uniform support union bound, second-moment tail ratios and modified-graph reducedness.
- Count no internally verified solution yet. Request two independent reviews and a dated novelty verdict for 6.5; do not count 6.6 as new.

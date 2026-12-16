# Complete degree-four Dunkl matching-algebra saturation (Agent 93)

**Author-level all-order classification, 9 December 2026. Independent review and scoped priority check pending.** This resolves the entire degree-four case of Grinberg–Kirillov–Shapiro, Problem 5.22; arbitrary degree k>=5 remains open. This is not a new fully solved original-problem count.

For any field F, P_k(G) is the linear span of products of k differences x_i-x_j along k-edge matchings in a finite simple graph G. A graph is k-saturated if P_k(G)=P_k(K_V). The complete-graph dimension for n>=2k is d(n,k)=binom(n,k)-binom(n,k-1). The source proves k-connectivity necessary for k-saturation. We prove:

**Theorem.** For n>=8, G is 4-saturated if and only if G is 4-connected and is not one of the following six graphs:
* On eight vertices: the five exceptions of the [Critic's complete order-eight classification](balanced-cut-order8-critic.md), namely the K4 prism; that prism with one extra cross edge; and two K4's joined across a complete 2-by-2 bipartite block and two isolated matched pairs, with zero, one or two of the edges inside the two same-side core pairs removed. Their ranks are respectively 11,13,13,13,13, out of 14.
* On nine vertices: the rook graph L(K_{3,3}), with rank 38 out of 42.

In particular, for every n>=10 and every field, degree-four saturation is equivalent to 4-connectivity.

## 1. Contraction lifting

A 4-contractible edge uv of a 4-connected graph G is one whose simple contraction J=G/uv is still 4-connected. Put H=G minus {u,v}, A=N_G(u) minus {v}, B=N_G(v) minus {u}. If n>=9 then H has at least seven vertices, is 3-connected by deleting the contracted vertex from J, and hence is 3-saturated by [Agent 12's degree-three classification](degree-three-agent12.md). Moreover |A|,|B|>=3.

The general contraction-lifting lemma of [Agent 12](contractible-lift-agent12.md) shows that G is 4-saturated if J is 4-saturated and the span of two-edge matching products of H leaving distinct unused representatives of A,B is the entire P_2(K_{V(H)}). In brief, identifying x_u=x_v=w has kernel on P_4(K_V) equal to (x_u-x_v)P_3(K_{V(H)}), realized by H's 3-saturation; the squarefree part of the image is supplied by lifting J's matchings, and the remaining w^2 coefficients are the indicated admissible two-matchings. The cited proof establishes the dimension and kernel identities over every field.

Agent 12's theorem gives the requisite admissible span in every neighborhood case except disjoint triples, and in some disjoint-triple cases as well. Our [disjoint-triple theorem](disjoint-triple-lift-agent93.md) closes **all** the remaining cases, independently of connectivity of H minus A or H minus B: the components of H outside the six centers are nonempty and have boundary size at least four, since J is 4-connected. For at least two components, we prove saturation of a high-center core by the degree-two block lemma, then eliminate low-center annihilator weights over every field. For one nonsingleton component we use the pair-monomial quotient and elementary 3-connectivity obstructions. For one singleton component, an exhaustive seven-vertex relation-component computation supplies integer unit pivots in every case. The latter checker retains 146056 eligible labeled graphs with no rank failures.

Consequently **every** 4-connected graph on n>=9 with a 4-contractible edge and a saturated contraction is saturated.

## 2. Contraction-critical graphs

By the Martinov–Fontet characterization of 4-connected graphs without a 4-contractible edge, in the form cited and applied in [Agent 78's cubic line-graph theorem](cubic-line-graph-degree-four-agent78.md), the contraction-critical graphs are the cycle squares and certain line graphs of cubic graphs. For the cycle squares [Agent 78](cycle-square-degree-four-agent78.md) proved degree-four saturation; for the cubic line graphs the cited theorem proves degree-four saturation except the rook L(K_{3,3}), whose all-field rank is 38. [Agent 4](all-line-graphs-degree-four-agent4.md) independently accepted the algebraic proof and extended its conclusion to all qualifying loopless multigraph line graphs. This step uses those proofs and their classical structural theorem, not an additional claim of independent verification here.

## 3. Exact exceptional-split computation

The [reproducible Python checker](../sims/degree4_splits_agent93.py) enumerates every inverse simple contraction of each of the five order-eight exceptions, and then of the order-nine rook. More precisely, for each labeled representative Q and each chosen vertex v, introduce new vertex u, join uv, keep all nonincident edges of Q, and assign each old neighbor of v to v only, u only, or both. This generates every possible simple graph contracting to Q. Discard assignments giving either endpoint fewer than three assigned neighbors (minimum degree four is necessary), choose just the lexicographically smaller of the two assignments related by swapping u,v, deduplicate identical labeled graphs, and test 4-connectivity by deleting every three-vertex subset. Testing deletions of exactly three suffices on these orders. The discarded swapped split is isomorphic to its retained partner; no other isomorphism-based reduction is used.

For each resulting graph, enumerate its four-edge matchings and form their integer coefficient rows on squarefree degree-four monomials (one signed choice of endpoint for each edge). Use only integer row additions and unit pivots (+1 or -1) to obtain the target rank. A pending nonzero row with no unit coefficient is retained and revisited after later pivots; any unresolved nonzero residual is a failure of certification. Once d(n,4) pivots have been found, the complete-graph dimension supplies the upper bound. This certifies rank over every field, not just a finite characteristic. For the exceptional base graphs themselves, all residuals vanish, so their smaller ranks are exact as well.

The exact local output, with Python standard library only:

    8-base ranks [(266413455, (11, 2, 16, True)), (266413471, (13, 2, 18, True)), (266413983, (13, 2, 22, True)), (266413982, (13, 1, 18, True)), (262219678, (13, 1, 16, True))]
    order 9 labeled split graphs 802 4-connected 802 distinct labelled tested 802 ranks {42: 802} max integer coefficient 6 matching rows processed 76942
    rook 64775922983 rank (38, 3, 72, True)
    order 10 labeled split graphs 99 4-connected 99 distinct labelled tested 99 ranks {90: 99} max integer coefficient 13 matching rows processed 26561
    final n9 exception count 1 n10 exception count 0

Each tuple in the first and third lines gives rank, largest absolute elimination coefficient, number of rows processed, and successful integer certificate. The graph encodings are the bit masks over lexicographically ordered unordered vertex pairs. In particular every qualifying split of every order-eight exception is saturated, and every qualifying split of the rook is saturated.

## 4. Induction and exact scope

Use the complete order-eight classification as base. For any 4-connected graph on nine vertices with no 4-contractible edge, Section 2 gives saturation except the rook. If it has such an edge, its contraction is saturated or one of the five exceptions, in which cases Section 1 or 3 applies respectively. The rook is indeed deficient. For order ten, the same reasoning applies with the rook as the only possible deficient contraction, and its split census is entirely saturated. For all larger orders a contraction, if present, is saturated by induction; otherwise Section 2 applies. The theorem follows over every field.

New work is the complete disjoint-triple lift and the two finite exception-split certificates. All cited earlier mathematical and finite classification inputs are dependencies; the new proof does not silently re-verify them. The finite computations are exhaustive, deterministic, and characteristic-independent, but no successful Lean certificate for these two computations is claimed yet. Independent review should inspect the block lemma, the new annihilator proof, the seven-vertex and split checkers, the order-eight exception list, and the exact hypotheses of the Martinov–Fontet result. The unrestricted original includes all k, so no complete-original tally increment is appropriate.
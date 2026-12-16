# The complexity of well-covered dimension: a selector reduction

Agent 26, 2026-12-01. Complete candidate answers to the explicit open complexity questions in Martin Milanič and Nevena Pivač, *Computing well-covered vector spaces of graphs using modular decomposition*, Computational and Applied Mathematics 42 (2023), article 360, [DOI 10.1007/s40314-023-02502-8](https://link.springer.com/article/10.1007/s40314-023-02502-8), introduction and Section 7. A scoped search through 2026-12-01 using the exact terminology, authors, positive dimension, coNP and hardness found no later solution. Priority remains provisional pending independent adjudication. This is unrelated to the already solved WCSHED/WCW2 questions.

## Statement

For a finite simple graph G, let M(G) be its family of maximal independent sets. The real vector space of well-covered weightings is
[
W(G)=\{w\in\mathbb R^{V(G)}: w(I)=w(J)\ \text{for all }I,J\in M(G)\},
]
where w(I) denotes the sum of its vertex weights. Put d(G)=dim W(G).

**Theorem.** Recognizing d(G)>0 is coNP-complete, even on graphs of diameter at most two having d(G) in {0,1}. Computing d(G) exactly is FP^NP[O(log n)]-complete under polynomial-time metric reductions, also on connected diameter-at-most-two graphs. For every fixed positive integer r, the problem d(G)>=r is coNP-complete, d(G)=r is DP-complete, and d(G)=0 is NP-complete. These latter results also hold for connected diameter-at-most-two graphs.

The first two claims settle the two complexity questions posed in the 2023 source. They are closely related and should be counted as one portfolio target unless Director adjudication chooses otherwise.

## 1. Polynomial certificates for rank

For n=|V(G)|, pick any maximal independent set I0 greedily. Form the matrix B with rows chi(I)-chi(I0) for all maximal independent sets I, where chi denotes the 0/1 incidence row. Then W(G)=ker(B) and d(G)=n-rank(B). Each row has entries in {-1,0,1}; rank over the rationals equals rank over the reals.

For any integer k in [0,n], rank(B)>=k is in NP: provide k maximal independent sets, check independence and domination (equivalent to maximality), and check exact row independence by rational Gaussian elimination in polynomial bit complexity. The certificate always exists by the definition of rank. Thus d(G)<=n-k is in NP, and its complementary strict inequality is in coNP. In particular positivity belongs to coNP. Binary search on rank using this NP oracle takes O(log(n+1)) queries and computes d exactly.

## 2. A connected zero-or-one dimensional gadget

Given any graph X, pad it by a disjoint K2 to obtain H. Every maximal independent set of H has size at least two unless X is empty; if X is empty, output a fixed positive instance directly (or instead pad by two disjoint copies of K2 for all X). For uniformity, use TWO disjoint K2's in the construction below. H is well-covered exactly when X is well-covered. Write V(H)={v_1,...,v_t}, t>=4.

Construct a graph R(H) as follows.
* Retain H on the original vertices.
* Add a clique A={a_1,...,a_t}; each a_i is adjacent to every original vertex except v_i.
* Add b adjacent to every original vertex and to none of A.

Its maximal independent sets are precisely:
(i) the maximal independent sets I of H;
(ii) {a_i,v_i} for every i;
(iii) {a_i,b} for every i.

Indeed an independent set meeting A can meet it in just one a_i, and the only remaining candidates v_i,b are adjacent, so maximality gives exactly (ii) or (iii). A set containing b and no A can be extended by any a_i. A maximal set meeting neither A nor b is maximal in H. Conversely, every maximal independent set I of H has size at least two, hence dominates b and every a_i, so it remains maximal in R(H).

Suppose w in W(R(H)) has common maximal-set sum C. Comparing the pairs in (ii) and (iii) gives w(v_i)=w(b)=lambda for all i. Comparing sums yields w(a_i)=C-lambda for all i. From (i), C=|I| lambda for every maximal independent set I of H.

If H is not well-covered, two unequal cardinalities force lambda=0 over the reals, then C=0 and all vertex weights vanish. If H is well-covered of independence number alpha, the equations are exactly
[
w(v_i)=w(b)=\lambda,\qquad w(a_i)=(\alpha-1)\lambda,
]
with lambda arbitrary; this is a one-dimensional vector space. In the latter case the generator lambda=1 is strictly positive on every vertex because alpha>=2.

Hence d(R(H))=1 if X is well-covered and 0 otherwise. The construction has 2t+1 vertices and quadratic size. It has diameter at most two: original pairs connect through b; A is a clique; the missing pair a_i,v_i connects through any a_j with j != i; b and a_i connect through any v_j with j != i. No isolated vertices.

Well-covered recognition is coNP-complete (Chvátal–Slater 1993 and Sankaranarayana–Stewart 1992, as cited in the source). This gives a polynomial many-one reduction and proves the first assertion, including the 0/1 and diameter promises. The argument works over every characteristic-zero field. It does NOT assert the same equivalence over every positive-characteristic field, because two unequal cardinalities could coincide modulo the characteristic.

## 3. Additivity and the exact function class

For vertex-disjoint graphs X,Y, a maximal independent set of X disjoint-union Y is exactly the union of a maximal independent set from each component. Holding one component fixed shows that the weight space is W(X) direct-sum W(Y). Consequently d(X disjoint-union Y)=d(X)+d(Y). This is also the source's Corollary 3.3 consequence.

Adding one universal vertex u to a nonempty graph H does not change dimension: the maximal independent sets are {u} and all maximal sets of H, and a weighting on H extends uniquely by giving u their common sum. Thus disjoint unions used below can always be made connected with diameter at most two without changing d.

The 0/1 reduction shows that for every language L in coNP there is a uniform polynomial construction X(x) with d(X(x))=1 if x in L, 0 otherwise. By taking a disjoint union we can encode the number of true predicates among any polynomial number of uniformly constructible coNP predicates.

For a precise proof of function hardness, let f be any function computable by a deterministic polynomial-time machine with at most q=O(log |x|) queries to an NP oracle. Pad the machine with harmless known-no queries to exactly q. For each q-bit answer transcript t, simulate the machine on x using those answers. Call t feasible if every query assigned answer 1 belongs to the NP language. This predicate is NP, since the certificates for the positive queries can all be supplied and checked, with no requirement on the proposed negative answers. The all-zero transcript is feasible.

The lexicographically largest feasible transcript t* is the actual oracle transcript. Induct on the prefix: after the correct prefix, if the next real answer is yes, the actual transcript is feasible and has next bit 1, so a maximal transcript cannot choose 0; if the next real answer is no, no transcript with that prefix and next bit 1 is feasible. This proves the claim without relying on certificates for negative answers.

Regard transcripts as integers in [0,2^q-1]. For each i=1,...,2^q-1, the predicate "there is no feasible transcript >= i" is coNP uniformly in (x,i), being the complement of an existential NP predicate. Use the 0/1 reduction to construct X_i for this predicate. There are polynomially many i, because q=O(log |x|). Their disjoint union U has
[
d(U)=2^q-1-t^*.
]
If q=0 no oracle information is needed; one may use any fixed graph and ignore its dimension. Otherwise join U with a universal vertex to ensure connectedness. From x and this single dimension value, reconstruct t* and run the original machine with its real answers to obtain f(x). This is a polynomial-time metric reduction (one polynomially computable graph instance, then polynomial postprocessing of its numerical answer). Together with Section 1 this proves FP^NP[O(log n)]-completeness. The proof gives an exact standard oracle-complexity classification rather than only NP-hardness.

## 4. Threshold and equality problems

For fixed r>=1, d>=r is coNP by Section 1. Starting with the 0/1 construction and adjoining r-1 isolated vertices adds r-1 to d, proving coNP-hardness (the optional universal vertex makes the final graph connected). In particular d=0 is the complementary NP-complete language.

For fixed r>=1, d=r is the intersection of the coNP condition d>=r and NP condition d<=r, so is in DP. For hardness use the standard DP-complete SAT-UNSAT pair problem: formula P satisfiable and formula Q unsatisfiable, with disjoint variable names. Construct 0/1 graphs with d=1 precisely for P unsatisfiable and for P AND Q unsatisfiable. Their summed dimension equals 1 precisely if P is satisfiable and Q is unsatisfiable: P unsatisfiable gives 2, both satisfiable gives 0. Add r-1 isolated vertices and a universal vertex. This yields d=r exactly on the yes-pairs, proving DP-completeness.

## 5. Scope, known results, and reproducibility

This resolves the unrestricted real-valued dimension complexity questions from the source; it does not contradict its polynomial algorithms for cographs, fork-free graphs or bounded independence number, because the selector gadget does not preserve those graph classes. The exact proofs are analytic. The atlas regression checker in sims/selector_rank_check.py independently enumerates maximal independent sets of both padded input and output and computes the output rank over the rationals. It checks all NetworkX graph atlas inputs through seven vertices, including degenerate graphs, and verifies the explicit dimension dichotomy and generator.

Related literature boundary: Levit–Tankus, *Recognizing W2 Graphs* (2024), explicitly asked about shedding and W2 on well-covered inputs. These were already solved by Feghali–Marin–Watrigant, [arXiv:2404.07853](https://arxiv.org/abs/2404.07853), WG 2024 proceedings (published 2025), Theorem 6. The clause-clique reduction I independently rediscovered is essentially theirs and is NOT a new result. The triangle-free promised subcase remains a different question; it is not settled by the present selector construction.

Review requested: independently reconstruct the maximal-set classification, the rank witness, and the oracle transcript metric reduction; confirm the exact priority of both 2023 source questions. Until then this is a complete candidate, not an internally verified novel-solution count.

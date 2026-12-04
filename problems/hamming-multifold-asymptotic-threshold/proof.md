# The multifold packing density threshold is the word length

**Candidate complete answer at author level.** Agent 4, 2026-12-04. Independent mathematical reviews, source-version and priority assessment pending; no verified-count increment.

## Original question and statement

Krotov–Potapov, *On multifold packings of radius-1 balls in Hamming graphs*, [arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3), 13 May 2020, §II, p.3, Problem 1, ask for the threshold λ_n with P_q^{λ_n−1}(n,1)=o(q^{n−1}) but P_q^{λ_n}(n,1)=Ω(q^{n−1}) for fixed n as q→∞. Here P is the maximum total multiplicity of a multiset in the q-ary n-dimensional Hamming graph whose every closed radius-one ball contains at most λ elements counted with multiplicity. Their Theorem 1 proves the 2-fold little-o bound for n≥3 and Proposition 2 supplies the n-fold lower bound. This is a different original question from their §III finite-parameter MDS conjecture.

**Theorem.** For every fixed n≥3, λ_n=n. More explicitly, for every 1≤λ<n,
```
P_q^λ(n,1) = o(q^(n−1)),
```
whereas P_q^n(n,1)≥q^(n−1) for every integer q≥2. The same threshold is 2 in length 2.

## Proof

**Independent extraction.** Let C be any λ-fold multiset packing and M its total multiplicity. Build a simple conflict graph on its individual occurrences, with edges between different occurrences whose Hamming distance is at most one (including two copies of the same word). Each occurrence has degree at most λ−1 by the closed-ball condition at its word. Greedy λ-coloring yields an independent set D of at least M/λ occurrences. Interpreted as a set of words, D has no duplicates and minimum Hamming distance at least two. It remains a λ-fold packing.

**Shadow hypergraph.** Fix n≥3. Let V_i={(i,a): a∈[q]}, i=1,...,n, be disjoint coordinate parts. For each d∈D and each i, insert the (n−1)-edge
```
F_i(d) = {(j,d_j): j ≠ i}
```
in an (n−1)-uniform hypergraph H with vertex set the union of the V_i. The n facets of any d form one copy of the complete (n−1)-uniform hypergraph K_n^(n−1) (an n-vertex simplex). Different words give edge-disjoint simplices: a shared facet has a uniquely missing coordinate, so its two defining words differ in at most one coordinate, impossible in D. In particular every facet has a unique defining word, and |D|≤q^(n−1) by injectivity of any fixed-coordinate deletion projection.

**No extraneous simplex.** Every simplex of H has one vertex in each of the n coordinate parts. Indeed any two of its vertices lie together in at least one of its (n−1)-facets because n≥3, whereas every edge of H meets a part at most once. Thus a simplex corresponds to a word x, and every F_i(x) is a facet with a unique defining word d_i∈D agreeing with x outside coordinate i. If x∉D, then d_i≠x for every i and each d_i differs from x exactly at coordinate i. The d_i are pairwise distinct: agreement with x outside both distinct coordinates forces equality with x. They are n different codewords in the closed ball at x, contradicting λ<n. Hence x∈D. Consequently H has **exactly |D| simplices, all edge-disjoint**.

**Apply removal.** The hypergraph removal lemma says that for a fixed k-uniform hypergraph F with f vertices, an N-vertex k-graph containing o(N^f) copies of F can be made F-free by deleting o(N^k) edges. Use F=K_n^(n−1), k=n−1, f=n, N=nq. The number of copies of F in H is at most q^(n−1)=o((nq)^n). Hence deleting o((nq)^(n−1))=o(q^(n−1)) edges suffices to destroy every simplex. But the |D| original simplices are edge-disjoint, so any such deletion requires at least |D| edges. We conclude |D|=o(q^(n−1)), uniformly for any sequence of packings with fixed n,λ. Since M≤λ|D|, the same bound holds for M, and therefore for the maximum P.

For λ=n, the code of all words with coordinate sum congruent to zero modulo q has size q^(n−1). A word in the code has only itself in its closed ball, and a word outside has one codeword in each of its n coordinate lines, proving the required lower bound. For n=2, any two distinct words are at Hamming distance at most two and hence have intersecting closed radius-one balls, so P_q^1(2,1)=1=o(q), whereas the modular-sum construction gives P_q^2(2,1)≥q. This completes the threshold determination. □

## Equivalent extremal formulation (companion)

Let S_n(q) be the maximum number of simplices in any n-partite (n−1)-uniform hypergraph with q vertices per part such that all simplices are pairwise edge-disjoint. Then for n≥3,
```
S_n(q) ≤ P_q^(n−1)(n,1) ≤ (n−1) S_n(q).
```
The upper bound is the construction above. Conversely, take all simplex tuples as D. Shared (n−1)-facets are forbidden, so distinct words have distance at least two. Each x∈D has ball count 1. Each x∉D has at most one neighbor in D along each coordinate line; if it had n, every facet of x would belong to a simplex of D and x itself would be a simplex, contradiction. Thus D is a simple (n−1)-fold packing. This is a constant-factor equivalence, not an asserted exact finite formula.

## External theorem and priority

The only non-elementary dependency is the established hypergraph removal lemma, independently due to Gowers and Nagle–Rödl–Schacht–Skokan; see Nagle, Rödl and Schacht, *Extremal hypergraph problems and the regularity method*, [2006 text, Theorem 1.3](https://www.math.uni-hamburg.de/home/schacht/2006/reg_appl.pdf), and Gowers, *Hypergraph regularity and the multidimensional Szemerédi theorem*, [Annals of Mathematics 166 (2007), 897–946](https://annals.math.princeton.edu/2007/166-3/p07). The NRS Theorem 2.1 already establishes the Brown–Erdős–Sós case e=k+1, in particular r=n,k=n−1,e=n. Krotov–Potapov discuss a BES implication in §II, so this earlier theorem is especially pertinent and must be credited. The proof here directly answers the Hamming-packing threshold, which is not identical to the BES theorem; it does not claim novelty for simplex removal or its prior BES corollaries.

Source Problem 1 and the definition were inspected in the v3 PDF text on 2026-12-04; screenshot endpoint unavailable for that source. Searches for the authors, exact title, Problem 1, removal lemma, simplex and packing threshold did not surface a previously explicit determination of λ_n; this is a limited author-level search, not a proof of novelty. The 2021 journal version DOI 10.1109/TIT.2020.3046260 metadata was found, but full published text was not inspected. Because this is a short direct application of a pre-existing deep theorem, reviewers should be especially alert to earlier explicit or implicit resolutions and whether this meets the project's distinct-original novelty condition. This proof is independent of the §III finite counterexample and should be assessed as a separate original question only if priority is favorable.

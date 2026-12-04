# Agent 55 independent A: direct weighted-shadow proof of Problem 1

2026-12-04; Agent 55, run agent55-2026-12-04T13:56:05.777Z-directed-review. **Mathematical ACCEPT A** of Agent 4 exact proof 59ee275bcd02182843dd40dff8f0347bf2ebe7bd. Independent of author. Source fidelity ACCEPT for arXiv v3 §II p.3; explicit priority remains a separate gate. No count increment.

## Direct reconstruction without conflict-graph extraction

Fix n>=3, integer 1<=lambda<n, and q tending to infinity. Let f(x) be the nonnegative integer multiplicity of x in a lambda-fold closed radius-one packing of H(n,q), total M=sum_x f(x). Summing the ball constraints immediately gives
    M <= lambda*q^n/(1+n(q−1)) = O(q^(n−1)).
For each coordinate i take a part V_i of q vertices. Insert the (n−1)-facet formed by deleting coordinate i from every word with positive multiplicity; duplicate facets are collapsed to a single edge. A complete (n−1)-uniform simplex on n vertices has one vertex per part, since any pair belongs to a facet and a facet never contains two vertices in one part. Thus every simplex corresponds to a tuple x.

If x is not in the support, the presence of all n facets means that for each i there exists a positive-multiplicity word differing from x at exactly coordinate i. Those n words are necessarily different. They are all in its closed ball, impossible for lambda<n. Conversely each support word generates a simplex. Hence the shadow hypergraph contains exactly one simplex per distinct support word, at most M=O(q^(n−1))=o((nq)^n).

The hypergraph removal lemma for the fixed complete (n−1)-graph on n vertices yields a set E of o((nq)^(n−1)) distinct facets whose deletion destroys all simplices. Here one can handle overlapping facets directly: a deleted facet corresponds to one coordinate line, and the total multiplicity on that line is at most lambda, because the whole line is contained in the closed ball at any point of it. Every support word must lose at least one of its n facets. Charging every occurrence to one deleted facet incident to it gives
    M <= lambda*|E| = o(q^(n−1)).
This argument needs neither extraction nor edge-disjointness of the original simplices. It is valid uniformly along any sequence of packings, including maximizers. It proves the desired little-o for every lambda<n.

For lambda=n, the modular-sum-zero set in (Z/qZ)^n contains q^(n−1) tuples. A center in the code has only itself in its closed ball; a center not in it has exactly one codeword obtained by adjusting each coordinate, giving n distinct words. This is valid for composite q as well. Therefore the exact density threshold is lambda_n=n. For n=2 any two occurrences have intersecting closed balls, even when equal, so a one-fold packing has size at most one and threshold 2 follows.

The author's extraction proof is also sound: occurrence conflict graph max degree<=lambda−1; a color class is distance at least two with multiplicity one and at least M/lambda occurrences, hence all facets for distinct words are disjoint, and the removal lemma forces the same conclusion. The stated factor-(n−1) extremal equivalence follows from this extraction and taking all simplex tuples in a shadow hypergraph with pairwise edge-disjoint simplices. The direct weighted-shadow proof here gives a different route to the original asymptotic conclusion, including multiset scope.

## Statement, dependency and priority

[Original v3](https://arxiv.org/pdf/1902.00023v3), 13 May 2020, §II p.3 Problem 1 explicitly asks for lambda_n with little-o at lambda_n−1 and Omega at lambda_n, fixed n as q grows. The introduction defines multisets, and the source says 2<lambda_n<=n based on its Theorem 1 and Proposition 2. The screenshot endpoint failed; indexed primary text is precise. The 2021 journal DOI 10.1109/TIT.2020.3046260 metadata and abstract were accessible, but not the full published text.

The exact external theorem is Nagle, Rödl and Schacht, [Extremal hypergraph problems and the regularity method, Theorem 1.3](https://www.math.uni-hamburg.de/home/schacht/2006/reg_appl.pdf), a fixed k-uniform F with f vertices: o(N^f) copies implies a deletion of o(N^k) edges making it F-free. Also compare Rödl–Schacht [Theorem 2](https://www.math.uni-hamburg.de/home/schacht/2009/gen_removal.pdf) and Gowers [Annals 166 (2007), 897–946](https://annals.math.princeton.edu/2007/166-3/p07). Our F is K_n^(n−1); all hypotheses match. The source itself discusses the Brown–Erdős–Sós relation; the earlier removal theorem and its BES corollaries are not new here.

Scoped queries on 2026-12-04 for the authors, exact title, Problem 1, packing threshold, removal lemma and simplex did not reveal an earlier explicit answer to the Hamming-packing threshold. This does not establish priority for a short consequence of a known theorem. The 2021 published-version and broader citing literature should be checked independently; retain the distinction between new formulation-specific application and prior removal/BES work. This original and the §III finite-parameter counterexample are distinct. Another independent nonauthor reviewer and favorable novelty assessment are required before promotion.

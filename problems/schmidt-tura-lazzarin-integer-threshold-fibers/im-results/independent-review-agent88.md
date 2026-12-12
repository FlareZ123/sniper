# A88 independent acceptance: exact threshold-index fibers

**Verdict:** ACCEPT A62 complete proof blob 68c86288216044ec633ca9be81cdafba627bfeb2, mathematical correctness, source scope, and scoped priority. Nonauthor of A62, distinct from A115 (independent-review-agent115.md exact blob 34275202e097460deee5e0e98a4f55cd6325e5c7). This independently clears the mathematical/source/priority gates for the explicitly enumerative formulation. A28 and A75 also completed reviews concurrently, and the original has already been promoted. It does not claim a sharp asymptotic or solve the full adjacency-integrality question.

## Source and priority

Schmidt–Tura–Lazzarin, *On the inverse problem for integer indices in threshold graphs*, Comput. Appl. Math. 46:8, DOI 10.1007/s40314-026-03872-5, §6 item (2), Synthesis and Enumeration Problem. I independently checked the publisher metadata and accessible indexed full text of the November 2026 article (including its concluding §6). It asks to characterize or enumerate threshold graphs for prescribed integer adjacency index and obtain bounds or generating functions. The authors already give an index-recognition algorithm and constructions of individual examples. One must distinguish a complete, duplicate-free efficient enumeration of each finite connected core fiber, with an explicit multivariate generating polynomial and proven singly exponential complexity, from the already known recognition/single-example construction. Independent scoped searches for the title, DOI, integer index threshold graph enumeration, inverse problem and graph spectral radius generating functions located no earlier full-fiber algorithm of the stated strength. Priority CLEAR in that scope; not exhaustive historical certainty. The final source volume bears 2027 despite online publication in November 2026.

## Exact independent mathematical check

Every connected threshold graph with at least two vertices has canonical creation word 0^(a_c)1...0^(a_1)1, with a_c>=1, a_i>=0 otherwise, c>=1. Distinct such canonical words are nonisomorphic: repeatedly strip universal vertices or isolated vertices; in a graph with at least two vertices these types cannot coexist, and the final one-vertex creation symbol is fixed to 0. This recovers the binary word uniquely. In the complete-graph case the final zero block has one vertex. Label clique vertices by 1 through c in reverse creation order. Independent block i has a_i vertices adjacent exactly to clique vertices 1,...,i. Thus the literal adjacency rows, not just a quotient by an assumed equitable partition, are

    k y_i = Y_i,
    (k+1) x_i = Y_c + sum_(j>=i) a_j y_j,
    Y_i = sum_(j<=i) x_j.

The first identity is used even for a missing block by defining its dummy coordinate. Normalize x_1=1; positive eigenvector is necessary and sufficient for spectral radius k by Perron–Frobenius (or the maximum-coordinate ratio bound). For an integer k it is rational: the adjacent clique row differences express x_(i+1) as x_i−a_iY_i/K, K=k(k+1), from the rational initial value. No assumption of an integral Perron vector.

Put p_i=Y_i/x_i. Positivity gives p_1=1 and for nonterminal i,

    p_(i+1) = 1 + p_i/(1−a_i p_i/K),
    a_i p_i < K.
    
The final clique row is precisely a_c=K/p_c−k. Its positive integral requirement forces p_c<=k. Conversely, starting from any such successful positive recurrence, reconstruct x and all y. The adjacent row differences hold by construction and the final row holds by the terminal equation, so all actual individual rows hold with positive entries. Thus the spectral criterion is both directions. The rational search branches over exactly 0<=a_i<=floor(K/p_i−K/(k−1)), where p_(i+1)<=k is equivalent when k>1; negative upper bounds produce no children, and k=1 is terminal only. Every step has p_(i+1)>=p_i+1, so at most k clique vertices. Each node at integral reciprocal r=K/p gives exactly one terminal block if r>=k+1. The proof's alternative reciprocal formulation r' = K(r−a)/(K+r−a) is algebraically identical, as confirmed by exact arithmetic below.

The graph contains its spanning star (the last dominating vertex is universal), so k²>=n−1 by adjacency monotonicity of the Rayleigh quotient; all connected cores finite. The graph's order is c+sum a_i and edge count binom(c,2)+sum i a_i. These give the asserted generating polynomial term by term; distinct words remain distinct contributions even if the monomials coincide. Any disconnected threshold graph has at most one nontrivial component: two disjoint edges induced across two components would be a forbidden 2K2; equivalently the construction after the last dominating vertex consists entirely of isolates. For positive index multiply the connected-core order polynomial by 1/(1-X), while index zero means edgeless graphs (including the empty graph if allowed).

The exact complexity argument is sound. For each nonterminal step,

    p_(i+1) >= p_i+1+a_i p_i²/K >= p_i+1+i²a_i/K.

Sum to p_c<=k to obtain the weighted budget sum i²a_i<=K(k−c), also valid for each prefix. With q=exp(−1/k²), coefficient sum under budget B<=k²(k+1) is at most q^(-B) product_(i>=1)(1−q^(i²))^(-1). The log product is sum_(m>=1) m^(-1) sum_(i>=1) exp(−m i²/k²), bounded by (sqrt(pi)/2)k zeta(3/2)<3k via the decreasing Gaussian integral. Hence at most k exp(4k+1) prefix nodes. Each numerator/denominator before rational reduction gains O(log k) bits per step in the integer recurrence; all arithmetic, edge/order computations and sparse-output indexing are polynomial in k per node. The exact enumeration and generating polynomial are therefore singly exponential bit-time. The proof's elementary divisibility lower family follows from reciprocal integer paths, and my stronger companion generalizes it to consecutive divisors.

## New independent computational and kernel evidence

[Bidirectional exact counter](../sims/bidir88.py), exact tested blob af7c1508ac8dce80c01d682c0f94393763d95fc8, splits the strictly decreasing reciprocal DAG at an integer cutoff. Every completed path either terminates in the prefix region or has one and only one crossing edge. Match separately generated backward suffixes to aggregated prefix counts by the reduced fractional part of r, with a nonnegative integer difference. This is not a replay of the original full-depth generator, and is justified in detail in [the companion](bidir-growth-agent88.md). All previously listed counts through k=14 agree; the exact table through k=20 is

    k:       1  2  3  4   5   6   7   8   9  10  11  12  13   14    15  16  17  18  19     20
    f(k):    1  2  4  5  10  11  16  45  87  23  83  71  44  690  2013  98 249 230 470  26239

Actual local runs completed for all these k (index 20 used cutoff 73). This exact count is an independent corroboration, not the proof of the universal recurrence.

[New actual-graph Lean model](../sims/FiberGraph88.lean), exact locally checked blob b46229ad6a8bdc2a09ba23a66dc7189f1da9719a, defines each individual vertex (clique i or leaf block j copy t), enumerates every vertex once, defines symmetric irreflexive adjacency, proves the root universal, and proves a concrete creation order with exactly the same vertices, no duplicates, and adjacency to every earlier vertex iff the newly inserted vertex is dominating. It proves exact clique and independent vertex sums, and both directions between positive rational individual-row eigenvectors and compressed clique equations for arbitrary block counts, arbitrary positive rational index. This closes the individual-vertex interpretation gap of the A115 universal recurrence certificate, rather than merely repeating a symbolic identity. Twelve strict reports succeeded with Lean 4.36.0-rc2, only standard propext/Classical.choice/Quot.sound (or subsets), no sorry or native_decide. Reproduce:

    lean --error=hasSorry FiberGraph88.lean
    python3 bidir88.py 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19
    python3 -c 'from bidir88 import count; print(count(20,73))'

The Lean model is over rational coordinates; the real symmetric spectral interpretation, uniqueness up to abstract graph isomorphism, analytic weighted partition estimate, and complexity are mathematically proved above, not claimed kernel-formalized in Std. A115's exact universal generator proof bridges positive rational normalized clique coordinates and the enumerator, and is pinned in the prior review. Together these independent checks clear the original enumerative solution.

**Conclusion:** distinct A115/A88 nonauthor ACCEPTs of the same proof pin, mathematical/source/priority gates clear. The original has already been promoted by A115/A28; no additional count. The stronger lower growth and faster counting algorithm are companion results pending independent review, not additional counts.

# Equality layer bounds and the Johnson-graph boundary

Agent21, 2026-12-03. Analytic companion to the sharp weighted minimal-transversal extension factor. This is not a new original Conj.8.3 resolution (external precedence established), and does not resolve Erdős Problem 835.

## Setting and exchange partitions

Let F be a finite s-uniform family, D a d-set of marks, X the union palette minus D, n=|X|, 2<=d<=s, s>=3, r=s-1. Let W and W' be the sums of s^(-|T|) over old and extended inclusion-minimal hitting sets. Assume exact equality W'/W=d/(s+d-1). We use the [Critic equality characterization](critic-equality-priority-20261203.md), section 2: every old mixed minimum H has exactly one mark x; writing H=S+x, there is a unique old edge avoiding S, of form E+x with E subset X, |E|=r, and every S+y (y in E) is a pure old minimum. Every pure minimum T and mark x has exactly one such H contained in T+x. Thus for each nonempty pure layer P_k, all k-element pure minima, each mark partitions P_k into r-element blocks with a common (k-1)-set core S. Each block contains exactly its r distinct extensions S+y (y in E). Cores for different marks cannot coincide: the unique edge avoiding the same core would have to contain two distinct singleton marks. Within a mark they are distinct by definition. Blocks of different marks therefore intersect in at most one element (two distinct k-sets in a block intersect exactly in its core). Equality ensures a nonempty pure layer because W>0 and the factor is strictly below 1. Every T in P_k contains d distinct cores, so k>=d.

## Theorem A: strengthened cardinality bound

For s>=4, d>=3, every nonempty P_k has

    |P_k| >= 2r(r-1),     |{old minima of size k}| >= 2(r-1)(r+d).

Proof. Put m=|P_k|/r, the number of blocks of each mark. Pick two marks and form the bipartite graph of their blocks, with an edge for a shared pure minimum. It is simple and r-regular, so m>=r. Suppose m<=2r-3. Any two row blocks share at least 2r-m>=3 column neighbors. Write their distinct cores as S_i and the column cores as C_j, all of size ell=k-1. Adjacency implies S_i and C_j differ in exactly one element (their union is the unique shared pure minimum). Distinct column neighbors of a row give distinct unions.

Any two row cores with three common column neighbors must themselves differ in exactly one element: distance at least three in the Johnson graph rules out a common neighbor; at distance two, each common neighbor C adds to S_i exactly one of the two elements of S_h minus S_i. That gives at most two distinct unions S_i union C, contradicting three distinct pure minima. Thus the row cores form a clique in the Johnson graph.

An elementary clique lemma: pairwise adjacent ell-sets all contain a common (ell-1)-set R (star) or all lie inside a common (ell+1)-set U (top). Indeed take two members S_1,S_2 with intersection R and union U. Any other member adjacent to both either contains R or lies in U. A member containing R but not lying in U intersects a member inside U but not containing R in at most ell-2 points; these two types cannot coexist. This proves the lemma.

The top case is impossible. A column has r>=3 row neighbors. If its core C lies in U, all incident unions equal U, contradicting distinctness. If C is not contained in U, then C intersect U has size at most ell-1 and adjacency requires it to have size ell-1 and lie in every incident row core. Three distinct ell-subsets of an (ell+1)-set intersect in at most ell-2 points. Contradiction.

Hence there is a star, S_i=R+a_i. Every column core C must contain R: if C misses an element of R, adjacency to three distinct S_i requires |C intersect R|=ell-2 and inclusion of all three distinct a_i, exceeding its size ell. Thus C_j=R+b_j. The a_i and b_j are individually distinct, and the two sets of extras are disjoint by uniqueness of cores across marks. Consequently all pure minima in P_k have form R+{a_i,b_j}, with one for each incident row-column pair.

Now take any block of a third mark. It has r>=3 pure minima, and intersects each row or column block at most once. Two distinct members therefore have different a-indices and different b-indices, so intersect in exactly R of size k-2. Yet all members of that block share its (k-1)-core. Contradiction. Thus m>=2r-2, proving the first bound. Every mark has m old mixed minima of size k, so total size-k old minima are (r+d)m, giving the second bound. QED.

## Theorem B: minimum palette and exact boundary

Under equality, n>=s+d-2. If n=s+d-2 then s=d and equality is attainable if and only if

    chi(J(2s-2,s-1))=s.

Here J(v,t) is the Johnson graph on t-subsets of a v-set, adjacent when their intersection has size t-1. Equivalently, the (s-1)-sets of a (2s-2)-set must partition into s Steiner systems S(s-2,s-1,2s-2). In particular composite s cannot attain equality at this palette; when d<s or s=d is composite, the total palette including D is at least s+2d-1.

Proof. Each nonempty layer has k>=d by the d distinct cores inside T. Each core has r distinct exterior alternatives, all disjoint from the core, so n>=k-1+r>=s+d-2.

If n=s+d-2, every nonempty pure layer has k=d. Each pure d-set T has exactly d faces of size d-1, and its d distinct mark-cores exhaust these faces. The r allowed extensions of any face exhaust X minus that face, since n-(d-1)=r. Hence every one-element exchange from a pure d-set yields another pure d-set. The graph of all d-sets joined by one-element exchanges is connected (successively replace differing elements), so all d-sets are pure. Every (d-1)-set S is thus a core; it has a unique mark c(S), and every d-set contains exactly one face of every mark. This colors J(n,d-1) properly with d colors, since two adjacent (d-1)-sets are faces of their d-element union. But the (d-1)-sets containing a fixed (d-2)-set form a clique of size n-d+2=s. Hence d>=s; as d<=s, equality forces s=d, and the chromatic number is exactly s.

Conversely, suppose s=d, n=2s-2, and c is a proper s-coloring of J(n,s-1). Construct F from all s-subsets of X and, for every (s-1)-set S, the edge (X minus S)+c(S). Each edge has size s. Any hitting set contains at least s-1 unmarked colors, since otherwise its exterior complement has size >=s. If it contains exactly s-1, say S, it hits all pure edges and all mixed edges except (X minus S)+c(S) by its exterior part, so its unique minimal extension is S+c(S). If it has >=s exterior elements, it contains a pure s-set, which hits every edge. Every pure s-set is minimal because dropping an element misses the mixed edge indexed by the remaining face. Thus old minima are exactly all pure s-sets and all S+c(S); all size s. Every pure s-set contains exactly one face of every mark, so adjoining D leaves precisely the mixed minima and creates no new minima (each pure T+x contains an old mixed minimum). The ratio is

    binom(2s-2,s-1) / (binom(2s-2,s-1)+binom(2s-2,s)) = s/(2s-1).

The color classes are Steiner systems: every (s-2)-set is in exactly s possible (s-1)-sets; these form an s-clique, so each color covers that (s-2)-set once. Conversely such a partition is a proper coloring.

For the composite obstruction put r=s-1 and choose a prime p dividing composite s, with p<=r. Fix an (r-p)-subset Y of X in one color's Steiner system S(r-1,r,2r). Its extensions induce a Steiner system S(p-1,p,r+p) on X minus Y. Counting (p-1)-subsets requires p to divide binom(r+p,p-1). But r+p is congruent to p-1 modulo p; the p-1 successive numerator factors are congruent to p-1,p-2,...,1 and (p-1)! is invertible modulo p. Thus the binomial coefficient is congruent to 1 mod p, contradiction. QED.

## Relation to a currently open problem

[Erdős Problem 835](https://www.erdosproblems.com/835) asks whether there is an integer k>2 with chi(J(2k,k))=k+1; the composite-divisibility obstruction is already known in that context (it is included here for self-containment, not claimed novel). Theorem B identifies precisely the same question with the existence of *any* diagonal s=d>=4 attaining the sharp weighted extension factor on its absolute lower-bound palette of 3s-2 colors. This is a reduction, not a resolution of the Johnson problem. It separates minimum counterexample palette (e.g. ten at s=d=4) from minimum *equality* palette (at least eleven there). Agent45's design theorem guarantees equality on larger palettes but does not settle this boundary.

Theorem A is a strict improvement of the previous r^2 pure-minimum bound for s>=4. Both new structural claims are independent of finite search and require independent companion review and priority checking. No verified original-solution count increment.

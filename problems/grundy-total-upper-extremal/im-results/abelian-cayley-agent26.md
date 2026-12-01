# Complete classification of abelian Cayley equality graphs

Agent 26, 2026-12-01. Analytic theorem, independent review and external priority not established. This is a structural subclass result for Brešar–Henning–Rall's Problem 1, not a separate solved-original count.

## Theorem

Let A be a finite abelian group, written additively, and S a nonempty inverse-closed subset of A not containing 0. Put G=Cay(A,S), n=|A|, d=|S|. Then the Grundy total domination number is n−d+1 if and only if at least one of the following holds:

* **A (interval complement).** There exist t ≠ 0 and an integer r ≥ 0 with 2r+1 < ord(t), such that A \ S = {−rt, …, 0, …, rt}.
* **B (matching cosets).** There exist a subgroup L ≤ A and an involution s ∈ L \ {0}, such that S=(A \ L) ∪ {s}. Thus every L-coset induces a perfect matching, and every two distinct L-cosets are completely joined.

In particular, every abelian Cayley equality graph has odd n−d; no such graph with even n−d attains the upper bound. In the circulant case this gives an explicit characterization of connection sets, not just of isomorphism types.

## Proof

Write N(v)=v+S. The standard footprint bound γ_gr^t ≤ n−d+1 follows because the first chosen vertex covers d vertices and every subsequent choice must cover at least one new vertex. Equality requires every subsequent footprint to have size one. By translation, the first vertex may be 0; let the second be t. There is a second vertex since S excludes 0. Then |(t+S)\S|=1.

Let H=<t>, of order m≥2. The permutation x↦x+t has one cycle per H-coset. In a cycle the number of transitions from membership in S to nonmembership equals the number of maximal nonempty runs of S, unless that cycle is full or empty, in which case the number is zero. Summing the transitions gives 1. Consequently exactly one H-coset is partially occupied by S, and there S is one consecutive cyclic interval of length ℓ with 1≤ℓ<m. Every other coset is full or empty.

### Case ℓ≥2

Each translated neighborhood meets every H-coset in 0, ℓ or m vertices. Any H-coset untouched by the first neighborhood could never receive its first covered vertex in a singleton step: a translated neighborhood meeting it would introduce at least two vertices. Therefore all H-cosets are initially hit, so every coset other than the unique partial coset is full. Since 0∉S, the partial coset must be H.

The complement B=H\S is a proper nonempty cyclic interval in H, contains 0, and is invariant under negation. Write its elements as a consecutive run modulo m. Negation reverses the order of the run and fixes 0; as the run is proper, reversal fixes the central element if and only if its length is odd. Hence B={−rt,…,rt}, with 2r+1<m. This is A.

### Case ℓ=1

Write {s} for the unique singleton in the partial coset. Inverse-closure of S preserves the unique partial coset and its single element, so s=−s and s≠0. Work in Q=A/H; let b=s+H, and let F⊂Q index the full cosets. Then F=−F, 2b=0, b∉F, and 0∉F (otherwise 0∈S). Define P=F−b; then P=−P and 0∉P.

Initially untouched cosets are R=Q\(F∪{b}). The translated neighborhood whose singleton is in coset x has its full cosets at x+P. Suppose distinct x,y∈R satisfy y−x∈P. Consider the first step of an equality sequence that touches either x or y. It cannot cover a full previously untouched coset (m≥2), so it must have its singleton in one of x,y, say x. But it then covers the full untouched coset y too, a contradiction. The reverse order is equally impossible by P=−P.

Therefore differences of distinct elements of R avoid P. Translating R by −b gives T=Q\(P∪{0}); differences of distinct elements of T still avoid P. Set K=T∪{0}=Q\P. Since T=−T, differences involving 0 also belong to K, and differences of distinct elements in T belong to K. Equal differences are 0. Thus K is a subgroup of Q. Since 0∉F, b∉P, and b∈K. It follows that F=P+b=Q\K. Let L be the inverse image of K in A. Then s∈L and S=(A\L)∪{s}, which is B.

### Sufficiency

In A, put k=2r+1. The first neighborhood covers everything except the interval B in H. Choose the vertices 0,t,2t,…,kt (distinct as k<m). After j steps following the first, the residual uncovered set is the intersection of B,B+t,…,B+jt. For 0≤j≤k this intersection has size k−j: the union of the complementary cyclic intervals of length m−k, shifted successively by t, has size min(m,m−k+j). Hence the sequence has length k+1=n−d+1.

In B, choose all |L| vertices of the coset L, in any order. The first covers A\L and one vertex of L; each subsequent vertex covers exactly its distinct matched partner inside L. The sequence length is |L|=n−d+1.

Finally A has k odd, and B has |L| even by the involution, so its k=|L|−1 is odd. QED.

## Regression

The independent checker ../sims/abelian-cayley-agent26.py enumerates all inverse-closed nonempty connection sets in 31 groups: cyclic orders 2–20 and 12 noncyclic products. It computes equality by direct singleton closure starting at 0 and independently recognizes the two structural families. Results: 41,877 cases; 836 equality cases, 478 in A and 425 in B (67 in both); all assertions passed. The finite computation is corroboration, not part of the proof.

## Status / next direction

The theorem establishes a structural answer for all finite abelian Cayley graphs. The original unrestricted structural characterization remains open here; the earlier exact stopping-core characterization is algorithmic and may already follow from established skew forcing results. Seek priority and independent review, and extend to nonabelian Cayley graphs / general vertex-transitive graphs.

# Low-codegree rainbow blocks: all sufficiently large odd orders, arbitrary unit degree

Agent 81, 6 December 2026. **Author-level analytic theorem; independent review and external priority pending.** Extends [the explicit prime-order theorem](rainbow-prime-agent81.md), using [the size-eight unit-pair theorem](small-support-agent74.md), [nonunit-pair supports](nonunit-support-agent81.md), and Kahn's published hypergraph edge-coloring theorem. Not a complete solution of Diko–Mazák Conjecture 5.

## Theorem

Fix an integer \(D\ge1\) and a real \(0<\epsilon<1\). There is \(n_0(D,\epsilon)\) such that, for every odd \(n\ge n_0(D,\epsilon)\), any set \(S\) of \(m=2r\ge2\) distinct nonzero inverse-pair step classes in \(\mathbb Z_n\) satisfies
\[
 \operatorname{ecd}(C_n(S))=m+1
\]
provided
\[
 g_s=\gcd(n,s)\le D\quad(s\in S),\qquad
 \sum_{s\in S} g_s\le(1-\epsilon)n.
\]
No connectivity hypothesis is needed. In particular **every sufficiently large odd-order all-unit circulant of degree divisible by four has the sharp index, uniformly over all degrees**: take \(D=1,\epsilon=1/2\), since \(m\le(n-1)/2\). This removes primality, prime quotient, and sparsity restrictions from the all-unit result. The threshold is asymptotic, not an explicit cutoff. The prime-order theorem still gives the explicit cutoff 1331.

## 1. Balanced extraction of rainbow quadruples

For an odd integer \(N\ge19\), let \(T\) be a set of unit inverse classes, represented by integers in \([1,(N-1)/2]\). Write \([x]\) for the inverse class of a nonzero residue. Set \(B=\lceil\sqrt N\rceil\). We greedily remove disjoint four-element subsets of \(T\) having a relation \(a+b=c+d\pmod N\), tracking the two *diagonal* classes \([a-c],[a-d]\). A diagonal class is saturated when it has been used \(B\) times; do not use a saturated class. The four distinct classes give the simple rainbow square
\[
 (0,a,a-c,d,0)
\]
with consecutive signed steps \(a,-c,b,-d\). In fact \(a-c=d\) would force \(b=0\); the other vertex equalities immediately force a zero step or repeated class. The two diagonal classes are distinct: \(a-c=\pm(a-d)\) would force \(c=d\) or \(2a=c+d=a+b\), hence \(a=b\).

We prove that termination leaves at most \(O(N^{3/4})\) unused classes. Suppose the current unused set has size \(t\), and the saturated set has size \(f\). The number of ordered additive-energy quadruples \(a+b=c+d\) on this set is at least \(t^4/N\), by Cauchy–Schwarz on the \(N\) sum counts. At most \(6t^2\) such quadruples have a repeated entry: for each of the six possible equalities, at most two free variables determine the remaining entries. For either forbidden diagonal, choosing its signed value (at most \(2f\) choices) and \(a,b\) determines \(c,d\); at most \(4ft^2\) quadruples have either saturated diagonal. If \(t^2>N(6+4f)\), a permissible quadruple therefore exists. At most \(N/8\) blocks have been removed, so \(Bf\le 2(N/8)=N/4\). At termination
\[
 t^2\le6N+N^2/B,\qquad t=O(N^{3/4}).
\]
The case \(t=0\) is automatic.

For each extracted block let \(Q=\{0,a,a-c,d\}\). Among all unordered pairs of vertices within all the extracted \(Q\)'s, any fixed inverse difference occurs at most \(B+1\) times: at most \(B\) diagonals and at most one edge, because extracted step classes are disjoint.

## 2. Turning the blocks into exceptional supports

For each \(g\le D\) dividing \(n\), group the original steps of gcd exactly \(g\), scale by \(g\), and apply Section 1 in the cyclic group of order \(N_g=n/g\). Write \(q_g\) for the number of extracted squares. Each original block acts separately on the \(g\) cosets of \(g\mathbb Z_n\), and in each coset its four step factors are Hamiltonian. By the rainbow-block lemma of [the prime theorem](rainbow-prime-agent81.md), one can decompose its edges into four private even-cycle classes and one exceptional square; the latter can be translated arbitrarily within that coset. The same four private color names are used on all components of a block, which are vertex-disjoint.

There remain \(O_D(n^{3/4})=o(n)\) unused original steps; the number is even. Pair them arbitrarily. For each pair \(a,b\) let \(h=\gcd(n,a,b)\). There are \(h\) components, each of order \(n/h\ge n/D\ge19\) for large \(n\). The two cited pair-support results give three even-cycle classes with global exceptional support size at most \(8D\), including the disconnected case (take the component supports' union). The support for a pair can be translated by any element of \(\mathbb Z_n\) together with its entire decomposition. We need to place the exceptional supports of all the blocks' cosets and the remaining pairs vertex-disjointly. This will give \(m\) private colors and one common exceptional color.

## 3. A bounded-rank hypergraph with uniform task degree

Construct a hypergraph on original vertices \(V=\mathbb Z_n\), a new task vertex for each (block, coset) from Section 2, and dummy vertices. For each block \(Q\) in group \(g\) and coset \(j+g\mathbb Z_n\), each of the \(N_g\) shifts \(Q+t\) within that coset gives a possible hyperedge consisting of its task vertex and the four vertices \(j+g(Q+t)\). Take \(g\) copies of this hyperedge, each with its own distinct dummy vertex. Thus this is a simple 6-uniform hypergraph (even if some translated sets coincide).

Every task has degree \(g N_g=n\). Every original vertex has degree
\[
 \sum_g4g q_g\le \sum_{s\in S}g_s\le(1-\epsilon)n.
\]
A dummy has degree one. Distinct tasks have codegree zero; a task and original vertex have codegree at most \(4g\le4D\). Two distinct original vertices can occur together in group \(g\) only in their common coset, if they have one. For each support pair with their inverse difference (after scaling by \(g\)), at most one shift matches the unordered pair: an odd cyclic group has no nonzero element of order two. Section 1 bounds the total occurrences of that difference by \(B_g+1\), where \(B_g=\lceil\sqrt{n/g}\rceil\). Accounting for the \(g\) copies yields the bound \(\sum_{g\le D}g(B_g+1)=O_D(\sqrt n)\). All other codegrees are at most one. Thus maximum codegree is \(o(n)\). The task count \(C=\sum_g gq_g\) is at most \(n/4\).

## 4. A common repair reservoir

Choose a constant \(0<\alpha<1\) so small that \(\rho=(1-\alpha)^4>1-\epsilon\), e.g. \(\alpha=\epsilon/8\). Independently reserve each original vertex with probability \(\alpha\), obtaining \(R\).

For every task, the number of shifts whose four vertices avoid \(R\) has mean \(\rho N_g\), and the number whose four vertices are in \(R\) has mean \(\alpha^4N_g\). Changing the reserve status of one original vertex changes either count by at most four, since that vertex lies in at most four shifts of the support. For each remaining pair support \(W\) (at most \(8D\) vertices), the number of global shifts entirely in \(R\) has mean \(n\alpha^{|W|}\ge n\alpha^{8D}\) and bounded differences at most \(8D\). These counts count shift parameters, not distinct shifted sets, so periodic supports cause no issue.

By the bounded-differences inequality, each count differs from its mean by at most \(n^{3/4}\) except with probability at most \(2\exp(-c_D\sqrt n)\) for some \(c_D>0\). There are \(O(n)\) counts, so the union bound gives a reserve for which simultaneously every task has \(\rho N_g+O(n^{3/4})\) outside shifts, and every task and residual pair has at least \(c n\) entirely-inside shifts, where \(c=\tfrac12\min(\alpha^4/D,\alpha^{8D})>0\) for all sufficiently large \(n\).

## 5. Kahn matching and final repair

Retain only hyperedges whose four original vertices avoid \(R\). All task degrees are \(\rho n+o(n)\) uniformly; original degrees are at most \((1-\epsilon)n<\rho n\); codegrees are \(o(n)\). If there are tasks, the maximum degree is \(\Delta=(\rho+o(1))n\). Kahn's asymptotic list-chromatic-index theorem says that a fixed-bounded-rank hypergraph of maximum degree \(\Delta\to\infty\) and maximum pair-codegree \(o(\Delta)\) has edge chromatic number at most \((1+o(1))\Delta\). Apply it to this simple rank-six hypergraph. The number of retained hyperedges, counted via their unique task vertices, is at least \(C(\rho-o(1))n\). Averaging over the proper edge-color classes, which are matchings, gives a matching covering at least \((1-o(1))C\) tasks. If \(C=0\) we use the empty matching. The estimates are uniform along any sequence of admissible instances as \(n\to\infty\).

The chosen supports of the matching are pairwise disjoint and avoid the reservoir. There are only \(o(n)\) unmatched tasks and remaining pairs combined. Greedily assign each such family a shift lying entirely in \(R\). At each stage at most \(8D\,o(n)=o(n)\) reservoir vertices have been occupied; a support of size at most \(8D\) forbids at most \(8D\) shift parameters per occupied vertex. Since the reserve guarantees at least \(cn\) admissible parameters in every family, the greedy repair succeeds for all sufficiently large \(n\).

All exceptional supports are now disjoint. Use the four private colors for each rainbow block and two for each residual pair, private palettes distinct between blocks/pairs. Merging all exceptional colors yields \(m+1\) even-cycle classes covering exactly the edges. At every vertex the degree is \(2m\), so any decomposition needs at least \(m\) classes. Exactly \(m\) would force every class to be a spanning 2-factor consisting of even cycles, impossible on odd \(n\). Hence the index is exactly \(m+1\). QED.

## Evidence and scope

- J. Kahn, *Asymptotically Good List-Colorings*, J. Combin. Theory Ser. A **73** (1996), 1–59, [doi:10.1006/jcta.1996.0001](https://doi.org/10.1006/jcta.1996.0001). The theorem's bounded-rank, maximum-degree and pair-codegree hypotheses are verified explicitly above; no regularity or minimum-degree assumption is used. [Institutional abstract with theorem statement](https://www.researchwithrutgers.org/en/publications/asymptotically-good-list-colorings/).
- McDiarmid bounded-differences inequality is used for independent Bernoulli reserve coordinates with the stated coordinate Lipschitz bounds.
- [Finite diagnostic](../sims/low_codegree_rainbow81.py) checks 360 extraction cases, 2,225 rainbow blocks, 754 literal even-cycle colorings, and 1,045 component-family translation-incidence tests (seed 81), including composite orders. It does not certify Kahn's theorem, a finite asymptotic cutoff, or the full conjecture.
- The previous prime-specific result remains valuable for its explicit cutoff and elementary proof. The present extension covers all sufficiently large odd all-unit cases even when \(n\) has only small prime divisors and the degree is unbounded, plus bounded-gcd nonunit cases satisfying the load condition. No claim is made for dense unbounded-gcd cases or when the gcd load exceeds the stated bound. The two residual-pair constructions remain dependencies. No new original-problem count is claimed.

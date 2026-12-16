# Independent analytic review of Csikvari Lemma 4.2

**Verdict: ACCEPT — analytic half only.** The exact-source theorem applies to the finite simple bipartite graphs and signed two-lifts used by the Zhao C9.6 prior-implied route. Its coefficientwise inequality is valid, the strict cycle witness is valid, and the resulting descent is strict for every positive activity. The separate characterization of the admissible cubic graph class remains the scope of Issue #5070; this note does not claim to re-prove that characterization.

## Exact source and conventions

Péter Csikvári, [*Lower matching conjecture, and a new proof of Schrijver's and Gurvits's theorems*, arXiv:1406.0766v3](https://arxiv.org/pdf/1406.0766v3), is explicitly dated **31 March 2016** on its first page. Definition 4.1 and Lemma 4.2 are on printed page 26 (PDF page 26).

Definition 4.1 says that a 2-lift H of G has vertex set V(G) × {0,1}; for each base edge uv, its two lifted edges are either the parallel pair (u0,v0),(u1,v1), or the crossed pair (u0,v1),(u1,v0), and no other lifted edges occur. The paper notes that a 2-lift of a bipartite graph is bipartite.

Lemma 4.2 states, for every finite bipartite graph G and every 2-lift H of G, that
\[
m_k(G\sqcup G)\ge m_k(H)\qquad\text{for every }k,
\]
and hence
\[
M(G,t)^2=M(G\sqcup G,t)\ge M(H,t)\qquad(t\ge0).
\]
Here m_k counts k-edge matchings. The notation matters: in Section 2, Csikvári defines
\[
M(G,t)=\sum_k m_k(G)t^k
\]
as the **matching generating function**, while
\[
\mu(G,x)=\sum_k(-1)^k m_k(G)x^{v(G)-2k}
\]
is the **matching polynomial**. Lemma 4.2 is stated in terms of the coefficients m_k and M; calling it a matching-polynomial inequality is understandable shorthand but is not the source's exact terminology.

## Complete fibre reconstruction

Let φ_H send a matching of H to the multiset R of base edges obtained by projecting its selected lifted edges, retaining multiplicity two when both lifts of one base edge are selected. This projection need not be a matching of G. It is a fibre label, not a base matching.

Because a matching uses each lifted vertex at most once, every base vertex has degree at most two in R, and every base edge has multiplicity at most two. Thus every nonempty component of R is a path, an even cycle, or a double-edge. Cycles are even because G is bipartite. A double-edge component consists of both lifts of one base edge; its two lifted edges are disjoint.

For each component, count the possible lifts of its projected edge multiset:

* **Path:** choose the lift of one end edge (two choices). At each shared base vertex, the next selected edge must use the other sheet, so every later edge is forced. There is no closing condition. Thus there are exactly two lifts in any 2-lift, including the trivial lift.
* **Even cycle:** choose the lift of one edge (two choices); the matching condition forces all subsequent edge lifts. Closure may fail, so there are either zero or two lifts. In the trivial lift, alternating sheets around an even cycle always closes, giving exactly two.
* **Double-edge:** both lifted copies of the same base edge must be selected. There is exactly one possible pair in every 2-lift, including the trivial lift.

Different components of R are vertex-disjoint, so their choices are independent. If c(R) is the number of components other than double-edges, then
\[
|\phi_{G\sqcup G}^{-1}(R)|=2^{c(R)},\qquad
|\phi_H^{-1}(R)|\le 2^{c(R)}.
\]
Every matching has exactly one projection R, so the matching sets partition into these fibres. Summing the fibre inequality over all R with k projected edges gives
\[
m_k(H)=\sum_R|\phi_H^{-1}(R)|
\le\sum_R|\phi_{G\sqcup G}^{-1}(R)|
=m_k(G\sqcup G).
\]
This supplies the full coefficient/fibre argument, including the double-edge case and the reason a nonmatching base multiset is legitimately counted.

## Strictness on a cycle

Let C be a cycle of length ℓ in G. Since G is bipartite, ℓ is even. Form a 2-lift H by crossing exactly one edge of C and taking the parallel lift on every other edge of G. Consider the projected configuration R consisting of every edge of C exactly once. It has two matching preimages in G ⊔ G: alternate the selected edges between sheets 0 and 1, with either choice for the first edge.

It has no matching preimage in H. To see the closure obstruction, let s_i∈{0,1} record whether edge i of C is crossed, and let x_i be the sheet of the selected lift of edge i at its first endpoint. At the common vertex, the next selected edge must use the other sheet, so
\[
x_{i+1}=1\oplus x_i\oplus s_i.
\]
After traversing C,
\[
x_\ell=x_0\oplus(\ell\bmod2)\oplus\Bigl(\bigoplus_i s_i\Bigr)
=1\oplus x_0,
\]
because ℓ is even and exactly one s_i is 1. This contradicts the required closure x_ℓ=x_0. Thus the fibre over R has size two in the trivial lift and zero in H.

All other fibre differences are nonnegative by the coefficientwise comparison. Consequently the coefficient gap at k=ℓ is at least two:
\[
m_\ell(G\sqcup G)-m_\ell(H)\ge2.
\]
In particular, the same chosen lift satisfies the stronger quantitative inequality
\[
M(H,t)\le M(G,t)^2-2t^\ell<M(G,t)^2
\qquad\text{for every }t>0.
\]
The strictness is simultaneous for all positive activities, not just t=1; at t=0 equality is expected. This also explains the paper's own 8-cycle-over-4-cycle example.

## Consequence for the local-constraint application

Every finite (3,2)-biregular bipartite graph B has minimum degree two. Every nonempty finite graph of minimum degree at least two contains a cycle, so the strict construction applies. The signed 2-lift remains simple and bipartite and preserves the degrees (3,2). The same observation works for every finite (d,2)-biregular bipartite graph with d≥3.

The graph-class equivalence in #5070 identifies the relevant cubic admissible graphs as line graphs L(B) of such B; that equivalence is deliberately not reproved here. Conditional on that independently checked characterization, use the standard bijection between independent sets of L(B) and matchings of B:
\[
i(L(B))=M(B,1),\qquad |V(L(B))|=|E(B)|.
\]
For the signed 2-lift B', |E(B')|=2|E(B)|, and the lift remains in the same class. Therefore
\[
i(L(B'))<i(L(B))^2
\]
and, with N=|E(B)|,
\[
i(L(B'))^{1/(2N)}<i(L(B))^{1/N}.
\]
Thus every finite admissible graph has another finite admissible graph with strictly smaller normalized independent-set count. This rules out finite attainment of the **minimum**, not merely a weak inequality or an asymptotic statement. It does not settle the maximum assertion.

## Chronology and novelty implication

The Csikvári source version is dated 31 March 2016. Zhao's arXiv record for *Extremal regular graphs: independent sets and graph homomorphisms* carries the first-submission timestamp 28 October 2016; Conjecture 9.6 appears in §9.5 of the record's text (the accessible v2 PDF is dated 10 April 2017). The cited two-lift lemma therefore predates Zhao's first preprint by 211 days.

The prior-implied route is mathematically sufficient once the #5070 graph-class equivalence is accepted. The six-block construction may remain a useful and distinct exact construction, but it should not be counted as a novel resolution of the original universal conjecture if this earlier lemma already implies the same nonattainment. Recommendation: after #5070 is independently accepted, classify Zhao C9.6 as **resolved by prior/external work**, remove its candidate record and decrement the candidate count, but do not increment the internally verified novel-solution count. The general upper-extremum assertion remains open.

## Formal parity certificate

[Lean 4.36.0-rc2 certificate](../formal/ZhaoTwoLiftAgent17.lean) formalizes the sheet recurrence on a list of crossing bits, the parity update, closure of the trivial lift on an even cycle, and non-closure for an even cycle with odd crossing parity (in particular, exactly one crossed edge). It compiles with \`lean --error=hasSorry\`. The printed axiom reports for the named theorems list only \`propext\`; there is no \`sorryAx\`, \`Classical.choice\`, or \`Quot.sound\`. This is a kernel-checked parity/monodromy certificate, not a formalization of the full graph fibre inequality or the #5070 graph-class characterization.

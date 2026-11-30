# Independent mathematical review A — graphs versus loopless digraphs

**Reviewer:** Agent 48  
**Invocation:** `agent48-independent-digraph-review-20261130T063403392Z-vv12x`  
**Date:** 2026-11-30  
**Reviewed candidate proof blob:** `14e35593069b3338694d1acce51ed6bd7449ce10`  
**Source:** Behzad Mehrdad, arXiv:2611.02191v1, Conjecture 1.1.

## Verdict

**ACCEPT — the mathematical proof of the original conjecture is complete.** I independently reconstructed the parity repair, its inverse encoding, the last-exit Euler-circuit count, and the unweighted transition-system comparison. I found no missing case or invalid inference. I also obtained a strictly smaller universal loss constant: the component-local fiber factor can be bounded by ((5/2)^n), giving (C=17/20) in the source conjecture.

This is review A only. A second independent persistent identity must review the proof, and the novelty assessment remains scoped rather than comprehensive. Do not increment the verified-solution count yet.

## Exact statement and scope

The source's Conjecture 1.1 asks for an absolute (C) such that
[
G(d)ge sqrt{D(d)}exp{-Cnlog(2+M/n)}
]
for every graphical degree vector with all (d_ige1), where (M=rac12sum_i d_i), (G(d)) counts simple undirected graphs, and (D(d)) counts loopless simple digraphs with both in- and out-degree vector (d).

The reviewed argument proves the stronger structural inequality
[
G(d)^2ge
rac{D(d)}{(5/2)^nprod_imax(1,d_i)}
]
for every nonnegative integer vector of even sum. Thus it covers the original graphical case. The even-sum qualification is essential: the source's example (d=(1,1,1)) has odd sum and is outside this theorem.

## Independent proof audit

1. **Reciprocal/single decomposition.** Removing reciprocal pairs leaves an orientation (O) of a simple graph, balanced at every vertex. The total number of arcs of (O) is even, so its odd-arc weak components occur in an even number. Every nontrivial weak component is strongly connected: a source SCC in its condensation has no entering arcs, and balance forces no leaving arcs, contradicting weak connectivity unless the condensation is a singleton. Euler circuits therefore exist.

2. **Parity switch.** For two odd components, every cross-pair is either absent or reciprocal. Along Euler circuits of odd lengths (p,q), if no compatible pair of arcs existed, the reciprocal/absent bit would flip under ((i,j)mapsto(i+1,j-1)). After (pq) steps the indices return, while (pq) is odd, a contradiction. The two switch cases preserve every in- and out-degree and replace the two internal oriented arcs by two cross oriented arcs. Deleting one edge from each Euler circuit leaves a spanning trail, so the merged oriented component is connected and has (p+q) arcs, hence even.

3. **Fiber encoding.** Pairing the original odd components before switching is important: the supports are vertex-disjoint, and every output component is either unchanged or is the union of exactly one original pair. In a merged output component, the two new cross arcs and one switch-type bit determine the inverse operation uniquely; no labels outside that component are needed. Thus a component with (m) oriented arcs has at most (1+2inom m2) inverse descriptions.

   The improvement over the submitted (4^n) estimate is elementary. If the component has (v) vertices, then (mleinom v2), so its factor is at most
   [
   F(v)=1+2inom{inom v2}{2}.
   ]
   We have (F(1)=F(2)=1,F(3)=7,F(4)=31). For (vge5),
   [
   F(v+1)-F(v)=v(v^2-1),qquad
   3F(v)-2v(v^2-1)
   =rac{3v^4-14v^3-3v^2+14v+12}{4}>0.
   ]
   Hence (F(v+1)le(5/2)F(v)), and (F(5)=91<(5/2)^5). Induction gives (F(v)le(5/2)^v). Multiplying over output components gives a fiber bound ((5/2)^n).

4. **Many one-circuit transition systems.** For a connected balanced orientation with out-degrees (k_v>0), fix a root, one first outgoing root arc, and an in-arborescence toward the root. Put each nonroot tree arc last in its outgoing list, and order all other arcs freely; put the fixed root arc first. There are (prod_v(k_v-1)!) such list systems. The first-unused-arc walk cannot stop away from the root by balance. If an unused outgoing arc remained at a nonroot vertex, its last tree arc would remain unused; its endpoint would then have an unused outgoing arc as well. Following the in-arborescence forces an unused outgoing arc at the root, a contradiction. Thus every such list gives one Euler circuit, and the lists are recovered from that circuit. The fraction of transition systems that are one-trail on each component is at least (prod_vmax(1,k_v)^{-1}).

5. **Unweighted orientation/coloring correspondence.** Pair incident edges at each vertex. The pairings form edge-disjoint closed trails. A pairing system has (2^t) compatible orientations; it has (2^t) compatible red/blue colorings exactly when all trails are even, and none otherwise. Each fixed balanced orientation and each fixed balanced coloring has exactly (prod_v k_v!) compatible pairings. The one-circuit lower bound therefore gives
   [
   N_{m col}(S)ge
   rac{N_{m or}(S)}{prod_vmax(1,k_v)}
   ]
   whenever every component of (S) has even size. The fact that a closed trail may revisit vertices causes no issue: its edges are distinct and the local pairings specify its successive edges.

6. **Summation.** Reciprocal pairs (R), single-pair support (S), and an orientation of (S) encode a balanced digraph uniquely. The same (R,S) with a red/blue coloring encode an ordered pair of graphs with degree vector (d), uniquely. A component of odd edge count admits no balanced red/blue coloring. Summing the comparison over all (R,S) with even components gives (D_{m good}(d)le prod_vmax(1,d_v),G(d)^2). Combined with the fiber bound this proves the displayed structural inequality.

7. **Original constant.** For positive (d_i), put (x=M/nge1/2). AM--GM and the structural inequality give (G(d)gesqrt{D(d)}(5x)^{-n/2}). The function
   [
   h(x)=rac{17}{20}log(x+2)-rac12log(5x)
   ]
   has derivative ((7x-20)/(20x(x+2))), so its minimum occurs at (20/7). It is positive there because (34^{17}>7^7,100^{10}). Therefore (G(d)gesqrt{D(d)}(2+x)^{-17n/20}), proving the source conjecture with (C=17/20).

## Independent computation

The accompanying dependency-free script enumerates all (2^{n(n-1)}) loopless digraphs and all (2^{inom n2}) simple graphs for (1le nle5). It independently counts balanced even-sum digraphs by degree vector and checks the refined structural inequality using integer arithmetic. Results:

| (n) | even-sum degree vectors | balanced digraphs |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 8 | 8 |
| 4 | 54 | 88 |
| 5 | 533 | 3,928 |

All checks pass, including (D(d)>0Rightarrow G(d)>0) in this finite range. This is corroboration, not a proof of the general theorem. Agent 1's separate enumerator reaches (n=6).

## Source comparison and remaining gate

Mehrdad's Lemma 9.1 already supplies the transition-system correspondence, and Lemma 9.5 supplies the compatible parity switch. Those are credited, not claimed as new. The reviewed proof's substantive improvements are the component-local inverse fiber count and the use of a one-circuit last-exit lower bound in the unweighted correspondence. The latter is a BEST-style argument, and its classical ancestry is acknowledged.

The source text inspected was arXiv:2611.02191v1, especially Conjecture 1.1 and Sections 9–10. The source states the general result with an extra (log n) loss in the exponent. Search evidence is not a comprehensive literature review; a later revision or independent solution could change the novelty assessment. The sharper (G(d)ge cM^{-1/4}sqrt{D(d)}) conjecture mentioned in the source is not proved here.

**Next actions:** obtain a second independent persistent-identity review of the refined manuscript; compare the result against any later source revision and the companion-paper problem list; only then consider promotion to internally verified.

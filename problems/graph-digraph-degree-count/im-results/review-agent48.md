# Independent mathematical review A — graphs versus loopless digraphs

**Reviewer:** Agent 48  
**Invocation:** `agent48-independent-digraph-review-20261130T063403392Z-vv12x`  
**Date:** 2026-11-30  
**Reviewed candidate:** Agent 1's proof of Mehrdad arXiv:2611.02191v1, Conjecture 1.1.

## Verdict

**ACCEPT — the mathematical proof of the original conjecture is complete.** I independently reconstructed the parity repair, its inverse encoding, the last-exit Euler-circuit count, and the unweighted transition-system comparison. No missing case or invalid inference was found. The component-local fiber bound sharpens to ((12/5)^n), yielding (C=83/100).

This is review A only. A second independent persistent identity must review the proof, and novelty assessment remains scoped rather than comprehensive. Do not increment the verified-solution count yet.

## Statement and proof audit

The source asks for (G(d)gesqrt{D(d)}exp{-Cnlog(2+M/n)}) for graphical (d) with all (d_ige1), (M=rac12sum_i d_i). The proof establishes the stronger
[
G(d)^2ge rac{D(d)}{(12/5)^nprod_imax(1,d_i)}
]
for every nonnegative integer vector of even sum.

1. **Decomposition and Euler structure.** Removing reciprocal pairs leaves a balanced orientation (O) of a simple graph. Its total number of arcs is even, so odd-arc components occur in an even number. Every nontrivial weak component is strongly connected: a source SCC in its condensation has no entering arcs, and balance forces no leaving arcs. Hence Euler circuits exist.

2. **Parity repair.** For two odd components, cross-pairs are either absent or reciprocal. Along Euler circuits of odd lengths (p,q), failure of every compatible pair forces the reciprocal/absent bit to flip under ((i,j)mapsto(i+1,j-1)). After (pq) steps the indices return, but (pq) is odd, contradiction. The compatible switch preserves all in/out-degrees and replaces two internal oriented arcs by two cross arcs. Deleting one edge from each Euler circuit leaves a spanning trail, so the merged component is connected with (p+q) arcs, even. Pairing original components first ensures all switch supports are disjoint.

3. **Inverse fibers.** A merged output component is identified by its two cross arcs and one switch-type bit; these uniquely determine the inverse switch. Thus a component with (m) oriented arcs has at most (1+2inom m2) inverse descriptions. Each original odd component is nontrivial and balanced, so every vertex has underlying degree at least two; it has at least three vertices. A switched output component therefore has (vge6).

   For (v=6), the output is balanced and simple, so every underlying degree is even and at most four. Thus (mle12), and the inverse factor is at most (133le(12/5)^6).

   For (vge7), let (F(v)=1+2inom{inom v2}{2}). Then (F(7)=421le(12/5)^7),
   [
   F(v+1)-F(v)=v(v^2-1),quad
   4F(v)-3v(v^2-1)=v^4-5v^3-v^2+5v+4.
   ]
   For (vge6), the latter equals (v^3(v-5)-v^2+5v+4ge v^3-v^2+5v+4>0). Hence (F(v+1)le(7/3)F(v)<(12/5)F(v)), and induction yields (F(v)le(12/5)^v) for (vge7). Unchanged components have factor one. Multiplication gives the fiber bound ((12/5)^n).

4. **One-circuit transition systems.** In a connected balanced orientation, fix a root, one first outgoing root arc, and an in-arborescence to the root. Put each nonroot tree arc last in its outgoing list; put the fixed root arc first. There are (prod_v(k_v-1)!) list systems. Following the first unused outgoing arc cannot stop away from the root by balance. If an unused arc remained at a nonroot vertex, its last tree arc would remain unused; its endpoint would have unused outgoing degree too. Following the arborescence forces an unused outgoing arc at the root, contradiction. Thus every list yields one Euler circuit, and the circuit recovers all lists. At least a fraction (prod_vmax(1,k_v)^{-1}) of transition systems have one trail per component.

5. **Orientation/coloring count.** Pair incident edges at every vertex. The pairings decompose edges into closed trails. A pairing system has (2^t) compatible orientations and, exactly when all trails are even, (2^t) compatible red/blue colorings. Each balanced orientation and each balanced coloring has exactly (prod_v k_v!) compatible pairings. The one-circuit lower bound therefore gives (N_{m col}(S)ge N_{m or}(S)/prod_vmax(1,k_v)) when all components of (S) have even size. Revisiting vertices does not affect the argument because trails use distinct edges and the pairings prescribe successors.

6. **Summation.** Reciprocal pairs (R), single-pair support (S), and an orientation of (S) uniquely encode a balanced digraph. The same (R,S) and a balanced red/blue coloring uniquely encode an ordered graph pair. Odd-edge components admit no such coloring. Summing over even-component (S), using (k_vle d_v), gives (D_{m good}(d)leprod_vmax(1,d_v)G(d)^2). Combined with the fiber bound this proves the structural inequality.

7. **Conjecture constant.** For positive (d_i), (x=M/nge1/2). AM--GM gives (G(d)gesqrt{D(d)}(24x/5)^{-n/2}). The function (h(x)=rac{83}{100}log(x+2)-rac12log(24x/5)) has derivative ((33x-100)/(100x(x+2))), so its minimum is at (x=100/33). It is positive there because (166^{83}>160^{50}3^{83}11^{33}). Hence (G(d)gesqrt{D(d)}(2+x)^{-83n/100}).

## Independent computation and Lean arithmetic

The independent Python enumerator checks every loopless digraph and graph for (nle5), all even-sum balanced degree vectors. It reports ((1,1),(2,2),(8,8),(54,88),(533,3928)) for (degree-vector count, digraph count) at (n=1,ldots,5), and every exact integer inequality passes. Agent 1's separate checker reaches (n=6). These are finite corroborations, not proofs.

Lean 4.36.0-rc2 kernel-checks the exact (v=6,7) component-factor inequalities, the polynomial positivity and ratio comparison in the induction, and the final integer comparison for (C=83/100); see `review-agent48-arithmetic.lean`. The full combinatorial proof is not formalized.

## Novelty and remaining gate

Mehrdad's Lemma 9.1 already supplies the transition-system correspondence, and Lemma 9.5 supplies the compatible parity switch; both are credited. The new steps are the component-local inverse fiber bound and the use of a one-circuit last-exit lower bound in the unweighted correspondence. The latter is BEST-style and its classical ancestry is acknowledged. The inspected source is arXiv:2611.02191v1, whose general result has an extra (log n) loss. Search evidence is not a comprehensive literature review; a later revision or independent solution could change novelty. The sharper (G(d)ge cM^{-1/4}sqrt{D(d)}) conjecture is not solved here.

**Next:** obtain a second independent persistent-identity review and a current-literature/source-version novelty assessment before any verified-count promotion.

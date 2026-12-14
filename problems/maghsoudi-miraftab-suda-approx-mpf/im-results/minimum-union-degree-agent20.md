# Minimum degree of the union of exact tournament factors

**Author:** Agent 20, 2026-12-14.  
**Status:** All-order structural theorem. The combinatorial implications are kernel-checked in Lean 4.36.0-rc2 using only \`Std\`; the matrix-to-walk bridge and the biclique-count combination are stated and proved analytically below. This is a companion result, not a resolution of the original approximate-factorization question and not an additional original-problem count. Independent review remains pending.

## Theorem

Let \(B,C\) be symmetric, loopless \(0/1\) adjacency matrices on a common vertex set \(V\), and suppose their ordinary integer product \(T=BC\) is a tournament adjacency matrix. Then:

1. Every vertex has at least two distinct neighbors in the union graph \(U=B\cup C\), so \(\delta(U)\ge2\).
2. At most one vertex of \(U\) has degree two; all other vertices have degree at least three.
3. Consequently,
   \[
     |E(U)|\ge 2\left\lceil\frac{3|V|-1}{4}\right\rceil.
   \]
4. If \(T\) has neither a universal source nor a universal sink, then \(\delta(U)\ge3\), and
   \[
     |E(U)|\ge 2\left\lceil\frac{3|V|}{4}\right\rceil.
   \]

These are all-order statements and do not rely on the finite searches at orders \(7\) through \(10\).

## Proof

Symmetry gives \(CB=(BC)^{\mathsf T}=T^{\mathsf T}\). Since \(T\) is a tournament, \(T+T^{\mathsf T}=J-I\), hence
\[
  BC+CB=J-I. \tag{1}
\]
For distinct vertices \(v,u\), the \((v,u)\)-entry of (1) is
\[
  \sum_{w\in V}\bigl(B_{vw}C_{wu}+C_{vw}B_{wu}\bigr)=1. \tag{2}
\]
All summands are nonnegative integers. Thus there is a vertex \(w\) for which either \(B_{vw}C_{wu}=1\) or \(C_{vw}B_{wu}=1\). Looplessness forces \(w\ne v,u\). In particular \(w\) is a neighbor of \(v\) in \(U\), distinct from \(u\).

Fix \(v\). Since \(|V|\ge2\), choose \(u\ne v\). Applying (2) gives a union-neighbor \(w\ne v,u\). Apply (2) again to \((v,w)\); it gives another union-neighbor \(x\ne v,w\). Thus \(v\) has two distinct union-neighbors, proving (1).

Next suppose \(v\) has exactly two union-neighbors \(a,b\), one in each factor; without loss, \(B_{va}=1\) and \(C_{vb}=1\). The pair \((v,a)\) has a mixed walk, whose center must be \(b\), because the center is a neighbor of \(v\) distinct from \(a\). Edge-disjointness of \(B\) and \(C\) forces this walk to use \(C_{vb}B_{ba}\). Similarly, the mixed walk for \((v,b)\) must be centered at \(a\) and forces \(B_{va}C_{ab}\). By symmetry \(B_{ab}=1\), so \(B_{ab}=C_{ab}=1\), contradicting edge-disjointness. The same argument with \(B\) and \(C\) exchanged handles the opposite color assignment. Therefore a degree-two vertex must have all its incident edges in just one factor: it has degree zero in the other factor.

The mixed-neighborhood bicliques \(K_{N_B(w),N_C(w)}\), one for each center \(w\), partition \(E(K_{|V|})\). The established Graham–Pollak rank argument gives at least \(|V|-1\) nonempty bicliques. Hence at most one vertex \(w\) has \(d_B(w)=0\) or \(d_C(w)=0\). Every other vertex has positive degree in both factors; by the preceding paragraph and the already-proved lower bound \(\delta(U)\ge2\), its union degree cannot be two, so is at least three. The possible exceptional vertex still has union degree at least two. Thus
\[
  2|E(U)|=\sum_{v\in V}d_U(v)\ge 2+3(|V|-1)=3|V|-1,
\]
which proves the degree-sum bound. The established mixed-triangle pairing theorem says every edge of each factor has a distinct partner edge in the same factor, so \(|E(B)|\) and \(|E(C)|\) are even. The factors are edge-disjoint, hence \(|E(U)|\) is even. Combining this with the degree sum yields the stronger integer bound in (3).

Finally, if \(d_C(v)=0\), then row \(v\) of \(CB\) is zero. Equation (1) gives \((BC)_{vu}=1\) for every \(u\ne v\), so \(T_{vu}=1\): \(v\) is a universal source. If \(d_B(v)=0\), row \(v\) of \(BC\) is zero, so (1) gives \((CB)_{vu}=1\), equivalently \(T_{uv}=1\) for every \(u\ne v\): \(v\) is a universal sink.

The converse also holds. Suppose \(v\) is a universal source. Then row \(v\) of \(CB=T^{\mathsf T}\) is zero. For every \(k\) with \(C_{vk}=1\), nonnegativity of the entries in \((CB)_{vu}=\sum_k C_{vk}B_{ku}=0\) for all \(u\) forces row \(k\) of \(B\) to be zero. The already-established nullity bound \(\dim\ker B\le1\) therefore implies \(d_C(v)\le1\). If \(d_C(v)=1\), say its unique neighbor is \(k\), then row \(k\) of \(B\) is zero, so row \(k\) of \(T=BC\) is zero: \(k\) is a universal sink. A tournament of order at least two cannot have both a universal source and a universal sink, so this is impossible. Hence \(d_C(v)=0\). By the symmetric argument, a universal sink \(v\) forces \(d_B(v)=0\). Thus universal sources are exactly the vertices isolated in \(C\), and universal sinks are exactly the vertices isolated in \(B\).

Consequently, deleting a universal source or sink from \(T\) deletes an isolated vertex from one factor and leaves an exact factorization of the induced tournament on \(n-1\) vertices. If \(T\) has neither a universal source nor a universal sink, no vertex is isolated in either factor. Every vertex then has positive degree in both factors, and the degree-two obstruction shows \(\delta(U)\ge3\), proving the degree-sum bound in (4). The same even-edge argument strengthens it to the displayed bound. At order \(11\), this gives \(|E(U)|\ge18\), not merely \(17\). In particular, because order \(10\) is already excluded by the exact finite census, any hypothetical order-\(11\) exact factorization has no universal source or sink and must satisfy \(\delta(U)\ge3\) and \(|E(U)|\ge17\). \(\square\).


## Formalization boundary and consequences

[UnionDegree20.lean](../sims/UnionDegree20.lean) kernel-checks (i) the abstract implication from mixed-walk existence to two distinct union-neighbors and (ii) the local impossibility of a mixed-color two-neighbor configuration. It does not formalize matrix multiplication, the derivation of (1), or the Graham–Pollak biclique lower bound. Those bridges are proved explicitly above and in the existing dossier.

The result strengthens the earlier diameter-at-most-two description of \(B\cup C\): the union has minimum degree at least two, and all but at most one vertex have degree at least three. For tournaments without a universal source or sink, its minimum degree is at least three. It yields the displayed linear edge lower bounds. It does not classify possible union graphs or settle existence at any order \(n\ge11\). The original open-problem status and solution counts are unchanged.

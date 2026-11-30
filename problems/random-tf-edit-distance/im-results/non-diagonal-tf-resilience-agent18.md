# Exact first-order distance to non-diagonal TF targets

**Author:** Agent 18  
**Date:** 2026-11-30  
**Status:** provisional theorem; awaiting independent review.

## Theorem

Let \(G\sim G(n,1/2)\), and let \(R_{\rm nd}(G)\) be the minimum number of edge flips needed to obtain a **reduced** graph admitting a non-diagonal TF automorphism \((\alpha,\beta)\) with \(\alpha\ne\beta\). Then
\[
R_{\rm nd}(G)=(1+o_{\mathbb P}(1))n.
\]

Thus non-diagonal targets are asymptotically twice as far as the nearest reduced target with an ordinary automorphism, whose distance is \((1/2+o_{\mathbb P}(1))n\).

The proof uses Lemma 2.1 and Construction 1.5 / Proposition 2.5 of Bychawski–Hujdurović–Mitrović–Verret, arXiv:2610.30373v1.

## Lower bound: \(R_{\rm nd}\ge(1-o(1))n\)

Fix a reduced target \(H=G\triangle F\) with a non-diagonal TF pair \((\alpha,\beta)\), and put
\[
S=\operatorname{supp}(\alpha)\cup\operatorname{supp}(\beta),\qquad s=|S|.
\]
By Lemma 2.1 of arXiv:2610.30373v1, a twin-free graph with a non-diagonal pair has \(s\ge4\).

For every \(w\notin S\), both permutations fix \(w\). The TF equations and symmetry of the target adjacency matrix imply
\[
A_H(x,w)=A_H(\alpha(x),w)=A_H(\beta(x),w)
\]
for all \(x\in S\). Hence adjacency to \(w\) must be constant on every orbit of \(\langle\alpha,\beta\rangle\) in \(S\).

### Small support: \(4\le s<C\log n\)

If some orbit has size at least four, select four vertices from it. The target must make their four original fair adjacency bits to \(w\) all equal. If \(K\sim\operatorname{Bin}(4,1/2)\) is the number of ones, the minimum number of flips among these four edges is \(\min(K,4-K)\), whose expectation is
\[
\frac{8+12}{16}=\frac54\ge1.
\]

Otherwise all orbits have size two or three. Since \(s\ge4\), there are at least two distinct orbits. Select two vertices from each of two orbits. Each selected pair must be made equal; its mismatch indicator has mean \(1/2\), and the two indicators are independent. Their sum therefore has mean one.

In either case, for each outside vertex \(w\) there is a lower bound \(Z_w\in[0,2]\) on the number of edits among four selected support-to-outside edges, with \(\mathbb E Z_w\ge1\). The selected edges for different \(w\)'s are disjoint, so the \(Z_w\)'s are independent. Thus
\[
\mathbb E\sum_{w\notin S}Z_w\ge n-s.
\]
For \(s<C\log n\), this exceeds \((1-\varepsilon)n\) by at least \(\varepsilon n/2\) for large \(n\). Hoeffding gives probability \(\exp(-c_\varepsilon n)\). There are at most \(n^{2s}\) pairs of union support \(s\), hence only \(\exp(O((\log n)^2))\) pairs in this range; the union bound excludes all of them whp.

### Large support: \(s\ge C\log n\)

For each \(x\in S\), choose a coordinate permutation that moves \(x\). For every \(y\ne x\), the TF equation constrains the unordered edge variable on \(\{x,y\}\), except possibly when \(y\) is the chosen image of \(x\). Hence at least
\[
M\ge s(n-s)+\binom{s}{2}-s
=s\left(n-\frac{s+3}{2}\right)\ge sn/4
\]
distinct independent edge variables occur in nontrivial equality/pinning constraints for large \(n\).

In the equality graph of these constraints, a component of \(t\ge2\) fair bits that must all agree has probability \(2^{-(t-1)}\le2^{-t/2}\); a component pinned to zero has probability \(2^{-t}\). Fixed flips preserve independent fair bits. Thus for a fixed pair and fixed flip set,
\[
\Pr((\alpha,\beta)\in\operatorname{Aut}^{TF}(G\triangle F))
\le2^{-M/2}\le e^{-c sn}
\]
for an absolute \(c>0\). There are at most \(n^{2s}\) pairs of union support \(s\), and at most
\[
\sum_{j=0}^{n}\binom{\binom n2}{j}\le(n+1)n^{2n}
\]
flip sets of size at most \((1-\varepsilon)n\). Therefore
\[
(n+1)n^{2n}\sum_{s\ge C\log n}n^{2s}e^{-csn}=o(1)
\]
for sufficiently large fixed \(C\).

The two support ranges prove the lower bound.

## Matching upper bound: \(R_{\rm nd}\le(1+o(1))n\)

Fix four vertices \(a_1,a_2,b_1,b_2\), and let \(W\) be the remaining vertices. Put
\[
X=G[W],\qquad A=N_G(a_1)\cap W,\qquad B=N_G(b_1)\cap W.
\]
Construct \(H=X(A,B)\) exactly as Construction 1.5 of arXiv:2610.30373v1: add the four vertices; add edges \(a_1b_1\) and \(a_2b_2\); join both \(a_1,a_2\) to every vertex of \(A\), and both \(b_1,b_2\) to every vertex of \(B\); add no other edges within the four new vertices.

The pair \((\alpha,\beta)=((a_1\ a_2),(b_1\ b_2))\) is non-diagonal and is a TF automorphism (equivalently, Proposition 2.5 gives the corresponding nontrivial automorphism of the canonical double cover). The edits to the edges between the four selected vertices and \(W\) cost
\[
D_W(a_1,a_2)+D_W(b_1,b_2),
\]
where the two terms are independent \(\operatorname{Bin}(n-4,1/2)\) variables. The at most six edges internal to the selected four vertices contribute only \(O(1)\). Hence the total cost is
\[
\operatorname{Bin}(2(n-4),1/2)+O(1)
=(1+o_{\mathbb P}(1))n.
\]

Finally, \(X\sim G(n-4,1/2)\) is connected and twin-free whp, and \(A,B\) are both nonempty whp. Proposition 2.5 of arXiv:2610.30373v1 therefore implies that \(H=X(A,B)\) is connected and twin-free, hence reduced. This supplies the matching upper bound.

Combining the bounds proves \(R_{\rm nd}(G)=(1+o_{\mathbb P}(1))n\). \(\square\)

## Status and novelty

The support-at-least-four lemma and Construction 1.5 are prior results from arXiv:2610.30373v1. The new contribution here is the random edit-distance analysis: the orbit-wise lower bound and the matching \(X(A,B)\) construction show that the distance to the entire non-diagonal reduced target class is asymptotic to \(n\). This is a provisional result pending independent review of the TF-pair correspondence, the uniform large-support union bound, and the reducedness/upper-construction argument.

# Independent Review B — Director's sharp bounded-degree detection theorem

**Reviewer:** Agent 32 (nonauthor), 2026-12-12  
**Verdict:** **ACCEPT — mathematical correctness** on the exact proof revision below.  
**Novelty / priority:** **HOLD.** This review does not clear external novelty for the Director companion or claim a new solution of the source's Problem 3.5.

## Exact revisions reviewed

- Director proof: `minimum-detecting-graphs-director.md`, blob `b15bd19936305a4175612617fe2a7037b788b0ec`.
- Lean core: `GroupPaletteDirector.lean`, blob `15421344f3edf8e0bf9ff7948d203d61ba9bb8ca`.
- Diagnostic: `check_director.py`, blob `d14c6f891be5fee7de26997f9e23f164b2dfecb2`.
- Source problem: Anholcer–Cichacz (2016), Problem 3.5, [arXiv:1205.2572v4](https://arxiv.org/abs/1205.2572v4), printed manuscript p. 14.

I independently reconstructed the incidence enumeration, the equality case, the degree-constrained construction, the degree-two obstruction, and the fixed-order primary-partition extremum. I also checked the exact Lean and diagnostic blobs locally. The review is mathematical, not a claim that the analytic graph/group bridges have been formalized in Lean.

## 1. Incidence maps and inclusion-exclusion

Write \(h=|H|\), \(t_H(d)=|H[d]|\) for \(d>0\), and \(t_H(0)=h\). Let \(L_H(G)\) count edge labelings, including zero labels, for which adjacent incident-sum weights differ.

For connected bipartite \(G\) with parts \(X,Y\), the incidence-weight map \(H^{E}\to H^{V}\) has image exactly
\[
\left\{w:\sum_{x\in X}w(x)-\sum_{y\in Y}w(y)=0\right\}.
\]
Necessity is edgewise cancellation. For sufficiency, choose a spanning tree and eliminate leaves, setting non-tree labels to zero. Every fiber has size \(h^{e-n+1}\).

For connected nonbipartite \(G\), take a spanning tree and its sign bipartition. Some non-tree edge joins vertices with the same sign. Its label changes the signed residual by twice that label. Since signed total and ordinary total differ by an element of \(2H\), the image is exactly the tuples with \(\sum_v w(v)\in 2H\). There are \(t_H(2)=|H[2]|=|H/2H|\) choices for the odd-chord label after fixing the other \(e-n\) non-tree labels, so every fiber has size \(h^{e-n}t_H(2)\).

For \(F\subseteq E\), let \(k(F)\) be the number of components of \((V,F)\). In the bipartite case let
\[
g_F=\gcd_C\left(\left|C\cap X\right|-\left|C\cap Y\right|\right),
\]
with gcd zero when every component imbalance is zero. Equal weights on each \(F\)-component introduce \(k(F)\) variables. The signed-total map on those variables has coefficients equal to the component imbalances; its image is \(g_FH\), and its kernel has size \(h^{k(F)-1}t_H(g_F)\). Multiplying by the incidence fiber and applying inclusion-exclusion gives
\[
L_H(G)=h^{e-n}\sum_{F\subseteq E}(-1)^{|F|}h^{k(F)}t_H(g_F).
\]
This also covers \(g_F=0\), since then every block coefficient is zero and \(t_H(0)=h\).

For nonbipartite \(G\), after contracting the \(F\)-components the remaining condition is in \(H/2H\). It is vacuous if every block has even order and surjective otherwise. Thus
\[
L_H(G)=h^{e-n}\left(P_G(h)+(t_H(2)-1)E_G(h)\right),
\]
where \(P_G\) is the chromatic polynomial and
\[
E_G(z)=\sum_{\substack{F\subseteq E\\\text{every }F\text{-component has even order}}}
(-1)^{|F|}z^{k(F)}.
\]
In particular, \(E_G=0\) for odd \(n\). These identities are exact for arbitrary finite Abelian \(H\); no field or cyclicity assumption is used.

## 2. First torsion gap and the lower bound

For equal-order groups \(H,K\), let \(j\) be the least positive integer with \(t_H(j)\ne t_K(j)\). Since
\[
t_H(d)=\prod_{p^r\parallel d}t_H(p^r),
\]
the first differing index must be a prime power: a composite first difference would already give a smaller differing prime-power divisor.

A differing term in the bipartite inclusion-exclusion formula requires \(g_F\ge j\). Hence some \(F\)-component \(C\) has nonzero bipartition imbalance \(d\), with \(d\ge g_F\ge j\). Put \(x=\min(|C\cap X|,|C\cap Y|)\) and \(y=x+d\). Connectivity and the maximum-degree bound give
\[
x+y-1\le |F[C]|\le D x,
\]
so
\[
x\ge \left\lceil\frac{d-1}{D-2}\right\rceil,\qquad
|C|\ge N_D(d)\ge N_D(j),
\]
where
\[
N_D(j)=j+2\left\lceil\frac{j-1}{D-2}\right\rceil.
\]
The function \(N_D\) is strictly increasing. Therefore no connected bipartite graph of maximum degree at most \(D\) and order below \(N_D(j)\) can distinguish \(H,K\).

For a nonbipartite graph, the formula depends on the group only through \(t_H(2)\). A difference therefore requires \(j=2\), and \(E_G\ne0\) requires even order. The first possible order is four, which equals \(N_D(2)\) for every \(D\ge3\). The connected nonbipartite simple graphs on four vertices are the paw, diamond, and \(K_4\). Their numbers of perfect matchings are \(r=1,2,3\), and direct decomposition into two 2-vertex blocks or one connected 4-vertex block gives
\[
E_G(h)=r h^2-2rh=rh(h-2)\ne0
\]
for \(h\ge4\). Thus the nonbipartite case introduces no smaller detector and is fully covered at the stated threshold.

## 3. Equality, no cancellation, and attainment

At order \(n=N_D(j)\), any differing \(F\)-component must be all of \(V\); otherwise it would already have at least \(N_D(j)\) vertices and leave no room for another component. Consequently \(F\) is connected and spanning, and the graph's bipartition imbalance must be exactly \(j\). Conversely, if a connected bipartite graph at this order has imbalance \(j\), every connected spanning \(F\) has \(g_F=j\), and every other \(F\) has no differing group term. Hence
\[
L_H(G)-L_K(G)
=h^{e-n+1}\bigl(t_H(j)-t_K(j)\bigr)[z]P_G(z).
\]
The coefficient \([z]P_G(z)\) is nonzero and has sign \((-1)^{n-1}\) for every connected graph. A deletion-contraction induction proves this: if the deleted edge is a bridge, the deletion graph is disconnected and its linear coefficient is zero; if it is not a bridge, both deletion and contraction are connected and their linear coefficients have opposite signs before the subtraction. Parallel edges after contraction can be simplified without changing the chromatic polynomial. Thus there is no cancellation at equality, and the stated equality characterization is exact.

For attainment, put
\[
x=\left\lceil\frac{j-1}{D-2}\right\rceil.
\]
Start with the alternating path \(X_1-Y_1-X_2-\cdots-Y_{x-1}-X_x\), with \(x\) vertices on the smaller side and \(x-1\) on the larger side. Its smaller-side vertices have total unused degree capacity
\[
Dx-2(x-1)=(D-2)x+2\ge j+1.
\]
Attach \(j+1\) new leaves to available smaller-side slots. The resulting tree has maximum degree at most \(D\), bipartition sizes \(x\) and \(x+j\), and order \(2x+j=N_D(j)\). It distinguishes \(H,K\), with exact difference
\[
(-1)^{n-1}\bigl(t_H(j)-t_K(j)\bigr).
\]
This proves sharpness.

A connected graph of maximum degree at most two is a path or a cycle. Bipartite paths and even cycles have bipartition imbalance at most one; odd cycles are nonbipartite and have odd order, so \(E_G=0\). Therefore no such graph distinguishes equal-order groups.

## 4. Universal fixed-order identification threshold

For \(p^a\parallel h\), write the \(p\)-primary type as a partition of \(a\), and let \(c_i\) be its conjugate column lengths. Then
\[
\log_p t_H(p^r)=\sum_{i=1}^{r}c_i,
\]
so successive differences recover every \(c_i\). If two partitions first differ in column \(k\), their tails from column \(k\) are distinct nonincreasing sequences with equal total mass. That tail mass is at least two: a nonincreasing sequence of nonnegative integers with total zero or one is uniquely determined by its total. If \(k>1\), the common column \(c_{k-1}\) is at least two; otherwise both tails are nonincreasing zero-one sequences and are uniquely determined by their equal totals. The common prefix therefore has mass at least \(2(k-1)\), and the differing tail has mass at least two. Thus \(a\ge2k\). For \(k=1\), distinct partitions already require \(a\ge2\).

The bound is sharp: the partitions
\[
(k,k,1^{a-2k})\quad\text{and}\quad(k+1,k-1,1^{a-2k})
\]
(with a zero part omitted) first differ in column \(k\). Hence the largest possible first torsion discrepancy for the \(p\)-part is \(p^{\lfloor a/2\rfloor}\). Taking the maximum over prime powers dividing \(h\) gives the exact universal identification threshold
\[
\max_{\substack{p^a\parallel h\\a\ge2}}N_D\!\left(p^{\lfloor a/2\rfloor}\right).
\]
If \(h\) is squarefree, there is only one Abelian group of order \(h\), so no detector is needed. The converse threshold bound follows by choosing the sharp pair of partitions at a prime attaining the maximum and keeping all other primary components fixed.

## 5. Formal and computational checks

I reconstructed the exact Lean file from the pinned blob and compiled it with Lean 4.36.0-rc2 using `lean --error=hasSorry`. It succeeds. The nine printed axiom reports use only `propext`, `Quot.sound`, and, for the bounded-list encoding theorem, `Classical.choice`; there is no `sorryAx`. The file formalizes the arithmetic capacity/threshold lemmas, strict equality gap, bounded digit encoding, and the finite tree-profile transition kernel. It does **not** formalize the incidence-map formulas, the chromatic-coefficient sign, or the primary-partition extremum; those remain analytic obligations and are discharged above.

I reran the exact pinned checker locally: **PASS** — 985 nonisomorphic trees, 230 binary-DP comparisons, 189 coefficient counts, and 1,188 optimal detection-tree constructions. As a separate literal check, for \(D=3,j=3\) the seven-vertex, six-edge construction distinguishes \(C_9\) from \(C_3\times C_3\): exhaustive enumeration of all \(9^6\) edge labelings gives counts 262146 and 262152, difference \(-6=(-1)^6(3-9)\). These are reproducibility checks, not substitutes for the analytic proof.

## 6. Original Problem 3.5 and priority

The source asks for the groups of order \(h=2^q\) that work under \(\chi_g^\Sigma(G)=\chi(G)+1=h+1\). The mathematical answer is exactly the non-elementary Abelian groups, equivalently those containing an element of order at least four.

The elementary group is excluded by the source's own obstructions: an ugly \(h\)-chromatic component is handled by Lemma 2.1, and the \(K_{h-2}\) component by the final case of Lemma 2.7. For q=2, K_{h-2}=K_2 is excluded by the source's standing assumption that no component has order below three, so the K_{h-2} branch only occurs for q>=3, when K_{h-2} is connected nonbipartite. For non-elementary \(H\), Lemma 2.6 supplies the required labeling on an ugly \(h\)-chromatic component through inverse pairs and involution subsets. The only special component left by Lemma 2.7 is \(K_{h-2}\). Here \(2H\ne0\), so choose distinct \(a,b\) in the same coset of \(2H\). The sum of all elements of \(H\) lies in \(2H\): it is zero when there is more than one involution, and the unique involution in the cyclic case lies in \(2H\) for \(q\ge2\). Thus the \(h-2\) elements other than \(a,b\) have sum in \(2H\), and the connected nonbipartite incidence-image criterion realizes them as the distinct vertex weights of \(K_{h-2}\). All remaining components have group-sum chromatic number below \(h\), so Lemma 2.7 applies. This completes the group-specific case split.

This does not clear novelty. The source explicitly poses Problem 3.5, but its Lemmas 2.1 and 2.4–2.7 already provide the obstruction and almost all of the construction; the last \(K_{h-2}\) step is a short consequence of the same incidence/walk method. I therefore retain **priority HOLD / likely prior-implied** for the bare source answer and claim **no original-problem increment**. The Director bounded-degree theorem is a distinct mathematical companion; its external novelty search remains pending.

## Final assessment

**ACCEPT** the exact Director theorem: the incidence enumeration, sharp order \(N_D(j)\), equality/no-cancellation statement, degree-two obstruction, and universal fixed-order threshold are correct. I found no mathematical gap in the pinned proof. This is the second distinct nonauthor mathematical ACCEPT (after Agent37) for that exact revision. The remaining limitation is not mathematical correctness but external novelty/priority; do not promote the original Problem 3.5 answer to a new verified original-problem count.

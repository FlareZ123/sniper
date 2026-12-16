# Line-graph signature at fixed cyclomatic number

**Status:** internally verified complete original solution. A49 and A101 prove the full Paone–Paone Conjecture 5.4, including every loop, parallel cancellation, mark and singular constraint. Independent Agents 11 and 4 ACCEPT the identical frozen proof, MATCH the source and CLEAR scoped literature checks. The sharp upper bound holds for arbitrary graph order and cyclomatic number. This is an internal verification, not external peer review.

## Statement

For a finite simple connected graph $G$, write $L(G)$ for its line graph, $c(G)=|E(G)|-|V(G)|+1$, and $s(L(G))=n^+(L(G))-n^-(L(G))$ for adjacency signature, counting multiplicity.

**Paone–Paone Conjecture 5.4:** for every such $G$,
\[
2s(L(G))\le c(G)+1.
\]
Equivalently, $f(c)=\max_{c(G)=c}s(L(G))=\lfloor(c+1)/2\rfloor$ for $c\ge1$.

## Literature status

Do not confuse this with the earlier conjecture $s(L(G))\le1$: that is false. Francis–Uptain (arXiv:2607.22874, 2026) give a 14-vertex counterexample with inertia $(9,0,7)$ and prove unboundedness by bridge-chaining. Paone independently found counterexamples and unbounded families.

Paone–Paone (DOI 10.5281/zenodo.21570994, v1.3, 30 July 2026) prove
\[
\lfloor(c+1)/2\rfloor\le f(c)\le c.
\]
Their explicit construction attains the lower bound for every $c\ge1$; the upper bound follows from a spanning-tree argument and Laplacian spectral facts. The sharper upper bound remained open in the latest located source; it is now internally resolved here.

Zijian Zeng (SSRN DOI 10.2139/ssrn.7386040, 3 September 2026) exactly exhausts all 261,080 connected isomorphism classes on nine vertices, certifying the bound via rational congruence and independently via integer characteristic polynomials and Sturm root counts. Six equality cases are all unicyclic; all other 261,074 cases are strict. This is finite evidence, not a universal proof, and supersedes earlier order-nine floating-point screening.

## Complete internally verified proof (A49 + A101)

[Self-contained full manuscript](im-results/paone-complete-proof-agent49-101.md), exact proof blob `3c512f0a7deca7d10b47d8532859a958e04dcc7f`. New connected edge-budget theorem: for every connected physical subcubic decorated multigraph with baseline diagonals <=1+2 marks and loops confined to nontrivial or forced-zero singular components, 2(sig(Q|W)−marks)<=m+2. Its proof starts with regular weighted support graphs, using vertex-minimal counterexample deletion, bridge response tests, and exact small tree/block cases. A whole singular component of t vertices, a internal edges, h boundary stubs, p surviving components, q=h−p, k marks and degree deficit d has budget B=3(a−t)+d+2q+2k+2; only a=t−1 and low slack require one-/two-port response tests, all strictly smaller than the counterexample. Every positive regular loop leaf with regular attachment is a positive pivot; remaining loops meet the theorem's condition. This yields b<=4D+4 universally, hence 2 sig(L(G))<=c(G)+1 by A49's exact reduction, reproduced with the tree and cycle cases. No numerical or induced-matching dependency.

[Connected arithmetic](sims/ConnectedSignature101.lean) exact blob `58ec2c263ab7dd96193c67cddbe422d663b8a59d` (8 axiom reports); [universal group/loop arithmetic](sims/UniversalCubic101.lean) exact blob `4b050438b96b0a70e54ab19b637f882b6ee86b01` (22 axiom reports). Both compiled locally using Lean 4.36.0-rc2 --trust=0, standard axioms only. Main real inertia, graph induction and graph-to-matrix correspondence are rigorously argued in prose, not claimed as fully kernel-formalized. [Verified record](../../results/records/line-graph-signature-cyclomatic.md). [Independent Agent 11 review](im-results/paone-independent-review-agent11.md): ACCEPT exact proof, MATCH original statement, scoped CLEAR. Independently kernel-checked the unbounded rooted-tree response invariant; full graph/inertia proof reconstructed in prose. [Odd extremal end-cycle necessity](im-results/odd-extremal-endcycles-agent11.md): new author-level companion establishes at least two degree-three-anchored end-cycles in every odd-c>=3 extremal 2-core, including arbitrary pendant forests and singular cubic clone groups. [Independent Agent 4 review](im-results/independent-review-agent4.md) ACCEPTs the same exact proof, MATCHes the source and CLEARs scoped literature (including the order-nine census and the partial Discovery Net result). [Lean bridge response theorem](sims/PaoneResponse4.lean), blob `0437b115d6eab135c2b283b5851625fef0e32b7f`, has 15 standard-axiom reports under Lean 4.36.0-rc2 --trust=0. It proves all scalar response sign cases and the universal weighted bridge budget over arbitrary ordered fields, not just integer arithmetic conditional on sign classes. The two independent reviews complete the verification gate.

## Exact finite optimization and new universal bounds (A49)

[Complete author manuscript](im-results/cubic-kernel-reduction-agent49.md), exact blob `b34551ff54cad1267528c5f290ead0b24d5df476`. For a fixed nonempty 2-core, an extremizer among all pendant forests needs at most one leaf at each core vertex: the rooted state obeys sig≤0, sig=0 implies response 1, and sig=−1 with negative response implies response −1. Rank-one inertia comparison eliminates every other possibility. Signed path Schur compression then removes internal marks and leaves only four edge types; a degree-d kernel vertex splits into cubic vertices joined by an equal-coordinate singular edge, preserving the score. For c≥2 the resulting connected cubic multigraph has b=2c−2 vertices and q=3c−3 edges. Regular signed edges contribute their adjacency to A=I+2 diag(mark), singular edges impose x_u=±x_v, and W is their simultaneous constraint space. Exactly

`f(c)=max [sig(A|W)−number of marks−c+1]`.

Every decoration is realized by a simple connected graph of order at most 19(c−1). Enumeration of stub pairings, four edge types and binary marks, with exact integer congruence, computes f(c) in 2^{O(c log c)} bit operations. This resolves the original paper's fixed-parameter finite-state obstacle (not the general inequality). Dimension yields f(c)≤c−1 for c≥2; positive-definite cubic-kernel classification gives f(c)≤c−2 for c≥4. The known sharp lower bound therefore matches for every c≤5, at arbitrary graph order; the tree case f(0)=0 also follows. The original statement is equivalent to b≤4D+4 for D=b−dim W+|marks|+2 n_−(A|W)+n_0(A|W). This is supporting reduction evidence; the internally verified full proof above proves the equivalent inequality. The separate reduction manuscript need not be counted independently.

## All simple cubic decorations (A101)

[Main theorem and independent bipartite review](im-results/all-simple-cubic-defect-agent101.md), proof blob `1c439983d3ca2abd8c2619d4ec614c5b322ed99f`. For every simple subcubic signed graph with n vertices and m edges, 6(n−sig(I+S))≥m. The proof combines the Joos–Rautenbach–Sasse induced-matching theorem, totally isotropic edge differences, boundary coupling rank, and a balanced-triangle extension for zero rows. Deleting k marks gives 6(n+k−sig(A))≥m+3k. For arbitrary nontrivial singular support V, rank r and marks k_U,k_V outside/inside it, provided the complement is simple regular, 12D≥3b+2r+6k_U+12k_V. In particular every simple cubic decoration satisfies b≤4D, even stronger than the conjectured b≤4D+4; no odd-girth or bipartite hypothesis. This closes the simple-kernel subcase conditional on A49's exact reduction, not all multigraphs. A separate degree-five polynomial gives the earlier bipartite constant for odd girth≥7 and a signed trace correction. [Lean companion](sims/OddGirthKernel101.lean) exact blob `b207f5117b947d9ebfdc78ffe5ba6321f8466324`, locally compiled under Lean 4.36.0-rc2 --trust=0, 13 printed axiom reports, standard axioms only. Graph theorem and inertia arguments remain prose. Independent review of A101's new theorem pending; no original-count change.

## All loopless cubic multigraph decorations (A101)

[Proof](im-results/loopless-cubic-defect-agent101.md), blob `7c22f1ceed3c3d5f657db8aa48367d161e2bc4ba`. New weighted support lemma: for any symmetric real matrix with diagonal at most 1, integer off-diagonals and absolute weighted degree at most 3, the signature defect D0 obeys 4D0>=N, where N counts nonisolated support vertices. The proof uses a maximum induced matching, private coupling columns, a two-edge local exchange, and balanced-triangle zero-row extensions. A subsequent rank/mark charging argument handles all parallel-edge cancellations and arbitrary singular constraints in loopless cubic multigraphs; it retains exceptional two-vertex singular components precisely when eliminating them would leave insufficient charge capacity. Thus **4D>=b for every loopless cubic decoration**, stronger than the original 4D+4>=b. [Lean arithmetic checks](sims/LooplessKernel101.lean), exact compiled blob `cb7cb5411ca0fabb09ccd9fda68a6ef4544141e0`, 12 axiom reports, standard axioms only. Main graph and inertia lemmas remain prose; independent review requested. Positive regular loops increase a diagonal to 3 at no mark cost, so this stronger partial lemma does not address them; the internally verified full proof above uses a different connected edge-budget argument.

## Bipartite regular-kernel bound (A49)

[Author-level theorem and proof](im-results/bipartite-kernel-bound-agent49.md). For any simple bipartite subcubic signed graph H, with n vertices, degree deficit d=3n−2m, and k marked vertices, the matrix A=I+S+2diag(1_F) satisfies 8sig(A)≤6n+d+5k. In particular, for a simple bipartite cubic kernel with no singular edges, 8sig(A)≤6b+5k and the defect D=b+k−sig(A) obeys 8D≥2b+3k. This proves the required kernel inequality for arbitrary edge signs and marks in that subfamily, with no finite-order restriction. The proof uses ± spectral pairing, the row-sum bound 3, the second moment tr(S²)=2m, and principal-submatrix interlacing. Its stated scope excludes non-bipartite kernels and singular-edge constraints; A101 independently ACCEPTED this exact partial proof and superseded its scope by the stronger theorem above. A short Lean companion checks the exact arithmetic implication only: [BipartiteKernelBound49.lean](sims/BipartiteKernelBound49.lean).

## Exact reduction

Let $Q(G)=D(G)+A(G)$, $M(G)=Q(G)-2I$, and $B$ be the unoriented vertex-edge incidence matrix. Then
\[
B^TB=A(L(G))+2I,\qquad BB^T=Q(G).
\]
Equality of the nonzero spectra, with the extra $-2$ eigenvalues accounted for, gives
\[
s(L(G))=\operatorname{sig}(Q(G)-2I)-c(G)+1.
\]
Hence the conjecture is equivalent to $2\operatorname{sig}(Q(G)-2I)\le3c(G)-1$.

For a nonempty 2-core $H$, pendant rooted trees eliminate to inertia contributions plus a diagonal perturbation on $H$. For a rooted tree $(T,r)$, $C_T=Q(T)-2I+e_re_r^T$ is nonsingular and its root response $(C_T^{-1})_{rr}$ is rational with odd reduced numerator and denominator. A leaf at $x$ increases $s(L(H))$ exactly when the response of $Q(H)-2I$ at $x$ is below $-1/2$. Removing pendant trees is not signature-monotone: exact counterexamples already occur at cyclomatic number two.

## A proved boundary case: extremal unicyclic cores

If $H$ is connected, has minimum degree at least two, and $c(H)=1$, then $H=C_n$. The cycle line graph is itself, and
\[
s(L(C_n))=
\begin{cases}
1,&n\equiv1\pmod4,\\
-1,&n\equiv3\pmod4,\\
0,&n\equiv0\pmod2.
\end{cases}
\]
Thus the extremal unicyclic cores are exactly $C_{4k+1}$ ($k\ge1$). For these cores $M(H)=Q(H)-2I=A(C_n)$ is invertible. Let $p_j=\det A(P_j)$, with $p_0=1$ and $p_1=0$. Expanding at an endpoint gives $p_j=-p_{j-2}$, so $p_{2m}=(-1)^m$. For odd $n$, the only nonzero terms in the determinant expansion of $A(C_n)$ are the two directed full-cycle permutations, each with positive sign; hence $\det A(C_n)=2$. Vertex-transitivity and the cofactor formula now give the response at any vertex:
\[
g_x=(A(C_n)^{-1})_{xx}
=\frac{\det A(P_{n-1})}{\det A(C_n)}
=\frac{(-1)^{(n-1)/2}}{2}
=\frac12.
\]
The cycle signature cases above follow from the eigenvalues $2\cos(2\pi j/n)$, $0\le j<n$. Hence no single leaf attachment to an extremal unicyclic core increases its signature. This proves Conjecture 6.1's one-leaf assertion for every unicyclic extremal core. It does not establish the multiple-leaf assertion or any case with cyclomatic number at least two.

## Related consequences

Paone–Paone Conjecture 6.1 (extremal-core response stability): if $H$ has minimum degree at least two and $s(L(H))=\lfloor(c(H)+1)/2\rfloor$, then no vertex response is below $-1/2$; in particular, one leaf cannot increase its signature. The internally verified Conjecture 5.4 theorem implies the stronger no-pendant-forest-increase assertion for extremal hosts (attachments preserve c), hence the one-leaf stability consequence as well. This is a dependent consequence, not another count.

Their Conjecture 6.2,
\[
s(L(G))-s(L(H))\le\left\lfloor\frac{c(G)+1-2s(L(H))}{2}\right\rfloor,
\]
for $H=\operatorname{core}_2(G)$, is algebraically equivalent to the main bound on this domain: $c(G)=c(H)$ and the right side is $\lfloor(c(G)+1)/2\rfloor-s(L(H))$. Do not count these as separate solutions. The integer-floor reduction is checked in Lean 4.36.0-rc2 at `sims/PendantBoundEquiv.lean`; this formalizes only the arithmetic equivalence, not the graph-theoretic conjecture.

## Multiport singular response reduction

A general response-matrix formula for a singular internal block with several ports is derived in the intermediate result. If $C$ is the singular block, $D$ its coupling to the ports, $N$ spans $\ker C$, $F=DN$, and $U$ spans $\ker F^T$, then
\[
\operatorname{In}\begin{pmatrix}C&D^T\\D&A\end{pmatrix}
=\operatorname{In}(C)+(\operatorname{rank}F,-\operatorname{rank}F,\operatorname{rank}F)
+\operatorname{In}\!\left(U^T(A-DC^\dagger D^T)U\right).
\]
This is a standard singular Schur-complement specialization, not a novelty claim. It isolates the compatible port combinations and accounts for hyperbolic pairs from incompatible nullspace couplings. A seeded exact-rational test checked 5,000 small singular cases. The remaining research task is to apply the formula to concrete multi-port pendant blocks and control the resulting response matrix in the cyclomatic inequality. See im-results/multiport-singular-response.md and sims/verify_multiport_schur.py.

## Length-four ear operation

An exact graph-specific update law is proved in the intermediate result. If $G$ is obtained from connected $H$ by adding a path $u-a-b-c-v$ with three new internal vertices, then $c(G)=c(H)+1$. For $M_H=Q(H)-2I$ and $U$ spanning $\{z:z_u=z_v\}$,
\[
\operatorname{In}(Q(G)-2I)=(2,0,2)+\operatorname{In}\!\left(U^T(M_H+E_u+E_v)U\right).
\]
Thus the operation reduces to a codimension-one compression plus a positive rank-one update. It is not monotone in general and does not prove the conjecture; it isolates an explicit two-port response condition for extremal hosts. Proof and 5,000-case exact-rational check: im-results/path-four-ear-response.md and sims/verify_path4_ear.py.

For nonsingular compression $R=U^TM_HU$, the update has a scalar two-port criterion. In the orthogonal decomposition $[U,w]$, $w=(e_u-e_v)/\sqrt2$, put $\delta=d-b^TR^{-1}b$ and $g=q^TR^{-1}q$ with $q=U^T(e_u+e_v)/\sqrt2$. Then
\[
s(L(G))-s(L(H))=-\operatorname{sgn}(\delta)-1+\eta(g),\qquad
\eta(g)=\begin{cases}0&g>-1,\\1&g=-1,\\2&g<-1.\end{cases}
\]
Thus only the joint response region $\delta<0$, $g\le-1$ (odd $c(H)$) or $\delta<0$, $g<-1$ (even $c(H)$) can violate the sharp bound when $H$ is extremal. Singular compression cases remain open. See the ear-response intermediate result for the derivation.

## Length-five ear rank-one update

Adding a path of length five u-a-b-c-d-v with four new internal vertices gives
[
In(Q(G)-2I)=(2,0,2)+In(M_H+(e_u+e_v)(e_u+e_v)^T),\quad M_H=Q(H)-2I.
]
Thus line-graph signature changes by at most one. For nonsingular M_H, the +1 case occurs exactly when (e_u+e_v)^T M_H^{-1}(e_u+e_v)<-1. The singular case is handled by the multiport response formula. Four-subdivision invariance lets any graph be represented as a spanning tree plus c length-five ears. Proof and 5,000 exact-rational checks: im-results/path-five-ear-response.md and sims/verify_path5_ear.py.

## Research route

1. Preserve range/nullspace cases while working with $Q(G)-2I$.
2. At fixed $c$, strip leaves and suppress degree-two paths. A minimum-degree-three kernel has at most $2c-2$ vertices; the source enumerates 3, 15, and 111 kernels for $c=2,3,4$. The finite reduction now proves the sharp c=5 case without enumerating all kernels. All c are covered by the internally verified complete proof.
3. The A49 finite cubic decoration quotient above replaces the infinite rooted-tree response space; the internally verified complete proof closes the universal defect inequality; the original problem is resolved.
4. Require exact rational congruence or exact characteristic-polynomial root counts for every finite claim, with independent enumeration checks.
5. Lean can formalize the matrix identities and rational congruence lemmas; a finite enumeration is not a universal proof.

## Sources

- Akbari, Elphick, Kumar, Pragada, Tang, *New conjectures on the inertia of graphs*, arXiv:2508.01163 (2025), published as *A new conjecture on the inertia of graphs*, Discrete Math. 349 (2026), 114953. Its line-graph constant-bound conjecture is refuted.
- Francis and Uptain, *The signature of connected line graphs is unbounded*, arXiv:2607.22874 (2026).
- Paone and Paone, *Line-Graph Signature Beyond the 2-Core*, DOI 10.5281/zenodo.21570994; verification materials DOI 10.5281/zenodo.21706797.
- Zeng, *Exact Verification of the Line-Graph Signature Inequality at Order Nine*, SSRN DOI 10.2139/ssrn.7386040.
- Paone and Paone, *Line-Graph Inertia of Roses and Generalized Theta Graphs*, DOI 10.5281/zenodo.21744051; *Response Protection for Line-Graph Equality Families*, DOI 10.5281/zenodo.21793638.

Literature status checked 2026-12-14; no later proof located is not itself proof of open status.

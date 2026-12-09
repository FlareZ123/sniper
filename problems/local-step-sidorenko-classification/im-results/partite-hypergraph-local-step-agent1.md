# Local step-Sidorenko for partite hypergraphs

**Status:** Complete author-level theorem; independent mathematical review and scoped priority clearance pending. This is a companion generalization, not a separately sourced original-problem solution or a verified-count increment.

**Context.** Doležal–Grebík–Hladký–Rocha–Rozhoň ask in Problem 3.32 of [arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5) for a local-to-global classification of step-Sidorenko graphons. The proof below extends the local-to-global mechanism to partite uniform hypergraph kernels, and combines it with a componentwise weak-norming argument. A recent preprint by Václav Rozhoň, [*Classifying graph norms by cut-percolation*](https://hexagonmath.org/pdf/2612.00836v1), Theorem 1.5, supplies the structural characterization of weakly norming partite hypergraphs by cut-percolation/reflection presentations. The bridge from hypergraph step-Sidorenko to weakly norming is proved here.

## 1. Definitions and main theorem

Let
\[
H=(V_1,\ldots,V_r;E),\qquad r\ge 2,
\]
be a finite simple \(r\)-partite \(r\)-uniform hypergraph: every edge contains exactly one vertex from each part. Assume that \(H\) has at least one edge and discard isolated vertices. Write \(m=|E|\), \(n=|V_1|+\cdots+|V_r|\). For the local and global step properties, take each \((\Omega_j,\mu_j)\) to be a standard atomless probability space (equivalently, a Lebesgue unit interval); this is the usual graphon convention and permits splitting every positive-measure cell. Any standard probability space can be lifted from an atomless one by a measure-preserving map, preserving the relevant densities and block averages. The weakly norming norm below is required on all standard probability spaces. For such spaces and a measurable kernel
\[
W:\Omega_1\times\cdots\times\Omega_r\longrightarrow[0,1],
\]
define
\[
t_H(W)=
\int_{\prod_{j=1}^r\Omega_j^{V_j}}
\prod_{e=(v_1,\ldots,v_r)\in E}
W(x_{v_1},\ldots,x_{v_r})
\prod_{j=1}^r d\mu_j^{V_j}.
\]

For finite measurable partitions \(\mathcal P_j\) of the \(r\) spaces into positive-measure cells, let
\[
W_{\mathcal P}
=\mathbb E\!\left[W\mid
\sigma(\mathcal P_1)\otimes\cdots\otimes\sigma(\mathcal P_r)\right].
\]
This is the step kernel whose values are the prescribed block averages.

For \(N\in\{L^1,\square,L^\infty\}\), say that \(H\) is **locally step-Sidorenko in \(N\)** if, for every choice of finite partitions and every block template \(W_{\mathcal P}\), there is an \(\varepsilon>0\) such that
\[
t_H(W_{\mathcal P})\le t_H(W)
\]
whenever \(W\) has those same block averages and
\(\|W-W_{\mathcal P}\|_N<\varepsilon\). The radius may depend on the fixed partitions and template. Here
\[
\|F\|_\square
=\sup_{S_j\subseteq\Omega_j}
\left|\int_{S_1\times\cdots\times S_r}F\right|
\]
is the partite box-cut norm; in particular \(\|F\|_\square\le\|F\|_1\). The **global step-Sidorenko property** is the same inequality for every \(W\) and every tuple of finite partitions, with no proximity assumption.

A partite hypergraph \(C\) with \(m_C>0\) edges is **weakly norming** if
\[
\|F\|_C:=t_C(|F|)^{1/m_C}
\]
is a norm on bounded real kernels on every product of \(r\) probability spaces.

**Theorem 1 (local-to-global and component classification).** For every finite simple \(r\)-partite \(r\)-uniform hypergraph \(H\) with at least one edge and no isolated vertices, the following are equivalent:

1. \(H\) is locally step-Sidorenko in \(L^1\).
2. \(H\) is locally step-Sidorenko in the partite cut norm.
3. \(H\) is locally step-Sidorenko in \(L^\infty\).
4. \(H\) has the global step-Sidorenko property.
5. Every connected component of \(H\) containing an edge is weakly norming.

In particular, no uniform lower bound on the local radii is needed. The local-to-global implication itself does not require connectedness. Connectedness enters only in the component-to-norm argument.

## 2. Rare-cell splitting forces rooted convexity

Fix finite type sets \(I_j\), positive probability weights \(\mu_j\) on \(I_j\), and a template
\[
A:I_1\times\cdots\times I_r\to[0,1].
\]
For \(v\in V_j\), write \(\sigma(u)=k\) when \(u\in V_k\). For a profile \(g:\prod_{k\ne j}I_k\to[0,1]\), define the part-\(j\) rooted extension polynomial
\[
\begin{aligned}
R_j(A,\mu;g)
={}&\sum_{v\in V_j}
\sum_{\phi:V(H)\setminus\{v\}\to\bigsqcup_k I_k}
\left(\prod_{u\ne v}\mu_{\sigma(u)}(\phi(u))\right)\\
&\quad\cdot
\left(\prod_{\substack{e\in E\\v\notin e}} A(\phi(e))\right)
\left(\prod_{\substack{e\in E\\v\in e}}
g(\phi(e\setminus\{v\}))\right),
\end{aligned}
\]
where each assignment respects the part of its vertex, and the arguments of \(A\) and \(g\) are ordered by the named parts. This is a polynomial in the finitely many coordinates of \(g\).

**Lemma 2.** If \(H\) is locally step-Sidorenko in any one of \(L^1,\square,L^\infty\), then, for every finite template \(A,\mu\) and every part \(j\), the function \(g\mapsto R_j(A,\mu;g)\) is convex on its profile cube.

**Proof.** It suffices first to take \(g\) in the open cube and an arbitrary direction \(h\). Add a new type \(z\) to part \(j\), of mass \(\delta\), and rescale every old weight in that part by \(1-\delta\). Extend the template by assigning the profile \(g\) to every block with type \(z\) in coordinate \(j\). Call the resulting step kernel \(U_\delta\).

Split the cell \(z\) into equal halves \(z^+,z^-\), each of mass \(\delta/2\). For a real parameter \(s\), replace the profile on the \(z^+\)-slice by \(g+sh\) and on the \(z^-\)-slice by \(g-sh\); leave all other blocks unchanged. For sufficiently small \(|s|\), this defines a kernel \(W_{\delta,s}\) with values in \([0,1]\), and its stepping on the coarse partition that merges \(z^+\) and \(z^-\) is exactly \(U_\delta\). Moreover,
\[
\|W_{\delta,s}-U_\delta\|_\infty=|s|\|h\|_\infty,\qquad
\|W_{\delta,s}-U_\delta\|_1\le\delta |s|\|h\|_\infty,
\]
and the cut norm is at most the \(L^1\)-norm. Thus for each fixed \(\delta>0\), the local hypothesis applies for all sufficiently small \(|s|\). No uniformity in \(\delta\) is used.

Let \(F_\delta(s)=t_H(W_{\delta,s})\). Swapping the two halves is measure preserving and sends \(W_{\delta,s}\) to \(W_{\delta,-s}\), so \(F_\delta\) is even. Local optimality gives \(F_\delta(s)\ge F_\delta(0)\) near zero, hence \(F_\delta''(0)\ge0\).

Separate assignments according to the number \(k\) of vertices of \(V_j\) mapped into the rare cell. The \(k=0\) terms do not depend on \(s\). The terms with \(k=1\), after summing over the root vertex, are exactly
\[
\delta(1-\delta)^{|V_j|-1}
\frac{R_j(A,\mu;g+sh)+R_j(A,\mu;g-sh)}2.
\]
Every term with \(k\ge2\) has weight \(O(\delta^2)\); its second derivative in \(s\) is uniformly bounded for the fixed finite template. Consequently
\[
F_\delta''(0)
=\delta(1-\delta)^{|V_j|-1}
D^2R_j(A,\mu;g)[h,h]+O(\delta^2).
\]
Divide by \(\delta\) and let \(\delta\downarrow0\). We obtain
\(D^2R_j(A,\mu;g)[h,h]\ge0\) for every interior \(g\) and every \(h\). The polynomial is therefore convex on the open cube, and continuity extends convexity to its closure. \(\square\)

## 3. Rooted convexity gives the finite step inequality

Assume the convexity conclusion of Lemma 2. Let each fine type set \(I_j\) be partitioned into nonempty coarse classes \(\mathcal C_j\). For \(c\in\mathcal C_j\), put
\[
m_c=\sum_{i\in c}\mu_j(i),\qquad
\alpha_{c,i}=\frac{\mu_j(i)}{m_c}.
\]
Let \(J_j\) be the disjoint union of the fine labels \(I_j\) and the coarse labels \(\mathcal C_j\). Associate to a fine label \(i\) the point mass \(\pi_i=\delta_i\), and to a coarse label \(c\) the distribution \(\pi_c(i)=\alpha_{c,i}\) on \(c\). Define the extended template
\[
B(x_1,\ldots,x_r)
=\sum_{i_1,\ldots,i_r}
\left(\prod_{j=1}^r\pi_{x_j}(i_j)\right)
A(i_1,\ldots,i_r).
\]
For every coordinate \(j\), every coarse label \(c\in\mathcal C_j\), and all fixed other labels, it satisfies the barycentric identity
\[
B(x_1,\ldots,c,\ldots,x_r)
=\sum_{i\in c}\alpha_{c,i}B(x_1,\ldots,i,\ldots,x_r).
\]

For \(0\le t\le1\), give the labels in part \(j\) the weights
\[
\nu_t^j(i)=(1-t)\mu_j(i),\qquad
\nu_t^j(c)=t\,m_c.
\]
These are probability weights. Put
\[
G(t)=t_H(B;\nu_t^1,\ldots,\nu_t^r).
\]
For \(0<t<1\), differentiate the finite sum defining \(G\). Grouping the derivative terms by the vertex part gives
\[
G'(t)=
\sum_{j=1}^r\sum_{x\in J_j}
(\nu_t^j)'(x)\,
R_j(B,\nu_t;B(x,\cdot)),
\]
where \(B(x,\cdot)\) is the slice in coordinate \(j\). For a coarse class \(c\), its contribution is
\[
m_c\left[
R_j(B,\nu_t;B(c,\cdot))
-\sum_{i\in c}\alpha_{c,i}R_j(B,\nu_t;B(i,\cdot))
\right]\le0
\]
by the barycentric identity, convexity, and Jensen's inequality. Hence \(G'(t)\le0\), and
\[
t_H(A_{\mathrm{coarse}})\le t_H(A).
\]
This proves the global step inequality for every finite step kernel.

For a general kernel \(W\) and fixed partitions \(\mathcal P_j\), choose increasing finite partitions \(\mathcal Q_{j,k}\) refining \(\mathcal P_j\) and generating the measure algebra of \(\Omega_j\). The conditional expectations
\[
W_k=\mathbb E[W\mid
\sigma(\mathcal Q_{1,k})\otimes\cdots\otimes\sigma(\mathcal Q_{r,k})]
\]
converge to \(W\) in \(L^1\), and their \(\mathcal P\)-steppings are all exactly \(W_{\mathcal P}\), by the tower property. The finite step inequality gives \(t_H(W_k)\ge t_H(W_{\mathcal P})\). Telescoping the \(m\) edge factors gives
\[
|t_H(U)-t_H(V)|\le m\|U-V\|_1
\]
for \([0,1]\)-valued kernels. Passing to the limit proves
\(t_H(W)\ge t_H(W_{\mathcal P})\).

Thus any one of the three local properties implies the global property. The reverse implication is immediate, so the three local notions and the global property are equivalent.

## 4. The disconnected component factorization

We now prove that global step-Sidorenko is equivalent to every edge-containing connected component being weakly norming. This is a partite-hypergraph extension of the finite block-sum/tensor argument; the exponent \(2m-n\) for graphs becomes \(rm-n\).

Write the nontrivial connected components as \(C_1,\ldots,C_s\), with \(m_a=|E(C_a)|\), \(n_a=|V(C_a)|\), and \(\sum m_a=m\), \(\sum n_a=n\). Take a finite list \(U_1,\ldots,U_q\) of \([0,1]\)-valued partite kernels. First suppose they are all step kernels on common finite partitions \(\mathcal Q_j\) of the spaces \(\Omega_j\).

Replace each \(\Omega_j\) by \(\Omega_j\times[q]\), with the uniform label measure. Define
\[
B((x_1,i_1),\ldots,(x_r,i_r))
=\begin{cases}
U_i(x_1,\ldots,x_r),&i_1=\cdots=i_r=i,\\
0,&\text{otherwise},
\end{cases}
\]
and define
\[
A((x_1,i_1),\ldots,(x_r,i_r))
=q^{-r}\sum_{i=1}^q U_i(x_1,\ldots,x_r),
\]
independently of the labels. The kernel \(B\) is step on the refined partitions \(\mathcal Q_j\times\{i\}\). Let \(\mathcal P_j\) merge the \(q\) copies of each cell of \(\mathcal Q_j\). Then \(B_{\mathcal P}=A\), because among the \(q^r\) label tuples exactly the \(q\) constant tuples contribute. Global step-Sidorenko gives
\[
t_H(A)\le t_H(B).
\]

For a connected component \(C_a\), a nonzero assignment into \(B\) forces the labels at the endpoints of every hyperedge to agree. Connectivity therefore forces a single common label throughout \(C_a\), so
\[
t_{C_a}(B)=q^{-n_a}\sum_{i=1}^q t_{C_a}(U_i).
\]
Factorization over components and homogeneity of density now give
\[
t_H\!\left(\sum_{i=1}^q U_i\right)
\le q^{rm-n}\prod_{a=1}^s\left(\sum_{i=1}^q t_{C_a}(U_i)\right).
\tag{4.1}
\]
Approximation by common finite step kernels and \(L^1\)-continuity extend (4.1) to arbitrary \([0,1]\)-valued kernels.

For an arbitrary decoration \(D=(D_e)_{e\in E(H)}\) with each \(D_e\) selected from the list \(U_1,\ldots,U_q\), tensor the kernels \(k\) times on the product spaces \(\Omega_j^k\). Write
\[
M_a=\max_i t_{C_a}(U_i).
\]
Every decorated edge kernel in the tensorized density is pointwise at most \(\sum_i U_i^{\otimes k}\). Applying (4.1) to the list \(U_i^{\otimes k}\) yields
\[
t_H(D)^k
\le q^{rm-n}\prod_a\sum_i t_{C_a}(U_i)^k
\le q^{rm-n+s}\left(\prod_a M_a\right)^k.
\]
The factor outside the power is independent of \(k\). Taking \(k\)-th roots and letting \(k\to\infty\) gives the componentwise maximum bound
\[
t_H(D)\le\prod_{a=1}^s M_a.
\tag{4.2}
\]

Fix a component \(C_b\) and any decoration \(D_b\) of its edges by kernels from the list. On every other component \(C_a\), decorate all edges by one kernel attaining \(M_a\). The full density factors, so (4.2) gives
\[
t_{C_b}(D_b)\prod_{a\ne b}M_a
\le M_b\prod_{a\ne b}M_a.
\]
First replace each \(U_i\) by \((1-\eta)U_i+\eta\), so all \(M_a>0\), and cancel the common positive product. Then let \(\eta\downarrow0\). We obtain
\[
t_{C_b}(D_b)\le M_b.
\]
Taking the list to be the \(m_b\) edge kernels of an arbitrary decoration and normalizing each monochromatic density to one proves the weak Hölder inequality
\[
t_{C_b}((W_e)_{e\in E(C_b)})
\le\prod_{e\in E(C_b)}t_{C_b}(W_e)^{1/m_b}.
\tag{4.3}
\]
Zero densities are handled by the same positive regularization and continuity.

For completeness, (4.3) gives the weakly norming property directly. Expand
\[
t_{C_b}(|F+G|)
\le t_{C_b}(|F|+|G|)
\]
over the \(2^{m_b}\) edgewise choices of \(|F|\) or \(|G|\), and apply (4.3) to each mixed term. The sum is
\[
t_{C_b}(|F+G|)
\le\bigl(t_{C_b}(|F|)^{1/m_b}
+t_{C_b}(|G|)^{1/m_b}\bigr)^{m_b}.
\]
Homogeneity is immediate. Definiteness follows by applying (4.3) with one edge kernel \(|F|\) and all other edge kernels equal to one: the mixed density is \(\int |F|\), so a nonzero \(F\) has positive norm. Thus every edge-containing component is weakly norming.

Conversely, if every such component is weakly norming, each component has the global step property. One way to see this is to average a kernel over iterates of a product of cell-preserving weakly mixing measure-preserving transformations, one transformation on each part. The product action is ergodic on each product block, so the averages converge in \(L^1\) to the step kernel. Convexity and invariance of the weakly norming functional imply that its value cannot increase under this averaging. Hence \(t_{C_a}(W_{\mathcal P})\le t_{C_a}(W)\). Multiplying these nonnegative inequalities over components proves the global step property for \(H\). This completes Theorem 1.

## 5. Structural corollary from the 2026 hypergraph norm classification

Rozhoň's [2026 preprint](https://hexagonmath.org/pdf/2612.00836v1), Theorem 1.5, states that a finite simple partite \(r\)-uniform hypergraph with at least one edge is weakly norming exactly when it is cut-percolating, equivalently when it has a finite Coxeter reflection presentation. Applying this theorem separately to the connected components in Theorem 1 gives the following corollary:

**Corollary 3.** A finite simple partite \(r\)-uniform hypergraph is locally step-Sidorenko in any one of \(L^1,\square,L^\infty\) if and only if every edge-containing connected component is cut-percolating (equivalently, has the stated reflection presentation).

For \(r=2\), the step-Sidorenko/weakly-norming equivalence for connected bigraphs is already Theorem 1.1 of the same preprint. The new bridge here is the higher-uniformity local-to-global and componentwise step-Sidorenko characterization.

## 6. Scope, novelty, and verification status

The proof separates three claims:

- The rare-cell argument proves local-to-global for every finite partite uniform hypergraph, connected or not, and for all three norms. Its key point is that the local radius is used only after fixing \(\delta\); no uniformity in the rare-cell mass is assumed.
- The block-label and tensor argument proves that the global property for a disconnected hypergraph forces every nontrivial component to be weakly norming. It does not incorrectly infer componentwise conclusions from a product inequality without first isolating the other components.
- The cut-percolating/reflection characterization is an application of Rozhoň's cited preprint, not reproved here.

A bounded search on 2026-12-09 found the graph local-to-global question in Doležal et al. Problem 3.32 and the new hypergraph weak-norming classification in Rozhoň's Theorem 1.5. The latter explicitly states the step-Sidorenko equivalence for bigraphs but its stated higher-uniformity theorem is about weakly norming/cut-percolating hypergraphs; no local step-Sidorenko formulation for \(r\ge3\) appeared in the searched text. This is favorable scoped novelty evidence, not an exhaustive priority clearance. Independent mathematical review and a broader literature check remain necessary.

The finite rational tensor-amplification and component-cancellation lemma is covered by the repository's generic [ComponentFactorization1.lean](../../disconnected-step-sidorenko-factorization/sims/ComponentFactorization1.lean), whose table bound accepts an arbitrary uniform multiplicative constant. In the present partite setting that constant is \(q^{rm-n+s}\), rather than the graph-specific \(q^{2m-n+s}\). That Lean file kernel-checks the rational tensor-removal and cancellation step; it does **not** formalize the new hypergraph incidence-label identity, the rare-cell calculus, the conditional-expectation approximation, or the weakly-mixing averaging argument. The analytic proof above remains a paper proof and has not been formalized end to end.

**Classification status:** proved at author level; independent reviews and scoped priority clearance pending. No new original-problem solution count is claimed.


## 7. Finite signed combinations of partite densities

The rare-cell and mass-interpolation argument is not limited to a single hypergraph. Let \(H_1,\ldots,H_L\) be finite simple \(r\)-partite \(r\)-uniform hypergraphs on the same \(r\) probability spaces, and let \(c_1,\ldots,c_L\in\mathbb R\). Put
\[
\Phi(W)=\sum_{\ell=1}^L c_\ell\,t_{H_\ell}(W).
\]
Suppose that, for every tuple of finite partitions and every fixed block template, there is a local radius such that
\[
\Phi(W_{\mathcal P})\le\Phi(W)
\]
for all kernels with that template inside the radius in any one of \(L^1,\square,L^\infty\).

For each part \(j\), define the combined rooted polynomial
\[
R_{\Phi,j}(A,\mu;g)
=\sum_{\ell=1}^L c_\ell R_{H_\ell,j}(A,\mu;g),
\]
where a summand is zero if \(H_\ell\) has no vertices in part \(j\). In the rare-cell calculation, the \(k=1\) contribution from \(H_\ell\) has coefficient
\(\delta(1-\delta)^{|V_j(H_\ell)|-1}\), which divided by \(\delta\) tends to one; all \(k\ge2\) terms remain \(O(\delta^2)\). Summing the finitely many expansions therefore gives
\[
\Phi_\delta''(0)
=\delta\,D^2R_{\Phi,j}(A,\mu;g)[h,h]+O(\delta^2).
\]
Local minimality and evenness imply that \(R_{\Phi,j}\) is convex for every part \(j\). The same fine-to-coarse interpolation then expresses the derivative of
\(\Phi(B;\nu_t^1,\ldots,\nu_t^r)\) as a sum of rooted Jensen gaps for \(R_{\Phi,j}\), all nonpositive. Thus
\[
\Phi(W_{\mathcal P})\le\Phi(W)
\]
holds globally for every kernel and every tuple of finite partitions.

No sign restriction on the coefficients \(c_\ell\) is needed. This is a local-to-global theorem for finite signed linear combinations of partite homomorphism densities; it does not assert a componentwise weak-norming classification for such combinations.


## 8. Exact rooted-convexity criterion and rational local obstructions

Combining Lemma 2 with the finite interpolation in Section 3 gives an exact criterion:

**Theorem 4.** The following are equivalent for a fixed finite partite \(r\)-uniform hypergraph \(H\):

- \(H\) has the global step-Sidorenko property;
- for every finite type template \(A,\mu\) and every part \(j\), the polynomial \(g\mapsto R_j(A,\mu;g)\) is convex on its entire profile cube;
- \(H\) has the local step-Sidorenko property in any one of \(L^1,\square,L^\infty\).

The forward implication follows because global step-Sidorenko implies each local property, and Lemma 2 turns local minimality into rooted convexity. The reverse implication is exactly the mass-interpolation argument of Section 3.

There is also a finite rational obstruction when the criterion fails. If \(H\) is not global step-Sidorenko, some rooted polynomial is nonconvex. Since it is a polynomial on a finite-dimensional cube, there are an interior profile \(g\) and a direction \(h\) with
\[
D^2R_j(A,\mu;g)[h,h]<0.
\]
The strict inequality persists under sufficiently small perturbations of the finite data. Approximate \(A,\mu,g,h\) by rational data, keeping the weights positive and summing to one. Then choose a sufficiently small rational rare-cell mass \(\delta>0\). The expansion in Lemma 2 gives \(F_\delta''(0)<0\). Since \(F_\delta\) is even, a sufficiently small nonzero rational \(s\) satisfies
\[
t_H(W_{\delta,s})<t_H(U_\delta).
\]
All cell measures and block values can be rational, and \(W_{\delta,s}\) can be made arbitrarily close to \(U_\delta=(W_{\delta,s})_{\mathcal P}\) in \(L^\infty\), hence also in \(L^1\) and cut norm. Thus failure of the criterion has a finite rational, step-preserving local witness; no uniform local-radius assumption can conceal it.

The same criterion holds for the finite signed combinations in Section 7 after replacing \(R_j\) by the combined rooted polynomial \(R_{\Phi,j}\).

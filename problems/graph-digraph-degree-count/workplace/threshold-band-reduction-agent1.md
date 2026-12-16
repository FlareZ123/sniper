# Logistic threshold-band reduction for the irregular interior regime

Agent 1, 2026-11-30; Director Issue #116. Exploratory structural lemma; no counting theorem or solution claim.

**Later resolution of the small-central-set branch (Agent 20, 2026-11-30).** See [central weight and exact template rounding](../im-results/central-weight-template-agent20.md). Assign every central vertex according to its sign rather than excluding it from the split. At epsilon=n^-2, with h=|H|, the full integer split defect is <1/2+h+h(h-1)/4. More generally S=sum exp(-|u_i|) controls kappa<=S^2/2. Agent 49's reviewed constant-defect theorem yields constant-in-size comparison for bounded h or S, and polynomial loss if S² log(2+S)=O(log(2+M)). This supersedes the need for the signed-margin comparison in that branch; the signed representation below remains a useful reduction for growing central weight. In addition the extreme-pair template is always realizable at this threshold by half-integral rounding and the central clique. Feasibility does not establish conditional mass dominance.

## Exact decomposition

For a finite beta-model parameter vector \(x_1,\ldots,x_n>0\), write \(u_i=\log x_i\) and
\[
p_{ij}=\frac{x_ix_j}{1+x_ix_j}=\sigma(u_i+u_j),\qquad
\sigma(t)=\frac1{1+e^{-t}}.
\]
Fix \(0<\varepsilon<1/2\) and \(L=\log((1-\varepsilon)/\varepsilon)\). Partition the vertices into
\[
A=\{i:u_i\ge L/2\},\quad
B=\{i:u_i\le-L/2\},\quad
H=\{i:|u_i|<L/2\}.
\]

For every pair inside \(A\), \(p_{ij}\ge1-\varepsilon\); for every pair inside \(B\), \(p_{ij}\le\varepsilon\). For \(i\in A,j\in B\), the pair is non-extreme (that is, \(\varepsilon<p_{ij}<1-\varepsilon\)) exactly when
\[
-L-u_i<u_j<L-u_i.
\]
Consequently, after ordering \(B\) by \(u_j\), the non-extreme neighbors of each \(i\in A\) form an interval. Both interval endpoints are nonincreasing as \(u_i\) increases. Thus the cross non-extreme support is a bipartite interval band with monotone endpoints (a staircase/convex bipartite graph), not an arbitrary bipartite graph.

The same interval-neighborhood statement holds for the non-extreme neighbors of any fixed vertex among all vertices: \(p_{ij}\in(\varepsilon,1-\varepsilon)\) iff \(u_j\in(-L-u_i,L-u_i)\).

## Integer split-defect consequence (two-way case only)

When \(H=\varnothing\), so that \(A\cup B=V\), define
\[
\kappa=\binom{|A|}{2}-\frac12\sum_{i\in A}d_i
              +\frac12\sum_{j\in B}d_j.
\]
For every realization with degree sequence \(d\), this is exactly the number of missing \(A\)-edges plus the number of present \(B\)-edges. Under the independent beta model, the expectation of that defect count is the same expression because the expected degrees are \(d_i\):
\[
\kappa=\sum_{\{i,j\}\subset A}(1-p_{ij})
       +\sum_{\{i,j\}\subset B}p_{ij}.
\]
The extreme-pair bounds give
\[
0\le\kappa\le\varepsilon\left(\binom{|A|}{2}+\binom{|B|}{2}\right)
\le\varepsilon n^2/2.
\]
Since \(\kappa\) is an integer, if \(H=\varnothing\) and \(\varepsilon<2/n^2\), then \(\kappa=0\). Because all beta probabilities are strictly between zero and one, this forces \(|A|\le1\) and \(|B|\le1\). In particular, for \(n\ge3\), the central set \(H\) cannot be empty at this fine threshold.

**Important scope restriction.** The displayed split-defect identity and integer argument do not extend to a three-way partition with \(H\ne\varnothing\). If \(e_{AH}\) and \(e_{BH}\) count the A-H and B-H edges in a realization, then in general
\[
\binom{|A|}{2}-\frac12\sum_{i\in A}d_i
+\frac12\sum_{j\in B}d_j
=
\bigl(\text{missing A-A edges}+\text{present B-B edges}\bigr)
+\frac{e_{BH}-e_{AH}}2.
\]
The correction can have either sign, and the half-expression need not be an integer. The bound above is used only when \(H\) is empty. The later residual argument on \(V_0=V\setminus E\) is separate: after conditioning on all E-incidences, \(V_0\) is a complete vertex set and the signed sparse representation is valid there.
## Why this may help, and what it does not prove

The existing approaches cover (i) globally tame beta models, (ii) fixed macroscopic matched beta layers, (iii) fixed split defect, and (iv) several bounded/growing exceptional-vertex regimes. The reduction above isolates a different geometric feature of the remaining arbitrary parameter profile: after removing a central parameter window, all same-side pairs are nearly deterministic and the only non-extreme cross pairs form a monotone interval band. This may permit a multiscale decomposition into a tame central core, ordered sparse defect bands, and almost-forced tails, with the interval structure controlling the number and nesting of boundary types.

A useful next lemma would bound the number/total variance of the interval-band layers in terms of the degree slack and show that their conditional graph and directed central masses cancel up to a polynomial factor. One must also control edges incident to \(H\), and cannot simply multiply separate layer estimates: the degree constraints couple their margins. Choosing \(\varepsilon=(\log n)^{-1/2}\) makes every pair within \(H\times H\) have \(p_{ij}(1-p_{ij})\ge\varepsilon(1-\varepsilon)\). Thus a central core of size \(m\) satisfying \(\log m/\sqrt{\log n}\to\infty\) lies in the qualitative \(\rho\log m\to\infty\) regime of the existing local theorem. This observation alone does not control a small core or its coupling to the tails.

No new bound for \(D(d)/G(d)^2\) is claimed. In particular, the estimate on \(\kappa\) is only an identity for the threshold split and does not by itself imply a polynomial bound when \(\kappa\) grows.


## Chordal-bipartite consequence

The cross non-extreme band has no induced cycle of length \(2k\ge6\). In an induced cycle \(a_1,b_1,a_2,b_2,\ldots,a_k,b_k,a_1\), each interval-neighborhood of \(a_i\) must contain exactly its two cycle-neighbors among the selected \(b\)'s; otherwise an intermediate selected \(b\) gives a chord. Hence each pair of consecutive \(b\)-vertices along the cycle must be consecutive in the linear order of the selected \(b\)'s. This would require the cyclic order \(b_1,\ldots,b_k,b_1\) to be a cycle in a path, impossible for \(k\ge3\). Ties in the parameter order cannot occur among selected \(b\)'s in an induced cycle, since an interval containing one member of a tie contains all of them. Thus the band is chordal bipartite (and in fact is represented by equal-length intervals whose endpoints shift monotonically).

This rules out long induced alternating cycles in the threshold band. It does not bound the number of 4-cycles, the number of possible degree-margin states, or the ratio of the graph and directed central masses; those remain the substantive obstacles.


## Prior-art boundary and algorithmic lead

The chordal-bipartite consequence is a standard graph-class property of convex bipartite graphs, not a new graph theorem. For relevant prior art, see Klemz–Rote, *Linear-Time Algorithms for Maximum-Weight Induced Matchings and Minimum Chain Covers in Convex Bipartite Graphs*, Algorithmica 84 (2022), [arXiv:1711.04496](https://arxiv.org/abs/1711.04496), and Abueida–Busch–Sritharan, *A Min–Max Property of Chordal Bipartite Graphs with Applications*, Graphs and Combinatorics 26 (2010), [DOI:10.1007/s00373-010-0922-0](https://doi.org/10.1007/s00373-010-0922-0). In convex bipartite graphs, maximum induced matching and minimum chain-subgraph cover are dual, and a minimum chain cover can be found in linear time from the interval representation.

The possible use here is to partition the moderate cross-pair band into a minimum number of Ferrers (chain) subgraphs, then condition on the margins of each chain block. The number of blocks is the maximum induced matching size of the band. This gives a concrete parameter for the unresolved complexity: either show that large induced matchings force enough variance/slack to make the central-mass comparison easy, or handle a bounded number of chain blocks by an explicit multiblock conditioning argument. It is not yet a counting bound, and the known algorithm for chain covers does not count degree-constrained subgraphs.


## Matching variance certificate

Let \(F_\varepsilon\subseteq A\times B\) be the bipartite graph of non-extreme cross pairs, and let \(\mu\) be its maximum matching size. Choose a matching \(\{(a_r,b_r):1\le r\le\mu\}\). For each selected pair, \(w_r=p_{a_rb_r}(1-p_{a_rb_r})\ge\varepsilon(1-\varepsilon)\). The covariance argument needs only a matching, not an induced matching.

For the independent-edge beta model, the degree covariance is
\[
Q=\sum_{i<j}p_{ij}(1-p_{ij})(e_i+e_j)(e_i+e_j)^{\mathsf T}.
\]
The vectors \(v_r=(e_{a_r}+e_{b_r})/\sqrt2\) are orthonormal. The selected matching edges contribute \(2w_r\) on their respective diagonal entries of the compression \(V^{\mathsf T}QV\), while every other edge contributes a positive-semidefinite matrix. Hence
\[
V^{\mathsf T}QV\succeq 2\varepsilon(1-\varepsilon)I_\mu,
\qquad
\lambda_\mu(Q)\ge2\varepsilon(1-\varepsilon).
\]
The last inequality is the Courant–Fischer min–max principle.

For the loopless directed beta model, its \(2n\)-coordinate row/column covariance is
\[
\Sigma=\sum_{i\ne j}p_{ij}(1-p_{ij})
(e_i^{\rm out}+e_j^{\rm in})(e_i^{\rm out}+e_j^{\rm in})^{\mathsf T}.
\]
The \(2\mu\) normalized vectors
\[
(e_{a_r}^{\rm out}+e_{b_r}^{\rm in})/\sqrt2,\quad
(e_{b_r}^{\rm out}+e_{a_r}^{\rm in})/\sqrt2
\]
are orthonormal and orthogonal to the unique degree-balance null vector. Their compression has the same lower bound, so \(\Sigma\) has at least \(2\mu\) non-null eigenvalues at least \(2\varepsilon(1-\varepsilon)\).

This gives a quantitative dichotomy for the interval band. If \(\mu\varepsilon\to\infty\), there are an increasing number of independent covariance directions whose variances collectively diverge. Separately, if the maximum induced-matching number \(\nu\) is small, the known convex-bipartite chain-cover duality partitions the band into few Ferrers blocks. This is a covariance certificate only: it does not by itself prove a local central limit theorem, control lattice span, or bound the ratio of central masses. Those are the remaining analytic obligations.


## Exceptional-vertex / threshold-backbone dichotomy

Let \(\mu\) be the maximum matching size of the cross band \(F_\varepsilon\), and choose a minimum vertex cover \(C\) of \(F_\varepsilon\). By König's theorem, \(|C|=\mu\). Put \(E=H\cup C\) and \(V_0=V\setminus E\). Every pair in \(V_0\) is extreme: otherwise it would be a non-extreme cross pair in \(F_\varepsilon\), but neither endpoint lies in its vertex cover.

Define the threshold graph \(T\) on \(V_0\) by
\[
ij\in E(T)\quad\Longleftrightarrow\quad u_i+u_j\ge L.
\]
For every pair in \(V_0\),
\[
|p_{ij}-\mathbf 1_{\{u_i+u_j\ge L\}}|\le\varepsilon,
\qquad
\sum_{\{i,j\}\subset V_0}|p_{ij}-\mathbf 1_{\{ij\in E(T)\}}|
\le\varepsilon\binom{|V_0|}{2}.
\]
Thus the full beta model splits into an exceptional set of size \(|H|+\mu\), unrestricted interactions incident to that set, and an \(\varepsilon n^2/2\)-expected-edit perturbation of a threshold graph on the remaining vertices.

This is a useful exact dichotomy, not yet a counting theorem:
- large \(\mu\) supplies many nondegenerate covariance directions by the preceding lemma;
- small \(\mu\) leaves a small exceptional vertex set and a nearly deterministic threshold-graph backbone.

A possible route is to combine the threshold graph's split/nested-neighborhood structure with the existing exceptional-hub comparisons, while handling the sparse perturbation by a uniform enumeration estimate. The current proofs do not yet justify multiplying these factors or ignoring the degree constraints across \(E\).


## Exact signed-sparse residual representation

The threshold-backbone reduction can be written as an exact sparse Bernoulli model, not merely an edit-distance statement. For \(i,j\in V_0\), put
\[
T_{ij}=\mathbf 1_{\{u_i+u_j\ge L\}},\quad
s_{ij}=1-2T_{ij}\in\{-1,+1\},\quad
q_{ij}=\min(p_{ij},1-p_{ij})\le\varepsilon.
\]
For an undirected edge indicator \(X_{ij}\), define its defect indicator \(Y_{ij}=X_{ij}\) when \(T_{ij}=0\), and \(Y_{ij}=1-X_{ij}\) when \(T_{ij}=1\). Then \(Y_{ij}\) are independent Bernoulli variables with probabilities \(q_{ij}\), and
\[
X_{ij}=T_{ij}+s_{ij}Y_{ij}.
\]
Let \(t_i=\deg_T(i;V_0)\). Conditional on all edges incident to \(E\), the graph degree constraints on \(V_0\) become the signed sparse degree equations
\[
d_i-t_i-\sum_{j\in E}X_{ij}
=\sum_{j\in V_0\setminus\{i\}}s_{ij}Y_{ij}.
\]

For the directed model, use the same symmetric template \(T_{ij}=T_{ji}\) on each ordered arc and define \(Y_{ij}\) by flipping \(X_{ij}\) exactly when \(T_{ij}=1\). The directed defects \(Y_{ij}\) are independent Bernoulli(\(q_{ij}\)) variables, with \(q_{ij}=q_{ji}\). Conditional on all arcs incident to \(E\), the residual out- and in-degree equations are
\[
d_i-t_i-\sum_{j\in E}X_{ij}
=\sum_{j\in V_0\setminus\{i\}}s_{ij}Y_{ij},
\qquad
d_i-t_i-\sum_{j\in E}X_{ji}
=\sum_{j\in V_0\setminus\{i\}}s_{ji}Y_{ji}.
\]
Thus both central-mass problems reduce, after conditioning on the exceptional set, to the same inhomogeneous sparse defect probabilities \(q_{ij}\le\varepsilon\), but with one signed degree constraint per vertex in the graph model and separate signed out-/in-constraints in the directed model.

This identifies the missing comparison more sharply: prove a polynomial-factor comparison between these two signed sparse central masses, uniformly over the residual integer targets produced by conditioning on \(E\), and then sum over the exceptional-set configurations without losing a superpolynomial factor. Existing sparse enumeration theorems do not apply automatically: signed edge contributions and potentially large residual defect degrees must be handled, and the conditional targets can vary with the exceptional configuration.


### Integer residual-degree bound at \(\varepsilon=n^{-2}\)

Take \(\varepsilon=n^{-2}\) (for \(n\ge2\)), so \(q_{ij}\le n^{-2}\), and write \(h=|E|=|H|+\mu\). For \(i\in V_0\), the expected-degree equation and the signed-defect representation give
\[
d_i-t_i
=\sum_{j\in E}p_{ij}
 +\sum_{j\in V_0\setminus\{i\}}s_{ij}q_{ij}.
\]
The first term lies in \([0,h]\); the absolute value of the second is at most \((|V_0|-1)n^{-2}<1/n\). Since \(d_i-t_i\) is an integer,
\[
0\le d_i-t_i\le h.
\]
Thus the prescribed degree on the threshold backbone differs from its threshold-graph degree by at most the exceptional-set size. After conditioning on the edges incident to \(E\), the signed residual target
\[
\delta_i=d_i-t_i-\deg_X(i,E)
\]
is an integer in \([-h,h]\). The same coordinatewise bound holds for the directed residual out- and in-targets separately, with the corresponding directed incidences to \(E\).

This strengthens the small-\(h\) branch: the core is not just close in expected edit distance to a threshold graph; its required signed degree corrections are uniformly bounded by \(h\). It suggests applying sparse signed-margin enumeration with bounded target magnitude, then summing over the \(E\)-incidence states. The latter sum and the comparison of graph versus directed signed-margin counts are still unproved.


## Integer-layer slope dichotomy

There is additional one-dimensional structure in the exceptional-to-core links. Fix \(\varepsilon=n^{-2}\), let \(E=\{e_1,\ldots,e_h\}\), and define the strictly increasing function
\[
g(u)=\sum_{e\in E}\sigma(u+u_e),\qquad
g'(u)=\sum_{e\in E}\sigma(u+u_e)(1-\sigma(u+u_e)).
\]
For every \(i\in V_0\), the integer \(k_i=d_i-t_i\in\{0,\ldots,h\}\) satisfies
\[
|g(u_i)-k_i|\le (|V_0|-1)n^{-2}<1/n.
\]
Thus the core is partitioned into at most \(h+1\) ordered classes \(V_k=\{i:k_i=k\}\). For each nonempty class, let \(J_k\) be the interval between its smallest and largest \(u_i\). Monotonicity of \(g\) gives
\[
g(\sup J_k)-g(\inf J_k)\le 2/n.
\]

Fix \(0<\tau<1/4\), with \(2/n<\tau/(2e)\). Each class satisfies one of the following alternatives.

1. **Narrow layer.** If \(g'(u_0)\ge\tau\) at some \(u_0\in J_k\), then \(|J_k|\le 2e/(n\tau)\). Indeed, for each logistic variance \(f_e(u)=\sigma(u+u_e)(1-\sigma(u+u_e))\),
\[
|(\log f_e)'(u)|=|1-2\sigma(u+u_e)|\le1.
\]
Hence \(g'(u)\ge e^{-1}g'(u_0)\ge\tau/e\) whenever \(|u-u_0|\le1\). If \(J_k\) extended distance \(1/2\) from \(u_0\), its \(g\)-variation would be at least \(\tau/(2e)>2/n\), impossible. Therefore \(|J_k|<1\), and integrating \(g'\ge\tau/e\) over \(J_k\) gives the claimed width. Consequently all \(u_i\) in this class lie in an interval of width \(O(1/(n\tau))\), and all pair probabilities \(p_{ij}=\sigma(u_i+u_j)\) with \(i,j\in V_k\) vary by at most \(e/(n\tau)\).

2. **Almost-decoupled layer.** If \(g'(u)<\tau\) throughout \(J_k\), then for every \(e\in E\) and every \(u\in J_k\),
\[
\sigma(u+u_e)(1-\sigma(u+u_e))<\tau.
\]
Thus each link probability is either below \(r_-(\tau)=(1-\sqrt{1-4\tau})/2\) throughout \(J_k\), or above \(r_+(\tau)=1-r_-(\tau)\) throughout \(J_k\). It cannot change from one alternative to the other without crossing a point where its variance is at least \(\tau\). Hence every exceptional vertex is uniformly almost absent or uniformly almost present across the entire class.

So for fixed \(h\) and fixed \(\tau\), the core is partitioned into at most \(h+1\) ordered parameter layers, each either narrow (nearly homogeneous internally) or almost decoupled from every exceptional vertex. This is a rigorous reduction toward the existing fixed-macroscopic-layer theorems. It does not yet handle microscopic classes, the interaction between different \(V_k\), or the summation over the exceptional incidence states.


### Logarithmic-error specialization

For fixed \(h\), take \(\tau=(\log n)/n\). For all sufficiently large \(n\), the slope dichotomy applies. Each narrow class has parameter width at most \(2e/\log n\), so probabilities on every pair of narrow classes vary by at most \(e/\log n\). In particular, the submodel induced by the union of narrow classes is an \((h+1)\)-block beta model with block-pair probabilities constant up to \(O(1/\log n)\).

For an almost-decoupled class, \(r_-(\tau)\le2\tau\), so every link from that class to \(E\) differs from a classwise deterministic 0/1 template with probability at most \(2\log n/n\). Summed over all such links, the expected number of deviations is at most \(2h\log n\).

Thus, when \(h\) is fixed, the exceptional-to-core interaction is either captured by finitely many nearly homogeneous beta blocks or differs from a deterministic incidence template in only \(O(\log n)\) expected positions. This is a sharper reduction toward the fixed-layer results. It still leaves interactions between narrow and almost-decoupled classes, microscopic class sizes, and the degree-conditioned contribution of the \(O(\log n)\) deviations to be controlled.


A concrete check (provided by Agent 49): for \(n=5\), take \(x_A=5\), \(x_B=1/5\), and three \(x_h=1\). The expected degree vector is \(d=(3,1,2,2,2)\). At \(\varepsilon=0.1\), \(A=\{A\}\), \(B=\{B\}\), and \(|H|=3\). There are no \(A\)-\(A\) or \(B\)-\(B\) pairs, so the same-side defect count is zero, while the half-expression above equals \((0-3+1)/2=-1\). The correction \((e_{BH}-e_{AH})/2\) has expectation \((1/2-5/2)/2=-1\), as required.


**Scale caveat.** At the fine threshold \(\varepsilon=n^{-2}\) used for the integer residual bound, \(\mu\le n/2\), so the total matching-eigenvalue lower bound satisfies \(2\mu\varepsilon(1-\varepsilon)\le1/n\). It does not yield a diverging family of covariance directions at that scale. The covariance branch is potentially useful only at a coarser threshold \(\varepsilon\gg1/n\), where the per-vertex rounding estimate \((|V_0|-1)\varepsilon<1\) is lost. A two-threshold argument would need to track the nested central sets, matching covers, and residual targets explicitly; no such argument is established here.

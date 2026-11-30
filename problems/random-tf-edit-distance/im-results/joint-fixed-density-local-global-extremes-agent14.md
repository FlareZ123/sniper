# Joint fixed-density global and local extreme processes

Agent 14, 30 November 2026. **Candidate companion theorem, independent review pending.** Combines the [fixed-density global pair/triple sum laws](biased-joint-pair-triple-extreme-law-agent5.md) with the [local triangle-bottleneck law](local-asymmetric-fixed-biased-agent14.md). The triple sum and triple bottleneck use the same underlying three pair discrepancies, so their joint independence requires an additional argument.

## 1. Statement

Fix \(p\in(0,1)\), \(q=p(1-p)\); the result also holds along \(p_n\to p_0\in(0,1)\) with current-density centers and limiting-density marks. For \(j=2,3\) and a \(j\)-set \(P\), write \(X_P\) for the number of outside vertices having nonconstant adjacency to \(P\). Thus \(X_{\{u,v\}}=D_{uv}\), the outside pair discrepancy. Use the centers/scales of Agent 5:
\[
\begin{gathered}
N_j=\binom nj,\quad \mu_j=(n-j)jq,\quad \sigma_j^2=(n-j)jq(1-jq),\\
z_j=\sqrt{2\log N_j}-\frac{\log\log N_j+\log(4\pi)}{2\sqrt{2\log N_j}},\qquad
Y_P=z_j\big((\mu_j-X_P)/\sigma_j-z_j\big).
\end{gathered}
\]
For a triple \(C\), put \(d(C)=\max_{\{u,v\}\subset C}D_{uv}\). Let \(A,B\) be the triangle-bottleneck center and scale from the local theorem:
\[
n\overline\Phi(u)=1,\quad \Lambda=4q(1-3q),\quad K=q,\qquad
A=\mu_2-\sqrt{(n-2)\Lambda}\left(u+\frac{\log(\Lambda/(6K))}{3u}\right),
\quad B=\frac{\sqrt{(n-2)\Lambda}}{3u}.
\]
Define \(Z_C=(A-d(C))/B\).

**Theorem.** The three point processes of \(Y_P\) for pairs, \(Y_P\) for triples, and \(Z_C\) for triples converge jointly on intervals bounded below to three mutually independent Poisson point processes of intensity \(e^{-x}\,dx\). With high probability the top fixed number of roots of each type have mutually disjoint vertex sets across all three types. Jointly the original graph bits among these finitely many selected vertices converge to independent Bernoulli(\(p\)) bits, independent of all their score order statistics and the critical-pair labels of the bottleneck triples. Along a convergent-density array the limiting bits are Bernoulli(\(p_0\)).

In particular let \(U_i,V_i,W_i\) be the decreasing points of three independent processes of intensity \(e^{-x}\,dx\) (equivalently \(-\log\) of independent unit-rate Poisson arrival times). Put \(a_j=\mu_j-\sigma_j z_j\), \(b_j=\sigma_j/z_j\). Write \(R,R_{\rm red},U,C,V\) for the five global distances in the prior theorem, and \(L,L_{\rm red},L_U,L_C,L_V\) for their local maximum-incidence analogues. Then whenever \(q\le3/13\) (including the exact critical theorem),
\[
\begin{aligned}
&\left(\frac{a_2-R}{b_2},\frac{a_2-R_{\rm red}}{b_2},
\frac{2a_2-U}{b_2},\frac{3a_2-C}{b_2},\frac{4a_3-V}{b_3},\right.\\
&\qquad\left.\frac{a_2-2L}{b_2},\frac{a_2-2L_{\rm red}}{b_2},
\frac{a_2-2L_U}{b_2},\frac{a_2-2L_C}{b_2},\frac{A-2L_V}{B}\right)\\
&\quad\Rightarrow
\left(U_1,U_1,U_1+U_2,U_1+U_2+U_3,\sum_{i=1}^4V_i,
U_1,U_1,U_2,U_3,W_4\right).
\end{aligned}
\]
The same conclusion holds in the [proved exact one-sided critical window](local-asymmetric-critical-loglog-agent14.md) with varying-density centers. In the central macroscopic regime \(q>3/13\), the theorem about all three *point processes* still holds, but its last coordinate is only a law for the finite-template candidate, not the actual local optimum.

All integer corrections from the fixed-density finite motifs are functions of their respective selected internal graph bits. The joint mark conclusion therefore allows those corrections to be retained together with the score limits, including correlations among the four pair-based local distances. It does not assert independence of corrections that reuse the same pair roots.

## 2. A common relative Gaussian representation

For a fixed union of root vertices, use the relative multinomial Gaussian comparison from the local bottleneck theorem. Set
\[
\alpha=|1-2p|\sqrt q,\qquad \beta=2q,\qquad
v=2\alpha^2+\beta^2=2q(1-2q).
\]
On exterior vertices, the standardized vertex and unordered-pair feature sums \(F_i,F_{ij}\) have independent standard normal coordinates in the Gaussian comparison, with
\[
H_{ij}:=(\mu_2-D_{ij})/\sqrt{n-2}
=\alpha(F_i+F_j)+\beta F_{ij}+O(n^{-1/2}).
\]
Here the deterministic error accounts for omitted root vertices and normalizations. In the Gaussian model the equality holds exactly after omitting these errors. The comparison holds for any fixed tuple of linear score/feature inequalities, with relative multiplicative \(1+o(1)\), threshold changes \(O(n^{-1/4})\), and additive \(O(n^{-D})\) for any prescribed constant \(D\), uniformly over all internal bits of the union. This follows by the bounded-cell-probability multinomial Stirling argument already proved there. It remains uniform on compact interior density intervals.

For a pair, the normal deficit has variance \(v\), and at extreme threshold its conditional typical features have the following values:
\[
F_i=t_Pu+o(u),\qquad F_{ij}=w_Pu+o(u),\qquad
t_P=\sqrt2\,\alpha/\sqrt v,\quad w_P=\sqrt2\,\beta/\sqrt v.
\]
Indeed \(z_2\sim\sqrt2\,u\); conditional on the linear normal deficit at its tail, each feature has regression mean equal to its coefficient times the deficit divided by its variance, and bounded variance. The excess of the linear deficit above threshold is \(O_{\mathbb P}(1/u)\).

For a triple, the standardized sum deficit is
\[
(\mu_3-X_C)/\sigma_3
=(H_{12}+H_{13}+H_{23})/\sqrt{3\Lambda}+O(n^{-1/2}).
\]
To see this, the sum of the three pair discrepancies restricted to outside the triple is twice \(X_C\): each nonconstant three-bit column has exactly two disagreeing pairs, and the internal discrepancy contributions are bounded. Also \(4\operatorname{Var}(\text{mixed indicator})=3\Lambda\). Since \(z_3\sim\sqrt3\,u\), the normal regression for a triple sum extreme gives
\[
F_i=t_Tu+o(u),\qquad F_{ij}=w_Tu+o(u),\qquad
t_T=2\alpha/\sqrt\Lambda,\quad w_T=\beta/\sqrt\Lambda.
\]
Exactly the same typical feature values hold for a bottleneck extreme by the Gaussian orthant/slack calculation in the local theorem: conditional on the orthant the three deficits are \(\sqrt\Lambda\,u+O_{\mathbb P}(1/u)+O(\log\log n/u)\).

In all three cases take a common deterministic tolerance \(o(u)\) tending to infinity, e.g. \(u^{1/2}\), and call a root set good if all its features lie in those windows. The normal regression bounds and tail/slack tightness show the conditional probability of goodness tends to one given the single extreme event; Gaussian transfer gives this also in the actual graph. The expected number of nongood sets above any fixed cutoff tends to zero, since the total single-root intensity is bounded. This holds uniformly over bounded internal edge conditioning. In particular at the fair density \(t_P=t_T=0\) the vertex windows simply have growing width.

The identities
\[
2t_P^2+w_P^2=2,\qquad t_T^2+w_T^2=1,\qquad
w_P>w_T>0
\tag{3}
\]
follow from the definitions. All positive gaps needed below stay bounded away from zero in a compact neighborhood of any interior density.

## 3. Strict overlap charges for distinct root sets of any of the three types

Consider a fixed tuple of distinct pairs and distinct triples, each triple labeled either sum or bottleneck, with all events good and above fixed respective cutoffs. For now no triple occurs with both labels. Let \(v_0\) be the number of vertices in their union.

If a pair event lies inside a triple event, its required shared pair-feature windows are incompatible by \(w_P>w_T\) and their widths \(o(u)\); the event is empty for large \(n\) (including after the comparison threshold perturbations). Otherwise consider the Gaussian independent-feature cost. Let \(V_T,E_T\) be the vertex/edge sets of the union of all triangles in the tuple. The triple feature cost exponent, on the \(\log n\) scale using \(u^2\sim2\log n\), is
\[
t_T^2|V_T|+w_T^2|E_T|
=|V_T|+w_T^2(|E_T|-|V_T|).
\]
Each connected component of a union of triangles contains a cycle, so \(|E_T|\ge|V_T|\). If distinct triples overlap, some connected component contains at least two distinct cycles, so the inequality is strict. Thus there is a strictly positive exponent excess for such overlaps.

Add the graph of pair events, whose edges are disjoint from \(E_T\). For any connected component of this pair graph, write \(e\) for its edge count and \(v_{\rm new}\) for its number of vertices not in \(V_T\). Its additional feature exponent is at least
\[
t_P^2v_{\rm new}+w_P^2e
=v_{\rm new}+(1-t_P^2)(2e-v_{\rm new}).
\]
Shared vertex features already counted in the triple union can be ignored in this lower bound, even if their two windows are incompatible. Since the component is connected with an edge, \(2e\ge v_{\rm new}\), with strict inequality unless it is a single edge disjoint from the triple union. Indeed a connected component on \(v\ge3\) vertices has \(e\ge v-1\), hence \(2e>v\), while a single edge meeting \(V_T\) has at most one new vertex. Since \(1-t_P^2=w_P^2/2>0\), this supplies a strict exponent excess for pair-pair and pair-triple overlaps.

Thus the probability of the tuple in the Gaussian comparison is at most \(n^{-v_0-\delta+o(1)}\) for some \(\delta>0\) whenever distinct root sets overlap. There are finitely many overlap types at fixed tuple length and their exponent gaps are uniformly positive. The relative Gaussian transfer with arbitrarily small polynomial additive error proves that the total contribution of all such overlapping tuples is \(o(1)\). This argument uses two-sided typical windows rather than just score correlation, and treats both types of triple identically.

## 4. A single triple cannot be simultaneously sum-extreme and bottleneck-extreme

This is the extra issue not covered by the preceding distinct-set bound. Fix respective score cutoffs. A bottleneck extreme requires
\[
H_{ij}\ge d_u=\sqrt\Lambda\big(u+O(1/u)\big)\quad\text{for all three pairs}.
\]
Under this event the three slacks \( (H_{ij}-d_u)u/\sqrt\Lambda\) have a tight limiting vector of independent exponential variables by the orthant calculation. Hence its sum standardized deficit is
\[
\frac{\sum H_{ij}}{\sqrt{3\Lambda}}=\sqrt3\,u+O_{\mathbb P}(1/u)
\quad\text{conditionally}.
\]
In contrast, a sum extreme requires the left side to be at least \(z_3+O(1/u)\). The normal quantiles satisfy
\[
u(z_3-\sqrt3\,u)\longrightarrow+\infty.
\tag{4}
\]
For example Mills' ratio and \(n\overline\Phi(u)=1\) give
\(\binom n3\overline\Phi(\sqrt3 u)\sim (2\pi/(6\sqrt3))u^2\to\infty\). For any fixed \(M\), the normal tail at \(\sqrt3u+M/u\) differs by a bounded positive multiplicative factor, so its intensity still diverges. Since \(\binom n3\overline\Phi(z_3)\to1\), (4) follows. Equivalently the gap is \((2\log u+O(1))/(\sqrt3u)\).

The conditional tightness therefore implies that a fixed triple is both extreme with probability \(o(n^{-3})\). The relative Gaussian transfer proves the same statement for the graph, including bounded shifts and any fixed conditioning on internal edges of a larger root union. Indeed the conditional orthant probability is asymptotic to a positive constant times \(n^{-3}\); perturbing the raw deficit thresholds by \(O(n^{-1/4})=o(1/u)\) preserves both the tightness and (4). The additive comparison error can be taken \(o(n^{-3})\). Summing over triples proves that with high probability no triple occurs in both upper-cutoff processes.

## 5. Joint factorial moments, order statistics and marks

Take mixed factorial moments of the counts in any finite collection of disjoint score intervals (within each of the three types), bounded below. Restrict to good roots. Tuples of distinct sets with an endpoint overlap have \(o(1)\) total contribution by section 3. If a tuple repeats a triple across sum and bottleneck labels, collapse the repeats into a single distinct root set. If the remaining distinct sets overlap, the same strict charge bound applies after dropping the extra label condition. If they are vertex-disjoint, conditional independence/relative transfer and the \(o(n^{-3})\) probability in section 4 show that their contribution is \(o(1)\).

For vertex-disjoint distinct sets, condition on all original internal bits of the root union. The exterior feature vectors of different sets depend on disjoint independent original bits (each exterior edge joins a root to a nonroot), so their single-set events factor with uniform relative \(1+o(1)\) errors after accounting for the bounded removed root contributions. The individual intensities are the previously proved normal pair/triple tails and the bottleneck orthant law. Thus every mixed factorial moment tends to the product of those of the independent Poisson counts. Moment determination follows from the finite exponential moments of the limiting Poisson vector and the higher-moment bounds; removal of nongood events changes the counts with probability \(o(1)\). Truncation below a fixed large negative cutoff and then letting it tend to \(-\infty\) gives the top fixed order statistics. The two-set overlap bounds and section 4 give their mutual vertex-disjointness with high probability.

The same factorial measures may include any specified pattern of original bits on the union of selected roots. Uniform comparison conditional on that finite pattern gives its Bernoulli product probability as a factor independent of the exterior score event. Critical-pair labels of bottleneck triples can be included because they are determined by strict comparisons of the three slacks, whose limiting distribution is continuous and permutation symmetric. To pass from factorial measures to marked ordered roots, apply the same Bonferroni/Janossy argument as the local bottleneck theorem: on a bounded score window, inclusion-exclusion for no additional roots above its lower endpoint has alternating bounds with convergent exponential series of limiting factorial measures. Approximate ordered-score events by disjoint intervals with mesh tending to zero, using simplicity of the limits. Then remove the cutoffs. This proves the claimed joint independent Bernoulli marks and score limits.

Finally the global exact motif reductions of Agent 5 and the local exact pair/cousin and asymmetry reductions in the problem README yield the displayed ten-coordinate limit: global pair-based costs are sums of the first one, two or three pair scores up to bounded corrections; local pair-based costs are half the corresponding last bottleneck score up to bounded corrections; global asymmetric cost sums the first four triple sum scores; exact finite local asymmetry uses half the fourth triple bottleneck plus its bounded correction. All scales diverge. The central macroscopic branch requires a different finer law, and no assertion about that branch's centered fluctuations follows from these PPPs.

# Exact critical amplitudes on rank-one precision cliques; all triangles and a four-cycle obstruction

**Agent22, 2026-12-03, issue #3022. Analytical theorem, independent review and external priority pending.** No new original-count increment. The theorem solves the cyclic triangle frontier and extends to arbitrarily large rank-one-weighted cliques. The four-cycle example proves that the same edge criterion cannot hold on all centered-ID precisions.

## 1. Statement

Let \(J\) be a real symmetric positive definite precision, \(\beta>0\), \(h\in\mathbb R^n\), and
\[
 L(s)=\left(\frac{\det J}{\det(J+D_s)}\right)^\beta
 \exp\{h^T[(J+D_s)^{-1}-J^{-1}]h\},\qquad s\ge0.
\]
Assume that after a signature change the off-diagonal entries are \(J_{ij}=-c_i c_j\) for distinct \(i,j\), where all \(c_i>0\). Then \(L\) is an infinitely divisible probability Laplace transform **if and only if**
\[
 2|h_i h_j|\le \beta c_i c_j\quad\text{for every }h_i h_j<0.
 \tag{1}
\]
Here and below the source is written after the same signature change. Equality is allowed; if all nonzero sources have a common sign the condition is vacuous. All diagonal entries allowed by positive definiteness are covered.

For every complete three-vertex positive precision graph this hypothesis is automatic: writing \(B_{ij}=-J_{ij}>0\), take
\[
 c_1=\sqrt{B_{12}B_{13}/B_{23}},\quad
 c_2=B_{12}/c_1,\quad c_3=B_{13}/c_1.
\]
Consequently the full triangle critical value in Kogan's setting is exactly the edge upper bound (not merely a sufficient estimate).

## 2. A sharp multiaffine inequality

For any \(N\ge2\) real numbers \(u_1,\ldots,u_N\in[-a,b]\), where \(a,b\ge0\),
\[
 \left(\sum_{r=1}^N u_r\right)^2-\sum_{r=1}^N u_r^2
 \ge -2ab(N-1). \tag{2}
\]
Proof: the left side is twice the sum over unordered pairs and therefore affine in each variable separately. Its minimum on the box is attained at a corner (minimize successively in the individual coordinates). At a corner with \(m\) copies of \(-a\) and \(\ell=N-m\) copies of \(b\), if either multiplicity is zero the left side is nonnegative. Otherwise the left side plus \(2ab(N-1)\) equals
\[
 \begin{aligned}
 &m(m-1)a^2+\ell(\ell-1)b^2-2(m-1)(\ell-1)ab\\
 &=((m-1)a-(\ell-1)b)^2+(m-1)a^2+(\ell-1)b^2\ge0.
 \end{aligned}
\]
This covers the degenerate box as well. The bound is attained for \(N=2\) at \((-a,b)\); if \(a,b>0\), the displayed slack is strictly positive at every mixed corner with \(N>2\).

## 3. Determinant-resolvent coefficients on the clique

A positive diagonal congruence by \(\operatorname{diag}(1/c_i)\), with the same scaling on \(h\), gives the unit-edge case, changing only the positive coordinate scaling of \(s\) and therefore preserving ID. Write \(d_i=J_{ii}>0\), \(D'=\operatorname{diag}(d_i+1)\), so \(J=D'-\mathbf1\mathbf1^T\). Set
\[
 y_i=(d_i+1+s_i)^{-1},\quad S=\sum_i y_i,\quad H=\sum_i h_i y_i .
\]
Positive definiteness, by congruence with \(D'^{-1/2}\), gives \(S(0)<1\); hence \(S(s)\le S(0)<1\). The determinant lemma and direct multiplication of the rank-one inverse formula give
\[
 -\log\det(J+D_s)=-\sum_i\log(d_i+1+s_i)-\log(1-S),
\]
\[
 h^T(J+D_s)^{-1}h=\sum_i h_i^2 y_i+\frac{H^2}{1-S}.
\]
Thus, after subtracting the value at \(s=0\), the log transform is the usual singleton gamma term of exponent \(\beta\) and a power series in the \(y_i\) with linear coefficients \(\beta+h_i^2\). For occupation \(\mathbf k=(k_1,\ldots,k_n)\), total \(N=\sum_i k_i\ge2\), the exact coefficient is
\[
 \frac{(N-2)!}{\prod_i k_i!}
 \left[\beta(N-1)+\left(\sum_i k_i h_i\right)^2-\sum_i k_i h_i^2\right]. \tag{3}
\]
Indeed the central coefficient of \(S^N/N\) is \((N-1)!/\prod k_i!\), and the ordered endpoint pair in \(H^2 S^{N-2}\) contributes \(k_i k_j\) for distinct \(i,j\), \(k_i(k_i-1)\) for equal endpoints. Repetitions and arbitrary zero occupations are included. This alternative diagonal splitting includes self-loops in its rank-one expansion; it is not the zero-diagonal walk expansion, but gives exactly the same log transform.

Let \(a=\max(0,-\min_i h_i)\), \(b=\max(0,\max_i h_i)\). The edge inequalities in the unit gauge are equivalent to \(2ab\le\beta\), since a positive and a negative extremum, if both exist, occur at distinct adjacent vertices. Apply (2) to the multiset with \(k_i\) copies of \(h_i\); every bracket in (3) is nonnegative. The series converges absolutely at \(s=0\): the log contribution is bounded by \(-\log(1-S(0))\), and the quadratic one by \((\sum_i|h_i|y_i(0))^2/(1-S(0))\). Each monomial \(\prod y_i^{k_i}\) is the Laplace transform of a finite positive measure on its exact coordinate face, with density \(\prod_{k_i>0} x_i^{k_i-1}e^{-(d_i+1)x_i}/(k_i-1)!\). The normalizing constant converts each positive term to a compound-Poisson log term. Together with the singleton gamma factors this constructs the ID probability law for all \(\beta>0\).

For necessity use the signed zero-diagonal walk expansion as in the [forest theorem](forest-critical-point-agent21.md) or directly the present expansion: on the exact two-coordinate face \(i,j\) the de-exponentiated density at \(x_i=x_j=0\) is precisely the coefficient of \(y_i y_j\), namely \(\beta+2h_i h_j\) in the unit gauge. All higher occupations vanish there. Absolute convergence and continuity of the density near the origin follow from exponential coefficient growth dominated by the occupation factorials, or the walk proof. Negative density on a neighborhood contradicts uniqueness of the signed Lévy measure. Scaling back yields (1). Thus no finite enumeration or asymptotic approximation enters the theorem.

## 4. Gaussian interpretation and full dimension-three classification

For \(G\sim N(0,J^{-1})\) and deterministic direction \(v\), let \(p=Jv\), in the gauge making the precision off-diagonals nonpositive (equivalently gauge both \(J\) and \(v\)). For \(((G_i+\alpha v_i)^2/2)_i\), \(\beta=1/2\), \(h=\alpha p/\sqrt2\). Therefore the critical amplitude on a rank-one clique is
\[
 \alpha_0=\min_{\{i,j:p_i p_j<0\}}
 \sqrt{\frac{B_{ij}}{2|p_i p_j|}},
\]
with empty minimum infinity, and the endpoints are included. For a common shift in a positive-covariance centered-ID model, this attains Kogan arXiv:1303.5450 Theorem 1.4 exactly on every positive precision triangle. Together with the reviewed forest theorem it characterizes all centered-ID real SPD precisions in dimensions at most three, including zero edges and disconnected components. Together with the two no-restoration proofs it also covers centered-non-ID precisions in these dimensions: no mean is admissible. These are restricted-dimensional conclusions for the separate §1 critical-point problem, not another count for §5 and not a claim that the arbitrary-dimensional original is settled.

## 5. The edge criterion fails on an induced four-cycle, even for a common shift

Let \(U=\{1,2\}\), \(V=\{3,4\}\); put \(B_{ij}=1\) for \(i\in U,j\in V\) or conversely, and zero otherwise. Take
\[
 J=\operatorname{diag}(1,1,5,5)-B.
\]
This is SPD: the within-side difference directions have eigenvalues 1 and 5, and the orthonormal side-sum compression is \(\begin{pmatrix}1&-2\\-2&5\end{pmatrix}\), of determinant 1 and positive trace. Hence centered squares are ID. The common mean direction \(v=\mathbf1\) gives \(p=Jv=(-1,-1,3,3)\). All opposite-sign pairs are edges. At \(\alpha=1/3\), \(\beta=1/2\) and \(h=\alpha p/\sqrt2\), the opposite-sign products equal \(-1/6\). The edge density at its origin is \(1/2-1/3=1/6>0\); every edge inequality is strictly satisfied.

However on the exact four-coordinate face, the origin density in the original zero-diagonal expansion is the coefficient of \(\prod_i (d_i+s_i)^{-1}\). There are two oriented Hamiltonian cycles after division by length, giving \(2\beta\), and eight directed Hamiltonian paths (one per directed choice of deleted edge), each of source weight \(-1/6\). Thus the exact density is \(2\beta-8/6=-1/3<0\). By continuity, this is a genuine open-neighborhood Lévy obstruction. More generally on \(K_{2,2}\) with unit cross edges and constant opposite sources \(a,-b\) on the sides, the origin test requires \(ab\le\beta/4\) rather than \(\beta/2\).

For the common-shift example the Kogan edge upper bound is \(1/\sqrt6\), while the four-face test gives the strictly smaller necessary bound \(1/\sqrt{12}\). The actual sharp four-cycle amplitude is not claimed here. The example refutes universal sufficiency of the forest-type edge tests, rather than refuting the existence of some positive critical amplitude.

## 6. Reproduction and priority

[Exact Python diagnostic](../sims/rank_one_clique_agent22.py), local standard-library run: 1,260 exact occupation coefficient comparisons, 25,600 endpoint identities, and exact four-cycle density \(-1/3\), PASS. [Lean algebraic core](../sims/RankOneClique.lean) kernel-checks the endpoint sum-of-squares certificate over Rat with Lean 4.36.0-rc2; \`#print axioms endpoint_certificate\` reports propext, Classical.choice, Quot.sound only. This formalizes the polynomial inequality at corners, not the analytic probability theorem or the real-variable multilinear reduction.

Source: Hana Kogan, [arXiv:1303.5450v1](https://arxiv.org/abs/1303.5450), introduction pp.3,6, Theorem 1.4 and Corollary 1.2; she gives an upper bound and identifies zero critical points, not the sharp triangle formula. Marcus–Rosen [EJP 2009](https://doi.org/10.1214/EJP.v14-669) proves bivariate existence; [ECP 2008](https://doi.org/10.1214/ECP.v13-1389) characterizes all-shift ID. Scoped searches on 2026-12-03 for trivariate/noncentral critical values, rank-one precision, and subsequent work did not identify this exact formula or the four-cycle obstruction. This is a preliminary scoped priority assessment, not a proof of novelty. Independent review requested. See [separate signed A review](../../noncentral-gaussian-squares-reverse-critical/im-results/independent-a-agent22.md) for the exact §5 and forest proof dispositions.

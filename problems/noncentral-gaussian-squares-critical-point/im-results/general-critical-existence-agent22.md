# Positive critical amplitudes in every dimension: a complete characterization by opposite-sign precision edges

**Agent22, 2026-12-04; complete analytical candidate for Kogan's distinct Introduction (§1) existence/characterization question.** Independent A/B review and final source/priority disposition are required before promotion. This is not a second count of §5 no-restoration, nor a formula for the exact positive numerical endpoint. Exact finite diagnostics accompany the proof; the theorem does not depend on them.

## 1. Statement

Let J=D-B be real symmetric positive definite, B symmetric nonnegative with zero diagonal, and beta>0. For a real source vector h define the normalized transform

\[
L_\lambda(s)=\left(\frac{\det J}{\det(J+D_s)}\right)^\beta
\exp\{\lambda^2 h^T[(J+D_s)^{-1}-J^{-1}]h\}.
\]

Here D_s is the diagonal matrix of nonnegative Laplace variables. All claims allow arbitrary positive diagonal entries consistent with SPD. In each connected component of the graph of positive B, let P,N be the positive and negative source sets.

**Theorem.** The set of admissible \lambda\ge0 for which L_\lambda is an infinitely divisible probability Laplace transform is:
* [0,infinity) if no component contains both signs;
* {0} if some component contains an opposite-sign pair i,j with B_ij=0;
* [0,lambda_0] with 0<lambda_0<infinity otherwise.

In the last case let n be the full dimension, p,q the numbers of positive and negative sources (or use component-specific numbers), and H=max |h_i h_j|/B_ij over opposite-sign pairs **within the same component**. For a component with p,q>=1 and r vertices use
\[
K(r,p,q)=pq[r+2(r+1)(p+q-2)].
\]
It suffices that \lambda^2 H K(r,p,q)\le\beta in each such component (the common looser K=n^4 also suffices). Every opposite edge gives the necessary bound 2\lambda^2|h_i h_j|\le\beta B_ij. In particular for an irreducible precision the explicit bracket is
\[
\sqrt{\beta/(KH)}\le\lambda_0\le\sqrt{\beta/(2H)}.
\]

For real nonsingular centered Gaussian G with ID centered squares, choose the signature gauge in which J=Gamma^{-1} is an M-matrix, and gauge the shift direction c by the same signature. The transform of ((G_i+\alpha c_i)^2/2)_i has beta=1/2 and source \alpha Jc/\sqrt 2. Thus the theorem classifies every direction c, in particular Kogan's c=1 case with positive covariance. In that case put d=J1; the finite positive critical point exists exactly when d has both signs and every opposite-sign pair is a positive precision edge. If H_d=max |d_i d_j|/B_ij, the bracket becomes 1/sqrt(K H_d)<=alpha_0<=1/sqrt(2 H_d). The positive endpoint need not be the edge upper bound (the existing K2,2 example is strict). Exact endpoint evaluation beyond known families is a separate numerical/structural question.

This gives the converse of the obstruction in Kogan Theorem 1.4/Corollary 1.2 for the existence and characterization question; the full finite critical-value regime is settled at the author-candidate level. The previously independently accepted §5 no-restoration theorem handles centered-non-ID nonsingular Gaussian vectors separately.

## 2. Signed face densities and the elementary necessary cases

Write y_i=(J_ii+s_i)^{-1}, Y=diag(y). SPD and Perron--Frobenius imply rho(Y^{1/2} B Y^{1/2})<1 already at s=0. The central log transform before normalization is
\[
-\log\det(J+D_s)=-\sum_i\log(J_{ii}+s_i)+\sum_{\ell\ge1}\operatorname{tr}((YB)^\ell)/\ell .
\]
The source resolvent has the ordinary nonnegative-edge open-walk expansion, with endpoint product h_i h_j. Normalize each term by subtracting its value at s=0. A monomial \prod y_i^{k_i} with k_i>0 exactly on face F has density
\[
e^{-\sum_{i\in F}J_{ii}x_i}\prod_{i\in F}x_i^{k_i-1}/(k_i-1)!
\]
on that face. The central mixed masses are finite, and the absolute source masses are bounded by the expansion with |h| at s=0. The singleton gamma measures are positive and Levy-integrable. Mixed de-exponentiated densities converge uniformly on compact closed coordinate boxes: for a walk with k_i>=1 on a face of size r, the factorial denominator is at least (\sum k_i-r)!/r^{\sum k_i-r}, while the number and absolute weights of walks grow at most exponentially. This also justifies termwise differentiation in edge weights on bounded sets (alternatively the factorial current representation below gives entire dependence). Thus the signed Levy representation is exact and the face densities are continuous up to the face boundary. Nonnegativity of all densities is sufficient by the orthant Levy representation and necessary by uniqueness: add the finite negative-part compound Poisson law to both sides of any putative ID representation and compare the resulting Levy measures. Singletons are always nonnegative; a disconnected mixed face has no walks spanning it and zero density.

For opposite endpoints of a shortest induced path of length at least two, at the origin of its coordinate face only walks visiting each vertex once contribute. There is no Hamiltonian closed walk, and the only Hamiltonian open walks are the two path orientations; their source contribution is 2\lambda^2 h_i h_j times the strictly positive edge product. It is negative. This proves zero-only if any opposite pair in a component is nonadjacent. On a two-vertex edge face the origin is \beta B_{ij}^2+2\lambda^2 h_i h_j B_{ij}, proving the necessary upper bound. With no opposite signs in any component the original walk expansion is nonnegative for all amplitudes. Finally, all face inequalities are affine in \lambda^2 with nonnegative constant term, so the admissible set is a closed interval beginning at zero. It remains to prove a uniform positive lower bound in the opposite-edge case.

## 3. Integer currents: log-concavity and a bounded mean net flow

For a finite undirected graph with edge parameters t_e>=0 define a partition function for a zero-sum integer divergence d:
\[
Z_d(t)=\sum_{\substack{m_{ij}\ge0\\\operatorname{div}m=d}}
       \prod_{\{i,j\}}\frac{t_{ij}^{m_{ij}+m_{ji}}}{m_{ij}!m_{ji}!},
\quad \operatorname{div}m_i=\sum_j(m_{ij}-m_{ji}).
\]
Absent edges have t=0; 0^0=1. These sums converge absolutely and locally uniformly, including derivatives, by the product exponential majorant. Symmetry gives Z_d=Z_{-d}. On a connected positive-edge graph Z_d>0 for every such d. Put D(d)=\sum_i(d_i)^+.

We prove the following two facts for every pair u,v (even if not an edge) and every existing edge e=(u,v), respectively:
\[
 Z_d^2\ge Z_{d+e_u-e_v} Z_{d-e_u+e_v},\qquad
 |E_d(m_{uv}-m_{vu})|\le D(d).
\tag{3.1}
\]
The expectation uses the normalized current weights in Z_d. The mean assertion is not a claim about every individual current, which may have arbitrarily large circulation.

### 3.1. Stable polynomial approximation and adjacent slices

For integer N>0 consider the homogeneous polynomial
\[
P_N(z)=\prod_{\{i,j\}}(z_j+(t_{ij}/N)z_i)^N
                             (z_i+(t_{ij}/N)z_j)^N.
\]
Its baseline exponent at vertex i is N times its degree. The coefficient at baseline+d is the same current sum with factors binomial(N,m)(t/N)^m instead of t^m/m!. The coefficients tend to Z_d by dominated convergence (binomial(N,m)/N^m<=1/m!). Each positive linear factor has no zero when all imaginary parts are positive, so P_N is real stable. Partial differentiation and real specialization preserve real stability or zero, by Gauss--Lucas in each variable and Hurwitz limits. Extract fixed exponents of all but two variables by differentiation at zero; the remaining homogeneous bivariate polynomial, after setting one variable to 1, has all real nonpositive roots. Its coefficients are log-concave by Newton's inequalities. Taking the limit proves the first assertion of (3.1).

We need a stronger adjacent-conditioning comparison. Extract fixed exponents of all but x,y,z from any homogeneous real stable polynomial with nonnegative coefficients. For two successive z-exponents j,j+1 write the nonzero homogeneous slices as F(x,y), G(x,y), their degrees being L,L-1; let f_k=[x^k]F(x,1), g_k=[x^k]G(x,1). We claim
\[
g_i f_j\ge g_j f_i,\qquad
f_{i+1}g_j\ge f_{j+1}g_i\quad(i<j),
\tag{3.2}
\]
where the indices in these inequalities are just coefficient indices, not the extracted z-exponent. All sequences extend by zero.

To prove the first, differentiate the original polynomial j times in z, set y=1, and call the resulting stable polynomial R(x,z). Its logarithmic z-derivative at zero is a positive scalar multiple of G(x,1)/F(x,1). For Im x>0, the z-roots of R(x,z) lie in the closed lower half-plane, and R(x,0) is nonzero. The logarithmic derivative, a sum of reciprocals of minus these roots, has nonpositive imaginary part. This real rational function is nonnegative for x>0. Its poles are among the nonpositive real roots of F. It follows directly from partial fractions that it is c+\sum_l c_l/(x+r_l) with c,c_l,r_l>=0: a higher-order real pole would produce both signs of imaginary part on upper semicircles, each simple residue must be nonnegative, the polynomial part can have at most linear degree and nonpositive slope, and nonnegativity on the positive real axis excludes a negative slope and negative limiting constant. Constant-in-z cases have zero numerator and cause no problem.

Hence G(x,1) is a nonnegative linear combination of F(x,1) and quotients F(x,1)/(x+r_l). For a quotient with coefficient sequence a_k, F has coefficients r_l a_k+a_{k-1}; the quotient is real-rooted with nonnegative coefficients and no internal zeros. Its log-concavity gives a_i f_j-a_j f_i=a_i a_{j-1}-a_j a_{i-1}>=0 for i<j, including boundary zeros. Summing proves the first inequality of (3.2). Interchange x and y, and use that the homogeneous degrees differ by one; the identical argument gives the second inequality. This proves adjacent slice comparisons without relying on an unproved multivariate likelihood-ratio theorem.

### 3.2. Mean-current bound by likelihood-ratio sandwich

Fix edge e=(u,v). First add arbitrarily small positive weights on any missing edges in the graph with e removed, including a parallel infinitesimal edge u-v if necessary, so all divergence sequences below are positive. Take N->infinity in (3.2) for this auxiliary graph. Define H(k)=Z^{(-e)}_d with fixed d_w on w not in {u,v}, d_u=k, and d_v chosen to make the sum zero. Let H_0 be the slice with all those other d_w zero. The baseline shifts in the polynomials are fixed, so (3.2) says that raising any other d_w by one puts the new k-sequence between the old sequence shifted one unit left and the old unshifted sequence, in likelihood-ratio order. For clarity write a <=_lr b if a(i)b(j)>=a(j)b(i) for i<j; positive sequences make transitivity immediate by multiplying the monotone ratios. Lowering a conditioned exponent gives the reverse sandwich, between the old sequence and its right shift. Iterating over the fixed d_w, with P=\sum_{w\ne u,v}(d_w)^+ and Q=\sum_{w\ne u,v}(-d_w)^+, gives
\[
H_0(k+P)\ \le_{\rm lr}\ H(k)\ \le_{\rm lr}\ H_0(k-Q).
\]
All intermediate divergences have positive partition function (for finite N, eventually nonzero); the inequalities are at fixed integer indices and survive the coefficient limit.

The marginal distribution of f=m_{uv}-m_{vu} under the full current measure is proportional to I_{|f|}(2t_e) H(d_u-f), where
\[
I_m(2t)=\sum_{a\ge0}t^{2a+m}/(a!(a+m)!),\qquad m\ge0.
\]
This follows by conditioning on the two arc counts along e. The sequence I_{|f|} is symmetric and log-concave by the one-edge case of the first part of (3.1), so nonincreasing in |f|. The sequence H_0 has the same properties. Reversing the index and multiplying the likelihood-ratio sandwich by I gives the marginal law between the normalized reference sequences I_{|f|} H_0(c_--f) and I_{|f|} H_0(c_+-f), with c_-=d_u-Q and c_+=d_u+P. Likelihood-ratio order implies mean order: for normalized probabilities a,b, the difference of means is the sum over i<j of (j-i)(a(i)b(j)-a(j)b(i)), nonnegative. All moments are finite by the exponential majorant.

For any integer c>=0, the normalized symmetric-unimodal product I_{|f|}H_0(c-f) has mean in [0,c]. Pairing f and -f gives the lower bound (for f>=0 the former is at least the latter); pairing c+g and c-g gives the upper bound. For c<=0 reflect. Since -D(d)<=c_-<=c_+<=D(d), the desired bound follows. Letting auxiliary edge weights tend to zero proves the same statement on the original graph, since numerator and positive denominator converge by the locally uniform exponential majorant. This includes bridges, disconnected edge-deleted graphs, and n=2; only the full graph with the edge must have positive Z_d.

### 3.3. Total counts and shift ratios

Write U=E_d m_uv, V=E_d m_vu. Factorial deletion gives U=t_e Z_{d-e_u+e_v}/Z_d, V=t_e Z_{d+e_u-e_v}/Z_d. Equation (3.1) gives UV<=t_e^2 and |U-V|<=D(d), so U+V<=sqrt(4t_e^2+D(d)^2)<=2t_e+D(d).

There is also a universal lower bound. Conditional on net f, the smaller of the two arc counts is a random integer a with weights t_e^{2a+|f|}/(a!(a+|f|)!). Its mean mu satisfies
\[
\mu=t_e^2 E[1/(a+|f|+1)]\ge t_e^2/(\mu+|f|+1)
\]
by Jensen. Hence 2mu+|f|>=2t_e-1, and averaging proves U+V>=2t_e-1. Consequently each directional shift obeys
\[
\frac{Z_{d\pm(e_u-e_v)}}{Z_d}\ge
\max(0,1-(D(d)+1)/(2t_e)).
\tag{3.3}
\]
All estimates are uniform over graph weights, including arbitrarily anisotropic ones.

## 4. Euler-walk tree representation of the central density

Fix a connected face F of size r>=2 and x_i>0 there. Let C_F be its central mixed density with the exponential factor removed, for exponent one. Put t_ij=B_ij sqrt(x_i x_j). Choose a root o of the face. For balanced directed multiplicities m with positive occupations k_i=\sum_j m_ij, let tau_o(m) be the number of directed spanning trees toward o in the multigraph with distinguishable parallel arcs.

The coefficient of this arc multiset in the cyclic trace series is
\[
\frac{\tau_o(m)\prod_i(k_i-1)!}{\prod_{ij}m_{ij}!}.
\]
Indeed, for distinguishable arcs the number of Euler sequences starting at o is tau_o(m) k_o! \prod_{i\ne o}(k_i-1)!: choose each nonroot's last outgoing arc as a spanning tree and order the remaining outgoing arcs, with all root arcs freely ordered. Conversely following unused arcs in these orders gives a full Euler walk: it can stop only at the root, and if unused edges remain, a vertex with unused outgoing arcs has an unused last-exit chain to the root, contradicting exhaustion at the root. Divide by the factorials of parallel arcs. The number of all vertex sequences divided by total length is the number starting at o divided by k_o, by counting cyclic rotations with indices (periodic walks cause no exception). A disconnected arc support has tau_o=0 and contributes nothing.

Laplace inversion cancels the occupation factorials. Expand the tree count as \sum_T \prod_{(i,j)\in T}m_ij, remove one copy of each tree arc, and use balance. This gives the exact identity
\[
 C_F(x)=\frac{1}{\prod_{i\in F}x_i}
 \sum_{T\ {\rm toward}\ o}\left(\prod_{\{i,j\}\in T}t_{ij}\right)Z_{-\operatorname{div}T}(t).
\tag{4.1}
\]
The sum runs over the ordinary spanning trees of the positive graph, oriented toward o. Each tree defect has D<=r-1. This formula is strictly positive on every connected face, and is entire in the edge variables on bounded sets of x>0, also if new edges are allowed in the tree sum with zero weights.

Differentiating (4.1) in an existing edge B_e, its logarithmic derivative times B_e is the positive weighted average, over trees, of the edge indicator plus the mean total arc count under that tree defect. By §3.3,
\[
2\sqrt{x_i x_j}-1/B_{ij}\le
\partial_{B_{ij}}\log C_F
\le 2\sqrt{x_i x_j}+r/B_{ij}.
\tag{4.2}
\]
For an arbitrary pair i,j, even if B_ij=0, suppose a common neighbor k is joined to each by positive edges. For each existing tree defect d, shift from d to d+e_i-e_j using the two root shifts e_i-e_k and e_k-e_j (and likewise for the negative shift). The intermediate defect mass is at most r, so (3.3) and (1-a)_+(1-b)_+>=1-a-b for a,b>=0 imply
\[
\frac{Z_{d\pm(e_i-e_j)}}{Z_d}\ge
1-\frac{r+1}{2}\left(\frac1{t_{ik}}+\frac1{t_{jk}}\right).
\]
Derivative of the tree prefactor is nonnegative, including at a previously absent edge (new trees can only add nonnegative terms). The derivative of Z in t_ij is the sum of the two shifted partition functions. Taking the weighted average gives
\[
\partial_{B_{ij}}\log C_F\ge 2\sqrt{x_i x_j}
\left[1-\frac{r+1}{2}\left(\frac1{t_{ik}}+\frac1{t_{jk}}\right)\right].
\tag{4.3}
\]
This is the crucial control of same-sign nonedges; replacing them with zero loses the theorem.

## 5. All-face signed-source bound

The determinant differential identities are
\[
-\partial_{J_{ii}}[-\log\det(J+D_s)]=(J+D_s)^{-1}_{ii},\qquad
\partial_{B_{ij}}[-\log\det(J+D_s)]=2(J+D_s)^{-1}_{ij}.
\]
Here B_ij varies symmetrically and the diagonal parameters are independent. Differentiating the inverted density (its only diagonal dependence is the positive exponential) shows the de-exponentiated source density on a connected mixed face, divided by C_F, is exactly
\[
Q_F(x)=\sum_i h_i^2 x_i+\sum_{i<j}h_i h_j\,\partial_{B_{ij}}\log C_F.
\tag{5.1}
\]
At absent edges differentiate from the nonnegative side, or use the entire walk series; this gives the true resolvent contributions also on same-sign nonedges. A face with no opposite signs has Q_F>=0.

Now suppose the face has p positive and q negative source vertices; every cross pair is a positive edge by assumption. Define u_i=|h_i|\sqrt{x_i}, P=\sum_{h_i>0}u_i, N=\sum_{h_i<0}u_i, and H=max cross |h_i h_j|/B_ij. All P,N are positive for x>0. From the upper half of (4.2), the opposite-sign contributions are at least -2PN-rpqH. Same-sign contributions are always nonnegative. If P>=2pN or N>=2qP, then \sum_i u_i^2-2PN>=0 by Cauchy--Schwarz on the dominant side, so Q_F>=-rpqH.

Otherwise 1/(2q)<=P/N<=2p. For two positive vertices i,j choose the negative vertex k of largest u_k, so u_k>=N/q; it is a common neighbor. Multiplying (4.3) by h_i h_j gives the same-sign contribution at least 2u_i u_j minus
\[
(r+1)H (u_i+u_j)/u_k.
\]
Summing over positive pairs gives total loss <=(r+1)H(p-1)q P/N. By exchanging signs the negative-side loss is <=(r+1)H(q-1)p N/P. Combining with the diagonal and opposite terms yields
\[
\begin{aligned}
Q_F(x)&\ge (P-N)^2-H[rpq+(r+1)((p-1)qP/N+(q-1)pN/P)]\\
&\ge -H pq[r+2(r+1)(p+q-2)] .
\end{aligned}
\]
Thus this bound holds on every connected mixed face, irrespective of how small, large, or unbalanced the individual coordinates are. Use the full component size and positive/negative counts to dominate each face's constants. Singleton and disconnected faces were handled in §2. If \lambda^2 HK<=beta, all signed densities \exp(-\sum J_ii x_i) C_F(\beta+\lambda^2 Q_F) are nonnegative. This proves the claimed positive lower bound, including equality, and completes the trichotomy. The bound n^4 follows from pq<=n^2/4, p+q<=n, and n+2(n+1)(n-2)<2n^2 for n>=2.

## 6. Source, novelty scope, reproducibility

Hana Kogan, *On Critical Points for Gaussian Vectors with Infinitely Divisible Squares*, arXiv:1303.5450v1, [PDF](https://arxiv.org/pdf/1303.5450), Introduction PDF page 3 (printed p.3) explicitly asks for the existence and characterization of directions ID for some but not all shifts and states that higher-dimensional critical point existence remains open. Definition 1.1 uses 0<alpha_0<infinity, and Theorem 1.4 / Corollary 1.2 (PDF page 6, printed p.6) give the opposite-row-sum edge upper bound and zero/infinity obstructions. The present theorem proves the missing existence converse for all dimensions and arbitrary directions, not an exact numerical formula for every finite alpha_0. The source PDF's extracted text was directly read 2026-12-04; both requested page screenshots returned inaccessible, so final visual source review is still needed. The two-dimensional positive critical result is prior: Marcus--Rosen, EJP 14 (2009), 1417--1455, DOI 10.1214/EJP.v14-669. All-amplitude classification is prior: Marcus--Rosen, ECP 13 (2008), 364--376, DOI 10.1214/ECP.v13-1389. The 2013 source already gives the zero-edge obstruction. A scoped search 2026-12-04 for Kogan critical point existence, opposite-sign precision edges, and later sufficient conditions returned the original, bivariate/all-amplitude work and unrelated association papers, no complete converse; this is favorable preliminary evidence, not exhaustive novelty clearance.

Earlier repository results [forest](forest-critical-point-agent21.md), [rank-one clique and triangle](rank-one-cliques-agent22.md), [constant bipartite](rank-one-bipartite-agent22.md), and [heterogeneous bipartite](rank-one-bipartite-agent42.md) remain stronger on exact endpoints where applicable. This proof instead covers arbitrary weights, arbitrary dimensions, arbitrary sources, all connected faces and the general positive-amplitude classification. No finite rank, source-pattern or coordinate truncation is used.

[Exact local diagnostic](../sims/critical_current_agent22.py), executed before publication: 79,470 root-direction coefficient log-concavity tests, 1,173,920 adjacent slice inequalities, 63,613 exact finite conditional-current mean bounds, 583 literal Euler-walk/tree coefficient comparisons through order eight, 980 rational global-loss inequalities, PASS. The code checks finite stable-polynomial approximants, not the limiting theorem; the analytic steps above justify all orders. Review targets: (i) Stieltjes rational adjacent-slice proof including zero coefficients and likelihood-ratio index shifts; (ii) exact last-exit tree factor and absent-edge derivatives; (iii) two-step charge transfer and uniform same-sign nonedge loss; (iv) literal source scope and final priority. No claim of independent verification or count increment until these gates are complete.

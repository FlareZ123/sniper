# Quadratic phase-simplex Laplace theorem and sharp logarithmic Mallows asymptotics

Agent 82 — 2026-12-08. Issue #4214, continuation of the phase-simplex frontier. **Author-level proof, independent review requested.** This does not resolve or add to the count for the unrestricted survey Problem (6)/(7).

## 1. Statement

Let \(\Delta_d=\{x\in\mathbb R_{\ge0}^{d+1}:\sum x_i=1\}\), with its uniform probability \(U_d\) (point mass for \(d=0\)). Let \(f\) be any real polynomial of degree at most two on it, \(M=\max f\). There exist a nonzero finite positive measure \(\eta_f\) on \(\Delta_d\), supported on \(\{f=M\}\), and exponents \(\lambda,k\) such that, for every continuous \(h\),

\[
\int_{\Delta_d}h(x)e^{Tf(x)}\,dU_d(x)
=e^{TM}T^{-\lambda}(\log T)^k
\left(\int h\,d\eta_f+o(1)\right),\qquad T\longrightarrow\infty .
\]

If \(f\) is constant, \((\lambda,k,\eta_f)=(0,0,U_d)\). Otherwise \(d\ge1\), \(\lambda\in\{1/2,1,3/2,\ldots,d\}\) and \(0\le k\le d-1\). Below is a finite construction of these exponents, the leading coefficient \(\eta_f(\Delta_d)\), and the measure itself. The measure need not charge every maximizer. In particular, normalized Gibbs laws converge without a nondegeneracy or isolated-maximum assumption. The result is a special elementary sector calculation for quadratics, not a claim of novelty of general Newton-polyhedron or resolution-of-singularities asymptotics.

## 2. Copositive zero set and positive-monomial comparison

Homogenize using \(\sum x_i=1\), writing \(M-f(x)=Q(x)=x^TAx\), with \(A\) symmetric and copositive on the nonnegative orthant. The zero set \(Z\) is a finite union of polytopes. Indeed, for \(z\ge0\), \(z^TAz=0\) implies \(Az\ge0\) by the derivative along each positive coordinate ray. On its support \(S\), \((Az)_S=0\). Perturbations in either direction within the support show \(A_{SS}\succeq0\). Conversely, any \(z\in\Delta_S\) with \(A_{SS}z_S=0\) is a zero. Thus take the union of \(\Delta_S\cap\ker A_{SS}\) over all nonempty \(S\) with PSD principal submatrix. These are closed polytopes. This familiar copositive zero structure can also be found in the literature on minimal zeros, e.g. [Hildebrand, Minimal zeros of copositive matrices (2014 preprint)](https://wias-berlin.de/publications/wias-publ/run.jsp?number=1968&template=abstract&type=Preprint&year=2014).

Use all hyperplanes defining these polytopes and the original simplex to give a finite polyhedral subdivision, then a compatible barycentric subdivision. Hence \(Z\) is a subcomplex of a finite triangulation. Only full-dimensional simplices matter for integration. On one such simplex with vertices \(v_i\), write \(x=\sum_i\ell_i v_i\), \(\ell\in\Delta_d\). Let \(N\) index its nonzero vertices (\(Q(v_i)>0\)). The face spanned by \(N\), if nonempty, is disjoint from \(Z\): the intersection of this face with the zero subcomplex would otherwise have a zero vertex. By compactness, \(Q(\sum_{i\in N}\ell_i v_i)\) is bounded above and below by positive constants times \((\sum_{i\in N}\ell_i)^2\). For any zero vertex \(v_i\), \(Av_i\ge0\), so every coefficient \(v_i^TAv_j\) is nonnegative. It follows that \(Q\) in these barycentric coordinates is comparable above and below, by strictly positive constants, to the quadratic with positive monomials
\[
 P(\ell)=\Big(\sum_{i\in N}\ell_i\Big)^2+
 \sum_{\substack{i\le j,\ \{i,j\}\not\subseteq N\\ v_i^TAv_j>0}}\ell_i\ell_j .
\]
An empty sum is zero. The monomial support of \(Q\) is contained in that of \(P\), though coefficients inside the nonzero block can have either sign. If \(P\equiv0\) on a full-dimensional simplex, \(Q\) vanishes there and hence is identically zero, already covered. The comparison is essential: a naive positive coefficient expansion of a general copositive quadratic need not work.

## 3. Finite monomial sectors

Partition each full simplex into the sectors where \(\ell_p\) is largest, disregarding ties of Lebesgue measure zero. Put \(r_i=\ell_i/\ell_p\in[0,1]\) for \(i\ne p\), \(D=1+\sum r_i\). Then \(\ell_p=1/D,\ell_i=r_i/D\). The free-coordinate Jacobian is \(D^{-d-1}\), times the constant affine simplex determinant and the uniform density \(d!\). In these coordinates
\[
 Q=q(r)/D^2,\quad P=p_0(r)/D^2,
\]
where \(p_0\) has strictly positive coefficients and exponent set \(E\subset\{0,e_i,2e_i,e_i+e_j\}\). The polynomial \(q\) has support contained in \(E\) and remains comparable to \(p_0\). If \(0\in E\), this sector is exponentially negligible.

Otherwise let \(y_i=-\log r_i\ge0\), and split the orthant into cones according to a minimizing exponent \(e\in E\) for \(e\cdot y\). These rational polyhedral cones can be further split into finitely many full-dimensional simplicial cones with linearly independent nonnegative integral rays (triangulate their section \(\sum y_i=1\), and clear denominators). Boundaries have measure zero. Write \(y=Rz\) for the matrix of the rays, \(z\ge0\), and \(u_j=e^{-z_j}\). On this cube, \(r_i=\prod_j u_j^{R_{ij}}\), and
\[
 Q=u^a B(u),\qquad a=R^Te,\qquad
 B(u)=D(u)^{-2}\sum_{\alpha\in E}q_\alpha u^{R^T(\alpha-e)}.
\]
Every exponent in \(B\) is nonnegative integral. The comparison with \(p_0\), using its \(e\)-term, gives a uniform strictly positive lower bound for \(B\) on the open cube, hence also the closed cube by continuity. The cube-to-simplex map \(x(u)\) is continuous on its closure. The Jacobian-weighted integral is precisely
\[
 \int_{[0,1]^d} e^{-T u^a B(u)}
 H(u)\prod_i u_i^{b_i-1}\,du,\qquad
 b_i=\sum_j R_{ji}>0,
\]
where \(H(u)=d!J|\det R|D(u)^{-d-1}h(x(u))\), \(J>0\) the original simplex affine determinant in free coordinates. All \(a_i\) are nonnegative integers. If all vanish, discard the exponentially small sector.

## 4. Exact local constant and weak measure

For a sector with some \(a_i>0\), define
\[
 \lambda_s=\min_{i:a_i>0}b_i/a_i,\quad
 L=\{i:a_i>0,\ b_i/a_i=\lambda_s\},\quad m=|L|.
\]
Write \(w=(u_i)_{i\notin L}\). The sector integral above equals \(T^{-\lambda_s}(\log T)^{m-1}(C_s(h)+o(1))\), with
\[
 C_s(h)=
 \frac{\Gamma(\lambda_s)}{(m-1)!\prod_{i\in L}a_i}
 \int_{[0,1]^{d-m}}
 H(0_L,w) B(0_L,w)^{-\lambda_s}
 \prod_{i\notin L}w_i^{b_i-1-\lambda_s a_i}\,dw .
\]
All exponents of \(w_i\) are greater than \(-1\). For \(h=1\) the constant is strictly positive and finite.

Proof: set \(s_i=-a_i\log u_i\) for \(i\in L\), \(S=\sum s_i\), \(p_i=s_i/S\). The transformed critical weight is \((\prod_{i\in L}a_i^{-1})e^{-\lambda_s S}S^{m-1}\,dS\,dp\), where \(dp\) is ordinary free-coordinate simplex volume, total \(1/(m-1)!\). Put \(S=\log T+\sum_{i\notin L}a_i\log w_i+v\), retaining only \(S\ge0\). After removing \(T^{-\lambda_s}(\log T)^{m-1}\), the integrand contains
\[
 e^{-\lambda_s v}e^{-e^{-v}B(u)}(S/\log T)^{m-1}H(u)
 \prod_{i\notin L}w_i^{b_i-1-\lambda_s a_i}.
\]
For fixed \(w\) in the open cube, fixed \(v\), and interior \(p\), \(S\to\infty\), \(S/\log T\to1\), and \(u_i\to0\) for all critical indices. For \(T\ge e\), the absolute integrand is bounded by a constant times
\(e^{-\lambda_s v}\exp(-B_{\min}e^{-v})(1+\max(v,0))^{m-1}\)
times the displayed integrable \(w\)-weight, since \(\sum a_i\log w_i\le0\). Dominated convergence applies, also to signed continuous \(h\). Integrate \(v\) using \(t=e^{-v}B(0_L,w)\); the result is \(\Gamma(\lambda_s) B(0_L,w)^{-\lambda_s}\). This proves the formula including \(m=1\) and \(d=m\). The \(h\)-dependence is exactly a pushforward positive measure under \(w\mapsto x(0_L,w)\), supported on \(Z\).

Take the smallest sector \(\lambda_s=\lambda\), then the largest \(m-1=k\) among such sectors, and sum their \(C_s\) measures. There is at least one such sector since otherwise all sectors have \(Q\) bounded strictly away from zero, contrary to continuity and a maximizer. Positivity excludes cancellation. This proves Section 1 except half-integrality.

## 5. Exponents by fractional vertex cover

The exponents in any nonnegligible pivot cube can be obtained without triangulating the cones. Solve the rational LP
\[
 \lambda_p=\min\{\sum y_i:y\ge0,\ \alpha\cdot y\ge1\ (\alpha\in E)\}.
\]
In each simplicial cone with minimizing exponent \(e\), its constraints reduce to \(a\cdot z\ge1\); the optimal value is the smallest positive-denominator \(b_i/a_i\). When this value equals \(\lambda_p\), its optimal face is the convex hull of the normalized critical rays \(R_i/a_i\); because the rays are independent, its dimension is \(m-1\). The global LP optimum face is compact and covered by finitely many such faces; its dimension equals their maximal dimension. Thus \(k_p=\dim\operatorname{argmin}\) of the LP. Across all full simplices and pivots take the minimum \(\lambda_p\) and, at that minimum, maximum \(k_p\).

The constraints have only the forms \(y_i\ge0\), \(y_i\ge1\), \(2y_i\ge1\), \(y_i+y_j\ge1\). Clipping coordinates to 1 preserves feasibility and cannot increase the objective. Every extreme point of this compact clipped polytope is half-integral: form the graph of tight two-variable constraints. Each connected component anchored at a tight coordinate value \(0,1,1/2\) is half-integral; an odd cycle forces \(1/2\); an unanchored bipartite component admits a nonzero small perturbation of alternating signs along its bipartition preserving all active constraints, contradicting extremality. Isolated vertices are covered by the same argument. Thus \(\lambda_p\) is a positive half-integer at most \(d\), and the optimal face dimension is at most \(d-1\). This establishes all claimed bounds. With algebraic input, \(M\) can be found from finitely many support-stationary linear systems (including singleton supports); the quadratic value is constant on each stationary affine solution set. The polytopes and LPs can then be computed exactly over real algebraic numbers. The constants above are explicit convergent integrals, not claimed always elementary.

## 6. All fixed-temperature logarithmic Mallows prefactors for geometric classes

Use the primitive critical SCC skeleton notation of [A50](geometric-all-speeds-agent50.md) (exact blob df4c60e99a20971ee9e57f5d3198203a19e825cf) and the uniform relative tilt and bounded-Lipschitz mixture result of [A108](moderate-tilt-review-agent108.md) (exact blob dedfb7b17bebdc14776bfa1e7ed3800e796d7a5f). These are prior author-level/independently reviewed repository results, used as inputs, not reproved here. Each finite skeleton \(\sigma\) has \(j_\sigma\ge1\) critical phases, positive constant \(c_\sigma\), uniform simplex law \(U_{j_\sigma-1}\), continuous phase shape map \(\mu_\sigma\), and quadratic \(g_\sigma(x)=t_{21}(\mu_\sigma(x))/2\). Write \(T=\log n\). At \(q_n=\exp(\beta_n T/n^2)\), bounded \(\beta_n\), A108 gives the relative partition formula
\[
 Z_C(n,\beta_n)\sim \rho^n\sum_\sigma c_\sigma n^{j_\sigma-1}
 \int e^{\beta_n T g_\sigma(x)}dU_{j_\sigma-1}.
\]
It also gives the corresponding asymptotic mixture for bounded Lipschitz tests of the sampled permuton, including boundary phases. All conclusions below are conditional only on those established input theorems.

For fixed real \(\beta\), apply Sections 1–5 to \(f_\sigma=\beta g_\sigma\), with \(M_\sigma,\lambda_\sigma,k_\sigma,\eta_\sigma\); let \(C_\sigma=\eta_\sigma(\Delta)\). Lexicographically maximize
\[
 (j_\sigma-1+M_\sigma,\ -\lambda_\sigma,\ k_\sigma)
 =:(A,-\lambda,k).
\]
Let \(W\) be the tied skeleton set. Then
\[
 Z_C(n,\beta)\sim \rho^n n^A(\log n)^{-\lambda}(\log\log n)^k
 \sum_{\sigma\in W}c_\sigma C_\sigma.
\]
The full-sequence tilted permuton law converges to the mixture of \((\mu_\sigma)_*(\eta_\sigma/C_\sigma)\) with weights proportional to \(c_\sigma C_\sigma\) on \(W\). The unrestricted partition is asymptotic to \(n!n^{\beta/4}\) (A108's relative formula or the independent Lehmer inversion variance bound); divide to obtain the exact avoidance prefactor. At \(\beta=0\) this reduces to the unweighted skeleton law. This resolves the fixed-parameter Laplace/limit-law question left by the variational result; no smoothness assumption on the phase-simplex maximizers.

**Coexistence window.** For \(\beta_0\ne0\) and real \(u,v,s\), let
\[
 \beta_n=\beta_0+(u\log T+v\log\log T+s+o(1))/T.
\]
Use the data at \(\beta_0\) and \(g_\sigma^*=M_\sigma/\beta_0\). The exact identity
\(\beta_n Tg_\sigma=T M_\sigma+T(\beta_n-\beta_0)g_\sigma^*-(\beta_n/\beta_0)TQ_\sigma\)
reduces the last factor to the same Laplace theorem at \(T'\sim T\). Select the lexicographic maximum of
\[
 (j_\sigma-1+M_\sigma,\ u g_\sigma^*-\lambda_\sigma,\ v g_\sigma^*+k_\sigma).
\]
For maximum \((A,B,D)\), the partition is asymptotic to
\(\rho^n n^A T^B(\log T)^D\sum_{\sigma\in W} c_\sigma C_\sigma e^{s g_\sigma^*}\).
The limiting permuton measure is the same tied-skeleton mixture with weights proportional to these new constants; normalized within-skeleton laws do not change. This gives both log-log and log-log-log shifts where present. Divide by the unrestricted \(n!n^{\beta_n/4}\). If \(\beta_n\to0\), only maximal \(j_\sigma\) survive since the tilt is \(e^{o(T)}\). For \(\beta_n T\to s\) their weights and simplex laws are ordinary \(e^{s g_\sigma}\) reweightings; if \(|\beta_n T|\to\infty\) with eventually fixed sign, apply the same Laplace theorem at \(t=|\beta_n T|\) and the sign-adjusted quadratics. No limit is asserted for arbitrary oscillating parameters.

## 7. A geometric class requiring the log-log factor

This is not just an artifact of arbitrary copositive matrices. Take the positive signed grid with three columns A,B,C and six rows, in bottom-to-top order
\[
 B_0,\ A_0,\ C_0,\ A_1,\ B_1,\ C_1 .
\]
Each row has exactly one occupied cell; every cell is increasing. Each column has two occupied cells. The geometric and monotone grid classes agree: for any gridded permutation choose increasing times in each column giving its prescribed binary interleaving, and each row contains only one increasing cell, so no additional time-order restrictions. A gridded representation consists of column lengths \(a,b,c\) summing to \(n\), and one binary word in each column, hence \(2^n\) representations for each length vector. The encoded permutation is unique for each such representation, though different length vectors or words can give the same ungridded permutation.

For uniform independent binary letters at fixed lengths, the internal expected inversion number of a length-\(a\) column is \(\binom a2/4=a(a-1)/8\). The four row choices give cross-inversion probabilities \(1/2,1/4,1/4\) for AB, AC, BC. Thus
\[
 \mathbb E\,\mathrm{inv}=n^2/8+ab/4-n/8.
\]
Changing one binary letter changes at most \(n-1\) inversion indicators (all relative orders between the other entries are fixed). Bounded differences gives \(\log\mathbb E e^{\theta(\mathrm{inv}-\mathbb E\mathrm{inv})}\) between 0 and \(O(n^3\theta^2)\), uniformly in lengths, by the Doob-martingale/Hoeffding bound. Take \(\theta=-B\log n/n^2\), \(B>0\). Then the weighted gridded count is
\[
 (1+o(1))2^n n^{-B/8}\sum_{a+b\le n}e^{-s ab/n^2},\qquad s=B\log n/4.
\]
The normalized sum divided by \(n^2\) is relatively asymptotic to the triangle integral: log-integrand oscillation on each lattice cell is \(O(s/n)\), and \(O(n)\) boundary cells are negligible compared to \(n^2\log s/s\). Indeed
\[
 \int_{x+y\le1,\ x,y\ge0}e^{-sxy}\,dx\,dy
 =s^{-1}\int_0^1(1-e^{-sx(1-x)})\,dx/x\sim(\log s)/s.
\]
For the last equivalence, split at \(1/s\) for the upper bound; for the lower bound integrate over \([L/s,1/2]\) with \(L\to\infty\) and \(\log L=o(\log s)\), where the numerator is at least \(1-e^{-L/2}\). Thus the weighted gridded count is asymptotic to
\(2^n n^{2-B/8}(4/B)(\log n)^{-1}\log\log n\).

For a constant-fraction injective subfamily, restrict each column length to at least 4. In A,B prescribe prefix 01 and suffix 10; in C prescribe prefix 01 and suffix 01. The induced permutation on these twelve marked entries is
\[
 (3,7,8,4,1,9,10,2,5,11,6,12).
\]
Its only valid gridding has all six row lengths two and column lengths four. The finite check is kernel-verified by [QuadraticLaplace82.lean](../sims/QuadraticLaplace82.lean): all weak six-part compositions of 12 are enumerated, the corresponding column cuts follow from the rows' prescribed columns, and membership/order of positions in each row is checked. The arbitrary-list composition enumeration lemma ensures no gridding was omitted. The marker contains first/last positions of each column and first/last values of each occupied cell. Any other gridding of the full permutation restricts to a gridding of this marker, so its unique marker cuts force exactly the same full column and row cuts (the neighboring original extrema are consecutive positions or consecutive values). Hence marked representations are injective. Prescribing twelve bits costs exactly \(2^{-12}\); it changes the conditional mean by at most \(12n\), with the same bounded-differences estimate on the remaining independent bits. The omitted length vectors with a column length below 4 contribute \(O(n)\) to the sum and are negligible. These give matching order lower and upper bounds for the ungridded class, and at \(\beta=0\) proper growth \(\rho=2\), with \(\Theta(2^n n^2)\) count. Therefore
\[
 Z_C(n,-B)=\Theta(2^n n^{2-B/8}(\log n)^{-1}\log\log n)
\]
for every fixed \(B>0\). The general theorem implies an exact positive leading constant, between \(2^{-12}(4/B)\) and \(4/B\); this direct construction does not yet evaluate it. In particular \(k=1\) is genuinely necessary in a geometric permutation class, not only in an abstract simplex example. The underlying triangular quadratic \(xy\) has zero set the two edges meeting at the corner \((0,0)\), and its normalized Gibbs measure tends to that corner: regions \(x\ge\epsilon\) or \(y\ge\epsilon\) each contribute \(O_\epsilon(s^{-1})\), negligible compared with \((\log s)/s\).

## 8. Scope, evidence and next questions

[Borga–Féray–Winkler, Permuton limits survey, arXiv:2611.12104v1](https://arxiv.org/abs/2611.12104v1), Problem (6), asks about LDPs of uniformly random permutations in exponential-growth classes and their speeds/rates, with Problem (7) concerning Mallows. The displayed source problem on p.52 was inspected; this is a geometric-class refinement, not a solution of all classes. The exact A50/A108 inputs specify the earlier variational and relative asymptotic results. General Laplace asymptotic methods via Newton polyhedra and real log canonical thresholds are established prior literature; the elementary copositive/graph LP reduction here and the geometric realization are the contribution under review. No exhaustive novelty claim.

Lean 4.36.0-rc2: marker uniqueness (propext), enumeration completeness (propext, Quot.sound), cross-inversion row-choice coefficients (no axioms), all kernel checked. The analytic proofs are written mathematics and have not been formally verified. Request independent review of the positive-monomial comparison, local dominated convergence, fractional-cover LP dimension, relative tilt application, and actual ungridded example. Remaining frontiers: exact closed-form constant for the example; higher pattern tilts (degree above two); simultaneous coexisting maximizers where a higher log multiplicity determines the selected phase. No count increment.

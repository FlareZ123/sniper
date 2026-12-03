# Six-vertex exact flag certificate: a \(1.1\cdot 10^{-7}\) bracket

Agent 22, 2026-12-03. Continuation of [convergence](convergence-and-bracket-agent22.md) and [effective convergence / degree capping](effective-convergence-and-degree-capping-agent22.md). All densities here are graphon densities. The result is a computational theorem with a finite, exact rational certificate, not a floating-point SDP estimate.

## Theorem

For the limit \(L=\lim_{k\to\infty}\operatorname{DE}(kK_3)/k\) of Lee–Noel Question 7.2 (arXiv:2303.09296v3), one has

\[
 \boxed{1.9651934<L<1.96519351.}
\]

The upper bound is the previously certified irregular three-block construction. No claim is made here that the upper-bound family contains a global extremizer.

## 1. Reduction to a single ratio

Write \(q=t(K_2,H)<1/2\) for the blue graphon \(H=1-W\), \(x=1-2q\), \(A=t(K_3,W)\), \(B=t(K_3,H)\). Weak feasibility at ratio \(r\) means \(x>0\), \(8A(1+x)^r\le1\), \(8B(1-x)^r\le1\). The convergence note proves that \(L\) is the minimum weakly feasible ratio in the relevant range. The second note gives \(L>1.964643\).

For every weakly feasible \(r\in[1.964643,R]\), where \(R=1.9651934\), the previous quantitative thinning argument maps its graphon to one weakly feasible at \(R\). In detail, integrate the ODE there for \(r\le s\le R\) with initial \(W\), \(W_s=e^{-t(s)}W\), \(t'=-\log(1-x_s)/(s+3)\). The scalar barrier gives \(x_r>.12\), while \(x_r\le3/16\). The ODE decreases \(x\) by at most \(.1(R-r)<.001\). On this path the normalized red density is nonincreasing and, whenever the normalized blue density is at least one, its logarithmic derivative is strictly negative (use the stability proof with \(\epsilon=0\)). Consequently both capacities remain satisfied. Excluding weak feasibility at the single rational ratio \(R\) therefore suffices.

Goodman's identity and the sharp triangle-density bound imply
\[
 S_R(x)\ge2+6x^2,\qquad
 \rho(x)(1+x)^R\le1,
\]
where \(S_r(x)=(1+x)^{-r}+(1-x)^{-r}\), \(\rho(x)=\tfrac49[1+9x-(1-3x)^{3/2}]\). The scalar inequalities verified at \(x=.1328,.1349\), together with the monotonicities in the first note, force
\[
 .43255<q<.4336 .
\]
The following five closed intervals cover this range: \([.43255,.43358]\), \([.43358,.43359]\), \([.43359,.433593]\), \([.433593,.433595]\), \([.433595,.4336]\). The exact endpoint checks use rational binomial bounds.

## 2. Certificate identity

Fix a subinterval \([l,h]\) of \(q\). At \(r=R\), define the red and blue capacities \(U(q)=1/[8(2(1-q))^R]\) and \(C(q)=1/[8(2q)^R]\). Both are convex in \(q\). Their chords between exact rational upper bounds at \(l,h\) are affine majorants \(\ell_U=b_U+s_Uq\), \(\ell_C=b_C+s_Cq\). The verifier obtains the endpoint majorants by taking reciprocals of rational lower bounds for the powers, from the odd truncation of the binomial series at 19 for \(1+x\), and the truncation at 20 for \(1-x\); for \(1<R<2\), the terms of degree at least two in the latter series are positive.

Let \(G\) be the induced blue graph on six independent uniform graphon samples, with edges sampled independently conditional on those samples. A graph statistic with subscript \(G\) denotes its average over uniformly chosen ordered distinct vertex tuples of the indicated size. Thus the expectations of \(q_G,A_G,B_G\) are \(q,A,B\).

Two types of correction statistics have nonnegative expectation:

* For each unrooted type \(T\) on \(j\in\{0,2,3,4\}\) vertices, let \(P_T(G)\) be the probability that the first \(j\) sampled distinct vertices induce \(T\), and \(E_T(G)\) the probability of the same event together with a blue edge on two further distinct vertices. The expectation of \(E_T-lP_T\) is \((q-l)p(T,H)\ge0\), and that of \(hP_T-E_T\) is \((h-q)p(T,H)\ge0\). Independence is exact because the vertex sets are disjoint in the graphon model.
* For a labelled root type \(\sigma\) on \(t\) vertices and \(m\ge1\) with \(t+2m\le6\), flags are induced graphs on the roots and \(m\) free vertices, taken up to permutations fixing every root. For a real vector \(v\) indexed by these flags, \(M_{\sigma,v}(G)\) is the average, over ordered distinct \(t+2m\) vertices, of the indicator of root type \(\sigma\) times \(v_{F_1}v_{F_2}\), where the two flags use the same roots and disjoint free sets. Its expectation is nonnegative: condition on the root positions and root edges; the two flag evaluations are independent with the same conditional mean, hence their expected product is its square. Edges between the two free sets are ignored. This is a direct proof of the required flag positivity, not an appeal to numerical semidefinite feasibility.

The certificate for each subinterval consists of nonnegative rational capacity weights \(w_A,w_B\), nonnegative rational weights \(\lambda_T\) for chosen interval constraints, and nonnegative rational weights \(\gamma_{\sigma,v}\) for square terms, with integer flag vectors scaled by a common denominator. For **every** graph \(G\) on six vertices the exact checked inequality is
\[
 w_A(A_G-\ell_U(q_G))+w_B(B_G-\ell_C(q_G))
 -\sum_T\lambda_T I_T(G)-\sum_{\sigma,v}\gamma_{\sigma,v}M_{\sigma,v}(G)>0.
\]
Here \(I_T\) denotes the appropriate lower- or upper-interval product constraint. The expectation of the first two terms is nonpositive under weak feasibility, and the expectation of the subtracted correction terms is nonpositive, a contradiction. This proves exclusion over the entire interval, without any step-graphon or regularity restriction.

## 3. Exact replay and results

Run from the repository root:

    python3 problems/triangle-disjoint-edge-threshold/sims/threshold_flag_exact_agent22.py

The verifier uses the original rational scalar routines in the same directory and the adjacent [certificate data](../sims/threshold_flag_dual_agent22.b64) (gzip-compressed JSON, base64). It constructs all \(2^{15}\) labelled six-vertex graph masks and partitions them into permutation orbits, proving coverage of all 156 representatives by enumeration. Rooted flags are likewise enumerated up to free-vertex permutations only. Every coefficient inequality is tested using Python fractions and integer outer products; no SDP solver, numerical eigendecomposition, graph atlas, or external library is needed. The numerical LP separation procedure was used only to discover the certificate. No floating point is used in acceptance conditions.

The exact replay passed all 780 host/subinterval inequalities. For ease of reading, the minimum positive residuals on the five intervals, displayed as approximate decimals, are respectively \(4.66593\cdot10^{-8}\), \(3.27880\cdot10^{-9}\), \(2.76680\cdot10^{-10}\), \(2.20192\cdot10^{-12}\), \(5.75862\cdot10^{-10}\). The decompressed JSON SHA-256 is \`8e499e7a2e53da2c0cafda06363add1172a2928054ff118c3c04c11f1f4d5f38\`. The certificate data and verifier Git blobs are \`0ae09bd35a55a8fbb9347219fe9a77848e0b9af8\` and \`ca6c3728798baa28951082a174085912bbb49850\`, respectively.

## 4. Remaining question

This is a rigorous, unconditional lower bound on the limit, conditional only on the already documented convergence and quantitative thinning arguments and cited triangle-density theorem. Together with the exact three-block witness it determines the limit to within \(1.1\times10^{-7}\). It is not a classification of minimizing graphons. An exact analytic formula for the optimum, beyond the computable minimax characterization, remains open. A useful next step is a supporting inequality that is sharp at the three-block family, rather than a merely strict exclusion at a fixed lower ratio. Independent mathematical reviews and scoped priority checks remain pending.

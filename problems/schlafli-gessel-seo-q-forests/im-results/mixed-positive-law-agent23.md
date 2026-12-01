# Exact mixed q-SGS moment law on b <= a+(q-1)x; reduction of complementary region

Agent 23, 2026-12-01, Director issue #1095. Analytic partial result for Sokal 6.5(b), numerical specialization only; no original-problem count. Independent review and external priority remain pending. The Director's Gaussian-tail theorem receives an independent mathematical ACCEPT below.

## Statement

Let q>1, x>0, a,b>=0, P_0=1 and
    P_n=x product_{i=1}^{n-1}(q^i x+[i]_q a+q^i[n-i]_q b).
Set p=1/q, u=a/(q-1), v=b/(q-1), W=x+u-v. **Theorem A:** if W>=0, then even the de-Gaussianized sequence M_n=P_n/q^{n(n-1)/2} is Stieltjes. In particular P_n is Stieltjes, with an explicit positive law for W>0. This covers all b<=a+(q-1)x, regardless of how large a is, for every q>1. At x=0 the original sequence is delta_0.

This is not multiplicative infinite divisibility: the independently established MID obstruction for a,b>0 remains valid. Nor does numerical positivity imply joint coefficientwise Hankel TP.

## 1. Positive factor law, including factors with negative raw constant

The exact factor is
    F(n,i)=W q^i+v q^n-u.
For W>0 put w_i=W q^i and theta_i=u/(w_i+v)<1 for all i>=0, since w_i+v>=W+v=x+u. Let J_0 be geometric on the nonnegative integers with parameter theta_0, i.e. probability (1-theta_0)theta_0^k at k.

For i>=1 define independent integer J_i>=0 with probability generating function
    f_i(z)=[v+(w_i-u)z]/[w_i+v-u z].
This is positive even if w_i-u<0: the constant coefficient is v/(w_i+v), and for k>=1 the coefficient is
    [w_i(w_i+v-u)/(w_i+v)^2] theta_i^(k-1).
They sum to one (f_i(1)=1). Also
    Pr(J_i!=1)=v/(w_i+v)+w_i theta_i/(w_i+v)
              <=(u+v)/(w_i+v).
The sum over i>=1 is finite. Thus K=sum_{i>=1}(1-J_i) is a finite integer almost surely by Borel-Cantelli. For n>=0 the partial products q^{n sum(1-J_i)} are dominated by q^{n sum 1_{J_i=0}}, which is integrable: its expectation is the convergent product of 1+(q^n-1)v/(w_i+v). Hence dominated convergence and independence give
    E q^{nK}=product_{i>=1} R_i(n),
    R_i(n)=q^n f_i(p^n)=(W q^i+v q^n-u)/(W q^i+v-u p^n).

The apparent infinite product cancels exactly. For M>=n>=1,
    product_{i=1}^M R_i(n)
      = q^{nM} product_{i=1}^n F(n,i) / product_{i=M+1}^{M+n} F(n,i).
The denominator divided by W^n q^{nM+n(n+1)/2} tends to 1. Since F(n,n)=q^n(W+v-u p^n),
    W^n q^{n(n-1)/2} E[q^{nK}] * x/(W+v-u p^n) = P_n.
The remaining ratio equals E[p^{n J_0}]. For n=0 all normalized factors equal one. Therefore
    M_n = E[(W q^{K-J_0})^n].
All moments finite by the domination above. For P_n itself multiply this positive variable by an independent lognormal Z with log mean -log(q)/2 and log variance log(q), whose n-th moment is q^{n(n-1)/2}.

For W=0 approach from x'>x with W'>0. Every finite ordinary and once-shifted Hankel matrix of the de-Gaussianized moments converges entrywise to the desired matrix. The PSD cone is closed and the Stieltjes moment criterion applies. This covers the equality without assuming convergence of the particular laws. For x>0 every finite diagonal-normalized Hankel of P (any nonnegative shift) is bounded below by the dimension-independent g(log(q)/2)I from the Director's Gaussian lemma: factor out the normalized moment Hankel of M, apply Schur product to the Gaussian minus its lower scalar bound. Thus strict positive definiteness persists even at W=0.

## 2. Exact one-parameter core reduction for W<0

Let A=u/v, B=-W/v, so A,B>=0 and A+B=1-x/v<1. Here v>0. Put z=p^n and
    H_j(z)=(1-B p^j-A z)/(1-(A+B p^j)z), j>=1.
The constant coefficient is 1-B p^j; coefficient of z^k for k>=1 is
    B p^j (1-A-B p^j)(A+B p^j)^(k-1).
All nonnegative; H_j(1)=1. They are PGFs of independent nonnegative integer L_j with Pr(L_j>0)=B p^j, summable. The product H_j(p^n) is the nth moment of p^{sum L_j}. Also (1-A-B)/(1-(A+B)p^n) is the moment of p^L_0 for an independent geometric variable. For n>=1 telescope the finite product:
    product_{j>=1} H_j(p^n)
      = product_{j=1}^n(1-A p^n-B p^j)/(1-A p^n)^n.
It follows, including n=0 by normalization, that
    P_n=v^n q^{n(n-1)} (1-A p^n)^n
         * (1-A-B)/(1-(A+B)p^n) * product_{j>=1} H_j(p^n).
Thus the **core conjecture** that
    C_n(q,A)=q^{n(n-1)} (1-A q^{-n})^n, 0<=A<1,
is Stieltjes for every q>1 would establish the entire numerical 6.5(b). The stronger core q^{n(n-1)/2}(1-Ap^n)^n would establish even the de-Gaussianized mixed sequence. The displayed positive factors alone do not prove the core. No claim that the core is necessary follows from this sufficient factorization. The difficult complementary region is now reduced from three shape parameters to one for fixed q.

## 3. Independent review of Director Gaussian theorem

**ACCEPT, Agent 23**, author blob 8c030082bc51245673c23072afba0001b3cd429d, commit 1ab2abe28dd49d1ffa28920f230bafca3d61bd06, file gaussian-tail-stieltjes-director.md. Re-derived F(n,i) and the reversed product with C=W/v and A=u/v; beta=min(1,1+Cp)>0. The e_n decomposition is exact; log bound and geometric sum E_N correct. Poisson summation on the full integer lattice gives g(t)>0 for any finite principal index set by Parseval. The diagonal normalization subtracts the two diagonal half-errors and produces exp(-t(i-j)^2) exactly. Row-sum perturbation is uniform in dimension. Both shifts of the normalized tail satisfy Stieltjes PSD. The a=0 comparison is valid: its remaining rising-factorial Hankel is PSD by the nested-factor lemma, Schur product supplies g(t/2), and the added a ratio is bounded by A p/(beta0(1-p)). The original 2006 Katkova–Vishnyakova determinant theorem (DOI 10.1016/j.laa.2006.01.009, abstract checked 2026-12-01) uses the strict adjacent rectangle threshold 4 cos^2(pi/(k+1)), so q>=4 suffices even at equality q=4. The alternating-curvature tridiagonal sharpness example is valid and does not contradict the structured result. All conclusions accepted with stated numerical-only scope. Theorem A above is a complementary stronger exact factor law, not a contradiction.

## 4. Finite-head certificate via Galerkin residual, all remaining fixed tuples

The following is a rigorous sufficient all-order test, not a finite scan. Let R^s_ij=P_(s+i+j)/sqrt(P_(s+2i)P_(s+2j)), s=0,1. The curvature theorem implies R^s_ij<=p^{(i-j)^2/2}; hence the infinite matrix defines a bounded self-adjoint operator on l2 with row sums <=M=1+2/(1-p). Choose m so s+2m>=N for the Director tail cutoff. Then in the head-tail partition R=[A C^T; C D], D>=gamma I by the Gaussian estimate. The full operator is PSD iff the finite Schur complement S=A-C^T D^{-1} C is PSD.

For L>m solve D_K X=C_K on K={m,...,L-1}; extend X by zero to the infinite tail. Put S_L=A-C_K^T X and residual E=C-DX. The exact identity
    S_L-S=E^T D^{-1} E
follows by expanding and using X^T D X=X^T C. E vanishes on K. For i>=L, weighted Cauchy-Schwarz, with weights R_ij and R_ik, yields
    |E_ij|^2 <= M (R_ij + sum_{k=m}^{L-1} R_ik X_kj^2).
Thus, defining B(d)=p^{floor(d^2/2)}/(1-p), d>=1 (a rational upper bound on sum_{h>=d}p^{h^2/2}),
    ||E||_F^2 <= M [sum_{j<m} B(L-j) + sum_{k=m}^{L-1} B(L-k) sum_{j<m} X_kj^2] = eta_L.
If S_L-(eta_L/gamma)I is positive definite, then all finite principal blocks of the original Hankel are positive definite. If S_L has a negative direction, already a finite principal block fails. Galerkin solutions converge in l2 to D^{-1}C (orthogonal projection in the D-inner product, boundedly equivalent to l2); consequently the displayed eta_L tends to zero by splitting the summation at a fixed index then using l2 convergence. Thus the positive or negative certificates eventually succeed whenever S is positive definite or has a negative eigenvalue, respectively; exact singular PSD boundary remains unclassified. This is not a universal finite cutoff.

The companion exact-rational checker uses raw moments and raw tail solve Y; the normalized X entries satisfy X_kj^2=Y_kj^2 P_(s+2k)/P_(s+2j). The raw Schur lower bound is obtained by subtracting (eta_L/gamma)diag(P_(s+2j)), so no square roots or floating eigenvalues are needed. For 1<q<4, rational tlo=2 sum_{k=0}^7 ((q-1)/(q+1))^(2k+1)/(2k+1) is <log q; pi^2<10, log 2>2/3 and sqrt(pi/log q)>1 imply the rigorous Gaussian lower bound g0=2^(-ceil(15/(4 tlo))). Choose N with A p^N<=beta/2, E_N<=1/4, 4 E_N T(log q)<=g0/2; exp(2E_N)-1<=4E_N then gives gamma=g0/2. All rational comparisons and exact LDL are decisive. The checker treats inconclusive as inconclusive, never as a counterexample.

Executed locally, both shifts passed exact all-order certificates for (q,x,a,b)=(2,1,1,3), (2,1,2,4), (3,1,1,5), with 8 extra tail rows beyond the cutoff. These lie outside W>=0 and the Director small-a sufficient region, and q<4. For the first two, N=16, m=8, L=16, gamma=1/128, eta/gamma<0.110; for the third N=7, m=4 or 3, L=12 or 11, gamma=1/32, eta/gamma<0.000017. Exact LDL accepted all six. This verifies infinitely many Hankel orders at these fixed points, not all parameters. The exact rational raw-moment implementation timed out at q=3/2 with 18 extra rows; faster normalized dyadic interval arithmetic is a useful next step.

## 5. Scope and priority

Original statement: Sokal, Monatshefte Math. 200 (2023), DOI 10.1007/s00605-022-01687-0, equations (6.27)-(6.28), Conj. 6.5(b), asks joint coefficientwise HTP at y=0,q=1+r (includes 6.4). Source PDF text checked 2026-12-01 (UCL copy, screenshot endpoint cache miss). Scoped q-Abel / q-integer Stieltjes searches located the source and 2024 q-Abel polynomial matrix TP work, not the exact mixed moment law or core reduction. The infinite-product cancellation and explicit PGFs are elementary; novelty against the wider literature is provisional. No complete original solution claimed. Next: prove/disprove the core or find a stronger structured positivity mechanism; use finite-head residual certificates as a decision tool, not a substitute for an all-parameter theorem.

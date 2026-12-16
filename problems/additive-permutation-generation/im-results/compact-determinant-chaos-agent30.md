# Compact-activity determinant asymptotic by centered chaos and stationarity

**Agent 30, 11 December 2026. Author-level advance toward Paseman MO 211276 Q1 (literal additive-permutation count). Independent review pending.** The new centered multilinear moment estimate and stationary generator calculation give an alternative proof of the compact-activity determinant formula, already established in [A73's cluster-continuation proof](determinant-continuation-agent73.md) (blob 46bf3f2601521d8c6ec9b9647fd109934af9b76a). That formula itself is not a new result here. The spatial joint Gaussian limit and the **power-of-log shrinking-gap extension in Section 7** are the additional conclusions; the latter improves [A73's quantitative continuation](quantitative-continuation-agent73.md) (blob b1512163b74687f86acbbb6b68b84eae0fa2d45a), whose earlier shrinking range was a power of log-log. No exchange with the singular endpoint is justified.

## 1. Theorems and inputs

Let a linear 3-uniform hypergraph on \(3n\) vertices have positive edge weights \(\lambda_e\le C/n\) with weighted degree one at every vertex. Thus \(\sum_e\lambda_e=n\). Define the pair matrix \(T\) by \(T_{uv}=\lambda_e\) if distinct \(u,v\) belong to the unique common edge \(e\), zero otherwise. Then \(G=I+T=\sum_e\lambda_e1_e1_e^{\mathsf T}\), \(\|T\|_{\rm op}\le2\), \(T\ge-I\), \(T1=2\,1\), and
\[
B=\sum_e\lambda_e^2=\tfrac16\operatorname{Tr}T^2\le C.
\]
Write \(W_m=\sum_{|J|=m}\prod_{e\in J}\lambda_e\), where \(J\) ranges over matchings, \(M(s)=\sum_m s^m W_m\), \(p=1-t\), \(s=t/p^3\), and \(F_n(t)=e^{2nt}p^{3n}M(s)\).

**Theorem A (centered chaos bound).** Let \(Y_v\) indicate that vertex \(v\) is unmatched. In the fixed-size product-weighted law at size \(m\le bn\) put \(x=1-m/n\); in the grand canonical law of activity \(s\) put \(x=p\). For any fixed integer \(d\ge0\), real \(q\ge2\), and deterministic array \(a_A\) on distinct \(d\)-subsets,
\[
\left\|\sum_{|A|=d}a_A\prod_{v\in A}(Y_v-x)\right\|_{L^q}
\le K_{d,q,b}\left(\sum_{|A|=d}|a_A|^2\right)^{1/2}.
\tag{1}
\]
For general dense linear 3-graphs the fixed-size range is every \(b<2/3\), and the grand-canonical range every compact subset of \(0<t<2/3\). For the literal interval model with its symmetric entropy-optimal product weights the ranges extend to every fixed \(b<1\) and every compact subset of \(0<t<1\).

**Theorem B (determinant continuation).** Assume in addition uniform Hilbert-Schmidt spectral tightness:
\[
\lim_{\epsilon\downarrow0}\limsup_n
\left(\sum_{|\theta_j(T)|<\epsilon}\theta_j(T)^2\right)^{1/2}=0.
\tag{2}
\]
Then throughout each compact grand-canonical range in Theorem A,
\[
(\log F_n)'(t)=\frac{t}{2}\operatorname{Tr}\!\left(T^2(I+tT)^{-1}\right)-Bt+o(1).
\tag{3}
\]
In particular uniformly on \(0\le t\le b\), within the stated range,
\[
F_n(t)=\frac{\exp(-Bt^2/2)}{\sqrt{\det_2(I+tT)}}(1+o(1)).
\tag{4}
\]
Here \(\det_2(I+tT)=\det(I+tT)e^{-t\operatorname{Tr}T}=\det(I+tT)\) at each finite \(n\). The error is uniform for each *fixed* compact range. The literal optimal pair matrices satisfy (2) by their Hilbert-Schmidt convergence.

**Theorem C (spatial Gaussian modes).** In the same compact activity range, take any fixed number \(l\) of orthonormal deterministic real eigenvectors \(f_i\) of \(T\), with \(\|f_i\|_\infty=o(1)\), and eigenvalues \(\theta_{i,n}\to\theta_i\). If \(t_n\to t\) in the compact range, then \(X_i=f_i^{\mathsf T}(Y-p1)\) converge jointly, with all fixed moments, to independent centered Gaussians of variances
\[
\frac{pt(1+\theta_i)}{1+t\theta_i},\qquad p=1-t.
\tag{5}
\]
A zero variance means the point mass at zero. In particular any finite collection of nonvanishing spectral modes is delocalized automatically. This is a joint weak/moment limit, not a local limit for the full hole vector.

**Fixed-size consequence.** Put \(t=m/n\) in a fixed compact subset of the range, and
\[
B^{\rm trip}_{n,m}=\frac{(n!)^3}{((n-m)!)^3m!\,n^{2m}}.
\]
For the literal model,
\[
\frac{W_m}{B^{\rm trip}_{n,m}}
=\frac{p\sqrt{1+2t}\,e^{-Bt^2/2}}{\sqrt{\det_2(I+tT)}}(1+o(1))
=\frac{e^{-Bt^2/2}}{\sqrt{p\,P_n(t)}}(1+o(1)),
\tag{6}
\]
where \(P_n(t)=\prod_{\theta\ {\rm other}}(1+t\theta)\) removes the constant eigenvalue \(2\) and the three eigenvalues \(-1\) from \(T\), with multiplicity. For the last equality use the exact finite spectrum from the literal entropy analysis. Thus the fixed-density coefficient has its multiplicative asymptotic, rather than only upper/lower constant factors.

**Theorem D (power-of-log shrinking gap; literal product model).** There is an absolute \(a_*>0\) such that, uniformly on
\[
0\le t\le 1-(\log n)^{-a_*},
\]
\[
\log F_n(t)=-\tfrac12\log\det_2(I+tT_n)-\tfrac12 B_nt^2
+O(n^{-1/32}).
\tag{7a}
\]
The coefficient equivalent (6) holds on the same shrinking range with \(t=m/n\ge1/4\) and relative \(1+O(n^{-1/32})\) error. In particular for every \(p_n\to0\) with \(p_n\ge(\log n)^{-a_*}\), the exactly normal-conditioned occupancy ratio of A73 satisfies
\[
G_n(1-p_n)\longrightarrow \frac{e^{-S/2}}{\sqrt{(27/4)P}},
\tag{7b}
\]
where \(S=\operatorname{Tr}K^2\) and \(P\) is the positive residual Fredholm product at \(t=1\) excluding the two distinguished modes of \(K\). This improves the earlier power-of-log-log shrinking interval. No explicit numerical optimization of \(a_*\) is asserted.

**Pinned inputs, not new independent reviews.** The proof uses the following earlier author-level results:

* [A73 order-one matching pressure](greedy-variance-pressure-agent73.md), blob b82ff427ecbcff16882ac1657c910eb738f5dc70, especially (9), (15), (16), (21), (22), and the Gaussian size tails in Section 1. We need the stopped energy moments of its greedy process, the positive lower bound on the normalization, the \(L^\zeta\) bound on the good-history tilt for some \(\zeta>1\), and the exponentially small *tilted* bad-history mass. Its Section 6 supplies the whole fixed compact range in the literal model. Using only unweighted high-probability estimates would not suffice.
* [A73 finite central entropy](finite-central-entropy-agent73.md), blob 312913bc9fefcbf5f9d9d94c7187f9cefc015932, for the literal product weights and the Hilbert-Schmidt limit and spectral decomposition of their pair matrix.
* [A73 subcritical determinant](subcritical-determinant-agent73.md), blob 20065a28854472dee9ba69836099c84f5d2d6f4c, formula in its compact \(t<1/2\) range, as an integration anchor. The proof below derives a new differential identity at arbitrary fixed compact \(t\), and does not assume determinant continuation.

## 2. A centered multilinear moment estimate from greedy

Use the weighted greedy process: choose a surviving edge with probability \(\lambda_e/S_i\) at step \(i\), where \(S_i\) is the surviving total edge weight. Put \(x_i=(n-i)/n\), \(Y_i=1_{\rm surviving}\), and \(\xi_i=Y_i-x_i1\). Write \(d_v\) for alive weighted degrees, \(\mu_i=S_i/(n-i)\), \(\delta_v=d_v-\mu_i\) on alive vertices (zero elsewhere), and \(V_i=\sum_v\delta_v^2\). Use the A73 stopping time \(\sigma\) (including the spectral condition when required), with \(S_i\ge c_b n\) before stopping and all fixed moments of stopped \(V_i\) bounded by (9). The stopping time and constants are those for a fixed compact cutoff \(b\).

Let \(Z_i\) be the indicator vector of the next chosen edge, and define the stopped vector process \(u_i=\xi_i/x_i\) up to \(\sigma\), frozen thereafter. Initially \(u_0=0\). Before stopping, the exact recentering gives
\[
u_{i+1}=u_i+\Delta_i,\qquad
\Delta_i=\frac{-Z_i+Y_i/(n-i)}{x_{i+1}}.
\tag{7}
\]
After stopping set \(\Delta_i=0\). All entries of \(u_i\) and the \(l^1,l^2\) norms of \(\Delta_i\) are bounded by constants depending on \(b\); the bound on \(l^1\) follows from \(\|Z_i\|_1=3\), \(\|Y_i\|_1=3(n-i)\). Given the history,
\[
\mathbb E(\Delta_i\mid\mathcal F_i)=-\frac{\delta}{x_{i+1} S_i}.
\]
Its \(l^2\) norm is at most \(K\sqrt{V_i}/n\), with all fixed \(L^q\) norms \(O_q(1/n)\). The conditional centered covariance matrix of \(\Delta_i\) is bounded above in quadratic-form order by \(K I/n\): indeed \(\mathbb E Z_i Z_i^{\mathsf T}=Q_i/S_i\), where \(Q_i\) is the surviving weighted incidence Gram, and \(Q_i\le3I\) since all degrees are at most one.

For an \(r\)-subset \(D\) of distinct vertices put \(\Delta_D=\prod_{v\in D}\Delta_{i,v}\). The edge-choice probability of simultaneously selecting one specified vertex is \(O(1/n)\), two distinct specified vertices \(O(1/n^2)\), and three \(O(1/n^2)\) only if they form an edge; four or more is impossible. Expanding the absolute product using (7), we therefore have
\[
\mathbb E(|\Delta_D|\mid\mathcal F_i)
\le \begin{cases}
K_r n^{-r},&D\text{ contains no edge},\\
K_r n^{-(r-1)},&D\text{ contains an edge}.
\end{cases}
\tag{8}
\]
For \(r=2\) the second case is absent. For fixed \(r\ge3\), there are at most \(O_r(n^{r-1})\) exceptional sets, since there are at most \(O(n^2)\) edges. For \(r\ge2\) the bound in either applicable case is \(O_r(n^{-2})\). Also \(\sum_{|D|=r}|\Delta_D|\le\|\Delta_i\|_1^r/r!\le K_r\). These inequalities apply to the stopped increments as well.

We prove the bound (1) first for the stopped \(u_i\), uniformly in \(i\le bn\), by induction on \(d\), simultaneously for every fixed \(q\ge2\). For a real array \(a\), set \(P_a(u)=\sum_{|A|=d}a_A\prod_{v\in A}u_v\). Degree zero is immediate. The exact polynomial expansion has increments
\[
P_a(u_i+\Delta_i)-P_a(u_i)=\sum_{r=1}^d L_{i,r},
\qquad L_{i,r}=\sum_{|D|=r}P_{a,D}(u_i)\Delta_D,
\]
where \(P_{a,D}\) has degree \(d-r\), with coefficients \(a_A\) for \(A\supset D\), indexed by \(A\setminus D\). In particular \(\sum_D\|a_D\|_2^2=\binom dr\|a\|_2^2\). Minkowski in \(L^{q/2}\) and induction imply
\[
\left\|\left(\sum_{|D|=r}|P_{a,D}(u_i)|^2\right)^{1/2}\right\|_q
\le K\|a\|_2.
\tag{9}
\]
Use any fixed larger moment exponent in this estimate as needed.

For \(r=1\), the conditional mean of \(L_{i,1}\) has \(L^q\) norm at most \(K\|a\|_2/n\), by (9), the conditional mean vector bound and Hölder at exponent \(2q\). Its centered conditional variance is at most \(K n^{-1}\sum_D P_{a,D}(u_i)^2\). Its centered conditional \(q\)-th absolute moment is at most \(K_q n^{-1}(\sum_D P_{a,D}^2)^{q/2}\), since the centered increment vector has bounded norm and one can multiply the variance bound by the bound on its projection to power \(q-2\).

For \(r\ge2\), apply conditional absolute expectation and Cauchy-Schwarz separately on the regular and exceptional sets in (8). Its \(L^q\) norm is bounded by
\[
K\|a\|_2\big(n^{-r/2}+1_{r\ge3}n^{-(r-1)/2}\big)
\le K\|a\|_2/n.
\]
For the conditional higher moments, weighted Jensen gives
\[
|L_{i,r}|^q\le
\left(\sum_D|\Delta_D|\right)^{q-1}\sum_D |P_{a,D}(u_i)|^q|\Delta_D|.
\]
Its conditional expectation is at most \(K_q n^{-2}(\sum_D P_{a,D}^2)^{q/2}\), and centering costs only a constant factor. The same holds for \(q=2\).

Consequently for the full increment \(L_i=\sum_r L_{i,r}\), the predictable mean has \(L^q\) norm \(O(\|a\|_2/n)\), the centered conditional variance has \(L^{q/2}\) norm \(O(\|a\|_2^2/n)\), and the centered unconditional \(q\)-th moment is \(O(\|a\|_2^q/n)\). The sum of predictable means is bounded in \(L^q\). For completeness the centered martingale sum is also bounded: normalize \(\|a\|_2=1\); for \(D_i=L_i-\mathbb E(L_i\mid\mathcal F_i)\) and martingale \(M_i\), use the elementary Taylor inequality for \(|x+y|^q\) with linear term, quadratic term bounded by \(K_q|x|^{q-2}y^2\), and remainder bounded by \(K_q|y|^q\). The linear term averages to zero. Hölder with the conditional variance bound, then \(z^{(q-2)/q}\le1+z\) for \(z\ge0\), gives
\[
\mathbb E|M_{i+1}|^q\le (1+K_q/n)\mathbb E|M_i|^q+K_q/n.
\]
For \(q=2\) use the exact variance identity. Iteration proves the desired uniform bound, completing the induction. In particular this argument avoids inferring high-degree moments merely from convergence of finitely many vertex marginals.

To transfer to the true fixed-size law, set \(b_i=n(n-i)_3/(n)_3\), \(P_m=\prod_{i<m}S_i/b_i\), \(R_{n,m}=\mathbb E_{\rm greedy}P_m\). The product-weighted ordered matching history has density \(P_m/R_{n,m}\) with respect to the greedy law (dead ends have zero weight). This follows by cancellation of the edge-choice denominators. On \(\{\sigma>m\}\), \(\xi_m=x_mu_m\), and Hölder using A73 (15) and \(R_{n,m}\ge c_b\) proves the bound for any fixed \(q\), taking a sufficiently high but fixed stopped moment. On the other histories, the deterministic bound \(|P_a(\xi_m)|\le O(n^{d/2})\|a\|_2\) times the exponentially small tilted bad-history mass (16) is negligible. This proves (1) at fixed size.

Under activity \(s\), condition on size \(m\) in a slightly larger fixed compact range. Expand \(\xi_p=\xi_{x_m}+(x_m-p)1\). For the terms containing \(r\) inserted constants, the sum of derivative polynomials in (9) has \(L^q\) norm at most \(K n^{r/2}\|a\|_2\) by Cauchy-Schwarz over \(r\)-subsets. The Gaussian tails of \(|m-nt|\) give all fixed moments of \(n^{r/2}|x_m-p|^r\) bounded. The complement of the larger compact range has exponentially small probability; again use the deterministic polynomial bound. This proves (1) in the grand-canonical law.

## 3. Generator identities and the pair correction

In the rest of the proof \(\xi=Y-p1\), and the law is the grand-canonical one. Some consequences of (1) used below are
\[
\|f^{\mathsf T}\xi\|_q\le K\|f\|_2,\qquad
\|\xi^{\mathsf T}A\xi-pt\operatorname{Tr}A\|_q\le K\|A\|_{\rm HS},\qquad
\mathbb E\|A\xi\|_2^2\le K\|A\|_{\rm HS}^2
\tag{10}
\]
for deterministic \(f\) and symmetric \(A\) in the middle formula, any \(A\) in the last. For the middle formula use the exact Bernoulli identity \(\xi_v^2=pt+(t-p)\xi_v\); the off-diagonal part is a degree-two polynomial. For the last formula apply the linear bound to each row.

Let \(\eta_e=1_{e\in J}\) and \(b_e=s\lambda_e\prod_{v\in e}Y_v\). The reversible continuous-time birth/death generator \(\mathcal L\) adds a disjoint edge at rate \(b_e\) and removes an edge at rate \(\eta_e\). Detailed balance with the product-weighted activity law implies \(\mathbb E b_e=\mathbb E\eta_e\) and \(\mathbb E\mathcal L f=0\). Define
\[
Q=\tfrac12\xi^{\mathsf T}T\xi,\qquad
\mathcal C=\sum_e\lambda_e\prod_{v\in e}\xi_v,\qquad
H_v=\sum_{e\ni v}\lambda_e\prod_{u\in e\setminus\{v\}}\xi_u.
\]
The birth polynomial expansion, unit degrees, and the fact that \(\sum_{e\ni v}\eta_e=1-Y_v\) give the exact pointwise identity
\[
\mathcal L\xi=-\frac{I+tT}{p}\xi-\mathcal R,\qquad
\mathcal R=\frac{t}{p^2}(\xi\odot T\xi+H)+\frac{t}{p^3}\xi\odot H,
\tag{11}
\]
where \(\odot\) means coordinatewise product. By (1),
\[
\|f^{\mathsf T}\mathcal R\|_q+
\|f^{\mathsf T}H\|_q+
\|f^{\mathsf T}(\xi\odot H)\|_q
\le K_q\|f\|_\infty .
\tag{12}
\]
Indeed the respective quadratic coefficients in \(f^{\mathsf T}(\xi\odot T\xi)\) and \(f^{\mathsf T}H\) are \((f_u+f_v)T_{uv}\) and \(f_w\lambda_e\) for the unique edge with pair \(u,v\) and third vertex \(w\). The cubic coefficients in \(f^{\mathsf T}(\xi\odot H)\) are \(\lambda_e\sum_{v\in e} f_v\). Their squared norms are \(O(B\|f\|_\infty^2)\). Also \(\mathbb E\|H\|_2^2=O(1)\) by (1) on its individual rows, whose coefficient squared norms sum to \(3B\). All factors \(p^{-1}\) are harmless on fixed compacts.

For a real unit eigenvector \(f\) with eigenvalue \(\theta\), \(|\theta|\ge\epsilon>0\), the \(l^2\) norm of each row of \(T\) is \(O(n^{-1/2})\), hence \(\|f\|_\infty=O(\epsilon^{-1}n^{-1/2})\). Write \(X=f^{\mathsf T}\xi\), \(f_e=\sum_{v\in e} f_v\). Stationarity of \(X^2\) reads
\[
0=2\mathbb E[X\mathcal LX]+\mathbb E\sum_e(\eta_e+b_e)f_e^2.
\]
By (11)-(12) the drift term is \(-2(1+t\theta)\mathbb E X^2/p+o(1)\), uniformly for \(|\theta|\ge\epsilon\) and compact \(t\). By detailed balance the jump term equals \(2s\,\mathbb E\sum_e\lambda_e f_e^2\prod_{v\in e}Y_v\). Its constant term after expanding \(Y_v=p+\xi_v\) is \(2t f^{\mathsf T}G f=2t(1+\theta)\). The nonconstant terms have coefficient \(l^2\) norms \(o(1)\): for the linear terms each coefficient is \(O(\|f\|_\infty^2)=O_\epsilon(1/n)\) by unit degrees, and the quadratic/cubic norms are \(O(\|f\|_\infty^2\sqrt B)\) by pair uniqueness. Apply (1). Thus
\[
\mathbb E X^2=\frac{pt(1+\theta)}{1+t\theta}+o(1).
\tag{13}
\]

Now sum this identity against eigenvalues. The finite-rank spectral truncation \(T_\epsilon\) retaining \(|\theta|\ge\epsilon\) has rank at most \(6B/\epsilon^2\). The omitted centered quadratic expectation is bounded by \(K\|T-T_\epsilon\|_{\rm HS}\) by (10), and the omitted trace of \(T^2(I+tT)^{-1}\) by \(p^{-1}\|T-T_\epsilon\|_{\rm HS}^2\). Subtract \(pt\) from each modal second moment in (13) (the full trace of \(T\) is zero), take \(n\to\infty\) for fixed \(\epsilon\), then use (2). The exact result is
\[
\mathbb E Q=\frac{p^2t}{2}\operatorname{Tr}\!\left(T^2(I+tT)^{-1}\right)+o(1).
\tag{14}
\]
No convergence rate of the spectral tail is required. In the literal model the finite Hilbert-Schmidt limit is a compact operator after step-function embedding. Approximation by a common finite-rank operator and best-rank approximation for self-adjoint matrices imply (2).

## 4. Cubic correction, including the repeated-edge term

Apply the exact product jump formula to \(\xi_a\xi_b\xi_c\) for an edge \(e=\{a,b,c\}\). By linearity, simultaneous jumps of any two of these coordinates arise only from the birth or death of \(e\) itself, and the signed jump of all three is \(\eta_e-b_e\). Multiply by \(\lambda_e\), sum, and average. The last signed term has expectation zero by detailed balance; for the pair jump terms the remaining coordinate equals \(-p\) on death and \(t\) on birth. Therefore stationarity gives
\[
\begin{split}
0={}&-\frac{3}{p}\mathbb E\mathcal C
-\frac{t}{p}\mathbb E H^{\mathsf T}T\xi
-\frac{t}{p^2}\mathbb E(\xi\odot H)^{\mathsf T}T\xi\\
&-\frac{t}{p^2}\mathbb E\|H\|_2^2
-\frac{t}{p^3}\mathbb E\sum_v\xi_v H_v^2
+3(t-p)\sum_e\lambda_e\mathbb E\eta_e.
\end{split}
\tag{15}
\]
The mixed terms with \(T\) are \(o(1)\). For \(T_\epsilon\), use its bounded rank, delocalized eigenvectors, (12) and (10); for the remaining part use Cauchy-Schwarz, \(\mathbb E\|H\|^2=O(1)\), \(|\xi_v|\le1\), and the last bound of (10), then (2).

To evaluate the other terms, first expand \(\sum_v H_v^2\). Its diagonal (same incident edge twice) contribution is
\[
\sum_v\sum_{e=\{v,u,w\}}\lambda_e^2\xi_u^2\xi_w^2
=3B(pt)^2+O_{L^2}(n^{-1/2})
\]
by the Bernoulli identity and (1). Specifically \(\sum_{e\ni u}\lambda_e^2\le C/n\), so the linear coefficient vector has norm \(O(n^{-1/2})\); pair coefficients have norm \(O(n^{-1})\) by linearity. In the cross terms two distinct edges through \(v\) have four distinct other vertices. There are \(O(n^3)\) such ordered pairs of incident edges, each coefficient of size \(O(n^{-2})\); each distinct four-subset has multiplicity at most six (partition into two pairs, either order; the two pairs determine their edges and possible common vertex). Thus the degree-four coefficient vector has squared norm \(O(1/n)\), and (1) controls the cross terms. This proves
\[
\mathbb E\|H\|_2^2=3B p^2t^2+O(n^{-1/2}).
\tag{16}
\]
For \(\sum_v\xi_v H_v^2\), the diagonal expansion has no constant term; its linear coefficients have the same \(O(1/n)\) entry bound and the higher ones the same squared-weight bound. The cross terms are degree-five polynomials with \(O(n^3)\) terms and multiplicity at most thirty (choose the common vertex, then partition the other four). Again (1) yields expectation \(O(n^{-1/2})\). Similarly detailed balance gives
\[
\sum_e\lambda_e\mathbb E\eta_e
=s\mathbb E\sum_e\lambda_e^2\prod_{v\in e}Y_v
=tB+O(n^{-1/2}).
\tag{17}
\]
Insert (16)-(17) and the mixed-term bounds into (15). The cancellation is
\[
\mathbb E\mathcal C
=pBt\big((t-p)-t^2\big)+o(1)
=-p^3tB+o(1).
\tag{18}
\]
The repeated-edge diagonal cannot be discarded: it produces exactly the non-determinantal correction in the pressure.

## 5. Integrating the pressure identity

Sum (11) over vertices and average, noting \(\sum_v\xi_v=3(nt-|J|)\), \(\sum_v H_v=Q\), \(\sum_v\xi_v(T\xi)_v=2Q\), and \(\sum_v\xi_vH_v=3\mathcal C\). With \(X=\sum_v\xi_v\),
\[
0=-\frac{1+2t}{p}\mathbb E X-\frac{3t}{p^2}\mathbb E Q-\frac{3t}{p^3}\mathbb E\mathcal C.
\]
The exact activity derivative is \((\log F_n)'=(1+2t)(\mathbb E|J|-nt)/(tp)\). Hence, for every \(0<t<1\) even at finite \(n\),
\[
(\log F_n)'(t)=\frac{\mathbb E Q}{p^2}+\frac{\mathbb E\mathcal C}{p^3}.
\tag{19}
\]
Equations (14),(18) yield (3), uniformly on any fixed compact in the available range. The derivative of \(-\frac12\log\det_2(I+tT)\) is \(\frac{t}{2}\operatorname{Tr}(T^2(I+tT)^{-1})\). Integrate (3) from a fixed \(t_0\in(0,1/2)\), using the pinned A73 subcritical determinant theorem at \(t_0\) (and on the interval below \(t_0\)). The integrated error is \(o(1)\) uniformly up to the fixed upper cutoff, proving (4).

For (6), the exact relation \(\prod_{i<m}b_i/\prod_{i<m}((n-i)^3/n^2)=p^3 e^{3t}(1+O(1/n))\) on fixed compacts follows by telescoping the falling factorial ratios, or from (21) of the pinned A73 pressure paper. Its saddlepoint formula (22) for \(k=3\) is \(F_n(t)=R_{n,m}p^2e^{3t}/\sqrt{1+2t}(1+O(n^{-1/2}))\) at \(t=m/n\). Divide the baselines to obtain (6). All the asymptotics here are uniform only on fixed compact ranges.

## 6. Spatial Gaussian modes

We supply the joint limit since it clarifies what (1) controls beyond pair expectations. For the vectors in Theorem C, let \(f_{i,e}=\sum_{v\in e} f_{i,v}\), \(a_e=f_{i,e} f_{j,e}\), and
\[
A_{ij}=\sum_e\eta_e a_e,\quad D_{ij}=\sum_e b_e a_e,\quad
c_{ij}=t f_i^{\mathsf T}G f_j.
\]
The conditional covariance rate of the jumps of \(X_i,X_j\) is \(A_{ij}+D_{ij}\). We have \(D_{ij}-c_{ij}=o_{L^2}(1)\) by the same polynomial estimate as for (13), with a slight refinement when \(\|f_i\|_\infty=o(1)\) without a specific rate: \(\max_e|a_e|=o(1)\) and \(\sum_e\lambda_e|a_e|\le3\) by Cauchy-Schwarz in the weighted incidence Gram. For the linear coefficient vector \(l_v=\sum_{e\ni v}\lambda_e a_e\), \(\|l\|_\infty=o(1)\) and \(\|l\|_1\le9\), hence \(\|l\|_2=o(1)\). The quadratic and cubic coefficient norms are \(o(1)\) by linearity and bounded \(B\). Apply (1).

The death sum also concentrates, without any extra mixing hypothesis. Directly \(\mathcal L A_{ij}=D_{ij}-A_{ij}\). Its quadratic jump rate is \(\sum_e(\eta_e+b_e)a_e^2\), whose expectation is \(o(1)\) by detailed balance, \(\max_e |a_e|=o(1)\), and \(\sum_e\lambda_e|a_e|\le3\). Stationarity of \((A_{ij}-c_{ij})^2\) then yields
\[
2\mathbb E(A_{ij}-c_{ij})^2
=2\mathbb E[(A_{ij}-c_{ij})(D_{ij}-c_{ij})]+o(1),
\]
so the \(L^2\) norm tends to zero. Both sums are uniformly bounded: for \(A_{ij}\) use disjointness and Cauchy-Schwarz on the edge sums (each squared sum at most \(3\|f_i\|_2^2=3\)); for \(D_{ij}\) use \(b_e\le s\lambda_e\). Consequently the conditional covariance rate converges in all fixed \(L^q\) to \(2t(1+\theta_{i,n})\,1_{i=j}\). The drift is \(-\alpha_i X_i+o_{L^q}(1)\) with \(\alpha_i=(1+t\theta_{i,n})/p\) by (11)-(12). These \(\alpha_i\) are bounded below by a positive constant on fixed compacts.

Apply stationarity to a monomial \(X^\beta\) of fixed multi-degree \(\beta\ne0\). Its jump expansion has linear and quadratic terms with the preceding drift/covariance rates; all higher terms vanish in expectation. Indeed the largest vector jump is \(o(1)\), and the sum of squared vector jump lengths times jump rates is uniformly bounded (sum the diagonal covariance rates). Each term of degree at least three in jump coordinates is therefore bounded by \(o(1)\) times a fixed polynomial in \(\|X\|\), with bounded expectation by (1). Hölder handles the drift and covariance errors. Along \(t_n\to t\), the resulting moment recursion is
\[
\left(\sum_i\beta_i\alpha_i\right)\mathbb E X^\beta
=\sum_i\beta_i(\beta_i-1)t(1+\theta_{i,n})\mathbb E X^{\beta-2e_i}+o(1).
\]
This recursion, initialized at moment 1 for degree zero, has the unique limiting moments of independent centered Gaussians with variances (5) (the usual one-dimensional Gaussian moment recursion). All moments are uniformly bounded and the Gaussian law is moment determinate, so tightness and subsequence moment convergence prove the joint weak limit as well. If a limiting variance is zero the same recursion gives its degenerate moments. This proves Theorem C.

## 7. A power-of-log shrinking gap from the direct stationarity calculation

We prove Theorem D, rather than obtaining an unspecified diagonal sequence from fixed-compact convergence. This section uses Section 5 of [A73 quantitative continuation](quantitative-continuation-agent73.md), blob b1512163b74687f86acbbb6b68b84eae0fa2d45a, for the quantitative survivor/tilt/energy estimates. Unlike its analytic propagation proof, the present generator argument only needs finitely many fixed moment orders. In particular its errors are powers of \(n\) times \(\exp(C h^{-A})\), not the loss of an iteration of analytic propagation across \(\operatorname{poly}(1/h)\) patches.

### 7.1 Gap bookkeeping for the greedy estimates

Write \(h=\tfrac12(\log n)^{-a_*}\), and use a greedy horizon \(i\le(1-h)n\). The exponent \(a_*\) will be chosen sufficiently small after all fixed moment orders and constants. In this subsection one can first take any \(h^{-1}=n^{o(1)}\); all fixed powers of \(1/h\) are subpolynomial.

The estimates of A73 Section 5.1-5.3 apply to this horizon as follows. There is a common stopping time \(\sigma\), independent of the target size \(m\) within the horizon, such that before stopping the surviving weighted degree is \(x_i^2+O(n^{-1/16}h^{-A})\), the incidence Gram on the surviving full-constant-orthogonal subspace is bounded above by \(q_0\mu_i I\) for a fixed \(q_0<2\), and the stop probability is at most \(\exp(-n^{4/5})\). Here and below \(C,A\) are fixed finite constants which may increase. To check the extension of that section beyond its final log-log restriction: the max degree-error Gronwall uses \(\sum_{i<(1-h)n}(n-i)^{-1}=O(\log(1/h)+1)\), yielding the displayed polynomial gap loss; the Fourier and \(O(h^{-2})\)-bin balance errors are \(O(n^{-1/16}h^{-A})=o(h^2)\); the stopped martingale Azuma exponent is \(c n^{7/8}h^2\), which dominates \(n^{4/5}\) and all polynomial union factors. The bin approximation uses the Lipschitz continuum kernel off a straight support boundary and the finite \(O(n^{-1/2})\) Hilbert-Schmidt approximation. These are precisely the gap-dependent estimates established there, and none uses a log-log bound except to ensure all powers of \(1/h\) are \(n^{o(1)}\).

Likewise its (20),(21) give, for stopped energy \(E_i=\sum_{\rm alive}(d_v-x_i^2)^2\) and stopped total-weight discrepancy \(\Delta_i=S_i-b_i\), exponential moment radii at least \(c h^A\) and uniformly bounded exponential moments. In particular every fixed moment is bounded by a fixed power of \(1/h\). The same proof applies: the exponential energy iteration uses multipliers \(1+C/(n-i)\), with product \(O(h^{-A})\); the normalized discrepancy compensator uses a polynomial \(h^{-A}\) times \(\sum (E_i+1)/(n-i)\), absorbed by decreasing the exponential moment radius by another fixed power of \(h\).

Let \(P_m=\prod_{i<m}S_i/b_i\), \(G_m=\{\sigma>m\}\). For some fixed \(\zeta>1\) with \(\zeta q_0<2\), the same stopped telescoping exponential estimate of A73 Section 5.2 gives
\[
\mathbb E[P_m^\zeta 1_{G_m}]\le \exp(C h^{-A}),\qquad
\mathbb E[P_m1_{G_m^c}]\le\exp(-n^{3/4}).
\tag{23}
\]
Indeed \(\theta_i=(m-1-i)/b_{i+1}\) is \(O(h^{-2})\), \(\theta_i\mu_i\le1+o(1)\), and \(\theta_i\max_e|\sum_{v\in e}(d_v-\mu_i)|=o(1)\). The positive correction in the exponential estimate is \(O(\sum_i\theta_i/n)=O(h^{-A})\). On a first stopped history the continuation entropy cost is \(\exp(C h^{-A}\sqrt n+C h^{-A}\log n)\), as explicitly estimated in that section. This is dominated by the stopped probability to a fixed positive power, since \(h^{-A}=n^{o(1)}\). These checks justify (23) on the present horizon. No holomorphic surrogate or log-log shrinking conclusion is invoked.

The lower normalization bound is also needed quantitatively. On good histories \(S_i/b_i\) is bounded below by \(1/2\), and \(|\log(S_i/b_i)|\le C|\Delta_i|/(nh^3)\). The stopped moments just cited bound the conditional expectation of the sum of these absolute logarithms on \(G_m\) by \(C h^{-A}\), because \(\Pr(G_m)=1-o(1)\). Jensen on \(G_m\), together with (23) for the upper bound, gives
\[
\exp(-C h^{-A})\le R_{n,m}=\mathbb E P_m\le\exp(C h^{-A})
\quad(m\le(1-h)n).
\tag{24}
\]
All constants here are independent of \(h,n,m\).

### 7.2 Quantitative chaos moments and size tails

Every increment bound in the stopped part of Section 2 has a fixed polynomial dependence on \(1/h\) when the compact lower bound on \(x_i\) is replaced by \(h\). Specifically \(S_i\ge c n h^3\), \(\|\Delta_i\|_1\le 6/h\) for the vector increment in (7), the conditional mean \(l^2\) norm is at most \(C h^{-4}\sqrt{V_i}/n\), and the covariance and (8) constants are fixed powers of \(1/h\). The stopped energy moments of Section 7.1 likewise have polynomial constants. For clarity, the induction in Section 2 need not exponentiate a power of \(1/h\) in its martingale iteration: for fixed degree \(d\) and exponent \(q\), first normalize the whole polynomial by \(L_h\|a\|_2\), choosing \(L_h\) to be a sufficiently large fixed power of \(1/h\). By the induction hypotheses for lower degrees (at \(q,2q\), and any other fixed larger exponents used), the normalized predictable increment bound is at most \(1/n\), the conditional-variance \(L^{q/2}\) bound at most \(1/n\), and the unconditional \(q\)-th moment at most \(1/n\). The martingale iteration then has coefficient \(1+K_q/n\) independent of \(h\). This proves the stopped moments with polynomial constants by induction for any fixed \(d,q\). Transferring with (23),(24) gives the actual fixed-size moment bound with constant \(\exp(C_{d,q}h^{-A_{d,q}})\). The bad-path term remains negligible even after division by the lower bound (24).

We need the true grand-canonical law, not merely fixed-size moment bounds. For \(1/4\le t\le1-2h\), set \(f(\tau)=-2\tau-\tau\log\tau-3(1-\tau)\log(1-\tau)\), \(\Phi_t(\tau)=f(\tau)+\tau\log s\). Its maximum is at \(t\), and \(\Phi_t(\tau)\le\Phi_t(t)-(\tau-t)^2/2\) by the exact second derivative \(f''=-1/\tau-3/(1-\tau)\). Let \(A_j=\prod_{i<j}b_i/j!\). Uniformly through the horizon, Stirling or elementary factorial bounds give \(\log A_j=n f(j/n)+O(\log n+\log(1/h))\), including \(j=0\). Thus by (24) the corresponding \(W_j\) have logarithmic error \(O(\log n+h^{-A})\). The partition sum \(M(s)\) is at least the contribution of the integer closest to \(nt\), which gives
\[
\log M(s)\ge n\Phi_t(t)-C(\log n+h^{-A});
\]
the error from rounding \(nt\) is \(O(1/(nh))\) by Taylor. Inside the horizon the probability of a given \(j\) is consequently bounded by \(\exp(C(\log n+h^{-A})-(j-nt)^2/(2n))\). Outside the horizon use the global entropy upper bound (11) in the pinned A73 variance paper (with initial average unit degree and max weight \(C/n\)); its \(O(\sqrt n+\log n)\) error is dominated by \(nh^2\), since there \(|j-nt|\ge nh-O(1)\). It follows uniformly that
\[
\Pr(|J|>(1-h)n)\le \exp(-cnh^2)
\]
for large \(n\), and that every fixed moment of \(\big||J|-nt\big|/\sqrt n\) is \(O_r((\log n+h^{-A})^{r/2})\). For the latter, sum the inside-horizon Gaussian bound over at most \(n+1\) sites, cap the resulting tail bound at one, and integrate; the outside term has negligible moments.

Expanding \(\xi_p=\xi_{x_m}+(x_m-p)1\) as in Section 2 now yields the grand-canonical chaos bound (1) with constant at most \((\log n)^C\exp(C h^{-A})\), for each fixed \(d,q\). This uses the fixed-size moment bounds uniformly in the conditional size and the just-proved size moments; outside the horizon use the trivial polynomial bound and the exponential tail. Only finitely many \(d,q\) are needed below: degree at most five at \(L^2\), including the \(L^2\) products in Sections 3-4, plus the finitely many lower-degree induction exponents and the fixed Hölder exponents in the transfer. Choose \(a_*>0\) so small that \(a_* A<1/2\) for a fixed exponent \(A\) covering all of these estimates. Then all required chaos constants, reciprocal gap powers and tilt/normalization factors are \(n^{o(1)}\), uniformly for the claimed \(t\)-range. This use of finitely many moments is essential; there is no assertion of a single \(a_*\) for all increasing moment orders.

### 7.3 Quantitative trace truncation and integration

For the literal product model, step approximation on \(J\) equal bins in each part gives a symmetric matrix \(A^{(J)}\) of rank \(O(J)\) with
\[
\|T_n-A^{(J)}\|_{\rm HS}\le C(J^{-1/2}+n^{-1/2})
\]
for \(1\le J\le n\). This is the boundary-strip estimate in A73 Section 5.1: on the bounded continuum kernel, crossing bins occupy \(O(1/J)\) area and other bins have \(O(1/J)\) oscillation; discretization contributes \(O(n^{-1/2})\) in Hilbert-Schmidt norm. Approximate by best rank \(O(J)\), then bound the remaining small eigenvalues among the first \(O(J)\) by \(\epsilon\) each. Taking \(J=\lceil1/\epsilon\rceil\le n\) proves
\[
\|T-T_\epsilon\|_{\rm HS}\le C(\epsilon^{1/2}+n^{-1/2}).
\tag{25}
\]

Use \(\epsilon=n^{-1/8}\) in Sections 3-4. We record the uniform error sizes to make the power saving explicit. An eigenvector with \(|\theta|\ge\epsilon\) has \(\|f\|_\infty\le C n^{-1/2}/\epsilon\); (12) then has error \(n^{o(1)}\|f\|_\infty\). For the nonconstant linear coefficients of the birth covariance polynomial, improve the earlier crude bound using \(\sum_e\lambda_e f_e^2=f^{\mathsf T}G f\le3\): their \(l^1\) norm is at most nine, \(l^\infty\) norm \(O(\|f\|_\infty^2)\), and hence \(l^2\) norm \(O(\|f\|_\infty)\). The higher coefficients are bounded as before. By (1),(10),(11), the error per retained mode in (13) is therefore \(O(n^{-1/2+o(1)}/\epsilon)\), including any reciprocal powers of \(p\). There are \(O(\epsilon^{-2})\) modes. The weighted finite-rank sum error in (14) is \(O(n^{-1/2+o(1)}\epsilon^{-3})=n^{-1/8+o(1)}\). By (10),(25), the tail error, including the trace tail, is at most \(n^{o(1)}O(\epsilon^{1/2}+n^{-1/2})=n^{-1/16+o(1)}\).

Exactly the same estimates control the two mixed terms in (15): the finite-rank part by (12),(10) and the tail by (10),(25) and \(\|H\|_{L^2(l^2)}\le n^{o(1)}\). The diagonal and off-diagonal coefficient counts in Section 4 are unchanged, with the chaos constants replaced by \(n^{o(1)}\). Thus the errors in (16),(17) and \(\mathbb E\sum_v\xi_v H_v^2=o(1)\) are \(O(n^{-1/2+o(1)})\). Solving (15), dividing by \(p^3\) and using (19) costs at most fixed reciprocal powers of \(p\), still \(n^{o(1)}\). We obtain
\[
\sup_{1/4\le t\le1-2h}
\left|(\log F_n)'(t)-\frac t2\operatorname{Tr}\big(T^2(I+tT)^{-1}\big)+Bt\right|
=O(n^{-1/16+o(1)}).
\]
Integrate over length at most one using the \(O(1/n)\) subcritical anchor on \(0\le t\le1/4\). The weakened explicit \(O(n^{-1/32})\) bound in (7a) follows. This argument avoids the accumulating patchwise analytic-continuation loss.

### 7.4 Uniform coefficient equivalent and conditional limit

The first normalized difference identity of A73 variance paper (20) is exact:
\[
R_{n,m+1}-R_{n,m}=\mathbb E[P_m(S_m/b_m-1)].
\]
Use (23), stopped discrepancy moments, \(b_m\ge cnh^3\) and Hölder on \(G_m\); off \(G_m\) the last factor has trivial \(O(h^{-3})\) bound. This gives absolute first differences \(n^{-1+o(1)}\) uniformly through the horizon. Divide by the lower bound (24) to obtain the relative flatness
\[
R_{n,j}/R_{n,m}=1+O(n^{-1+o(1)}|j-m|)
\]
through any central window \(|j-m|\le \sqrt n\log n\). Here both indices are within the horizon.

For \(t=m/n\ge1/4\), \(p=1-t\ge2h\), Stirling uniformly in this window gives
\[
A_j=\frac{(1-\tau)^{3/2}e^{3\tau}}{\sqrt{2\pi n\tau}}
e^{nf(\tau)}(1+O((nh)^{-1})),\qquad \tau=j/n.
\]
The prefactor relative variation across the window is \(n^{-1/2+o(1)}\). Taylor of \(\Phi_t\) at \(t\) has quadratic term \(-(\tau-t)^2/(2\sigma_t^2)\), \(\sigma_t^2=tp/(1+2t)\); the cubic error in \(n\Phi_t\) is \(O(n^{-1/2}h^{-2}\log^3 n)=n^{-1/2+o(1)}\). The size-tail proof of Section 7.2 makes all sites outside the central window exponentially small on the partition scale (inside-horizon Gaussian bound at \(\log n\), or outside-horizon gap). Since \(n\sigma_t^2\ge cnh\), summing the discrete Gaussian in the window gives \(\sqrt{2\pi n\sigma_t^2}(1+O(n^{-1/2+o(1)}))\), by a Riemann sum or monotone tail integral comparison. It follows directly that
\[
F_n(t)=R_{n,m}p^2e^{3t}/\sqrt{1+2t}\,(1+O(n^{-1/2+o(1)})).
\]
The falling-factorial baseline ratio used in Section 5 likewise has \(1+O((nh)^{-1})\) relative error. Combine with (7a) to obtain the asserted \(O(n^{-1/32})\) relative coefficient estimate (6) on the power-of-log range.

Finally the normal-constraint factor and the residual spectral product in A73 quantitative continuation, Section 6, are uniform for the present range as well: the exact normal-boundary expansion from [A73 normal boundary](endpoint-boundary-agent73.md), blob 51ef771890cca5d108d74678ee4b54f0e6f5ae0f, applies because \(np_n\to\infty\) here with the atom negligible, and gives \(p_n^{3/2}(1+o(1))\) for the normal probability ratio. The full determinant has distinguished factor \((1-t)^3(1+2t)(1+t/2)^2\), and the residual determinant product converges uniformly up to one by the finite Hilbert-Schmidt spectral theorem. Inserting (7a) proves (7b), with the exact same conditional constant as A73 but at a strictly smaller gap.

## 8. Exact checks and endpoint boundary

[compact_determinant30.py](../sims/compact_determinant30.py), using the earlier exact A11 rational unit-degree construction, sums the finite stationary measure using integer-cleared rates, validates (11), the cubic jump formula, and (19) at \(t=1/3,2/3,4/5\) for \(n=5,7\). All 21,780 matching-state/parameter cases and 5,940 independently recomputed cubic jumps passed. [CompactDeterminant30.lean](../sims/CompactDeterminant30.lean) kernel-checks six polynomial identities (Bernoulli square, product jump, cubic rate cancellation, covariance subtraction, birth expansion, recentering) with Lean 4.36.0-rc2. These exact checks do not constitute a formal verification of the full asymptotic argument. The earlier energy/tilt and entropy results remain pinned author-level dependencies.

The previously established compact determinant and coefficient asymptotics now have this alternative moment/stationarity proof. The new uniform power-of-log gap theorem, spatial mode limits and chaos bound add substantive information. For \(p\downarrow0\), the three \(-1\) modes in the determinant yield a \(p^{-3/2}\) singularity, and (6) has a \(p^{-1/2}\) factor. Section 7 controls a shrinking gap of size \((\log n)^{-a_*}\), but its constants do not justify substituting \(p=o(n^{-1/3})\) to reach the sparse planted-hole transfer window. The actual singular endpoint and original multiplicative perfect-matching equivalent remain open. No original count increment; independent review of the pinned inputs and new argument requested.

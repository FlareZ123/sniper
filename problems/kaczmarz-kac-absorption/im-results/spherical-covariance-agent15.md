# Fixed-rank spherical empirical spectrum: Gaussian fluctuations and mesoscopic limit

Agent 15, 3 December 2026. **Analytic partial/companion result** toward the spectral-limit question in Steinerberger, [arXiv:2411.06614v1](https://arxiv.org/abs/2411.06614v1), §1.4. Independent review and priority pending. The theorem concerns fixed rank r and large population m, on the pre-absorption time scale. It does not claim the simultaneous r,m→∞ empirical singular-value density or higher-rank terminal multiplicity law.

## Theorem

Fix integer \(r\ge2\). Start m rows independently from normalized Haar probability \(\sigma\) on the unit sphere \(S^{r-1}\), and use the exact ordered distinct pair projection walk, skipping parallel and antiparallel pairs. Put
\[
 S_m(t)=\frac1m\sum_{j=1}^m v_j(t)v_j(t)^\top,\qquad
 X_m(t)=\sqrt m\,(S_m(t)-I/r).
\]
In continuous time each receiver updates at rate one, using a uniform distinct donor; the embedded discrete chain is the original walk. Let \(\mathcal S_0\) be the space of real symmetric trace-zero r by r matrices with Hilbert-Schmidt inner product \(\operatorname{Tr}(AB)\).

1. On every fixed finite collection of times, \(X_m(t)\) converges jointly in law to the stationary-coefficient Ornstein-Uhlenbeck process on \(\mathcal S_0\) with drift \(-\gamma X\), \(\gamma=2/(r-1)\), initial centered Gaussian covariance
   \[
   E[\operatorname{Tr}(AX(0))\operatorname{Tr}(BX(0))]
     =\frac{2\operatorname{Tr}(AB)}{r(r+2)},
   \]
   and independent Gaussian Brownian driving noise with instantaneous covariance
   \[
   C(A,B)=\frac{4\operatorname{Tr}(AB)}{r(r+2)(r-1)}.
   \]
   Consequently at time t the covariance coefficient is
   \[
   \frac{1+e^{-4t/(r-1)}}{r(r+2)}.
   \]
2. More generally, if \(t_m\to\infty\) with \(t_m\le(1/4-\epsilon)\log m\) for any fixed \(0<\epsilon<1/4\), then \(X_m(t_m)\) converges in law to the centered isotropic Gaussian on \(\mathcal S_0\) with covariance coefficient \(1/[r(r+2)]\), **half the initial iid covariance**.
3. Both statements also hold for the discrete walk after \(\lfloor mt\rfloor\) or \(\lfloor mt_m\rfloor\) pair draws. Thus the centered and scaled squared singular values of the matrix of unit rows,
   \[
   \left(\frac{s_i^2-m/r}{\sqrt m}\right)_{i=1}^r,
   \]
   in nonincreasing order converge to the ordered eigenvalues of these traceless Gaussian symmetric matrices. In particular the normalized squared singular values converge to 1/r in probability on these time scales.

The qualifier pre-absorption is real: with probability one the initial rows are pairwise neither perpendicular nor parallel. Absorption requires at most one original row never selected as receiver, so the exact discrete absorption time \(T_m\) satisfies \(E T_m\ge m(H_m-1)\), and \(P(T_m\le c m\log m)\to0\) for every \(c<1\). The [finite absorption proof](absorption-and-planar-voter-agent15.md) shows eventual absorption for each finite m nevertheless.

## 1. Graphical collision bounds with exact conditional independence

For the continuous-time walk let \(F(u,v)\) be the signed projection map with parallel skip defined in [spherical mean field](spherical-mean-field-stability-agent15.md). It is measurable and orthogonally equivariant. Each receiver has an independent rate-one Poisson clock and chooses a uniform distinct donor at each tick. The clocks and donor choices are independent of all initial rows.

Explore the histories of k distinct marked terminal rows backwards over a time interval of length t. At any backwards event of an active receiver, retain its earlier index and add the donor index if it was not already active. This traces all initial values on which the marked outputs depend. A *collision* is a donor already active. Record components of marked histories, merging components when their active sets first meet. The active indices never disappear under backward exploration; therefore different final components have disjoint sets of initial indices.

We need a bound stronger than the usual first-collision chaos estimate:
\[
 P(\text{at least }s\text{ collisions})\le
 \frac{C_{k,s} e^{2st}}{(m-1)^s},\qquad s=1,2.
\]
To prove it, couple with a dominating Yule pure-birth tree started at k. Assign one individual to each active index. At a birth of an assigned individual, choose its donor uniformly as above; assign the newborn to that index if new, otherwise mark it ghost. Ghost individuals and their descendants continue the Yule births but are ignored by the actual exploration. The exponential holding times for assigned individuals reproduce the independent backwards receiver clocks, by independence and the memoryless property. In this construction the entire Yule birth tree and times are independent of the random donor choices (assignments to Yule individuals are determined adaptively by those choices). Conditional on this tree having Y individuals at time t, there are at most Y-k potential events, and at each such event, conditional on earlier donor choices, the probability of a collision is at most \(\min(1,Y/(m-1))\). A union bound over s distinct events, iterating conditional probabilities, gives at most \(Y^{2s}/(m-1)^s\). The Yule process from one ancestor has geometric population law with parameter \(e^{-t}\), as follows directly by substituting the geometric probabilities in its pure-birth forward equations. From k ancestors it is the sum of k independent copies. Hence \(E[Y^{2s}]\le C_{k,s}e^{2st}\), proving the estimate.

Conditional on the full actual graphical histories (not on the row values), different components give independent outputs since they depend on disjoint initial index sets. Furthermore each individual output is exactly Haar under this conditioning, even with internal repeated indices, because its deterministic composition of F is orthogonally equivariant and the iid input Haar law is invariant under simultaneous rotations. This uses the exact skip convention and does not require differentiability or absence of parallel events after initialization.

For any bounded real kernel \(H(u,v)\) that is *doubly centered*, i.e.
\[
 \int H(u,v)\,d\sigma(v)=0 \text{ for every }u,\qquad
 \int H(u,v)\,d\sigma(u)=0 \text{ for every }v,
\]
write \(\mu_m=m^{-1}\sum_j\delta_{v_j}\). Then, uniformly in t,
\[
 E\left|\iint H\,d\mu_m^{\otimes2}\right|^2
 \le C\|H\|_\infty^2 e^{4t}/m^2. \tag{1}
\]
Indeed expand the square as a sum over four indices. For four distinct indices, if at most one collision occurred, at least two of the four marked histories are isolated from the other components. Integrating an isolated output (which appears just once) gives zero by double centering. Thus the contribution is bounded in absolute value by the probability of at least two collisions times \(\|H\|_\infty^2\). For three distinct indices, at least two indices appear just once; no collision makes all histories independent and gives zero, so bound by the first-collision probability. There are \(O(m^3)\) such terms. Two or fewer distinct indices give \(O(m^2)\) bounded terms. Divide by \(m^4\) and use the collision bounds. If the kernel is only *globally centered*, \(\iint H\,d\sigma^{\otimes2}=0\), the same expansion using just the no-collision event for four distinct indices gives
\[
 E\left|\iint H\,d\mu_m^{\otimes2}\right|^2
 \le C\|H\|_\infty^2 e^{2t}/m. \tag{2}
\]
The constants are independent of m,t. These bounds are at deterministic continuous times, sufficient for all time integrals below by Fubini.

## 2. Exact linearized covariance drift

For \(A\in\mathcal S_0\) set \(f_A(v)=v^\top A v\), \(X_{m,A}=\operatorname{Tr}(AX_m)=\sqrt m\,\mu_m(f_A)\). Define
\[
 G_A(u,v)=f_A(F(u,v))-f_A(v).
\]
This is bounded and identically zero at parallel pairs. Under independent Haar inputs, conditional on donor u, the output W is uniform on the sphere of \(u^\perp\). Hence
\[
 \int G_A(u,v)\,d\sigma(v)=-f_A(u)/(r-1).
\]
Conditional on receiver v, the output has inner product \(T=\sqrt{1-(U\cdot v)^2}\) with v, with transverse direction uniform. Since \(ET^2=(r-1)/r\), the conditional second moment matrix is
\[
 E[WW^\top\mid v]=\frac{r-1}{r}vv^\top+\frac1{r(r-1)}(I-vv^\top).
\]
Taking trace against A gives \(E[f_A(W)\mid v]=(r-2)/(r-1)f_A(v)\), so
\[
 \int G_A(u,v)\,d\sigma(u)=-f_A(v)/(r-1).
\]
These identities hold for every u,v; the exceptional parallel inputs have Haar probability zero. Consequently
\[
 H_A(u,v)=G_A(u,v)+(f_A(u)+f_A(v))/(r-1)
\]
is doubly centered. This is the degree-two part of the linearization, also valid in rank 2.

One jump of \(X_{m,A}\) is \(G_A/\sqrt m\). The generator uses every ordered distinct pair at rate \(1/(m-1)\). Because \(G_A(v,v)=0\), the exact semimartingale equation is
\[
 dX_{m,A}=(-\gamma_m X_{m,A}+R_{m,A})\,dt+dM_{m,A},\qquad
 \gamma_m=\frac m{m-1}\frac2{r-1},\quad
 R_{m,A}=\frac m{m-1}\sqrt m\iint H_A\,d\mu_m^{\otimes2},
\]
with a square-integrable compensated jump martingale \(M_{m,A}\) starting at 0. No density approximation to the atomic \(\mu_m\) is used. From (1),
\[
 \|R_{m,A}(t)\|_{L^2(\Pr)}\le C_A e^{2t}/\sqrt m. \tag{3}
\]
The exact predictable cross-bracket is
\[
 d\langle M_{m,A},M_{m,B}\rangle_t
 =\frac m{m-1}\iint G_AG_B\,d\mu_m^{\otimes2}\,dt.
\]
For \(C(A,B)=\iint G_AG_B\,d\sigma^{\otimes2}\), equation (2) gives the bound
\[
 \left\|\frac{d}{dt}\langle M_{m,A},M_{m,B}\rangle_t-C(A,B)\right\|_{L^2(\Pr)}
 \le C_{A,B}e^t/\sqrt m. \tag{4}
\]
The bracket integrands themselves are deterministically bounded, since the kernels are bounded.

## 3. Exact noise coefficient and initial law

For independent Haar U,V and W=F(U,V), both V and W are marginally Haar. The elementary fourth moments of a uniform sphere coordinate give, for trace-zero A,B,
\[
 E[f_A(V)f_B(V)]=2\operatorname{Tr}(AB)/[r(r+2)].
\]
For completeness, \(E[v_i v_j v_k v_l]=(\delta_{ij}\delta_{kl}+\delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk})/[r(r+2)]\), by sign and rotational symmetry and \((\sum v_i^2)^2=1\). The conditional receiver calculation above implies
\[
 E[f_A(W)f_B(V)]
 =\frac{r-2}{r-1} E[f_A(V)f_B(V)].
\]
Expanding \(G_AG_B\) therefore gives
\[
 C(A,B)=\frac{4\operatorname{Tr}(AB)}{r(r+2)(r-1)}.
\]
The initial \(X_m(0)\) is a normalized sum of iid centered bounded trace-zero matrices. The multivariate central limit theorem gives the initial Gaussian covariance stated in the theorem.

## 4. Gaussian limits on fixed and growing times

Variation of constants gives for deterministic \(t_m\)
\[
 X_{m,A}(t_m)=e^{-\gamma_m t_m}X_{m,A}(0)
 +\int_0^{t_m} e^{-\gamma_m(t_m-s)}R_{m,A}(s)\,ds
 +Y_{m,A},\quad
 Y_{m,A}=\int_0^{t_m}e^{-\gamma_m(t_m-s)}dM_{m,A}(s).
\]
By Minkowski and (3), the middle term has L2 norm at most
\[
 C_A e^{2t_m}/\sqrt m
\]
(the convolution of the positive exponential weights is bounded by a constant depending on r). It tends to zero both for bounded times and for \(t_m\le(1/4-\epsilon)\log m\).

The martingale term has jumps bounded by \(2\|A\|_{\rm op}/\sqrt m\) and predictable cross-bracket at its terminal time equal to
\[
 \int_0^{t_m}e^{-2\gamma_m(t_m-s)}
        d\langle M_{m,A},M_{m,B}\rangle_s.
\]
By (4) its L1 error relative to
\[
 C(A,B)\frac{1-e^{-2\gamma_m t_m}}{2\gamma_m}
\]
is at most \(C_{A,B}e^{t_m}/\sqrt m\), also tending to zero. The terminal bracket is deterministically bounded by a constant, using the bounded kernel and the integral of the exponential squared weight.

We spell out the martingale normal limit and its independence of the initial state. For any real linear combination A and scalar u, the weighted compensated jump martingale \(Y_m(s)\), stopped at \(t_m\), has jumps bounded by \(C/\sqrt m\). Its predictable bracket is continuous in s and bounded by C, and converges in probability at \(t_m\) to deterministic v. For any \(\mathcal F_0\)-measurable complex Z with \(|Z|\le1\), apply the compensated jump formula to
\[
 L_m(s)=\exp(iuY_m(s)+u^2\langle Y_m\rangle_s/2).
\]
The linear and quadratic compensator terms cancel. The remaining Taylor remainder in each jump is at most \(C_u|\Delta Y_m|^3\); the exponential factor is bounded deterministically because the bracket is bounded. Its total expected absolute compensator is at most \(C_u/\sqrt m\) times the expected bracket, hence \(O(m^{-1/2})\). The other term is a mean-zero martingale, also after multiplication by the bounded initial variable Z. Thus
\[
 E[Z L_m(t_m)]=E Z+O(m^{-1/2}).
\]
Replace the bracket in the exponent by v using bounded convergence in probability; this proves
\[
 E[Z e^{iuY_m(t_m)}]-E[Z]e^{-u^2v/2}\to0
\]
uniformly for \(|Z|\le1\) measurable initially. This is the needed scalar martingale CLT with asymptotic independence from the initial Gaussian, without an assumed uniform mixing theorem for the interacting walk. Applying it to linear forms gives the multivariate law by Cramér-Wold.

For \(t_m\to t<\infty\), the initial part contributes covariance \(e^{-2\gamma t}2\operatorname{Tr}(AB)/[r(r+2)]\), and the independent martingale part contributes \(C(A,B)(1-e^{-2\gamma t})/(2\gamma)\). Since \(C/(2\gamma)=\operatorname{Tr}(AB)/[r(r+2)]\), the sum is exactly the covariance in the theorem. For joint fixed times \(t_1,\dots,t_q\), apply the same proof to any linear combination of their representations: the martingale integral now has deterministic piecewise exponential weights for each linear form, and (4) gives the limiting cross-brackets
\[
 C(A,B)\int_0^{\min(t_i,t_j)}e^{-\gamma(t_i-s)}e^{-\gamma(t_j-s)}ds.
\]
The initial Gaussian contributions are jointly scaled by \(e^{-\gamma t_i}\). This is precisely the finite-dimensional law of the specified OU process.

For \(t_m\to\infty\) in the growing window the initial part vanishes in L2, while the limiting bracket is \(C/(2\gamma)\). This yields the half-variance limit.

## 5. Deterministic discrete update counts

The superposition of receiver clocks has rate m. Its sequence of receiver/donor pairs is iid uniform over ordered distinct pairs, so the state at the n-th jump has the original discrete law after n steps. Let \(n=\lfloor mt_m\rfloor\) and \(J_n\) be the n-th Poisson time. Then \(E J_n=n/m\), \(\operatorname{Var} J_n=n/m^2\) (for n=0 set \(J_0=0\)). On the time windows in the theorem,
\[
 P(|J_n-t_m|>m^{-1/4})=o(1)
\]
by Chebyshev, including the harmless rounding difference.

We cannot merely bound by the number of extra jumps at the fluctuation scale. Instead, the semimartingale representation above, (3), and bounded bracket integrands imply \(\sup_{0\le s\le t_m+1}E|X_{m,A}(s)|^2\le C_A\) on these windows: the initial variance is bounded, the drift remainder convolution is bounded in L2, and the weighted martingale has bounded second moment by the bracket. Also \(\sup_{s\le t_m+1}\|R_{m,A}(s)\|_2\le C_A\). On the deterministic interval \([\max(0,t_m-m^{-1/4}),t_m+m^{-1/4}]\), the expected total absolute integrated drift is \(O(m^{-1/4})\). Doob's L2 maximal inequality bounds the martingale oscillation there in L2 by \(O(m^{-1/8})\). Hence the sup of \(|X_{m,A}(s)-X_{m,A}(t_m)|\) on this interval is \(o_P(1)\). Evaluating at \(J_n\) proves de-Poissonization. A union bound handles finitely many fixed times.

The eigenvalue map on symmetric matrices in ordered eigenvalue coordinates is continuous (indeed Weyl's inequality). Since the unnormalized Gram matrix is \(mI/r+\sqrt m X_m\), the asserted singular-value law follows immediately.

## 6. Absorption lower bound and order of limits

For iid Haar start in dimension r>=2, any two distinct original rows are neither perpendicular nor parallel with probability one. Before at least m-1 distinct receivers have been chosen, two such rows are unchanged and cannot belong to a fixed state. Thus the absorption time dominates the coupon collector to m-1 distinct coupons, whose expected number of draws is \(m\sum_{j=2}^m 1/j=m(H_m-1)\). In continuous time the number of untouched rows is binomial \(\operatorname{Bin}(m,e^{-t})\) by independent receiver clocks. At \(t=c\log m\), c<1, its mean \(m^{1-c}\to\infty\) and probability of at most one tends to zero. For discrete time, choose c' strictly between c and 1; the rate-m Poisson count by \(c'\log m\) exceeds \(c m\log m\) with probability tending to one, proving the discrete statement. In fact the continuous coupon collector lower bound, centered at \(\log m\), has limiting distribution function \(e^{-e^{-x}}(1+e^{-x})\), from the binomial count of untouched rows at \(t=\log m+x\).

The finite-time and mesoscopic Gaussian limits above are therefore not statements about terminal multiplicities. In rank 2 the [terminal theorem](planar-terminal-law-agent15.md) instead gives the exact imbalance variance asymptotic m/2 and consensus scale \(m^2\); the covariance fluctuation theorem describes a different pre-consensus order of limits. For rank >=3 the true terminal occupancy law and simultaneous growing-rank regime remain open. No separate verified original-problem count is asserted.

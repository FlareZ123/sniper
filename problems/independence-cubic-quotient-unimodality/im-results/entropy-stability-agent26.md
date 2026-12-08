# Sparse-excess rigidity, entropy improvement and finite cubic kernels (A26)

**Author-level analytic theorems, 2026-12-08; independent mathematical review and scoped external priority pending.** Distinct connected-asymptotic lane of [issue #4250](https://github.com/FlareZ123/sniper/issues/4250). No original-solution increment; the underlying Remark 4.4 is already resolved. This extends [the fractional-Hölder growth theorem](log-growth-cubic-agent26.md) and [A19's finite-kernel theorem](finite-kernels-agent19.md).

## Statements

Let G be a connected finite simple graph, k=alpha(G), s=n-k, M the exact multiplicity of -1 in its independence polynomial P, and h=k-M fixed. Write e for its edge count and F(z)=(1-z)^k P(z/(1-z)), a degree-h polynomial. Fix a maximum independent set I and cover C=V(G) minus I. All asymptotic statements concern s tending to infinity.

**Theorem 1 (sparse-excess rigidity).** If e-k=o(s^2), then limsup k/s^2<=1/2 for every fixed h. In fact all subsequential coefficient limits of F(t/s) have nonnegative coefficients. More generally the latter assertion holds whenever e(G[C])=o(s^2) and sum over i in I of binom(deg(i),2)=o(s^3). If k/s^2 tends to 1/2 in the sparse-excess case, F(t/s) tends coefficientwise to 1+t, and the empirical distribution of (deg_I(v)-1)/s for v in C tends weakly to the law of U X, with U uniform on [0,1] and X independent exponential of mean 1. Its Laplace transform is log(1+t)/t. In particular any connected fixed-deficit sequence whose k/s^2 stays strictly above 1/2 has positive order-s^2 excess; for any choice of maximum I it must have either a dense induced cover or order-s many independent-side vertices of degree order s, in the quantified sense in section 2.

In the sparse-excess class the connected strict-negative cubic leading constant is exactly sqrt(2), in the asymptotic sense that the lower bound holds for every such sequence and the earlier construction can be diagonalized to attain it for every sufficiently large M.

**Theorem 2 (stronger universal capacity).** For all connected exact-deficit-three graphs, limsup k/s^2<=363/500=0.726. Consequently the minimum connected strict-negative cubic order satisfies

    sqrt(500/363) = 1.173631317... <= liminf (N_conn(M)-M)/sqrt(M)
    <= limsup (N_conn(M)-M)/sqrt(M) <= sqrt(2).

The proof uses entropy tensorization strengthened by disjoint private-leaf stars and a finite exact rational interval certificate. This supersedes 1.172147358 from the preceding growth theorem; the unconditional leading constant remains open.

**Theorem 3 (smaller effective core).** Every strict-negative cubic graph with s<=64 has a connected nonisolated core of at most 3133 vertices and core multiplicity at most 3066. Therefore A19's exact eventual formula N(M)=M+3+s_* holds already for M>=3066, not just M>=11094. The finite minimization constant s_* remains uncomputed. The bounds 3133 and 3066 are upper bounds for the finite search, not claims of attainable maxima.

## 1. Normalization and coefficient bounds

For J independent in C, put w(J)=|N_I(J)|-|J|>=0, since replacing N_I(J) by J cannot enlarge a maximum I. Then

    F(z)=sum_{J independent in C} z^|J| (1-z)^w(J),
    1<=F(z)<=(1+z)^s   (0<=z<=1).

Write d_v=deg_I(v)>=1, w_v=d_v-1, and c_v=deg_C(v). A19's interpolation at h+1 fixed points in [0,1] for F(t/s) bounds all rescaled coefficients by constants depending only on h; the evaluation bounds are 1 and exp(1). Since [z^2]F=binom(s+1,2)-e, this gives e=O_h(s^2), hence k=O_h(s^2) by connectivity. Compactness of finitely many coefficients gives subsequential polynomial limits f(t) with f(0)=1 and f'(0)=1. At all fixed real t>=0 they satisfy 1<=f(t)<=exp(t).

## 2. Sparse-excess approximation and zero-free limit

Compare F(z) to H(z)=prod_{v in C}(1+z(1-z)^w_v), with 0<=z<=1. Terms of H indexed by subsets containing a cover edge total at most e(G[C]) z^2 (1+z)^(s-2) for s>=2, by a union bound over those edges. For independent J, sum_{v in J}w_v-w(J)=sum_{i in I}(deg_J(i)-1)_+, between 0 and sum_i binom(deg_J(i),2). For integer a>=b>=0, |(1-z)^a-(1-z)^b|<=z(a-b), by telescoping. Summing over all subsets containing each pair of cover neighbors of i proves

    |F(z)-H(z)| <= (1+z)^(s-2) [e(G[C]) z^2 + z^3 sum_{i in I} binom(deg(i),2)].

Thus at z=t/s for any fixed t>=0 the error tends to zero under the generalized hypotheses of Theorem 1. In the sparse-excess case, the exact identity

    e-k=e(G[C])+sum_{i in I}(deg(i)-1)

holds and the summands are nonnegative by connectivity for n>1. Since deg(i)<=s, binom(deg(i),2)<=(s/2)(deg(i)-1). This supplies both generalized hypotheses.

The empirical probability measures mu_s=(1/s)sum_{v in C} delta_{w_v/s} are tight: their first moments are at most e/s^2=O_h(1). Along any coefficient-convergent subsequence, pass to a further weakly convergent subsequence with limit mu on [0,infinity). For fixed t>0, uniformly for w_v/s in a bounded interval, (1-t/s)^w_v approaches exp(-t w_v/s). Tightness controls the remaining terms, all bounded by 1. Expanding log(1+x)=x+O(x^2) uniformly for x in [0,t/s], we obtain

    log H(t/s) -> t integral exp(-t x) d mu(x),
    f(t)=exp(t integral exp(-t x) d mu(x)).             (1)

The integral is holomorphic on the right half-plane Re t>0: on any compact subset, its integrand and derivatives are dominated by bounded multiples of x^j exp(-epsilon x). Its exponential is zero-free. By the analytic identity theorem (1) holds there as well, so polynomial f has no roots with positive real part. Since f(0)=1 and coefficients are real, its real-root factors are 1+positive*t and its conjugate-pair factors are 1+nonnegative*t+positive*t^2 (roots have real part <=0 and are nonzero). Hence all coefficients of f are nonnegative. In particular [t^2]f=lim (binom(s+1,2)-e)/s^2>=0. Connectivity gives k<=e+1; in the sparse-excess case e/s^2 and k/s^2 have equal limits. This proves the claimed upper bound and also proves it in the generalized case.

If k/s^2->1/2 and e-k=o(s^2), then [t^2]f=0. The factorization just used and [t]f=1 imply f=1+t: any nonconstant quadratic factor contributes a positive t^2 coefficient, and two real linear factors also do. Equation (1) now determines mu uniquely, by uniqueness of the Laplace transform on [0,infinity). Indeed if U is uniform and X independent exponential(1), E exp(-t UX)=integral_0^1 (1+tu)^(-1) du=log(1+t)/t. Every subsequential limit of coefficients and measures is the same; thus the whole sequence converges. Its empirical first moments also converge to 1/2 by the sparse-excess identity and d_v=w_v+1, consistent with E UX=1/2.

For the additional structural consequence, suppose k/s^2>=1/2+epsilon. On any subsequence where e(G[C])/s^2->0, the pair sum divided by s^3 cannot tend to 0; otherwise the generalized theorem contradicts the assumed density. Thus it has positive liminf there. If it is at least eta>0 and e<=B s^2, choose a fixed gamma>0 with gamma B/2<eta/2. Independent vertices of degree <gamma s contribute at most gamma s e/2 <eta s^3/2. Each remaining vertex contributes at most s^2/2, so at least eta s such vertices have degree >=gamma s. This formalizes the alternative without claiming that all non-sparse graphs are impossible.

**Sharpness in the sparse-excess class for the cubic.** The construction in [A26's multipartite capacity theorem](general-capacity-agent26.md) joins one deficit-one gadget of cover size u with t=ceil((2u+4)/d0) copies of a fixed connected strict-negative base, where d0=3-b0 and b0 is that base's negative quadratic quotient coefficient. For every fixed beta<1/2, every large k is attained with u/sqrt(k)->1/sqrt(beta) and s=u+t s0, where s0 is the fixed base cover size. The normalized polynomial of the join is 1+sz-Az^2+Dz^3 with A=t A0 and D=t D0, because nonempty independent sets in the cover lie in a single component cover. For fixed base A/s^2->0 and e/s^2->1/2. The earlier theorem lets beta approach 1/2 and d0/s0 approach infinity. Choose a sequence of such fixed parameters, and for each choose a threshold in k beyond which the asymptotic errors are less than 1/j and every k is attained. Increase the thresholds strictly and use the j-th parameters between consecutive thresholds. Then k/s^2->1/2, A/s^2->0 and (e-k)/s^2->0, with exact multiplicity M=k-3 and b<0. This proves the asserted sparse-excess optimality for every sufficiently large M by diagonalization; it is not an unconditional upper restriction on the density.

## 3. Entropy inequality with a private-star improvement

Let u>0, y=exp(-u), z=1-y; independently select each vertex with probability z. Let E be the event of an independent selected set, p=Pr(E)>0. Then p=exp(-su)F(z). For nonnegative g on a finite probability space, Ent(g)=E[g log g]-E[g] log E[g], with 0 log 0=0. Product entropy tensorization states Ent(g)<=sum_v E[Ent_v(g|other coordinates)]. This follows from the chain identity Ent(g)=E[Ent_X(g|Y)]+Ent_Y(E_X g) and convexity of Ent (the log-sum inequality), inductively. Applying the same inequality first to blocks and then to their constituent coordinates shows that the total tensorization gap is at least the sum of expected within-block gaps conditional on the outside.

For g=1_E, all conditional one-coordinate events are empty, full, or require absence of the coordinate. Only the third has entropy u y; varying that coordinate's u gives conditional derivative -y. Thus the sum of expected one-coordinate entropies is exactly -u p'(u). The total entropy is -p log p. Dividing their difference by p, the gap is

    log F(z) - u y F'(z)/F(z).                         (2)

This gives a second proof of the preceding growth inequality even for general decreasing events. We now retain a quantitative part of the gap.

For v in C, let L_v count its private leaves in I (vertices with unique neighbor v). Make disjoint blocks consisting of v and its L_v private leaves; put all remaining independent vertices in singleton blocks. Given the outside of a v-block, if the outside sample is independent and all external neighbors of v are absent, the event inside the block is exactly independence in a star with L_v leaves. The outside event has probability at least p exp(-u(d_v-L_v+c_v)): outside independence alone has probability at least p; its intersection with absence of the external neighbors has at least the product probability by positive association for decreasing events under independent coordinates. The latter association follows by induction from the conditional covariance identity (on a binary coordinate two decreasing functions have nonnegative covariance). No independence of these two outside events is asserted.

For the star, p_*=y+z y^L. Its gap before division by p_* is -u p_*'+p_* log p_*. Direct differentiation and (1-q)log(1-q)>=-q for q in [0,1) give

    -u p_*'+p_* log p_* >= u z L y^L + (u y-z)(1-y^L)
                         >= u z L y^L-u^2/2,

using z-u y=integral_0^u v exp(-v) dv<=u^2/2. The gap itself is nonnegative by tensorization. Therefore we may use the lower bound on the outside-event probability even if the displayed lower estimate for the gap is negative. Multiplying, summing over v and discarding the other nonnegative gaps proves the finite inequality

    log F(z)-u y F'(z)/F(z)
        >= u z sum_{v in C} L_v exp(-u(d_v+c_v)) - s u^2/2.             (3)

## 4. Cubic moment bound, limit and exact exclusion

Now h=3, F=1+sz-Az^2+Dz^3. Take a subsequence with a=A/s^2, d=D/s^3, k/s^2 converging to a,d,kappa respectively (notation reused for limits). As before a<=1/(exp(2)-3), kappa<=1/2+a. Put delta=1/2+a-kappa>=0. To prove Theorem 2 assume kappa>=K=363/500, hence a>=K-1/2>0. Let f(t)=1+t-a t^2+d t^3. Positivity f(t)>=1 gives d>=a^2/4>0. Choose t>0 with f(t)=E0=exp(2); put C0=E0-3. The preceding growth theorem gives a<=(2t-C0)/t^2<=1/C0.

The private-leaf count sum L_v is at least k-sum_{i in I}(deg(i)-1)>=2k-e, since each nonprivate i contributes at least one excess edge. Thus liminf ell_s=(sum L_v)/s^2>=lambda=kappa-delta>0.

Coefficient extraction at z^3 yields exactly

    D=sum_v binom(w_v,2) - sum_{independent pairs J in C} w(J)
        + i_3(G[C]),

where i_3 counts independent triples. For any independent pair {v,v'}, w(J)<=w_v+w_v', so the middle sum is at most (s-1)sum_v w_v. By a union bound i_3>=binom(s,3)-e(G[C])(s-2). Since sum_v d_v<=e and e(G[C])<=e-k, the limit superior of m_{2,s}=sum_v d_v^2/s^3 is at most

    B2=2(d+1/2+a-1/6+delta).                            (4)

The shifts from w_v to d_v change the normalized estimate by o(1), since sum d_v=O(s^2). Also sum_v c_v^2/s^3<=2e(G[C])/s^2, since c_v<=s. Apply Jensen's inequality for exp(-x) to weights L_v/sum L_v. Cauchy-Schwarz and L_v<=d_v show

    (1/s^2) sum_v L_v exp[-t(d_v+c_v)/s]
       >= ell_s exp[-t(m_{2,s}+sqrt(m_{2,s}*2e(G[C])/s^2))/ell_s].

The function l exp(-b/l) is increasing in l>0 for b>=0. Set u=t/s in (3) and take limits, using s^2 u z->t^2 and the coefficient convergence of F and F'. Equations (3)-(4) give

    log f(t)-t f'(t)/f(t)
      >= t^2 lambda exp[-t(B2+sqrt(2 delta B2))/lambda].                (5)

At the selected level f(t)=E0 use t f'(t)=3E0-3-2t+a t^2 and rearrange:

    a + E0 lambda exp[-t(B2+sqrt(2 delta B2))/lambda]
       <= (2t-C0)/t^2.                                  (6)

We exclude all real parameters satisfying these necessary constraints and kappa>=K by a finite *interval* proof, not sampling. Details of the certificate follow; [exact Python](../sims/entropy_interval26.py) is executable using only Fraction and integer square root.

Use rational E_lo=7.38905<E0<E_hi=7.38906, C_lo=E_lo-3, A_hi=1/C_lo. These enclosures follow by summing the exponential series at 2 and bounding the positive tail geometrically. Since a>=K-1/2 and a t^2-2t+C0<=0, the quadratic with a replaced by K-1/2 and C0 by C_lo has positive values at 4 and 4.9, with its vertex strictly between them. Thus 4<t<4.9. Partition [4,4.9] into 180 closed intervals of width 1/200; partition [K-1/2,K-1/2+0.002] into 100 closed intervals of width 1/50000. The latter covers a<=A_hi. In each t-interval [l,r], the exact upper bound U for (2t-C0)/t^2 is (2x-C_lo)/x^2 where x is C_lo clamped to [l,r], by differentiating the rational function. Intersect each a-interval with a<=min(U,A_hi); skip empty intersections.

For remaining [a_l,a_r], define delta_max=1/2+a_r-K, lambda_min=K-delta_max>0. The equality f(t)=E0 gives d=(E0-1-t+a t^2)/t^3. This expression decreases with t in [4,4.9], since the sign of its derivative is that of -3(E0-1)+2t-a t^2<0. Thus d<=d_max=(E_hi-1-l+a_r l^2)/l^3. Set B_max=2(d_max+1/2+a_r-1/6+delta_max). It upper bounds B2. With rational square root upper rounding and upward exponent rounding, set X>=r(B_max+sqrt(2 delta_max B_max))/lambda_min. The positive expression on the left of (6) is at least a_l+E_lo lambda_min/exp(X). Bound exp(X) above by its sum through term 36 plus the geometric upper bound on the remaining terms (ratio at most X/37<1). For all nonempty boxes, the resulting rational lower bound on the left minus U exceeds 3/10000. There are 9890 such boxes; the smallest computed lower margin exceeds 0.000317. Thus (6) cannot hold. All bounds are one-sided, endpoints included, and use exact rational arithmetic; the floating-point printed minimum is only for readability. This proves limsup k/s^2<=K, and connectivity plus fixed-cover compactness gives the stated N_conn bound. The upper construction from the multipartite theorem is unchanged.

## 5. Effective finite cutoff

The growth theorem's exact finite derivative inequality is R(z) z F'(z)<=F(z)log F(z), where R(z)=(1-z)(-log(1-z))/z. At a level F(t/s)=E0, writing a=A/s^2 gives

    a t^2<=2t-C0+2E0(1/R(z)-1),   z=t/s.                (7)

For s>=24, if a<1/4 there is already a useful edge bound. Otherwise positivity F(2s/A)>=1 is applicable since 2s/A=2/(as)<=1. It gives D>=A^2/(4s), i.e. d>=a^2/4. Hence F(14/s)>=1+14(1-7a)^2>=1+14(3/4)^2>E0. By continuity a level t in (0,14) exists. The series R(z)=1-sum_{j>=1} z^j/[j(j+1)] gives R(z)>=1-z/2-z^2/[6(1-z)], positive for z<=14/24. It follows that

    (1/R(z)-1)/z <= (3-2z)/(6-9z+2z^2).

The right side increases there; its derivative has positive numerator 15-12z+4z^2 and the denominator is nonzero. If t<=T<=14, (7) yields a t^2<=B(s,T)t-C_lo with

    B(s,T)=2+(2 E_hi/s)*(3-2T/s)/(6-9T/s+2(T/s)^2).

Since a>=1/4, any positive integer q<T with q^2/4-B(s,T)q+C_lo>0 and q/2>=B(s,T) forces t<q: the quadratic is positive and nondecreasing from q onward. Starting with T=14, take the least such q whenever available; after at most 14 iterations T is a valid bound. Completing the square (B t-2 C_lo)^2>=0 gives a<=B(s,T)^2/(4 C_lo). Including the a<1/4 case and using n<=e+1, the connected order is bounded by

    n <= s(s+1)/2+1+s^2 max(1/4,B(s,T)^2/(4 C_lo)).       (8)

For 4<=s<24, use A19's elementary bound n<(23/8)s^2+s/2+1; for s=1,2,3 use its same two-evaluation inequality with q=2, namely n<=s(s+1)/2+1+[4((3/2)^s-1)+30s]/3. The exact rational evaluation of these bounds for s=1,...,64 gives n<=3133 and n-s-3<=3066. Both bounds attain their maximum *as bounds* at s=64. [Lean scalar and finite kernel](../sims/EntropyKernel26.lean) checks the general square completion and all 64 rational caps with kernel reduction (standard axioms only); the Python script independently reproduces the numbers. No graph enumeration is needed.

A19 proved the nonisolated core of any strict-negative cubic graph is connected, because if deficit three splits among multiple positive-deficit components, each reduced quotient of degree one or two has all positive coefficients; their product cannot have negative quadratic coefficient. Isolates preserve s and reduced quotient. By A22's explicit M=3 witness of order 70, N(M)<=M+67 for M>=3, so minimizers have s<=64. Define s_* as the minimum s among connected strict-negative cubic cores with s<=64. It is well defined by that witness, and (8) and the finite checks give every such core multiplicity<=3066. Padding a minimum-s core with isolates attains N(M)=M+3+s_* for every M>=3066, while the lower bound follows by stripping isolates from any optimizer. All such eventual optimizers are exactly minimum-s cores padded with isolates. This improves the *effective finite reduction*, not the numerical value of s_*.

## Status and reproducibility

- [Exact interval and finite caps](../sims/entropy_interval26.py): 9890 certified real-parameter boxes, 64 rational finite caps; local PASS. No SciPy or other numerical approximation is part of the proof.
- [Lean](../sims/EntropyKernel26.lean): two kernel-checked declarations, standard propext, Classical.choice, Quot.sound only; no native_decide or sorry. The scalar and finite-cap arithmetic is formalized, not the entropy, weak compactness, complex analysis or interval covering proof.
- Prior dependencies: [A19 finite kernels](finite-kernels-agent19.md) blob a3a0ce4276991eeb62cabaffd44a3049f7002f26; [A26 growth theorem](log-growth-cubic-agent26.md) blob 59cacbe6ce06e4c152b3e151178af4907261366f; [A26 multipartite capacity](general-capacity-agent26.md) blob fd41c26e90d2b2d44d51fd23f11defb6bd6391a2. Classical entropy tensorization, association, Laplace uniqueness and the identity theorem are explicitly used. Independent review and scoped external priority are pending. The unconditional leading constant and exact finite minimum cover remain open; no additional original count.

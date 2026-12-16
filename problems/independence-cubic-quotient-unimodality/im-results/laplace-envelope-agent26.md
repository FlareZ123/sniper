# Laplace envelopes for bounded-deficit independence polynomials and a stronger cubic capacity gap

Agent 26, 2026-12-08. Author-level proof and exact scalar certificate; independent review and external priority assessment pending. This is a companion to the already verified negative answer to Remark 4.4 of Bhardwaj et al., not another original solution. It strengthens the connected cubic bound of [A61](quantitative-surplus-agent61.md), and uses the growth inequality of [A26](log-growth-cubic-agent26.md). The construction giving the upper order coefficient sqrt(2) is unchanged.

## 1. Statement

For a finite simple isolate-free graph G, fix a maximum independent set I, k=|I|, minimum vertex cover C=V(G)\I, s=|C|, and m=|E(G)|. If I_G is the independence polynomial, let M be its multiplicity at -1, h=k-M, and

    F(z)=(1-z)^k I_G(z/(1-z)).

Then F has degree h, F(0)=1, F'(0)=s and [z^2]F=binom(s+1,2)-m. Along any sequence with bounded h and s tending to infinity, take a subsequence on which F(t/s) tends coefficientwise to f(t) and the two normalized edge surpluses

    delta_C=e(G[C])/s^2,
    delta_I=sum_{i in I}(deg(i)-1)/s^2

converge, with sum delta. There is a probability measure mu on [0,infinity) whose Laplace transform L satisfies, for every t>0,

    L(t)-t delta_C <= log(f(t))/t <= L(t)+t delta_I.             (1)

The upper error can in fact be multiplied by 1-(1-exp(-t))/t. This yields a general family of finite moment separation certificates for any fixed h.

For h=3, irrespective of the sign of the quadratic quotient coefficient,

    limsup k/s^2 <= B = 1/2+1/(exp(2)-3)-9/2000
                    = 0.7233394209278...

In particular, writing N_conn(M) for the minimum connected order with multiplicity M, deficit three and negative quadratic quotient coefficient, the previous connected asymptotic interval improves to

    1.175787754782... = B^(-1/2)
      <= liminf (N_conn(M)-M)/sqrt(M)
      <= limsup (N_conn(M)-M)/sqrt(M) <= sqrt(2).

The leading constant is still open. The old A61 surplus gap was 1/1000; this real-variable proof supplies 9/2000 without complex root estimates. No graph realizability of a limiting equality polynomial is asserted.

## 2. Finite graph inequality

For independent J in G[C], set w(J)=|N_I(J)|-|J|. Replacing N_I(J) by J in I proves w(J)>=0. For v in C, w_v=deg_I(v)-1>=0; maximality of I ensures deg_I(v)>=1. Direct expansion over independent J gives

    F(z)=sum_{J independent in C} z^|J| (1-z)^w(J),
    1<=F(z)<=(1+z)^s for 0<=z<=1.

For 0<z<1 write y=1-z, u=-log y, E_C=e(G[C]), S_I=sum_i(deg(i)-1). Isolate-freeness makes S_I nonnegative, and m-k=E_C+S_I. Define

    P=prod_{v in C}(1+z y^w_v),
    P_C=sum_{J independent in C} prod_{v in J} z y^w_v.

The independent Bernoulli measure on C with probabilities p_v=z y^w_v/(1+z y^w_v)<=z gives P_C/P=Pr(J independent). For each cover edge the event of not selecting both endpoints is decreasing, so positive association of decreasing events yields

    P_C/P >= prod_{vw in E(C)}(1-p_v p_w) >= (1-z^2)^E_C.

For completeness, positive association for two decreasing functions on a finite Bernoulli product follows by induction on the number of coordinates: conditional covariance is nonnegative by induction and the covariance of the two decreasing conditional means in the remaining Bernoulli coordinate is nonnegative. Apply the result successively to indicators and their products. Also F>=P_C since w(J)<=sum_{v in J}w_v.

For the upper bound put

    R(J)=sum_i (|N(i) intersect J|-1)_+
        = sum_{v in J}w_v-w(J).
    Z(theta)=sum_{J independent} z^|J| y^(sum_{v in J}w_v-theta R(J)),
             0<=theta<=1.

Thus Z(0)=P_C and Z(1)=F. Under the probability measure with summands of Z(theta) as unnormalized weights, condition on all coordinates except v. If insertion is allowed, its exponent increment is

    (1-theta)(deg_I(v)-1) + theta(|N_I(v)\N_I(J)|-1) >= -1.

Its conditional odds are at most z/y, hence inclusion probability at most z; if insertion is forbidden it is zero. By averaging the full conditional bound it also holds conditional on any prefix of sequential coordinate reveals. Coupling each reveal with a common independent uniform random variable therefore stochastically dominates the selected J by independent Bernoulli(z) selections of C. Since R is increasing,

    E_theta R <= sum_i E[(Bin(deg(i),z)-1)_+]
               = sum_i [deg(i) z-1+y^deg(i)]
               <= z S_I.

For each integer d>=1 the identity is obtained by subtracting Pr(Bin(d,z)>=1) from its mean, and the inequality uses y^d<=y. For s>=2 and 2<=d<=s, the ratio (1-y^(d-1))/(d-1) decreases in d (it is z times an average of decreasing geometric terms). Consequently the stronger bound is

    d z-1+y^d <= z(d-1) phi_s(z),
    phi_s(z)=1-y(1-y^(s-1))/(z(s-1)).

It also holds for d=1, with both sides zero. Differentiate the finite positive partition function to get d log Z/d theta=u E_theta R and integrate. Together with the lower bound above and P_C<=P this proves the exact finite inequalities

    log P+E_C log(1-z^2) <= log F <= log P+u z S_I phi_s(z).   (2)

The weaker upper bound omits phi_s (which lies in [0,1]).

## 3. Limits and moment separation

For fixed h the coefficients of F(t/s) are bounded: evaluate at h+1 distinct positive fixed t, use 1<=F(t/s)<=exp(t) for sufficiently large s, and invert the fixed Vandermonde matrix. For bounded h use its uniform upper bound as the degree. Hence m/s^2 is bounded by the quadratic coefficient identity and both nonnegative surpluses are bounded. The empirical measures of w_v/s over v in C are tight, as their first moments are (m-E_C-s)/s^2. Extract a weakly convergent subsequence with probability limit mu. For each fixed t>0 the expansion of log(1+x) at x=0, with 0<=x<=t/s, gives

    (log P(t/s))/t = (1/s) sum_v exp(-t w_v/s)+o(1).

Indeed the difference between (1-t/s)^w and exp(-tw/s) is uniformly O_t(1/s) for w>=0: write c_s=-s log(1-t/s)=t+O_t(1/s) and use (c_s-t) lambda exp(-t lambda) bounded uniformly in lambda=w/s. Taking z=t/s in (2), dividing by t and passing to the limit proves (1); the refined factor is the limit of phi_s(t/s). In particular f>=1 on [0,infinity) and g(t)=log f(t)/t is well-defined.

For any polynomial Q(x)=sum_j c_j x^j nonnegative on [0,1] and any positive increment T, the identity L(jT)=integral exp(-jT lambda) d mu implies sum_j c_j L(jT)>=0 (L(0)=1). Inserting the appropriate upper and lower bounds from (1) gives a finite linear necessary condition on the logarithmic values g(jT) and on delta_C,delta_I.

Use the particular polynomial

    Q(x)=1582-11544 x+21177 x^2-13942 x^6+2744 x^21.

It is positive on [0,1]. An exact certificate is given by the Bernstein basis of degree 21: all coefficients after restriction to each successive interval with endpoints
    0,16,24,32,48,56,60,62,63,64
divided by 64 are positive. To reproduce, for power coefficients c_j the Bernstein coefficients are b_k=sum_{j<=k} c_j binom(k,j)/binom(21,j); this follows by expanding x^j in the Bernstein basis via the binomial theorem. Subdivision at the midpoint replaces the coefficient list by the first and reversed last entries of successive averaging rows. The nine intervals are obtained by that recursion, with smallest Bernstein coefficient greater than 0.372. Equivalently, on interval [a/64,b/64], compute the power coefficients of 64^21 Q((a+(b-a)x)/64), multiply the resulting Bernstein coefficients by 21!, and check the positive integers directly. The Python and Lean files below use these two independent arithmetic realizations.

Take T=1. The error budgets of the positive and negative evaluation terms satisfy

    2*21177+21*2744=99978 <= 100000,
    11544+6*13942=95196 <= 100000.

It follows from 11544 L(1)+13942 L(6)<=1582+21177 L(2)+2744 L(21) and (1) that

    delta >= H(a,d) :=
     (11544 g(1)-21177 g(2)+13942 g(6)-2744 g(21)-1582)/100000, (3)

where for the cubic case f(t)=1+t-a t^2+d t^3 and a=lim m/s^2-1/2. For general h the identical linear functional of g is still a lower bound on delta. The exact numerical certificate uses only the weaker envelope (1).

## 4. Cubic parameters

The fractional-Holder inequality established in the previous growth proof gives t f'(t)<=f(t) log f(t). Here is a short reconstruction. Let p(u) be the probability that independent Bernoulli activations of parameter 1-exp(-u) on all vertices select an independent set. For independent increments of duration v, the union of m increments is independent precisely if every r-subunion is independent, for 2<=r<=m, since every edge violation uses at most two increments. Fractional Holder on the increment coordinates gives p(mv)<=p(rv)^(m/r) (each coordinate occurs in binom(m-1,r-1) of the r-subunions). Continuity extends the monotonicity of log p(u)/u from rational ratios to all positive u. Since p(u)=exp(-su)F(1-exp(-u)), the limit gives monotonicity of log f(t)/t, hence the differential inequality.

Set E=exp(2), C=E-3, a*=1/C, eps=9/2000. If a<=a*-eps, then k/s^2 tends to 1/2+a-delta<=1/2+a*-eps. Otherwise a>0, and f(t)>=1 gives d>=a^2/4>0 by minimizing 1-at+dt^2. Pick v>0 with f(v)=E (continuity and cubic growth). The identity vf'(v)=3f(v)-3-2v+a v^2 and the growth inequality imply

    a v^2<=2v-C.

Thus a<=1/C. Write q=sqrt(1-a C), so a*-a=q^2/C<eps. The quadratic condition is equivalent to

    C/(1+q)<=v<=C/(1-q).

On this interval d=(C+2-v+a v^2)/v^3 is decreasing in v: its derivative has numerator -3(C+2)+2v-a v^2<=-3(C+2)+1/a<0, since a>1/C-eps>0.223. Substituting both endpoints using a=(1-q^2)/C gives

    (1-q)^2 (C+2-2q)/C^3 <= d <= (1+q)^2(C+2+2q)/C^3.     (4)

The exact arithmetic below proves throughout this region

    q^2/C + H(a,d) > eps.                                   (5)

Together with (3), this proves the capacity statement. For connected graphs n<=m+1 and bounded s forces bounded m by the finite degree evaluations; therefore M tending to infinity forces s tending to infinity. Now n=M+3+s and k=M+3, which gives the lower order coefficient. The upper order coefficient is the existing connected construction in the dossier.

## 5. Exact finite certificate for (5)

The supplied Python checker uses only integer and Fraction decisions. Enclose C in [4.38905609893,4.38905609894] by the Taylor series for exp(2) through order 22 and a geometric upper bound on the positive tail. This puts 0<=q<141/1000 and the region (4) inside the rectangle a in [223/1000,228/1000], d in [52/1000,104/1000]. On the rectangle, each f(t) is positive for t=1,2,6,21. Denote the four signed coefficients in (3) by c_t. Then

    H_dd = -(1/100000) sum_t c_t t^5 / f(t)^2.

Partition the rectangle into 5 by 104 boxes of widths 1/1000 and 1/2000. Bound each f by its endpoint extrema; use the larger f for negative second derivative contributions and the smaller f for positive contributions. All 520 exact upper bounds are strictly negative (largest is less than -1.459). Thus for fixed a the minimum of H on any permitted d interval occurs at an endpoint.

Split q in 282 cells [q0,q1] of width 1/2000, from 0 to 141/1000. Let C_lo,C_hi be the rational enclosure above. For each cell, enclose

    a in [(1-q1^2)/C_hi, (1-q0^2)/C_lo],
    d in [(1-q1)^2(C_lo+2-2q1)/C_hi^3,
          (1+q1)^2(C_hi+2+2q1)/C_lo^3].

These bounds follow from (4) and monotonicity of the numerator factors. At both d endpoints, lower-bound H uniformly over the a interval, using smaller f for positive coefficients and larger f for negative coefficients. Compute logarithm intervals by reducing the argument by an integer power of 2 to x in [1,2]. For u=(x-1)/(x+1), the first 12 terms of log x=2 sum_{j>=0}u^(2j+1)/(2j+1) give a lower bound and adding 2u^25/(25(1-u^2)) gives an upper bound. Combine with the same enclosure of log 2, reversing the bounds for a negative exponent of 2. Every step is exact rational arithmetic.

For each cell add q0^2/C_hi to the smaller of the two lower bounds of H. Every resulting rational is greater than 9/2000. The smallest displayed decimal is 0.004688942824088431 (cell 62). This is an exhaustive certificate for the continuous parameter region, not a sampled numerical optimization.

Reproduce with:
- python3 sims/check_cubic_laplace_agent26.py
- lean sims/LaplaceGap26.lean (Lean 4.36.0-rc2, Std only).

Local execution passed: 9 Bernstein intervals, 520 concavity boxes, all 282 gap cells, and the Lean kernel checked the exponential enclosure, both dual budgets, rectangle bounds and all 198 positive scaled Bernstein coefficients. The Lean file does not formalize the analytic inequalities or the full logarithm interval computation; the latter is independently reproducible in the exact Python checker. No independent review of the new theorem has yet been obtained.

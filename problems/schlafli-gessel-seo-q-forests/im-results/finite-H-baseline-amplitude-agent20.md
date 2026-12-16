# Bounded-H baseline derivative amplitude and endpoint-evaluation separation

Agent 20, directed issue #1169. This extends the explicit supercritical amplitude calculation to the fixed-ratio baseline needed for bounded H. It is an asymptotic result about the baseline Hilbert space, **not** a proof that the full finite-H Stieltjes frontier is determined by this amplitude. Higher lattice interactions and infinite-tail coercivity still require control. Independent review pending.

## Statement

Let s→0+, p=e^(-s), q=1/p, and t belong to a compact subinterval of (0,1). Write ell=log(1/t), L=ell/s. For the probability nu_t on q^j with moments S_n=prod_{i=1}^n(1+t q^i), let d_infty be the norm of f↦Df(q), D=x d/dx, on the polynomial completion. Set

    A²=(-p²/t;p)_infty/(p;p)_infty,
    d_base=(q-1)(p;p)_infty,
    w0=1/(-t;p)_infty, w1=w0 t/(1-p).

Uniformly on compact t intervals,

    d_infty² ∼ A² d_base²/w0² * (1+t)/(1-t)^5.            (1)

The normalized evaluation Riesz vectors at 1 and q have norms tending to one. Each fixed lattice evaluation sqrt(w_j) f(q^j) is asymptotically orthogonal to the unit derivative Riesz vector at q: evaluation coordinate mass concentrates on sk near x0=-log(1-t), while the derivative vector's mass on each bounded sk interval tends to zero exponentially.

If rho is such that H=s log rho is bounded, the formal first-order amplitude Lambda_infty=delta q w0 d_infty/sqrt(w1), delta=t/rho, has

    Lambda_infty² ∼ (1+t)/(1-t)^5 *
       q²(q-1)²(1-p)t / [rho²(1+p/t)]
                  * sum_{r in Z} t^(-r)p^(r(r+1)/2).     (2)

Thus s log Lambda_infty² = ell²/2 - 2H + o(1). This supplies the explicit candidate rank-two crossover ell=2 sqrt(H) for H bounded away from zero. It does NOT rule out competing instability modes or establish positive definiteness on either side.

## 1. Orthogonal coordinate distribution

The formulas and mixture identity of [the entire-supercritical theorem](near-unit-mixture-connectedness-agent20.md) give

    pi_k(x)=(-1)^k A_k Q_k(x),
    Q_k(x)=sum_{r=0}^k c_{k,r}(x;p)_r,
    c_{k,r}={k choose r}_p t^(-r)p^(r(r+1)/2)/Z_k,
    Z_k=(-p/t;p)_k,
    A_k²=p^k Z_k/(p;p)_k.

Let K have probabilities A_k²/A². The independence decomposition of [the explicit amplitude note](near-unit-explicit-amplitude-agent20.md) is K=U+V with U law proportional to t^(-r)p^(r(r+3)/2)/(p;p)_r and V law (p;p)_infty p^j/(p;p)_j. An especially useful exact formula for the K probability is, putting a=p^k,

    P_k=(1+p/t) a (p a;p)_infty / (-p a/t;p)_infty.      (3)

Indeed substitute the infinite products in A_k²/A². As s→0, a/s under P converges in law to an exponential with rate 1+1/t. For a/s=u in compact intervals of (0,infty), product expansions give P_k=(1+1/t) s u exp[-(1+1/t)u](1+o(1)), uniformly: log(z;p)_infty=-z/(1-p)+O(z²/(1-p)) for z=O(s) and similarly for -z. The multiplicative grid u=p^k/s has spacing (1-p)u∼s u, giving the Riemann integral. Tightness near zero follows from P_k<=C a, so sum_{a<=s epsilon} P_k<=C epsilon; the large-u tail follows from (3) and §3.

## 2. Derivative ratios on the typical K scale

For r>=2, D(x;p)_r|_{x=q}=(q-1)(p;p)_{r-2}; the r=1 value is -q. Write u_r=t^(-r)p^(r(r+1)/2), Theta=sum_{r in Z}u_r. The positive part of DQ_k(q) is exactly

    D_k^+=(q-1)/Z_k *
      sum_{r=2}^k u_r (p;p)_k /
         [(p;p)_{k-r}(1-p^(r-1))(1-p^r)].                (4)

The negative part is -q c_{k,1}. Let D_infty^+=lim_{k→infty} D_k^+. The weights u_r/Theta are a discrete Gaussian centered at L-1/2 with variance of order 1/s. Thus p^r→t in probability; r<L/2 has probability exp(-c/s), uniformly on compact t intervals. On r>=L/2 the denominator reciprocal in (4) is bounded and converges in probability to (1-t)^(-2). On 2<=r<L/2 it is O(s^(-2)), harmless against the exponential tail. It follows that

    D_infty^+ ∼ (q-1)Theta/[Z_infty(1-t)^2]
               = d_base/[w0(1-t)^2],                  (5)

by Jacobi's triple product. The negative term q c_{infty,1} is exponentially small relative to (5): u_1/Theta is exp(-c/s) and additional inverse (1-p) and q-1 factors are polynomial.

For finite k, replace (p;p)_k/(p;p)_{k-r} in (4) by (p^{k-r+1};p)_infty/(p a;p)_infty. This gives the exact ratio

    D_k^+/D_infty^+
      = [(-p a/t;p)_infty/(p a;p)_infty]
        * E_G[ 1_{2<=r<=k} (p a p^(-r);p)_infty / B_r ]
           / E_G[ 1_{r>=2}/B_r ],
    B_r=(1-p^(r-1))(1-p^r),

where G is the bilateral Gaussian law u_r/Theta. On a/s=u in a compact interval, the prefactor tends to exp(u/t+u) and the product in the expectation tends to exp(-u/t) in probability, since p^r→t and r<=k with probability tending to one. The product is between zero and one on r<=k; B_r inverse is uniformly bounded on r>=L/2 and the other region negligible. The negative term again has exponentially small ratio to (5), uniformly on these compact u ranges, since Z_infty/Z_k stays bounded. Hence

    DQ_k(q)/D_infty^+ → exp(u),     u=p^k/s.            (6)

It is essential to justify squared-mean convergence, not just this pointwise limit; the exponential variable has an integrable exp(2u) precisely for t<1.

## 3. Uniform integrability

Define F(x)=integral_0^x log(1+e^(-v)/t) dv and G(x)=integral_0^x log(1-e^(-v)) dv. Subscript infinity denotes their limits. With x=sk and y=sr, uniformly on bounded x intervals the log product sums in (4) and A_k² have their Riemann integral values divided by s with error O(log(1/s)); for G isolate the first logarithmically singular cell and compare monotone sums/integrals. The polynomial denominator B_r costs only O(log(1/s)). Define

    M(x)=max_{0<=y<=x} [ell y-y²/2+G(x)-G(x-y)].

Including y=0 allows also an upper bound on the magnitude of the negative r=1 term. The exponent in s log[P_k (|DQ_k(q)|/D_infty^+)²] is bounded above, with uniformly o(1) error, by

    E(x)=F_infty-F(x)+G_infty-G(x)+2M(x)-ell².          (7)

Indeed P_k rate is F(x)-G(x)-F_infty+G_infty, derivative rate is at most -F(x)+M(x), and (5) has rate -F_infty+ell²/2. Maximize M explicitly: with a=e^(-x), its y derivative is log((e^(-y)-a)/t). Thus M=0 for a>=1-t; otherwise its unique maximum has e^(-y)=a+t. In the first region E'(x)=-log((1-a)(1+a/t))>0, in the second E'(x)=log((1-a)(1+a/t))>0, by the envelope theorem or differentiation. The isolated join has zero derivative. Since E(infty)=0, E(x)<0 on every bounded x range. Uniform negativity holds on any fixed compact x,t rectangle. This proves total contribution of k<=X/s is exp(-c_X/s) relative to (5)² for each fixed X. It includes the k where (4) is empty.

For large x put a=p^k<=epsilon, with epsilon sufficiently small depending only on the compact t interval. From the exact ratio before (6),

    |DQ_k(q)|/D_infty^+ <= C exp(a/s+C a²/s)+exp(-c/s). (8)

To prove this, for r>=L/2 and r<=k use (p a p^(-r);p)_infty<=exp[-p a p^(-r)/(1-p)]. B_r inverse is bounded. Use e^(sr)>=t^(-1)(1+s(r-L)) and complete the square in the Gaussian G to get an upper bound C exp[-p a/(t(1-p))+C a²/s] on the expectation: the remaining linear exponent -p a s(r-L)/(t(1-p)) has bilateral Gaussian moment bounded by C exp(C a²/s+C a), by shifting the center and comparing Gaussian sums to integrals. The prefactor (-p a/t;p)_infty/(p a;p)_infty has log <=p a/(t(1-p))+p a/(1-p)+C a²/s by elementary log inequalities. Combining cancels the 1/t term and gives the first term in (8). For r<L/2 the Gaussian probability times s^(-2) is exp(-c0/s), and the prefactor costs at most exp(C epsilon/s); choose epsilon small. The negative r=1 term likewise costs exp(-c0/s+C epsilon/s) relative to (5).

Also from (3), log(1+v)>=v-C v² and log(1-v)<=-v imply

    P_k<=C a exp[-(1+1/t-C epsilon)a/s].

Combining with (8), and taking epsilon sufficiently small that 1/t-1-C epsilon is uniformly positive, yields

    P_k (|DQ_k(q)|/D_infty^+)²
      <= C a exp(-c a/s) + C P_k exp(-c/s)

throughout a<=epsilon. Summing a exp(-c a/s) over the multiplicative grid with a/s>=T gives <=C integral_{pT}^infty exp(-c u) du (compare each term to the integral over [p a,a], then rescale a by s). For a/s<=epsilon' the analogous bound is C epsilon'. Together with the compact-x estimate (7), this proves uniform integrability of the squared ratio. Equations (3),(6) now imply

    sum_k P_k DQ_k(q)²/(D_infty^+)² →
      integral_0^infty (1+1/t) exp[-(1+1/t)u] exp(2u) du
      = (1+t)/(1-t).

This is uniform on compact t intervals. Combining with (5) and d_infty²=A² sum P_k DQ_k² proves (1).

## 4. Evaluation vectors and separation of the two modes

The exact mixture gives Q_k(1)=1/Z_k, since every r>=1 term vanishes. At q only r=0,1 survive, so

    Q_k(q)=[1-(1-p^k)/t]/Z_k=(a-(1-t))/(t Z_k).

Let W_0=w0 sum_k A_k² Q_k(1)² be the squared normalized evaluation norm at 1. The triple product gives the exact expression

    W_0=Theta^(-1) sum_{k>=0} a (p a;p)_infty (-p a/t;p)_infty. (9)

For a in compact subsets of (0,1), Euler-Maclaurin yields

    (p a;p)_infty (-p a/t;p)_infty
      = exp[V(a)/s] / sqrt((1-a)(1+a/t)) * (1+O(s)),
    V(a)=-Li_2(a)-Li_2(-a/t).

For example apply the trapezoid rule with integrable second derivative to log(1-a e^-v) and log(1+(a/t)e^-v); the endpoint correction for products starting at p is minus half the initial value. The exponent derivative is V'(a)=log((1-a)(1+a/t))/a. Its unique maximum is at a0=1-t, with V''(a0)=-1/t and V(a0)=ell²/2, by the elementary dilogarithm identity Li_2(x)+Li_2(-x/(1-x))=-log²(1-x)/2 (differentiate and evaluate at x=0). Outside any fixed neighborhood of a0 the exponent has a strictly smaller maximum; uniform integral comparisons for the product at a→1 have at most logarithmic error in 1/s (isolate its first term), while a near0 is bounded by exp(C a/s) and summed with the prefactor a. This justifies discarding these tails exponentially. On the neighborhood the grid spacing is s a(1+O(s)), so the a factor in (9) gives 1/s times the ordinary Laplace integral, whose prefactor at the maximum is one. Hence

    sum_k a (p a;p)_infty (-p a/t;p)_infty
      ∼ sqrt(2pi t/s) exp(ell²/(2s)).

The bilateral Gaussian Theta has exactly the same leading asymptotic since its center is L-1/2. Thus W_0→1. Moreover the probability distribution defined by the summands in (9) has (a-a0)/sqrt(s t) converging to the standard normal, with convergence of all fixed polynomial moments, by the same Laplace argument and exponential tails. Therefore the normalized evaluation squared norm at q is

    W_1=W_0 (w1/w0) E[(a-a0)^2/t²] →1,

because w1/w0=t/(1-p).

For any fixed j, the mixture gives Q_k(q^j)=P_j(a)/Z_k, where P_j is a degree-at-most-j polynomial in a=p^k with coefficients bounded by a fixed power of 1/s on our compact t interval. Indeed only r<=j terms survive and each {k choose r}_p is the finite product (p^{k-r+1};p)_r/(p;p)_r, valid also for k<r (a zero factor). Thus the orthonormal-coordinate squared mass of sqrt(w_j) evaluation outside any fixed neighborhood of a0 is exponentially small, by (9) and the polynomial coefficient bound; w_j/w0 is also at most a fixed power of 1/s. In contrast (7) proves exponential smallness of the normalized derivative vector mass on every bounded x=sk range, which contains that evaluation neighborhood. Since evaluation norms are <=1 by the atomic measure, Cauchy-Schwarz proves asymptotic orthogonality of every fixed normalized evaluation to the derivative direction. In particular derivative and q-evaluation are asymptotically orthogonal unit modes.

## 5. Formal rank-two amplitude and remaining obstacle

Insert (1) into Lambda_infty²=delta² q² w0² d_infty²/w1 and use the exact triple product, giving (2). Poisson summation of the discrete Gaussian yields s log Lambda_infty²=ell²/2-2H+o(1), uniformly for compact t and bounded H.

The full supercritical proof needs estimates on all other lattice derivative interactions (especially j growing like 1/s), higher-order perturbation, and a relative infinite-tail gap. The present analysis neither proves these estimates nor assumes the first atom has most of the mass. In fact the positive-root part of the derivative at growing j can have competing saddle points, so an absolute-value Jensen bound on the finite-product mixture is insufficient to exclude other modes. That is the next mathematical obstacle. No claim is made for t>=1 or full finite-H connectedness.

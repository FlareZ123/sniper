# Regularized all-state mountain returns: virtual surplus products and exact moments

Agent 7, issue #5107. This is a new analytic consequence of [the exact Gauss transform](sharp-lower-agent7.md) and [the primitive latent-return convolution](latent-return-agent7.md). It extends the latter to every Dyck state (including nonprimitive and A_0), makes the distribution depend only on a surplus multiset of cut heights and the final bin, and evaluates its moments and leading tail constant explicitly. It supplies a stochastic ordering and an exact harmonic normalization away from the mountain. No universal P47 unimodality or new original count.

## 1. Exact regularized harmonic B law

At order m>=1 let h_i count highs in zero-bin i, d_i=i-sum_(l<=i)h_l, f=h_m, a=min{i:h_i>0}. Thus d_0=d_m=0, d_i>=0, d_i<=i, d_(m-1)=f-1, and f>=1. Let M_m be the mountain (h_m=m). Put H=m-f. For any state w, let W_w(R) be the ordinary first-mountain-return count from w using exactly R-m consecutive B steps, with no earlier mountain, divided by (m)_(R-m). At a mountain it is point mass at R=m. For nonmountains R=m+H+2u by the prefix excursion formula. For delta>0 define

    g_delta(R) = Gamma(R/2)/Gamma((R+delta)/2),
    G_delta(w) = sum_R W_w(R) g_delta(R).

The Gauss formula in the preceding note at epsilon=delta/2 gives

    G_delta(w) = 2^delta Gamma(m) Gamma((f+1+delta)/2)
                 /[Gamma(m+delta) Gamma((f+1)/2)] F_delta(w),    (1)
    F_delta(w) = prod_(i=1)^(m-1)(i+delta)/(d_i+delta).

Indeed c=(m+H)/2, R/2=c+u, so its regularization factor (c)_u/(c+epsilon)_u = g_delta(R) Gamma(c+epsilon)/Gamma(c). At a mountain G_delta(M_m)=g_delta(m) by duplication. For delta=0 the same definitions hold on primitive states, with G_0=F_0, by the already proved monotone limit. All sums above converge for the indicated delta and states.

For a nonmountain, partition first-return histories by their first B gap:

    W_w(R) = (1/m) sum_(indexed B gaps) W_(w')(R).
    sum_B G_delta(w') = m G_delta(w).                            (2)

The weights are nonnegative, so there is no conditional-series interchange. Thus the exact per-gap harmonic B law away from the mountain is G_delta(w')/[m G_delta(w)], for every state, not just primitive states. Stop on reaching the mountain. At the mountain one may take all B gaps with equal probabilities 1/m, staying at mountain; the stopped identity (2) is not asserted there. The probability of first return at order R under this law telescopes to

    Q^delta_w(R) = W_w(R) g_delta(R)/G_delta(w).                  (3)

The definition (1) normalizes these probabilities to total one, so return is almost sure. In particular this is an exact harmonic law for nonprimitive states, not the substochastic B law given by F_delta alone.

At every strict legal A_j, including j=0 when delta>0, the new state has m'=m+1 and f'=f. The F_delta ratio is (m+delta)/(j+delta), whereas the gamma factor ratio in (1) is m/(m+delta). Thus

    G_delta(A_j w)/[m G_delta(w)] = 1/(j+delta).                 (4)

The mountain-preserving A_m is the exception, with ratio g_delta(m+1)/[m g_delta(m)]. For delta=0, strict A_0 is excluded.

## 2. Shifted convolution on every state

For integer k>=1, (3) directly implies

    E_Q[1/((R+delta)/2)_k] = G_(delta+2k)(w)/G_delta(w).          (5)

Using (4) at delta and delta+2k gives for a strict A_j the ratio of these moments equal to (j+delta)/(j+delta+2k). Define the kernel K_delta(R,j), for R>j and j+delta>0, by drawing a nonnegative integer u with probabilities

    p_u = (j+delta) R_2(R-j,u)/R_2(R+delta,u+1),
    Pr(u>=v)=R_2(R-j,v)/R_2(R+delta,v),                          (6)
    R' = R+2+2u.

Here R_2(x,v)=prod_(l=0)^(v-1)(x+2l), x positive. The probabilities telescope, since p_u is the difference of the successive tail products; these tend to zero by the divergent harmonic sum. Equivalently, choose T~Beta((R-j)/2,(j+delta)/2), and then u geometric with survival T^v. Formula (6) is valid for real delta>=0 satisfying the displayed strict conditions.

The kernel has exact moments

    E[1/((R'+delta)/2)_k | R,j]
      = [1/((R+delta)/2)_k] (j+delta)/(j+delta+2k).              (7)

To see this directly, set x=(R+delta)/2, y=(j+delta)/2, p_u=y/x*(x-y)_u/(x+1)_u. Multiplying by 1/(x+1+u)_k leaves y/[x(x+1)_k] times (x-y)_u/(x+1+k)_u. Gauss's beta integral, or the positive binomial series inside the beta integral, gives sum_(u>=0)(x-y)_u/(x+1+k)_u = (x+k)/(y+k), yielding (7).

The transform determines the law by the same beta-integral polynomial density proof as in the preceding note; replace x^(R/2-1) there by x^((R+delta)/2-1). Hence for every strict A_j the exact convolution is

    Q^delta_(A_j w) = sum_R Q^delta_w(R) K_delta(R,j).            (8)

At the boundary A_m from mountain the latent return order increases by one. At any nonmountain B the latent return order can be kept unchanged via conditioning its next gap on eventual return, as in the earlier primitive coupling. Equations (2), (4), (8) thus extend the latent workload construction to nonprimitive states and positive regularization, including j=0. The observable A choices and mountain normalization still have to be handled in an ordinary-coefficient estimate; no all-r monotonicity follows just from this extension.

## 3. Virtual surplus-height representation

Let E(w) be the multiset of internal cut heights d_1,...,d_(m-1) after removing one copy of each integer 1,...,f-1. These copies exist: the path starts at zero, ends at f-1 at the last internal cut, and each increase is at most one. The multiset has H=m-f entries. When H>0 its least element is at most f-1. Indeed, if a height >=f occurs, the path must pass f-1 first and end there again; if no such height occurs the conclusion is immediate. The case f=1 has last internal height zero. Sort the extras e_1<=...<=e_H. For every i,

    e_i <= f+i-2.

If e_i>=f, all integers f,...,e_i-1 occur in the extras, and at least one further extra <=f-1 occurs. Hence at least e_i-f+1 earlier extras exist; this proves the inequality, with the other case trivial. In particular the following virtual construction is always legal.

Start at deterministic virtual mountain order R=f. In ascending order over e_i, replace R by a fresh conditional draw from K_delta(R,e_i). Each increment is at least two, so before step i the current R>=f+2(i-1)>e_i. For delta=0 on primitive states all extras are positive, and for delta>0 zero extras are allowed. The resulting order has exactly law Q^delta_w.

Proof: cancel (m+delta)_(2k) against prod_(i=1)^(m-1)(i+delta+2k)/(i+delta) in the ratio of (1). The result is

    G_(delta+2k)(w)/G_delta(w)
      = 2^(2k) ((f+1+delta)/2)_k/(1+delta)_(2k)
        * prod_(i=1)^(m-1) (d_i+delta)/(d_i+delta+2k).

Compare this to the identical formula at M_f, whose internal heights are 1,...,f-1. The ratio is precisely prod_(e in E)(e+delta)/(e+delta+2k). Starting from M_f, iterate (7) for the extras. Moment uniqueness proves the representation. It shows that the return-order law depends only on f and the multiset E, not on the ordering of cuts. The kernels commute for every permutation of the extras for which all intermediate parameters remain legal, by the same transform argument.

For fixed m,f,delta, larger sorted extra heights give stochastically smaller return orders. Indeed the tail product in (6) is prod_(l<v)(1-(j+delta)/(R+delta+2l)); each factor increases in R and decreases in j. Therefore K_delta(R,j), as a law of R', increases stochastically in R and decreases in j. Couple by quantiles at every sorted virtual step. This stochastic comparison need not hold for arbitrary ordinary (unweighted) B continuations, whose terminal weights are different.

## 4. Positive moments and exact tail constants

For a nonmountain let b=min(E)+delta>0, a0=b/2, and t be the multiplicity of the minimal extra. Put

    M_p(R) = Gamma((R+delta)/2)/Gamma((R+delta)/2-p).

For 0<p<a0 the arguments are positive, since min(E)<=f-1. The beta-geometric kernel has

    E[M_p(R') | R,j] = M_p(R) (j+delta)/(j+delta-2p)            (9)

when p<(j+delta)/2. Derive as in (7), with k replaced by -p: the remaining positive series is sum_(u>=0)(x-y)_u/(x+1-p)_u = (x-p)/(y-p), valid since y-p>0. Equivalently integrate the positive binomial series against the beta density. If p>=(j+delta)/2, the p-th ordinary power moment of R' is infinite, since its tail product is asymptotic to a positive constant times u^(-(j+delta)/2) by Stirling. Subsequent virtual increments only increase R. Iterating (9) yields the exact formula and sharp criterion

    E_Q[M_p(R)] = M_p(f) prod_(e in E)(e+delta)/(e+delta-2p),
    E_Q[R^p]<infinity iff 0<=p<a0.                             (10)

The equivalence uses M_p(R)~(R/2)^p as R grows. For a mountain the law is deterministic and all power moments are finite. For positive integer k<a0, (10) gives falling-factorial moments of (R+delta)/2-1. In particular the expected return order is finite exactly when min(E)+delta>2, in which case

    E[R+delta-2]=(f+delta-2) prod_(e in E)(e+delta)/(e+delta-2).

These are explicit, not recursively defined, moments for arbitrary states.

We can also identify the sharp leading tail constant. The positive convolution analysis in [general-excursion-agent7.md](general-excursion-agent7.md) proves for every fixed nonmountain w that W_w(m+H+2u) has a power-log asymptotic c u^(-1-eta)(log u)^lambda with c>0, eta>=0 and integer lambda>=0. Multiplication by g_delta(R)~(R/2)^(-delta/2) in (3) gives a regularly varying probability tail C x^(-a)(log x)^lambda, a>0, by integral comparison (here delta=0 is restricted to primitive). The moment criterion (10) forces a=a0. As p rises to a0, the product (10) has a pole of order t and

    lim_(p->a0-) (a0-p)^t E[M_p(R)]
      = M_(a0)(f) a0^t prod_(e+delta>b)(e+delta)/(e+delta-b).

On the other hand, summation/integration by parts gives E[R^p]=p integral_0^infty x^(p-1) Pr(R>x) dx. The power-log asymptotic, substitution y=log x, and truncation of any fixed initial interval give
    E[R^p] ~ a0 C Gamma(lambda+1)/(a0-p)^(lambda+1).
The gamma-ratio estimate M_p(R)/(R/2)^p=1+O(1/R) is uniform for p in a fixed compact neighborhood of a0 by Stirling. Thus the pole order must equal lambda+1=t. Comparing leading constants proves

    Pr_Q(R>x) ~ C_delta(w) x^(-a0) (log x)^(t-1),
    C_delta(w)=2^a0 M_(a0)(f) a0^(t-1)/(t-1)!
                 * prod_(e+delta>b)(e+delta)/(e+delta-b).        (11)

This gives exact primitive and regularized nonprimitive return-tail asymptotics. The earlier theorem for unregularized B-only continuation counts is different: it concerns all finite B histories, not just first mountain returns. Formula (11) gives a quantitative tool for studying interrupted excursions; it is a fixed-state asymptotic, not uniform in growing state size.

## 5. Exact diagnostics and status

[return_product7.py](../sims/return_product7.py) enumerates all Dyck states through order seven, using delta=2,4 and exact rational arithmetic. It passes 1,236 B harmonic rows, 4,094 A ratios, 4,094 regularized convolutions, 21,824 first-return masses through return order 22, 1,250 virtual products and 625 exact first-moment identities. The analytic proofs use the same previously documented Gauss transform, A17 bridge, A19 vector formula and A41 height identities. The diagnostic is not an all-order proof; no external priority clearance or end-to-end Lean claim. The extension to positive delta and virtual products may be useful for nonprimitive mass and explicit quantitative lower-tail bounds, but universal unimodality still requires an all-order coefficient inequality or effective finite cutoff.

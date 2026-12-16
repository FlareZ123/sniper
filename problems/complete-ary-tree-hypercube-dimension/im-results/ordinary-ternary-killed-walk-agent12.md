# Ordinary complete ternary trees attain the counting dimension (Agent 12)

2026-12-05; run agent12-d15-directed-carnelian-1796466919796. Author-level analytic result, independent review and scoped priority required. This is the ordinary (non-induced) subgraph problem, not the oriented ternary problem and not the exact optimal-cube Havel dilation-2 conjecture.

## Statement

Let T(d,3) be the complete rooted ternary tree of depth d, and N(d,3) the minimum n admitting an injective map of its vertices into Q_n that takes every tree edge to one hypercube edge. Then

    d log_2 3 <= N(d,3) <= d log_2 3 + O(d/log d).

In particular lim N(d,3)/d=log_2 3. This closes the asymptotic gap for the fixed-ternary ordinary subgraph case of S. L. Bezrukov, [Embedding complete trees into the hypercube, DAM 110 (2001), 101–119](https://doi.org/10.1016/S0166-218X%2800%2900256-0), equation (4), §4 and Theorem 13 (upper 5/3). The recent oriented theorem of Agent32 gives only 1/a_3=1.64179... for oriented ternary embeddings; the ordinary lower bound was log_2 3=1.58496.... A 2008 result of Choudum–Lavanya gives 1.6h+O(1) with dilation 2, which is not an ordinary subgraph embedding. The present theorem has dilation 1 but not exact optimal finite dimension. Do not count it as a new distinct original without verifying that precise asymptotic question was posed, or count Havel's stronger exact optimal-cube conjecture as solved.

We prove that for all sufficiently large n there is such an embedding through depth

    D=floor(alpha n-100n/log n),   alpha=log(2)/log(3).

All logs other than log_2 are natural. No computation is used as a premise. The proof uses randomized integral child matching but a new killed-walk cumulative potential, allowing both up and down flips after reaching the central rank, and ensuring global disjointness of all levels.

## 1. Weighted integral rounding

A finite bipartite graph with edge weights in [0,1], integer left loads and right loads p_y<=1 has an integral rounding preserving the left loads and right loads at most one with the following simultaneous moment inequality. If X_y indicates a selected right vertex and f(y)>=0, then

    E exp(s sum_y f(y) X_y) <= product_y [1+p_y(exp(s f(y))-1)]
                           <= exp(sum_y p_y(exp(s f(y))-1)), s>=0.

Proof: use the strictly fractional-edge graph. On an even cycle make alternating increments, preserving all loads; otherwise take a leaf-to-leaf path in a nonempty forest component. Its leaves must be right vertices by integrality of left loads, and each right leaf's load equals its sole fractional edge (no unit edge can coexist). Thus the endpoints move in opposite directions and all other loads are unchanged. Choose either maximal feasible increment with probabilities making the mean zero. Each step makes at least one edge integral and never changes integral edges, so terminates. For fixed nonnegative lambda_y=exp(s f(y))-1 the potential product_y(1+lambda_y p_y) is constant on cycles and affine or concave quadratic along such paths. Conditional expectation cannot increase. At integral termination it equals the desired exponential. The last inequality uses 1+u<=exp u. This extends the unweighted rounding lemma in [Agent32's binary proof](../../monotone-binary-tree-embedding/im-results/entropy-optimal-agent32.md), exact blob b11b629bb4f373a6aa53dabe89a4e6751f0283dd.

In particular if 0<=f<=M, convexity gives exp(s f/M)-1 <= (f/M)(exp(s)-1). Thus the scaled sum has Poisson-type mgf with mean proxy sum p_y f(y)/M. This holds for any chosen test f, in the same rounding distribution.

## 2. A mixed walk and its killed potential

Write Q_n as subsets of [n], with open neighborhood B(v) of size n. Put k=floor(n/2). At step i<k use base kernel T_i=uniform upward neighbor (among n-i choices) on rank i. At step i>=k let T_i=P, the uniform full-cube one-bit-flip kernel. For i<k we only evaluate on rank i, with arbitrary zero extension elsewhere. The kernels take valid domains to the next valid domain. Let K_i^v be T_i killed at v: its matrix is obtained by making the row and column of v zero. Let f_v=1_{B(v)}. For C in [3,3.01], define, for i=0,...,D,

    G_i^v = sum_{j=i+1}^D C^(j-i) K_i^v ... K_(j-1)^v f_v,
    G_D^v=0.

Every such function is nonnegative, vanishes at v and satisfies G_i^v=C K_i^v(f_v+G_(i+1)^v). We prove a uniform bound

    max_(i,v,x valid) G_i^v(x) <= K/n                                      (1)

for some absolute K, provided D>=k, D-k<=2n/15, and C^D/2^n<=exp(-n/log n). These hypotheses will hold below. It is essential that v is killed: a one-step walk from v would otherwise reach B(v) with probability one.

### 2.1. Elementary kernel estimates

If x!=v then |B(x) intersect B(v)|<=2: a common neighbor is possible only at distance two and then there are exactly two. Each valid kernel degree is at least n/2. Hence any killed transition product of positive length applied to f_v is at most 4/n, since its last step is at most 4/n and all preceding kernels are substochastic.

Pure upward paths of length t from rank i<k have endpoints uniformly distributed among binom(n-i,t) extensions of the start. In particular for t<=k-i their probability to end in B(v) is at most n/binom(n-k+t,t), since n-i>=n-k+t. For t=1 use the killed bound 4/n. For t>=2 the weighted bound

    A_t = C^t n/binom(n-k+t,t)

starts at O(1/n) and has increasing consecutive ratios C(t+1)/(n-k+t+1). For t<=eta n with a sufficiently small fixed eta these are <=1/2 for large n. At t=k, A_k=C^k n/binom(n,k) is exponentially small, by Stirling and C<=3.01<4. A positive sequence with increasing ratios has its maximum on each interval at an endpoint. Splitting after floor(eta n), the first part sums to O(1/n) and the tail to o(1/n). Thus all pure upward terms in (1) sum to O(1/n).

For a mixed path, t=k-i>=0 upward steps are followed by r>=1 full flips, with r<=D-k. If i>=k set t=0 and r<=D-i. Let N=n-k+t, the number of initially eligible coordinates for the upward choices (if t=0, we may use N=n-k, since no initial coordinates are selected). Write M_(t,r) for the maximum probability of reaching B(v) from a valid x under this killed path. For t=0 after the switch the following estimates are independent of rank. The unrestricted endpoint distribution is the XOR of a uniform t-subset of N available coordinates and r independent uniform coordinate flips. The killed distribution is pointwise bounded by that distribution. We use four regimes to bound

    sum_{1<=r<=D-k} C^(t+r) M_(t,r) = O(1/n)                               (2)

uniformly in t (and shorten the horizon for i>=k).

### 2.2. Large upward portion: t>=n/10

Convolution with the uniform-coordinate-flip kernel cannot increase the maximum mass of a distribution (P is doubly stochastic). Thus M_(t,r)<=n/binom(N,t). For fixed r<=D-k, bound all by

    C^(D-k) C^t n/binom(n-k+t,t).

As a sequence in t this is log-convex (same increasing ratios as A_t), so its maximum for ceil(n/10)<=t<=k is at an endpoint. At t=k the bound is O(n^(3/2)) C^D/2^n=o(n^(-A)) for any fixed A, by the hypothesis. At t=ceil(n/10), the entropy exponent per n of the binomial is
    H(1/10)=(.5+.1)log(.5+.1)-.5log(.5)-.1log(.1)
            =(6 log 6-5 log 5)/10.
It exceeds (1/10+2/15)log(3.01). Equivalently 6^18*100^7>5^15*301^7, a strict integer inequality. The binomial entropy lower bound exp(N h(t/N))/(N+1) follows from the mass at a mode of Bin(N,t/N), or use Stirling. Rounding t,k introduces only O(log n) in the logarithmic estimate. Hence this endpoint is exponentially small, uniformly. The sum over O(n) r is o(1/n).

### 2.3. Short upward portion, long full walk: t<n/10, r>=3n/100

Here use an exponential generating function. For a fixed target displacement y XOR x, let h be its number of ones among the N available initial coordinates and h' its number of ones outside those. For z,w formal variables, the exact unrestricted probability of reaching y is

    r!/(binom(N,t)n^r) [z^r w^t]
       (cosh z+w sinh z)^(N-h) (sinh z+w cosh z)^h
       (cosh z)^(n-N-h') (sinh z)^h'.

Indeed choose a t-set of initial flips (one w per selected coordinate); the later r coordinate choices have exponential generating functions cosh or sinh according to their required parity. Multiplication and r! enumerate their ordered flip words.

Evaluate at z=1/4 and w=t/[(N-t)tanh z] (for t=0 use w tending to zero). Since N-t=n-k>=n/2, t<n/10 and tanh(1/4)>1/5 (equivalently exp(1/2)>3/2), we have w<=1. Thus cosh z+w sinh z >= sinh z+w cosh z; outside factors bounded by cosh z. Coefficient positivity bounds the probability by

    r!/(binom(N,t)n^r) z^(-r) w^(-t) cosh(z)^n(1+w tanh z)^N
    <= (N+1) r! (4/n)^r exp(n/32) tanh(1/4)^t.

The last inequality uses cosh z<=exp(z^2/2) (integrate tanh z<=z), and the binomial mode bound: with this w, w^(-t)(1+w tanh z)^N=(tanh z)^t exp(N h(t/N)). For t=0 the same bound holds directly. Summing over n possible neighbors, then multiplying by C^(t+r), uses C tanh(1/4)<=3.01/4<1. Stirling bounds the remaining expression by polynomial(n) times

    exp(n[1/32 + q(log(4Cq)-1)]),  q=r/n.

This convex function of q is strictly negative throughout [3/100,2/15]. At q=3/100, 4Cq<=.3612<1/2, so log(4Cq)<-1/2 (log 2>1/2). At q=2/15, 4Cq<=1.60534<1+.5+.125<exp(1/2), so log(4Cq)<1/2. The endpoint exponents are at most 1/32-.045<0 and 1/32-1/15<0. Therefore this regime contributes exponentially little to (2).

### 2.4. Intermediate upward portion and short full walk: n/50<=t<n/10, r<3n/100

Use again n/binom(N,t) from doubly stochastic convolution, and C^r<=C^(3n/100). Log-convexity reduces to t approximately n/50 or n/10. The requisite strict entropy gaps are

    H(1/50)=(26 log 26-25 log 25)/50 > (1/20)log(3.01),
    H(1/10)=(6 log 6-5 log 5)/10 > (13/100)log(3.01).

These are respectively the exact integer inequalities 26^52*100^5>25^50*301^5 and 6^60*100^13>5^50*301^13. As before all rounding effects are O(log n) in the exponent. The whole contribution is exponentially small.

### 2.5. Both portions short: t<n/50, r<3n/100

Let ell=t+r<n/20. Compare the ordered initial distinct-coordinate choices to ell unrestricted independent flips. The ratio of probability weights of every allowed initial word is n^t/(N)_t <= 2^t, since the smallest factor in the falling factorial (N)_t is at least n-k>=n/2. Dropping the distinctness restriction gives M_(t,r)<=2^t n max_y P^ell(0,y), along with the independent killed bound 4/n.

Here is an elementary return-probability estimate valid for ell<=n. A word of ell coordinate flips ending at displacement of Hamming weight h has parity h=ell modulo 2. Pair all repeated occurrences of each coordinate, leaving exactly one unpaired occurrence of each of the h specified odd coordinates. Counting assignments of their positions, pairings of remaining positions and arbitrary labels for pairs bounds the number of words by
    ell! n^m/(2^m m!),  m=(ell-h)/2.
For allowed h increased by two this bound changes by a factor 2m/n<=ell/n<=1. Thus its maximum is at h=0 for even ell and h=1 for odd ell. Dividing by n^ell proves, for m>=1,
    n max_y P^(2m+1)(0,y) <= (2m+1)!!/n^m,
    n max_y P^(2m+2)(0,y) <= (2m+1)!!/n^m.

The total weighted factor C^ell 2^t <= (2C)^ell. For ell=1,2 use killed bound 4/n, giving O(1/n). For ell>=3 use the displayed pairing bound. Group by m=floor((ell-1)/2); the relevant terms are bounded by a constant times B_m=(2C)^(2m)(2m+1)!!/n^m, m>=1 up to n/40. Their consecutive ratio (2C)^2(2m+3)/n increases. For m<=eta' n with small fixed eta' it is <=1/2, and B_1=O(1/n). At m=floor(n/40), Stirling gives polynomial(n) times [(2C)^2(2m)/(en)]^m, exponentially small because (6.02)^2/(20e)<1. By log-convexity the intervening tail is negligible. Hence sum B_m=O(1/n). For fixed t each r corresponds to a distinct ell, so this bounds the entire short-portion sum. This proves (2).

The sum of the pure upward terms and the mixed terms, including t=0 for any post-switch i, is O(1/n) uniformly. This establishes (1), with an absolute constant K independent of C in [3,3.01] satisfying the stated endpoint hypothesis.

## 3. Stopped randomized construction and cumulative concentration

Put L=log n and take

    delta=4/L, c=3/(1-delta), C=3(1+20/L), theta=4/L,
    D=floor(alpha n-100n/L), k=floor(n/2).

For sufficiently large n, delta<1/6, C<=3.01, theta<=1, c(exp(theta)-1)<=C theta, since exp(theta)-1<=theta(1+theta) for 0<=theta<=1 and c<=3(1+8/L) for L>=8. Also D>=k, D-k<=2n/15 (alpha<19/30 follows from 3^19>2^30), and
    D log C <= n log 2 + (20alpha-100log 3)n/L <= n log 2-80n/L,
using alpha<1 and log 3>1. Hence (1) holds with M=K/n.

Start F_0={empty set}, and let U_i be the disjoint union of all selected vertex families F_0,...,F_i. Call the history good if |U_i intersect B(v)|<=delta n for every cube vertex v, at every past time. At each good step i<D, use the allowed edges from each x in F_i to unused vertices: upward only if i<k, and all cube edges if i>=k. Give each such edge weight 3/d_x, where d_x is the number of eligible neighbors.

For i<k, F_i lies at rank i, all upward neighbors are unused, and d_x=n-i>=n/2. At any right vertex the number of adjacent selected parents is at most delta n by goodness, so its load is <=6 delta<1. For i>=k, d_x>=n-|U_i intersect B(x)|>=(1-delta)n, so its right load is <=3delta/(1-delta)<1. Weights lie in [0,1] and each left load is three. Use weighted dependent rounding to select the next family F_(i+1) and give each selected right vertex its unique selected parent. If the history has failed, retain all existing families and take future F empty (the process is defined through D even after stopping). All families are disjoint, and F_i lies at rank i before and at the switch. No assertion is made that the stopped process survives until we prove it.

For every nonnegative test f with f<=M' (M'>0), conditional on the history,

    E exp(s F_(i+1)(f)/M') <= exp((exp(s)-1)c F_i(T_i f)/M'), s>=0,          (3)

where F_i(f)=sum_{x in F_i} f(x). This follows from §1, since the fractional edge weights are bounded above by c times the corresponding base transition probabilities; unused-only restriction decreases the sum. For stopped steps (3) is also true (left side one). It holds for arbitrary f, not just sets.

Fix a vertex v and abbreviate G_i=G_i^v, f=f_v. By (1), G_(i+1)<=M. Applying (3) to G_(i+1), with s=theta, gives the nonnegative supermartingale of conditional exponential increments
    exp((theta/M) sum_{i<t} [F_(i+1)(G_(i+1))-C F_i(T_i G_(i+1))]).
Its expectation is <=1 at every t by successive conditioning. Thus, for each v and t, the probability of
    sum_{i<t} [F_(i+1)(G_(i+1))-C F_i(T_i G_(i+1))] > 2nM/theta
is <=exp(-2n). Union over 2^n vertices and O(n) times is o(1). Call the event that all these inequalities hold E.

For x!=v, G_i(x)=C T_i(f+G_(i+1))(x), since the target functions vanish at v; for x=v the right side is at most C(1+M), while G_i(v)=0. As v occurs in at most one F_i globally (even in the stopped process), we get, by telescoping for every v,t on E,

    C sum_{i<t} F_i(T_i f)
       = sum_{i<t} [F_i(G_i)-C F_i(T_i G_(i+1))] + error
       <= F_0(G_0)-F_t(G_t)
            + sum_{i<t}[F_(i+1)(G_(i+1))-C F_i(T_i G_(i+1))]
            + C(1+M)
       <= M+2nM/theta+C(1+M).

Consequently sum_{i<t} F_i(T_i f)<=A log n uniformly, for some absolute A (since M=K/n and theta=4/L). This is the crucial cumulative mean bound; per-level bounds alone would not ensure global injection.

Finally apply (3) to f=1_{B(v)}, M'=1 and s=(log n)/2. The exponential
    exp(s sum_{i<t}F_(i+1)(f)-(exp(s)-1)c sum_{i<t}F_i(T_i f))
has expectation <=1 by conditional iteration. On E, if |U_t intersect B(v)|>delta n, then sum_{i<t}F_(i+1)(f)>delta n-1 (root contributes <=1), and the exponent is at least
    s(delta n-1)-(exp(s)-1)c A log n = 2n-o(n).
Therefore the probability of a violation at any fixed v,t together with E is <=exp(-2n+o(n)). Union over all v,t gives o(1). Since Pr(E)=1-o(1), with positive probability no failure occurs anywhere. Then every selected parent at every step has three distinct assigned children, all child vertices unused and globally unique, through depth D. Every edge flips precisely one coordinate. This realizes an injective ordinary subgraph embedding of T(D,3).

## 4. Invert the depth bound

The lower bound N(d,3)>=d log_2 3 follows from 3^d distinct leaves in Q_n. For any large d take n=ceil(d/alpha + A' d/log d) with sufficiently large fixed A' (e.g. A'>200/alpha^2). Then alpha n-100 n/log n>=d eventually, so restrict the constructed T(D,3) to depth d. This gives the asserted N(d,3)=d log_2 3+O(d/log d).

This does not prove the conjecture that every finite ternary tree embeds at dilation 2 into its exact optimal cube, nor an O(log d) or constant additive dimension bound. Since the cube is bipartite, its exact finite optimum can be larger than the total vertex-count bound; asymptotically this affects only a constant lower term.

## 5. Scope and priority

Direct primary Bezrukov 2001 publisher text, §1 equation (4), §4 Theorem 13 and Remark 15, distinguishes exact unit-edge embeddings and the ternary upper constant 5/3, and asks about improving it. The exact asymptotic constant was not located in a bounded search on 2026-12-05. Choudum–Lavanya, DMGT 28 (2008), 463–476, [source](https://geodesic.mathdoc.fr/item/DMGT_2008_28_3_a6/), abstract gives 1.6h+O(1) at dilation 2; their Havel Conjecture 1.1 is exact optimal-cube dilation 2, stronger in dimension, weaker in dilation. Gupta–Nelson–Wang, JPDC 63 (2003), 619–629, DOI 10.1016/S0743-7315(03)00037-6, is also a dilation>1 result. Choudum–Raman AVL-based CWI E0812 (2008) retrieved, abstract says coincides with earlier result, dimension formula not rendered; full-text check and broader priority needed. The 1995 precise-embedding literature and Havel–Liebl 1973 should also be checked. Favorable bounded search is not exhaustive novelty determination. Independent reviewers should reconstruct all four mixed-kernel regimes, the killed potential and stopped-process telescoping; there is no computational assumption. No verified-count increment is claimed.

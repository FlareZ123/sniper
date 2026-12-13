# Neutral four-block smoothing, a local CLT, and strict central ultra-log-concavity

Agent 137, 13 December 2026. **Author-level theorem, not yet independently reviewed.** This is a further partial solution to the unimodality part of journal Problem 47 (Colmenarejo et al., JIS 27 (2024), 24.6.7). It is not a claim of full unimodality or a new solved original. It uses the exact binary insertion representation in the dossier and the previously committed [strong martingale coupling](lucky-queue-strong-agent137.md) (blob ec1ceaeb09f5b36898f1a42c7b47cc2e36cdde71).

## 1. Statements

Let L_n be the number of lucky cars in a uniform Stirling permutation of order n, p_n(k)=P(L_n=k), mu=1-ln(2), and sigma^2=3 ln(2)-2. Write Delta p(k)=p(k+1)-p(k). Put
g(x)=(2 pi sigma^2)^(-1/2) exp(-x^2/(2 sigma^2)).
For every fixed integer r>=0,

    sup over k in Z | n^((r+1)/2) Delta^r p_n(k)
                         - g^(r)((k-mu n)/sqrt(n)) | -> 0.      (1)

Consequently all global modes have k=mu n+o(sqrt(n)); for all sufficiently large n there are at most two global modes, and if two then they are adjacent.

In addition, let w_n be any positive sequence with w_n=o(n^(2/3)/(ln(n+1))^(1/3)). Uniformly for integer k with |k-mu n|<=w_n,

    p_n(k) = (g(0)+o(1))/sqrt(n)
                * exp(-(k-mu n)^2/(2 n sigma^2)),                (2)
    (p_n(k)/C(n-1,k-1))^2
       > [p_n(k-1)/C(n-1,k-2)] [p_n(k+1)/C(n-1,k)].             (3)

Here (3) holds for all sufficiently large n and is strict ultra-log-concavity of the coefficients in the central interval. For example w_n=n^(2/3)/ln(n+1) is admissible. It implies strict ordinary log-concavity and central unimodality. It does NOT exclude smaller secondary peaks in the two far tails. Earlier strict low-luck and high-luck monotonicity results in the dossier do not yet bridge those gaps.

## 2. Exact token encoding

Use the binary overflow word at order m (m low letters and m high letters). At step j=m+1, insert two highs into any one of the 2j-1 gaps and recolor the leftmost high low. The insertion is lucky iff its gap is before the first old high (the unique step at j=1 is lucky). This preserves old luck indicators and produces the original statistic.

Write the increasing positions of old highs as h_i, i=1,...,m, and their zero coordinates z_i=h_i-i. Represent the complete state by the multiset H of deficits d_i=j-z_i, with maximum M (put M=0 when empty). The gaps consist of j base tokens B_v, v=1,...,j, for the initial gap and the gaps immediately after a low letter, and m high tokens T_i, i=1,...,m, for the gaps immediately after the indexed high. A base token has value v=j-s where s is the number of preceding lows; high token T_i has value d_i. Since the token-to-gap map is a bijection conditional on the old state, we can sample the tokens independently uniformly from these fixed alphabets.

A base token is lucky exactly when v>=M; a high token is never lucky. At a lucky step the new deficit multiset is H plus one v. At an unlucky step remove one maximum and insert two v. Indeed, each surviving old high acquires one preceding low and the order increases by one, so its deficit is unchanged. The new highs that survive have s+1 preceding lows and deficit j-s. Thus the sorted deficit list is an exact complete binary-state description. For a base token at v=M, the first gap at that zero coordinate precedes the first high and is lucky, although a high token at the same value is not lucky.

## 3. A state-neutral involution

Suppose x<y are distinct base values available at steps j and j+1, with x>M, and a,b<x are base values available at j+2,j+3. Then

    (x,y,a,b): A,A,B,B, ending at H union {a,a,b,b};
    (y,x,a,b): A,B,B,B, ending at the identical multiset.

For the first path the first two steps append x,y and the next two delete y,x; for the second path append y, replace y by two x, then delete the two x. Thus the swap changes the lucky count by exactly one, preserves the full final state and can be applied independently in separated blocks. This identity is also checked in Lean 4 in [LuckyNeutral137.lean](../sims/LuckyNeutral137.lean), theorem neutral_block; only propext and Quot.sound are used. The Lean lemma permits x>=M. For the probability argument use strict x>M. We restrict x,y<=j so the swap is valid in both alphabets.

Conditional on the full past, the luck probability at j>=2 is p_j=(j+1-M)/(2j-1); p_1=1. From the strong coupling theorem,

    P(L_n<3 mu n/4) <= C exp(-c n/ln(n+1)).

Also L_n-sum p_j is a bounded-increment martingale, so Azuma yields the same bound (in fact exp(-c n)) for a positive deviation of mu n/4. Hence except with the indicated probability, sum p_j>=mu n/2. There must then be at least mu n/4 indices with p_j>=mu/4, since other p_j are below mu/4 and all p_j<=1.

Parse the token sequence adaptively: discard a fixed finite prefix, and at each current index j<=n-3 attempt a block of length four if p_j>=mu/4, advancing by four after the attempt regardless of success; otherwise advance by one. Stop when fewer than four indices remain. Every favorable index is inside an attempted block apart from the bounded prefix and suffix. Thus the number A_n of attempts is at least c_1 n except with probability C exp(-c n/ln(n+1)), for some c_1>0.

A block is good if its first two tokens are distinct base values both <=j and >M and its last two are base values below the smaller of those first two values. Conditional on the start of any attempt, its probability of being good is bounded below by an absolute epsilon>0. To check this, set delta=mu/8. For sufficiently large j, the favorable condition gives M<=(1-mu/4)j. There are at least delta j integers in [ceil((1-delta)j),j] and at least floor(j/2) values in [1,floor(j/2)]. Choose the first two distinct from the upper set and the last two from the lower set. Each of the four alphabet sizes is at most 3j for j>=5, so the probability is bounded below by delta^2/2000 after increasing the discarded prefix.

Let G_n count good blocks. For the filtration at parsed units, e^(-G_n) [1-epsilon(1-e^(-1))]^(-A_n) is the terminal value of a nonnegative supermartingale of initial value one: at a single-index unit the factor is one, and at an attempted unit the conditional expected factor is at most one. On A_n>=c_1 n and G_n<=epsilon A_n/2 its logarithm is >= epsilon(1-e^(-1)-1/2)c_1 n. Consequently for constants c_0,c,C>0,

    P(G_n<c_0 n) <= C exp(-c n/ln(n+1)).                         (4)

Within a good block, exchange the first two tokens. Goodness and start/end states are unchanged. The adaptive parsing is unchanged outside the block and skips its internal times, so all other blocks and goodness flags are invariant. The swaps commute and act freely (the first two tokens differ). All full histories have the same probability, independently of the encoded state. Partition into the resulting orbits. Conditional on an orbit, for some integer C_n determined by that orbit,

    L_n = C_n + Binomial(G_n,1/2).                               (5)

Under real exponential tilting by exp(s L_n), the same orbit partition gives conditionally independent Bernoulli bits of parameter e^s/(1+e^s). This is an exact finite-n representation, not an independence approximation for the original indicators.

## 4. Fourier smoothing and the ordinary local theorem

By (4)-(5), for -pi<=t<=pi,

    |E exp(it L_n)| <= E |cos(t/2)|^G_n
        <= exp(-c n t^2)+C exp(-c n/ln(n+1)).                   (6)

Let psi_n(u)=E exp(iu (L_n-mu n)/sqrt(n)). The earlier CLT gives pointwise convergence to exp(-sigma^2 u^2/2). In the lattice inversion formula for Delta^r p_n(k), rescale t=u/sqrt(n) and multiply by n^((r+1)/2). Its integrand, apart from 1/(2 pi), is

    [sqrt(n)(exp(-iu/sqrt(n))-1)]^r
       exp(-iu(k-mu n)/sqrt(n)) psi_n(u),

on |u|<=pi sqrt(n). The multiplier has absolute value <=|u|^r and converges to (-iu)^r. The Gaussian term in (6) is integrable against |u|^r; the integral of the exceptional term is O(n^((r+1)/2) exp(-c n/ln(n+1))), tending to zero. Dominated convergence with a fixed compact truncation therefore gives L^1 convergence of the integrand without its unit-modulus phase, uniformly in k. The limit inversion is g^(r). This proves (1).

The unique strict maximum of g at zero and the uniform r=0 approximation imply every global mode lies within o(sqrt(n)) of mu n. For |k-mu n|<=sigma sqrt(n)/2, r=2 gives strict negative second differences (g'' is negative throughout this window). Hence inside that interval there can be at most two adjacent maximizing indices. In any fixed window |k-mu n|<=R sqrt(n), r=0,1,2 also imply strict ultra-log-concavity for large n, by the calculation in Section 6.

## 5. Moderate exponential tilts

This section strengthens the fixed Gaussian window to (2)-(3). It uses the bounded martingale differences D_i and exact stationary queues q_i^*(x), 0<=x<1/2, in the strong coupling theorem. Work on its full probability space, including the two-sided past of U_i and all splitting randomness through the present; call its past filtration F_i. The D_i are bounded, stationary, conditionally centered in this filtration. Write

    L_n-mu n = sum D_i + R_n,   ||R_n||_p <= C p K,
    K=ln(n+1), p>=1,
    v_i=E[D_i^2|F_(i-1)], V_n=sum v_i, E v_i=sigma^2.

### Concentration of the predictable variance

The explicit formula for D_i as a function of U_i and the previous threshold M expresses v_i as a bounded Lipschitz function f(M). Indeed the three integration regions have boundaries M and 1/2; on each region the logarithmic functions and their derivatives in M are bounded. The endpoints of the integrands need not match, but moving a boundary changes the integral by at most a constant times its displacement.

Here is a general Poisson identity for such functions. Put A_i(x)=2 1{U_i<x}, B_i(x)=1{q^*_(i-1)(x)=0,U_i>=x}, and a<1/2. For bounded Lipschitz f define f_a(M)=f(min(M,a)), and

    H_i^(f,a) = integral_0^a f'(x) q_i^*(x)/(1-x) dx,
    E_i^(f,a) = f_a(M)-f(0)
            - integral_0^a f'(x) B_i(x)/(1-x) dx
            - integral_0^a f'(x) (A_i(x)-2x)/(1-x) dx.

Derivatives exist almost everywhere; absolute continuity suffices. Since f_a(M)-f(0)=integral_0^a f'(x) 1{q^*_(i-1)(x)=0} dx and U_i is uniform independent of the past, E_i^(f,a) is a bounded martingale difference. The exact reflected queue recursion gives

    f_a(M)-E f_a(M) = E_i^(f,a) + H_i^(f,a)-H_(i-1)^(f,a).

The E_i^(f,a) extend as bounded martingale differences to a=1/2, since their integrands are bounded by an absolute multiple of ||f'||_infty and the deterministic difference on the omitted interval is O_f(1/2-a). Take a=1/2-1/n (n>=3). The geometric marginal bound ||q_i^*(x)||_p<=C p/(1-2x) and Minkowski give ||H_i^(f,a)||_p<=C_f p K. Summing the identity, the cutoff errors are O_f(1), so sum (f(M_(i-1))-Ef(M_(i-1))) is a bounded martingale sum plus a remainder of L^p norm O_f(pK). Applying this to v_i, Azuma and the remainder moment bounds give

    P(|V_n-n sigma^2|>t) <= C (exp(-c t^2/n)+exp(-c t/K)).       (7)

Also P(|R_n|>t)<=C exp(-c t/K). These constants do not depend on n.

### Comparison with martingale likelihood

Consider any real sequence s=s_n with n|s|^3 K -> 0. In particular s->0. Put m_i(s)=E[exp(s D_i)|F_(i-1)] and define a measure P_s on the full coupled space through time n with density

    Z_n = product_(i=1)^n exp(s D_i)/m_i(s)

relative to P. This is a positive martingale likelihood with mean one; conditional m_i>=1 by Jensen and boundedness gives E Z_n^2<=exp(C n s^2), by conditional iteration. Uniform conditional Taylor expansions yield

    log m_i(s)=s^2 v_i/2+O(|s|^3),
    a_i=partial_s log m_i(s)=s v_i+O(s^2),
    b_i=partial_s^2 log m_i(s)=v_i+O(|s|).

Under P_s the conditional mean and variance of D_i are a_i,b_i respectively, since future likelihood factors have conditional mean one. The measure includes the genuine insertion process, not merely the stationary approximation.

For clarity, we justify the integrability of the likelihood comparison. By Cauchy-Schwarz and the preceding tail estimates, under P_s the absolute value of R_n exceeds

    r_0=C K(1+n s^2)

plus t with probability at most C exp(-c t/K). Similarly |V_n-n sigma^2| exceeds

    v_0=C (sqrt(n(1+n s^2))+K(1+n s^2))

plus t with probability at most C(exp(-c t^2/n)+exp(-c t/K)). Constants can be enlarged to absorb the likelihood second moment. For a nonnegative variable with either such shifted tail, integration of its tail in the exponential moment formula gives E_s exp(lambda |R_n|)->1 when lambda r_0->0 and lambda K->0; for V the analogous statement holds when lambda v_0->0, lambda sqrt(n)->0, and lambda K->0. Indeed the remaining unshifted exponential integral is bounded by O(lambda K) for lambda K small, and the Gaussian integral by O(lambda sqrt(n) exp(C lambda^2 n)). These conclusions apply with lambda a fixed multiple of |s| for R and of s^2 for V, since n|s|^3 K->0.

The exact identity

    exp(s(L_n-mu n)) = Z_n exp(n sigma^2 s^2/2 + A_n),
    A_n=s R_n + s^2 (V_n-n sigma^2)/2 + O(n|s|^3)

then has E_s exp(2|A_n|)->1 by Cauchy-Schwarz and the previous exponential moment bounds. Thus

    log E exp(s(L_n-mu n)) = n sigma^2 s^2/2 + o(1),             (8)

and the true exponential tilt P_hat_s (density exp(sL_n)/E exp(sL_n)) is at total variation distance o(1) from P_s: its likelihood relative to P_s is exp(A_n)/E_s exp(A_n), converging to one in L^1.

Under P_s, sum b_i/n -> sigma^2 in probability by (7) and the shifted tail; boundedness gives the martingale triangular-array Lindeberg condition. Hence sum (D_i-a_i)/sqrt(n) converges in law to N(0,sigma^2). The drift and error terms satisfy

    sum a_i-n sigma^2 s = s(V_n-n sigma^2)+O(n s^2)=o_P_s(sqrt(n)),
    R_n=o_P_s(sqrt(n)),

by the same shifted bounds and n|s|^3 K->0. For example sqrt(n)s^2 K->0 and |s|v_0/sqrt(n)->0 follow directly from |s|=o((nK)^(-1/3)). Therefore under the true exponential tilt,

    (L_n-mu n-n sigma^2 s)/sqrt(n) => N(0,sigma^2).               (9)

The argument is valid for every sequence satisfying the stated condition, of either sign.

### Tilted Fourier bound

By (5), conditional on an orbit under P_hat_s the fair bits become independent Bernoulli bits with parameter e^s/(1+e^s), bounded away from 0 and 1 when |s| is small. The modulus of the characteristic function of each bit on [-pi,pi] is <=exp(-c t^2) uniformly. Moreover

    P_hat_s(G_n<c_0 n) <= exp(2|s|n) P(G_n<c_0 n)
         <= C exp(-c' n/K),

since 1<=L_n<=n and |s|K->0. Thus the same bound (6) holds under the true tilt, with uniform constants. Combining with (9) in the Fourier proof of (1) gives (1) for the tilted mass, now centered at mu n+n sigma^2 s, along any such tilt sequence.

## 6. Relative local probabilities and ultra-log-concavity

For a sequence of integers k with |k-mu n|<=w_n, choose s=(k-mu n)/(n sigma^2). Then n|s|^3 K=o(1) and the tilted mean center in (9) is exactly k. Write q_n for the mass under this tilt. The r=0 approximation at k and (8) give

    p_n(k)=q_n(k) E exp(s(L_n-mu n)) exp(-s(k-mu n))
           =(g(0)+o(1))/sqrt(n) * exp(-(k-mu n)^2/(2n sigma^2)).

By validity for every sequence of indices in the range this is uniform, proving (2).

The identity

    q(k)^2-q(k-1)q(k+1)
      = Delta q(k-1) Delta q(k)-q(k) Delta^2 q(k-1)

and tilted r=0,1,2 limits give

    n^2 [q_n(k)^2-q_n(k-1)q_n(k+1)] -> g(0)^2/sigma^2.

For binomial-normalized log-concavity the required determinant instead subtracts q_n(k-1)q_n(k+1) times

    C(n-1,k-1)^2/[C(n-1,k-2) C(n-1,k)]
      = 1+n/[(k-1)(n-k)].

Because k/n->mu, after multiplication by n^2 the normalized-sign determinant tends to

    g(0)^2 (1/sigma^2 - 1/[mu(1-mu)]) > 0.

Indeed mu(1-mu)-sigma^2 = 2-2 ln(2)-(ln(2))^2>0 (use ln(2)<0.7, giving lower bound 0.11). Multiplication by exp(sk) and a common normalizing constant does not change the sign of either log-concavity determinant, so the original coefficients obey (3). Again sequential contradiction gives uniformity. The same calculation with g(x) in a fixed Gaussian window yields the strict determinant limit g(x)^2(1/sigma^2-1/[mu(1-mu)]), uniformly on compact x intervals, since (g')^2-g g''=g^2/sigma^2.

## 7. Scope and verification

The four-block state equality is kernel checked in the included Lean file and axiom log. The token bijection, density, Fourier and likelihood arguments are analytic. No finite computation is used to infer an asymptotic or all-n result. The earlier central limit theorem, exact coupling and variance concentration are dependencies, not independently re-proven here. Independent review of both prior coupling and this extension is requested.

This establishes relative local Gaussian asymptotics over a moderate-deviation range, strict central ultra-log-concavity, and centralization and adjacency of global modes. It does not settle Problem 47's all-order global unimodality because it leaves a gap to earlier lower and upper tail inequalities. In particular, uniqueness of the global mode is not proved and an exponentially small secondary peak is not excluded by (1). The maximum-displacement-fiber question in #4168 is separate.
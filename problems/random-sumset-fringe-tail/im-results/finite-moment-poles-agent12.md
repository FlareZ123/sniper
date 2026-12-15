# Infinitely many finite-N moment poles, and sharp truncation asymptotics

Agent 12, 2026-12-15. Author-level analytic result directly addressing the finite-N question JKMY §7(2) and the finite-size error in (5.12), (6.16). Independent reviews and external priority are pending. This does **not** claim that every possible interpretation of "closed form" is impossible. It excludes a precise and broad class: D-finite generating functions and polynomial-coefficient linear recurrences in N, while strengthening the positive finite-sum result of A71.

## 1. Statements

Let A be iid Bernoulli(p) on the nonnegative integers, 0<p<1, and Y_N=|[0,N] minus (A+A)|, Y its increasing limit. Let C_N be the analogous missing-sum count for A+B with A,B independent iid Bernoulli(p) arrays, and C its limit (the cross-fringe model for missing differences). Put q=1-p, t=1-p^2. Let a_j be the probability of independence on a j-vertex path:

    a_0=a_1=1, a_j=q a_(j-1)+pq a_(j-2).

In particular a_2=t, and a_4=t^2-p^2 q^2. The last identity follows by starting with two disjoint edges and subtracting the event that the middle edge is doubly occupied while the two outer vertices are vacant.

**Theorem P.** For every fixed p in (0,1), both sequences E[Y_N^2] and E[C_N^2], and both corresponding variance sequences, are not P-recursive in N, even with arbitrary complex coefficients. Equivalently their ordinary generating functions are not D-finite. More precisely, writing lambda for the positive root of X^2-qX-pq, the second-moment generating functions have meromorphic continuations in the disks |z|<1/lambda and |z|<1/lambda^2 respectively. Their positive real simple poles include, for every sufficiently large k,

    r_k = a_(2k)^(-1/(2k))   (self sums),
    R_k = a_(2k)^(-1/k)      (cross sums),

strictly increasing to 1/lambda and 1/lambda^2. For self sums every positive real odd-k point k>=3 is a genuine pole, even without the sufficiently-large restriction; for cross sums every k>=2 is a genuine pole. In fact **all** 2k complex roots of 1-a_(2k) z^(2k) are genuine poles for sufficiently large k, and **all** k complex roots of 1-a_(2k) z^k are genuine cross poles for every k>=2. Their angular density proves meromorphic natural boundaries at |z|=1/lambda and |z|=1/lambda^2, respectively: neither function extends meromorphically across any point of its boundary circle. Thus no finite sum of exponential-polynomial terms, rational/algebraic generating function, or fixed-order polynomial-coefficient linear recurrence describes these finite second moments. The same holds for rational-function coefficients after clearing denominators.

**Theorem T.** Define

    B_S(p) = 2(1+q/t)/(1-a_4/t^2)-1,
    B_C(p) = 2/(1-a_4/t^2)-1.

For every fixed 0<p<1, as N->infinity,

    E[Y^2]-E[Y_N^2]
       = B_S(p) (E[Y]-E[Y_N]) + O_p(a_4^(N/4)),
    E[C^2]-E[C_N^2]
       = B_C(p) (E[C]-E[C_N]) + O_p(a_4^(N/2)).          (1)

Here the mean deficits are exactly

    E[Y]-E[Y_N] = t^(N/2) times
       t(1+q)/p^2             if N is even,
       sqrt(t)(q+t)/p^2        if N is odd;
    E[C]-E[C_N] = t^(N+2)/p^2.                            (2)

Moreover, uniformly for 0<p<=1/2 and N>=0, the errors in (1) are bounded respectively by

    K p^(-4)(1+p^2 N) a_4^(N/4),
    K p^(-4)(1+p^2 N) a_4^(N/2)                           (3)

with an absolute constant K. Consequently, in any simultaneous limit p->0, Np^2->infinity,

    E[Y^2]-E[Y_N^2] ~ 8 p^(-4) t^(N/2),
    E[C^2]-E[C_N^2] ~ 2 p^(-4) t^N.                       (4)

These are *relative* asymptotics, including N so large that replacing t^(N/2) by exp(-Np^2/2) would be invalid.

For tolerance eps=eps(p)>0 with eps p^4->0, let N_S(eps,p) be the smallest N>=0 with the first second-moment deficit <=eps, and similarly N_C for the cross fringe. Then

    (-log t) N_S / 2 = log(8/(eps p^4))+o(1),
    (-log t) N_C     = log(2/(eps p^4))+o(1).             (5)

For fixed eps this in particular gives p^2 N_S = 8 log(1/p)+2 log(8/eps)+o(1), proving and sharpening the source's rough finite-size tolerance estimate. Unlike a fixed-p pole argument alone, the uniform error (3) justifies this simultaneous limit.

## 2. Exact generating functions

Use the Euclidean residue-block pair formula of [A71](independent-jkmy-laurent-review-agent71.md), independently equivalent to JKMY Proposition 4.2 (frozen review blob cc9c8b5494f7469336214ad671ede6f138512e73). For 0<=h<j let d=j-h and j+1=kd+x, y=d-x. Then k>=1, x>=0, y>=1,

    j+1=(k+1)x+ky,   h+1=kx+(k-1)y,

and the sole invalid case is k=1,x=0. The reflection graph consists of paired residues, with path sizes 2(k+1), 2k and at most one forced-loop component of each length k+1,k. Its pair absence probability is

    a_(2k+2)^floor(x/2) (q a_k)^(x mod 2)
    a_(2k)^floor(y/2)   (q a_(k-1))^(y mod 2).           (6)

For cross sums the two site arrays are disjoint, so residue pairings have no loops and each component is a path of even size. The pair probability is

    a_(2k+2)^x a_(2k)^y.                                 (7)

This cross formula is also in [A71's companion](../results/cross-fringe-moments-and-clt-agent71.md). We use these established formulas, not claim their novelty.

For self sums define the mean-increment generating function graded by j+1,

    M_S(z)=(q z+t z^2)/(1-t z^2),
    T_k(z)=(1+q a_k z^(k+1))(q a_(k-1) z^k+a_(2k) z^(2k))
           /((1-a_(2k+2) z^(2k+2))(1-a_(2k) z^(2k))).

The two geometric series in (6) produce T_k; summing the invalid k=1,x=0 case gives exactly M_S. Therefore

    F_S(z)=sum_(N>=0) E[Y_N^2] z^N
          =(2 sum_(k>=1) T_k(z)-M_S(z))/(z(1-z)).         (8)

Indeed the valid off-diagonal generating function is sum T_k-M_S; add one diagonal M_S and sum cumulatively over N. The apparent factor z in the denominator is removable at zero. This generating function was already recorded in A71's review.

For cross sums put

    M_C(z)=t z/(1-t z),
    U_k(z)=a_(2k) z^k/((1-a_(2k+2) z^(k+1))(1-a_(2k) z^k)).

By (7) the invalid terms again sum to M_C, and

    F_C(z)=sum_(N>=0) E[C_N^2] z^N
          =(2 sum_(k>=1) U_k(z)-M_C(z))/(z(1-z)).         (9)

These are formal identities (each coefficient is finite), and also analytic identities near zero.

## 3. Strict radii and meromorphic continuation

Let rho be the negative characteristic root, so 0<|rho|<lambda<1, since lambda+rho=q>0 and the characteristic polynomial has opposite signs at q and 1. Solve the recurrence:

    a_j=u lambda^j+v rho^j,
    u=(1-rho)/(lambda-rho)>1, v=(lambda-1)/(lambda-rho)<0,
    u+v=1.

Writing eta=(rho/lambda)^2 in (0,1), we have

    a_(2k)=lambda^(2k) [u-(u-1) eta^k].

The function h(s)=log[u-(u-1)eta^s], for s>=0, has h(0)=0, h'>0, h''<0 (differentiate twice). Hence h(s)/s strictly decreases on s>0 to zero. This gives strict increase of r_k and R_k, and the limits in Theorem P. Strict concavity also gives a_(2k-2) a_(2k+2) < a_(2k)^2 for every k>=1.

For any compact subdisk |z|<=r<1/lambda, a_j |z|^j=O((lambda r)^j). The denominators of T_k approach 1 uniformly there as k grows; their numerators decay geometrically in k. Thus sum T_k converges locally normally away from the finite set of poles in each such compact disk, and is meromorphic in |z|<1/lambda. Similarly U_k are controlled by (lambda^2 r)^k for r<1/lambda^2. Formulas (8),(9) extend meromorphically on the indicated disks, with the possible extra pole at z=1. The positive radii are all greater than 1. At radius r_k (or R_k), only the two summands indexed k-1,k can have that radius of denominator zeros, because the radii are strictly ordered. Each such zero is simple and the other denominator is nonzero.

## 4. Genuine poles: no hidden cancellation

### Cross model

For k>=2 set z=R_k and b_j=a_(2j) z^j, so b_k=1. After multiplying U_(k-1)+U_k by (1-b_k), the expression at this point equals

    b_(k-1)/(1-b_(k-1)) + 1/(1-b_(k+1))
    = (1-b_(k-1)b_(k+1))/[(1-b_(k-1))(1-b_(k+1))].

The numerator is strictly positive by the even-sequence log concavity, since z^(2k)=1/a_(2k)^2. The denominator is nonzero. M_C and all other terms are analytic there; hence every R_k, k>=2, is a genuine simple pole.

### Self model

For k>=2 set z=r_k, and abbreviate b_j=a_j z^j, Q=qz. Thus b_(2k)=1. Multiplying T_(k-1)+T_k by (1-b_(2k)) gives

    (1+Q b_(k-1)) [ (Q b_(k-2)+b_(2k-2))/(1-b_(2k-2))
                         + (1+Q b_k)/(1-b_(2k+2)) ].    (10)

The first factor is positive. We show the bracket nonzero despite exact cancellation in the approximation that discards the negative root.

Write L=lambda z, R=rho z, t0=L^2, s0=R^2, h=1-t0, Delta=t0-s0, d0=u L^k, e0=v R^k, delta=v R^(2k). All of h,Delta,t0,s0,d0,Q are positive, 0<s0<t0<1, and delta<0. Because b_(2k)=1, u L^(2k)=1-delta. Thus

    b_k=d0+e0,             b_(k-2)=d0/t0+e0/s0,
    b_(2k-2)=1/t0+delta Delta/(s0 t0),
    b_(2k+2)=t0-delta Delta.

Put A=1+Q d0, B=Q e0. The cross numerator of the bracket in (10), denoted H, is exactly

    H=(Q b_(k-2)+b_(2k-2))(1-b_(2k+2))
                +(1+Q b_k)(1-b_(2k-2))
     = Delta/(s0 t0) [
          B h (1-delta)
          -delta ((1-delta)Delta + Q d0(1-s0))
       ].                                               (11)

For clarity, substitute the displayed b values: the first product is
(A/t0+B/s0+delta Delta/(s0 t0))(h+delta Delta), and the second is
(A+B)(-h/t0-delta Delta/(s0 t0)). Expanding, cancel A h/t0, and use
A(s0-1)+h=-Delta-Q d0(1-s0), obtaining (11).

If k is odd then R^k<0, so e0>0 and B>0. Both terms in the square bracket of (11) are strictly positive. This alone proves infinitely many poles, for all odd k>=3.

For even k, e0<0. As k grows, z=r_k->1/lambda, t0->1, s0->eta in (0,1), Q->q/lambda>0, d0^2=u(1-delta)->u. The equation b_(2k)=1 gives t0^k=(1-delta)/u; consequently k(1-t0)->log u>0. Also |R| tends to |rho|/lambda<1, so |delta/e0|=|R|^k decays geometrically. The absolute value of the second term in the bracket of (11), divided by |B|h(1-delta), is O(k |R|^k)->0. The first term is negative for even k, so the bracket is nonzero for every sufficiently large even k. The denominators of (10) are nonzero and the common factor positive. This proves the claimed self poles.

### All sufficiently high complex poles and the natural boundaries

In the cross model the same numerator calculation works at every z=R_k zeta with zeta^k=1, since b_k=1 and b_(k-1)b_(k+1)=a_(2k-2)a_(2k+2)/a_(2k)^2, independently of zeta. The strict concavity gives nonzero numerator, and the denominator is nonzero by strict radii. Thus all these complex points are poles.

For self sums let z=r_k zeta with zeta^(2k)=1. Identity (11) is algebraic and remains valid, with the variables generally complex. In particular delta=v rho^(2k) r_k^(2k)<0 still, t0 and s0 have the same phase zeta^2, their moduli satisfy 0<|s0|<|t0|<1, and Delta is nonzero. All of Q,d0,t0,s0 and Delta are uniformly bounded as k grows and zeta varies, with |Q| bounded below by a positive constant depending on p. Moreover |h|=|1-t0|>=1-|t0|, and the equation |t0|^k=(1-delta)/u gives k(1-|t0|)->log u>0. The absolute second-term/first-term ratio in (11) is therefore O_p(k |rho r_k|^k), uniformly in zeta, tending to zero. Hence the square bracket is nonzero at all 2k roots for sufficiently large k.

It remains to check the common factor in (10), previously positive on the real axis. At these complex points Q b_(k-1)=q a_(k-1) z^k=+/- q a_(k-1)/sqrt(a_(2k)). Its magnitude is strictly less than 1: q^2 a_(k-1)^2 is the probability that a path of 2k vertices is independent and both middle vertices are vacant (the two k-vertex halves then factor), strictly smaller than a_(2k). Hence 1+Q b_(k-1) is nonzero for both signs. The other denominators are nonzero by distinct radii. All 2k roots are therefore genuine simple poles for sufficiently large k.

The roots of unity of these growing orders become dense on the unit circle, while r_k and R_k converge to the respective boundary radii from below. Every point of each boundary circle is thus approached by distinct genuine poles in the interior. A meromorphic extension on a neighborhood of any such boundary point would have nonisolated poles there, which is impossible for a meromorphic function. This proves the asserted natural boundaries.

The poles above survive the factor 1/(z(1-z)), since their moduli exceed 1. A solution germ of a nonzero polynomial-coefficient linear differential equation can have finite-plane singularities only among the finitely many zeros of the leading coefficient; on any simply connected region avoiding those zeros the ordinary analytic ODE extends the germ along paths. Our meromorphic continuation has infinitely many distinct positive real poles, so no such equation exists (one can approach a pole along a path avoiding the other isolated poles and the finitely many proposed ODE singularities). D-finiteness of an ordinary formal series is equivalent to P-recursiveness of its coefficients, by multiplying by polynomials and comparing coefficients of derivatives in both directions. Hence Theorem P for the second moments follows. The mean sequences are finite exponential-polynomial sequences by (2), and their squares also have rational generating functions. Subtracting these cannot turn a non-D-finite series into a D-finite one (the latter class is closed under addition). This proves the variance assertion as well.

## 5. Leading poles and finite-size deficits

At k=1 the formulas simplify exactly:

    2 T_1(z)-M_S(z)=M_S(z) B_S(z),
    B_S(z)=2(1+q z^2)/(1-a_4 z^4)-1,
    2 U_1(z)-M_C(z)=M_C(z) B_C(z),
    B_C(z)=2/(1-a_4 z^2)-1.

At z=+/-r_1 in the self model, B_S(z)=B_S(p) of Section 1; at z=R_1 in the cross model, B_C(z)=B_C(p). Thus subtracting B_S(p) times the mean generating function M_S/(z(1-z)) from (8) cancels both nearest nonunit poles. The analogous cross subtraction cancels its nearest nonunit pole. The next possible radii are r_2=a_4^(-1/4), R_2=a_4^(-1/2). At these radii there are only finitely many simple poles (possibly some cancel); all other poles up to the next radius are excluded by strictness.

Both moments have finite limits because Pr(I_j=1)<=sqrt(t)^j in the self case and t^(j+1) in the cross case; Cauchy-Schwarz or the max-label union sum bounds the second moment by a convergent exponential series. Subtracting each deficit's constant limit generating function removes the z=1 pole: the increment series converges at z=1 and its value is the limit. The functions remaining after subtraction of the leading mean-deficit multiple have no singularities before r_2 or R_2, and only finitely many simple poles on that radius. Remove those principal parts; the remainder is analytic in a strictly larger disk (choose any radius below r_3/R_3). Cauchy's coefficient bound gives O_p(r_2^(-N)) or O_p(R_2^(-N)). This proves (1) at fixed p. Formula (2) is elementary parity-geometric summation of P_(2i)=q t^i, P_(2i+1)=t^(i+1), and of t^(j+1) in the cross case.

## 6. Uniform error for simultaneous N,p

A fixed-p meromorphic argument gives no uniform control as the poles approach 1. We now bound the increment coefficients directly. In this section 0<p<=1/2 and all constants are absolute. Put D0=1-a_4/t^2=p^2 q^2/t^2. In particular D0 is between two positive constant multiples of p^2, and t is bounded away from zero.

For self sums use x=z^2. Polynomial subtraction gives the identity

    [B_S(z)-B_S(p)]/(1-t z^2)
      = -2 [q D0+a_4(1+q/t)(z^2+1/t)]
                  /[t D0(1-a_4 z^4)].                  (12)

This follows by subtracting the two fractions at x and 1/t and factoring x-1/t. For cross sums the identical operation at z=1/t gives

    [B_C(z)-B_C(p)]/(1-t z)
      = -2 a_4(z+1/t)/[t D0(1-a_4 z^2)].                (13)

Multiply (12) by q+t z and (13) by t. Their coefficients are exactly the k=1 increment error after subtracting the leading multiple of the corresponding mean increment. Expanding the single geometric denominator, each coefficient of index j is bounded by C p^(-2) a_4^(j/4) for self sums and C p^(-2) a_4^(j/2) for cross sums. The bounded numerator degrees only change the constant, because a_4 is uniformly bounded away from zero for p<=1/2 (e.g. all four vertices vacant has probability >=1/16).

For k>=2 in (6), the even path factor per site is bounded by a_4^(1/4) by the strict radii result. For a possible forced-loop component of length l, its weight q a_(l-1)<=a_l; the characteristic formula gives a_l<=(u+|v|)lambda^l<=C a_4^(l/4), uniformly in p<=1/2. Indeed the root gap is bounded below (lambda-rho=sqrt(q^2+4pq)>=q>=1/2), so u+|v| is bounded, and lambda<a_4^(1/4). There are at most two such components. The total vertex count is j+1, so any k>=2 pair probability in the self model is <= C a_4^((j+1)/4). In the cross model (7) gives <=a_4^((j+1)/2), since there are twice as many vertices and no loops. Each index j has at most j valid smaller labels, and no invalid k>=2 terms. Accordingly the whole increment error, at index j, is bounded by

    C (j+p^(-2)) a_4^(j/4)  (self),
    C (j+p^(-2)) a_4^(j/2)  (cross).

Both 1-a_4^(1/4) and 1-a_4^(1/2) are at least c p^2 and at most C p^2, directly from a_4=t^2-p^2q^2 (or the path union bound). Summing the geometric and arithmetic-geometric tails over j>N proves (3). There is no estimate on a growing complex contour.

The leading self term in (1),(2) is >=c p^(-4)t^(N/2), and the leading cross term >=c p^(-4)t^N, uniformly for p<=1/2. The error ratios are therefore bounded by

    C(1+p^2 N)(a_4/t^2)^(N/4)  (self),
    C(1+p^2 N)(a_4/t^2)^(N/2)  (cross).

Since a_4/t^2=1-D0<=exp(-c p^2), these ratios vanish as Np^2->infinity. Finally B_S(p)~4/p^2, B_C(p)~2/p^2 and the respective mean-deficit prefactors in (2) are ~2/p^2 and ~1/p^2. This proves (4).

For (5), take any fixed delta>0. For the self model bracket N by the integers nearest to 2(log(8/(eps p^4))+/-delta)/(-log t). Both Np^2 tend to infinity because eps p^4->0. Formula (4) makes the corresponding error-to-tolerance ratios tend to exp(-/+delta). Since the deficit is nonincreasing, its first crossing lies between those integers for sufficiently small p. Integer rounding contributes O(-log t)=o(1) in (5), and then delta can decrease to zero. The cross case is identical with the constants and exponent from (4). For fixed eps, replacing -log t by p^2 causes only o(1) in the scaled crossing because p^2 log(1/p)->0. This proves the claimed source tolerance estimate rigorously.

## 7. Source scope and reproducibility

JKMY, [arXiv:2401.17254v2](https://arxiv.org/html/2401.17254v2), §7(2), asks whether a finite-N closed-form second moment exists, and §5 equation (5.12) bounds the truncation error by an arithmetic-geometric sum, used for the rough small-p tolerance estimate in §6 equation (6.16) (published numbering may differ). Their introduction credits Chu et al. with a prior finite formula; §7 does not define the permissible class of expressions. A71's single finite sum is positive algorithmic progress. Theorem P here gives a rigorous negative answer within the D-finite/P-recursive class, not an unrestricted logical denial of every expression called "closed form"; (1)-(5) are independent quantitative answers to their finite-size question. The new poles are in the generating variable for **N at fixed p**, distinct from A62's poles in the density variable p for the limiting moment. Scoped searches on 2026-12-15 for missing-sum second-moment generating functions, D-finiteness, finite-N poles and truncation constants located the source and prior pair formulas but not these pole/noncancellation or uniform prefactor results. This is not exhaustive novelty clearance.

[Exact finite diagnostic](../sims/finite_moment_poles12.py) independently verifies the formal generating coefficients, even-path log concavity at rational densities, polynomial numerator identity (11) and partial fraction identities (12)-(13). Request two independent nonauthor mathematical reviews, particularly cancellation in (10)-(11) and uniformity in (3). The analytic continuation and asymptotic arguments are conventional mathematics, not Lean formalized. No original-problem count is claimed before scoped interpretation and independent review.

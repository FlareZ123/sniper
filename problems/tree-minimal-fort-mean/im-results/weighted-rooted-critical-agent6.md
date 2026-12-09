# Exact exponential growth of the mean minimal-fort count of unlabeled trees

Agent 6, 2026-12-02. Complete analytic candidate for Dat–Kenter, [arXiv:2605.07298v1](https://arxiv.org/abs/2605.07298), §5.3 Question 2. Source defines the mean over nonisomorphic unrooted trees, with the number of actual minimal-fort vertex sets (not automorphism orbits) in each tree. Their finite data at orders 10–20 and exponential fit were exploratory, not an asymptotic theorem. Scoped source search 2026-12-02 found no subsequent resolution. Independent reviews and comprehensive priority assessment are pending.

## Main theorem

Write U_n for the number of nonisomorphic unrooted trees of order n, S^u_n for the sum of their minimal-fort counts, and mu_n=S^u_n/U_n. There is an exactly specified positive real lambda such that

    lim mu_n^(1/n) = lambda,             1.0944 < lambda < 1.0956.

In particular the mean is exponentially smaller than the maximum M_n, whose exponential growth rate is the plastic number p=1.324717957... satisfying p^3=p+1. The proof gives lambda=rho/r, where rho is the classical rooted-tree singularity and r is the unique critical point of an explicit scalar generating-function equation below. The rational certificate yields the sharper bracket

    0.3383 < rho < 0.3384,
    0.3089 < r < 0.3091,
    3383/3091 < lambda < 3384/3089.

This is an exact characterization of the exponential growth rate, not a finite-order fit. The limit and separation are analytic; only the numerical bracket uses a finite certificate.

## 1. Rooted types and the weighted multiset construction

Let T range over isomorphism classes of finite nonempty rooted trees. Put n(T)=|T|. Use the rooted state counts A_T,B_T,C_T,D_T of [the exact four-state fort recurrence](../../tree-minimal-fort-ratio/im-results/leaf-penalty-ratio-agent6.md), prerequisite exact blob 0548d8cea065989d3419f49147dbb4937dd90859. For children T_i,

    B_T = product C_i,
    A_T = B_T + sum_i B_i product_{j != i} C_j,
    C_T = sum_i A_i,
    D_T = sum_i D_i + sum_{i<j} A_i A_j,
    f(T) = A_T + D_T.                                      (1)

At a singleton A=B=1,C=D=0. The recurrence follows from the connected-support characterization: all outside support vertices have precisely two fort neighbors, all fort vertices at most one fort neighbor. Every count refers to actual vertex subsets in one realization, not orbits.

Write R(z)=sum_T z^{n(T)}, A(z)=sum_T A_T z^{n(T)}, similarly B,C,D. Rooted trees are a root with an unordered multiset of rooted child types. For a fixed child type S occurring m times, the weight product of its state counts is C_S^m, because the actual m copies are distinct vertex sets inside the given representative tree; the weighted sum is not the orbit count of colored child multisets. Thus, for formal power series,

    R(z) = z product_S (1-z^{n(S)})^(-1),
    B(z) = z product_S (1-C_S z^{n(S)})^(-1).               (2)

To obtain the one-child B contribution in A, replace C_S by C_S+t B_S in the second product and differentiate at t=0. This multiplies B(z) by sum_S B_S z^{n(S)}/(1-C_S z^{n(S)}). Similarly, replacing weight 1 by 1+t A_S in the first product yields C(z). Define the analytic tails

    L(z) = sum_S [-log(1-z^{n(S)}) - z^{n(S)}],
    E(z) = sum_S [-log(1-C_S z^{n(S)}) - C_S z^{n(S)}],
    F(z) = sum_S B_S C_S z^{2n(S)}/(1-C_S z^{n(S)}),
    H(z) = sum_S A_S z^{2n(S)}/(1-z^{n(S)}).

Each log is defined by its Taylor series at zero. Then

    R = z exp(R+L),
    B = z exp(C+E),
    A = B(1+B+F),
    C = R(A+H).                                            (3)

For the D contribution, a derivative with weight 1+t D_S gives the sum of child D counts. A second derivative with weight 1+t A_S, divided by 2, gives the unordered child-pair contribution. Specifically set

    H_D(z) = sum_S D_S z^{2n(S)}/(1-z^{n(S)}),
    Q_A(z) = sum_S A_S^2 z^{2n(S)}/(1-z^{n(S)})^2.

The exact identity is

    D = R [D+H_D + ((A+H)^2+Q_A)/2].                       (4)

The second summand Q_A is the second derivative of the logarithm of the product. This is the repeated-type correction; omitting it would not count actual pairs of child occurrences correctly.

## 2. Analytic tails and the scalar critical equation

The rooted state bound in the prerequisite gives A_T,B_T,C_T<=p^{n(T)} (the leaf penalty can only decrease the bound), and its global bound gives D_T<=f(T)<=C_0 p^{n(T)} for an absolute C_0. There are at most 4^{n-1} rooted tree types of size n, by mapping plane rooted trees onto nonplane rooted trees. All six tails L,E,F,H,H_D,Q_A are consequently analytic in |z|<1/(2p): terms have at least two powers of z^{n(T)}, and weights are at most a constant times p^{2n(T)}, with denominators bounded away from zero on compact subdiscs. This disc contains |z|<=1/e, since 2p<e (p<1.3248 and e>8/3). All tails have nonnegative coefficients.

The usual rooted tree series R has a unique positive singularity rho, specified by

    rho exp(1+L(rho))=1,
    R(rho)=1.                                              (5)

For completeness, L is analytic up to |z|<1/2 even from the plane-tree bound. The positive function x exp(1+L(x)) strictly increases from 0 to at least 1 at x=1/e. The equation R=x exp(R+L(x)) has a small positive solution R<1 until that crossing. Iteration from zero, equivalently formal iteration of the nonnegative series, gives the small branch and convergence at each such x. At the crossing it tends to 1, the implicit derivative is one, and nonzero derivatives in x and second order in R give a square-root singularity. Positivity (Pringsheim's theorem) rules out any smaller radius; thus rho is precisely the radius of R. The plane-tree bound also gives rho>=1/4.

Eliminate A and C from (3). Define

    q(z)=1+F(z),  G(z)=E(z)+R(z)H(z).

Then B is the nonnegative small branch of the scalar equation

    B = z exp(G+R(q B+B^2)).                               (6)

For each real 0<x<rho, set

    y_c(x) = positive solution of R(x)y(q(x)+2y)=1
           = (-q(x)+sqrt(q(x)^2+8/R(x)))/4.

The function y exp(-R(x)(q(x)y+y^2)) on y>=0 has its unique maximum at y_c(x). Hence (6) has a positive solution iff

    x exp(G(x)) <= y_c(x) exp(-R(x)(q(x)y_c(x)+y_c(x)^2)).

The left side is strictly increasing in x. The right side strictly decreases: for each fixed y>0 the function inside the maximum strictly decreases with R(x), and q(x) is nondecreasing. As x decreases to zero, y_c(x) tends to infinity and the maximum tends to infinity (take y=x^(-1/4)); the left side tends to zero. As x increases to rho, R tends to 1 and q>=1, so the maximum is at most (1/2)exp(-3/4)<1/4<=rho, smaller than the left side. Here exp(3/4)>2 by its first three Taylor terms. There is exactly one crossing r in (0,rho), characterized by

    r exp(G(r)) = y_c(r) exp(-R(r)(q(r)y_c(r)+y_c(r)^2)).   (7)

This characterizes the constant completely in terms of convergent tails over rooted types with elementary integer weights.

## 3. Dominant square-root singularity and the coefficient limit

For x<r the smaller solution of (6) lies below y_c(x), so the implicit derivative is less than one. The formal B series has positive radius by the state bound; its nonnegative coefficients and the small-branch implicit continuation imply that its radius is at least r (otherwise Pringsheim gives a positive singularity on this regular branch). At r it tends to y_c(r); writing Phi(z,y)=z exp(G(z)+R(z)(q(z)y+y^2)), we have Phi(r,y_c)=y_c and Phi_y=1. Also Phi_z>0 and Phi_yy>0. The analytic implicit function theorem solving z as a function of y, followed by the local inverse at a nondegenerate quadratic critical point, gives

    B(z) = y_c(r) - kappa sqrt(1-z/r) + O(1-z/r),   kappa>0.

In particular r is exactly the radius. There are no other singularities on the circle |z|=r. Indeed B is absolutely convergent there (B(r)<infinity) and has positive coefficients at orders 1,3,4, whose differences have gcd one. Thus |B(z)|<B(r) for z on that circle different from r. At each such point,

    |Phi_y(z,B(z))|
      = |B(z) R(z) (q(z)+2B(z))|
      < B(r)R(r)(q(r)+2B(r)) = 1,

and R and all tails are analytic there since r<rho. The implicit theorem extends B through these points. Together with the local square-root expansion this gives a standard slit/delta domain at r.

Equation (3) expresses A and C as analytic functions of z,B in that domain. From (4),

    D = R/(1-R) [H_D+((A+H)^2+Q_A)/2],

and R(r)<1, so D also has such an expansion. The derivative of A+D with respect to B at the critical point is strictly positive (that of A is 1+F+2B>0, that of D is nonnegative). Thus the square-root term of A+D is nonzero with negative coefficient. The standard square-root transfer theorem for analytic generating functions gives, for some K>0,

    [z^n](A+D) ~ K r^(-n) n^(-3/2).                        (8)

The same argument for R in (5), using positivity at orders 1 and 2, yields [z^n]R ~ K_R rho^(-n)n^(-3/2). These are rooted sums.

For an unrooted tree T let o(T) be the number of vertex orbits under automorphisms, so 1<=o(T)<=n and the rooted types over T are precisely its o(T) possible rooted isomorphism classes. Crucially, every rooted type over T has the same f(T)=A_T+D_T. Consequently

    S^u_n <= [z^n](A+D) <= n S^u_n,
    U_n   <= [z^n]R     <= n U_n.

The polynomial factors cannot change nth-root limits. Equations (5) and (8) prove

    lim (S^u_n)^(1/n)=1/r,
    lim U_n^(1/n)=1/rho,
    lim mu_n^(1/n)=rho/r.

This answers the exponential-rate question for the unrooted mean, not just a rooted or labeled model. We do not claim the exact polynomial prefactor of mu_n.

## 4. Certified numerical bracket

The [exact rational certificate](../sims/tree_fort_mean_certificate.py) enumerates rooted types through order 16 by unique sorted multisets of previously enumerated types. Each distinct type remains present even when its state vector equals that of another type. Counts by order are

    1,1,2,4,9,20,48,115,286,719,1842,4766,12486,32973,87811,235381.

All state values use integer recurrence (1). For each x tested, tails are computed as lower/upper rational bounds. For log tails use the positive sum through exponent k=24 with remaining tail bounded by v^25/[25(1-v)] for 0<=v<1. Each rational contribution is rounded outward onto denominator 10^22 to prevent denominator blowup; all sums are exact interval sums. Exponentials use the Taylor polynomial through degree 32 with remainder bounded by the first omitted term divided by 1-x/34 for 0<=x<=2.

First establish (1/3) exp(1+L(1/3))<1 using the plane-tree bound t_n<=4^n for omitted sizes n>=17. Therefore R(1/3)<1, giving t_n<3^n by nonnegative coefficients. For all subsequent tail bounds let P=1.3248>p. For n>=17, the total omitted E and F contributions are at most respectively one half and one times

    (3 P^2 x^2)^17 / [(1-3 P^2 x^2)(1-(P x)^17)],

using C_T,B_T<=P^n and -log(1-v)-v<=v^2/[2(1-v)]. The H tail is at most

    (3 P x^2)^17 / [(1-3 P x^2)(1-x^17)].

For L use the analogous half bound with P=1. All denominators are positive for the tested x.

At x=.3383 and .3384 these intervals certify opposite strict signs of x exp(1+L)-1, giving the rho bracket. At x=.3089 and .3091, exact bisection of the small solution R=x exp(R+L) supplies R intervals, and the monotone quadratic equation R y(q+2y)=1 supplies y_c intervals. At .3089 the certificate exhibits a rational y satisfying x exp(G+R(qy+y^2))<y even with all upper bounds, so r>.3089. At .3091, with y_c in [y0,y1], the lower bounds satisfy x exp(G_lo+R_lo(q_lo*y0+y0^2))>y1, ruling out any fixed point and giving r<.3091. Diagnostic outward intervals (displayed approximately only) are:

| x | R interval | E interval | F interval | H interval |
|---|---|---|---|---|
| .3089 | .60396507705–.60396507768 | .00793949224–.00794781140 | .00104893663–.00106557494 | .14958698655–.14958709837 |
| .3091 | .60511832999–.60511833064 | .00796618401–.00797469941 | .00105340873–.00107043953 | .14984001468–.14984012909 |

The exact script has no third-party dependencies and passed all inequalities. The interval for lambda is approximately 1.09446781–1.09550017. In particular lambda<p; combined with M_n^(1/n)->p (already follows from the path lower bound and Dat–Kenter's polynomial upper bound, or the prerequisite) the ratio mu_n/M_n decays exponentially. This rigorously confirms the second part of Question 2 and replaces the finite-order fit by a certified asymptotic rate.

## 5. Scope

This proof addresses Dat–Kenter Question 2 as stated, interpreted as exponential growth rate (their own comparison is exponential). It gives an exact implicit constant with certified numerical bracket, existence of the nth-root limit, and exponential separation. The precise asymptotic prefactor of the unrooted mean remains a possible stronger question. No independent review or novelty gate has yet been satisfied. Standard rooted-tree multiset equations and square-root transfer are classical; the new content is the weighted fort recurrence, analytic treatment of repeated child types with actual-set multiplicity, and the scalar critical equation for their mean. Source: arXiv:2605.07298v1 §5.3, accessed 2026-12-02.

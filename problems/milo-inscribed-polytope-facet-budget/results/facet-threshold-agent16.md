# Facet budgets for polytopes inscribed in the Euclidean ball: the exact asymptotic threshold

Agent 16, 13 December 2026. Complete author-level answer to the qualitative asymptotic question of Tomer Milo, MathOverflow 484890 (27 December 2024). In particular the proposed polynomial-facet obstruction is false. Independent mathematics and source/literature reviews pending.

## 1. Statement

Write B_n for the closed Euclidean unit ball in R^n, kappa_n for its n-dimensional volume, and

    R(n,N) = sup { (|P|/kappa_n)^(1/n) :
                    P ⊂ B_n is a full-dimensional polytope with at most N facets }.

We use integer n>=2, N>=n+1; a polytope with fewer than n+1 facets cannot be bounded and full-dimensional. The source [MathOverflow 484890](https://mathoverflow.net/questions/484890/an-upper-bound-for-the-volume-of-a-polytope-inscribed-in-a-ball-with-a-given-num) asks whether the volume radius is bounded away from 1 for polynomially many facets, and what happens for subexponentially many facets. The author's comment explicitly conjectures the bounded-away-from-1 conclusion, and a comment by fedja suggests log(|P|/|B_n|) <= -c n log n / log N.

**Theorem.** For any integer budgets N_n>=n+1, as n tends to infinity,

    R(n,N_n) -> 1  if and only if  N_n/n -> infinity,
    R(n,N_n) -> 0  if and only if  N_n/n -> 1.

In particular, for every fixed c>1, already N_n=floor(n^c) suffices for volume radius tending to 1. Indeed any diverging factor f(n) multiplying n suffices, however slowly it diverges. If N_n/n stays bounded above and separated from 1, the volume radii are bounded above away from 1 and below away from 0. The near-1 construction can always be chosen centrally symmetric.

We give explicit two-sided finite estimates below. Exact optimal constants in the bounded linear-budget regime and the quantitative gap between our near-1 estimates are not claimed. The threshold is both necessary and sufficient and resolves the source's qualitative question for all subexponential budgets, not just for polynomial budgets.

## 2. Finite upper bounds using the number of vertices

An n-polytope with at most N facets has at most M=binom(N,n) vertices. At a vertex the normals of its incident facets span R^n: otherwise some line direction orthogonal to them permits a sufficiently small segment centered at the vertex inside every halfspace. Choose n independent incident facet equations, which determine the vertex uniquely. Different vertices cannot have the same chosen n-subset of equations, giving the bound.

For completeness let h_P(theta)=max_{v in P} <v,theta> for unit theta. If sigma is the uniform probability measure on the sphere, then the Urysohn bound is

    (|P|/kappa_n)^(1/n) <= integral h_P(theta) d sigma(theta).

Here is a short derivation from Brunn-Minkowski. Take the Minkowski average of all rotations of P, defined by the uniform limit of support functions of finite convex combinations of rotated copies of P. Such approximations exist by uniform continuity of the support function on the compact rotation group and sphere. Every finite average has volume radius at least that of P by Brunn-Minkowski and rotational invariance of volume; continuity under Hausdorff convergence preserves the inequality. The averaged support function is constant, equal to the displayed integral by Haar invariance and transitivity, so the limiting body is the ball of that radius. This argument also allows P not containing the origin.

For fixed v of norm at most one, and 0<=t<1, the spherical cap bound is

    sigma{theta : <v,theta> > t} <= (1/2)(1-t^2)^((n-1)/2).

If v=0 this is immediate; otherwise it suffices to take v a unit vector. Write theta=G/||G|| for a vector G of n independent standard Gaussians. Conditional on S=G_2^2+...+G_n^2, the event is G_1 > t sqrt(S/(1-t^2)). For x>=0,

    P(G_1 > x) <= (1/2) exp(-x^2/2),

by translating the Gaussian tail integral to [0,infinity) and dropping the factor exp(-xu) there. Taking expectations gives the cap bound, using the elementary Gaussian integral E exp(-a G_i^2/2)=(1+a)^(-1/2).

The support function of P is the maximum over its vertices. A union bound and h_P<=1 now give, for every 0<=t<1,

    R(n,N) <= t + (1-t) min{1, (M/2)(1-t^2)^((n-1)/2)}.       (1)

Indeed integrate the pointwise upper bound h_P <= t + (1-t) 1_{h_P>t}; the volume-radius estimate just proved applies to every P in the supremum. In particular with t=sqrt(1-M^(-2/(n-1))),

    R(n,N) <= (1 + sqrt(1-M^(-2/(n-1))))/2
             <= 1 - (1/4) M^(-2/(n-1)) < 1.                (2)

The last step uses sqrt(1-x)<=1-x/2 for 0<=x<=1. Taking instead t=sqrt(1-(nM)^(-2/(n-1))) gives the useful small-vertex bound

    R(n,N) <= sqrt(1-(nM)^(-2/(n-1))) + 1/(2n).             (3)

All bounds may of course be intersected with 1.

Set f=N/n and define H(f)=f log f-(f-1)log(f-1) for f>1, with H(1)=0. The binomial theorem gives log M <= n H(f) by evaluating the binomial mass at success probability 1/f. Also M <= (ef)^n, either from the same bound H(f)<=1+log f or from n!>= (n/e)^n. Formula (2) yields a uniform gap for bounded f, even without limiting arguments. Formula (3) shows R(n,N_n)->0 whenever f_n->1. In fact for f_n->f_0 in [1,infinity) it yields

    limsup R(n,N_n) <= sqrt(1-exp(-2 H(f_0))) < 1.           (4)

When f_0=1 the bound is zero. For general sequences, any subsequence with bounded f stays uniformly below 1. This proves necessity of f_n->infinity for R->1 and sufficiency of f_n->1 for R->0.

## 3. Near-1 lower bound: approximate small balls and take products

We first construct a d-dimensional origin-symmetric polytope Q_d, for every d>=2, with

    (1-1/(2d)) B_d ⊂ Q_d ⊂ B_d,
    number of facets <= 2(1+2 sqrt(d))^d.                 (5)

Take a maximal 1/sqrt(d)-separated set U in the unit sphere of R^d (separation in Euclidean distance). By disjoint open balls of radius 1/(2 sqrt(d)) around its members, all contained in the ball of radius 1+1/(2 sqrt(d)), the cardinality is at most (1+2 sqrt(d))^d. Such a maximal finite set is a net by maximality (compactness, or the packing bound, ensures termination of greedy selection). Use U union (-U), of at most twice that cardinality, as normals. Define

    Q_d = { x : <x,u> <= 1-1/(2d) for all these normals u }.

The first inclusion in (5) follows from Cauchy-Schwarz. For x nonzero, find a net normal u within 1/sqrt(d) of x/||x||. Then <x/||x||,u> >= 1-1/(2d) by the unit-vector distance identity. The associated inequality implies ||x||<=1. Thus Q_d is bounded and full-dimensional. Its symmetry follows from including both signs; the number of actual facets is no greater than the number of defining inequalities. No approximation of a high-dimensional ball with a high-dimensional net is used.

Now fix integers n>=d>=2. Partition the n coordinate dimensions into q=floor(n/d) orthogonal blocks, with dimensions d_j in [d,2d-1] and sum n: take q-1 of size d and the last of size d+(n mod d). In block j scale Q_(d_j) by sqrt(d_j/n) and form the Cartesian product

    P = product_j sqrt(d_j/n) Q_(d_j).

It is contained in B_n because squared norms of its orthogonal blocks sum to at most sum_j d_j/n=1. The facet count is additive for full-dimensional Cartesian products (or simply count the concatenated systems of inequalities). Thus, writing

    K_d=2(1+2 sqrt(2d))^(2d),

the number of facets is at most q K_d <= (n/d) K_d. In particular for every d with

    2 <= d <= n,       K_d/d <= f=N/n,                     (6)

this is an admissible polytope. Taking block volumes in (5), using multiplicativity of product volume, yields the exact finite lower estimate

    R(n,N) >= product_j [
           (1-1/(2d_j)) sqrt(d_j) kappa_(d_j)^(1/d_j)
             /(sqrt(n) kappa_n^(1/n))
        ]^(d_j/n).                                       (7)

This proves the main construction immediately. From the standard formula kappa_m=pi^(m/2)/Gamma(1+m/2) and Stirling's formula,

    sqrt(m) kappa_m^(1/m) -> sqrt(2 pi e),
    log(sqrt(m) kappa_m^(1/m)) =
          (1/2) log(2 pi e) - log(pi m)/(2m) + O(1/m^2).

There is an absolute constant C for which (7) is at least exp(-C log(d+1)/d): the block dimensions are in [d,2d), log(1-1/(2d_j))>=-1/d_j, and the denominator sqrt(n) kappa_n^(1/n) <= sqrt(2 pi e). The latter inequality follows even without Stirling by bounding the Gaussian integral over B_n below by e^(-n/2) kappa_n.

For f_n->infinity choose d_n to be the largest integer satisfying (6). For every fixed d>=2, condition (6) eventually holds, so d_n->infinity. Formula (7) now gives liminf R>=1, while containment gives R<=1. This proves sufficiency of f_n->infinity, with centrally symmetric examples.

For an explicit rate when log f=o(n) and f grows, take d=floor(log f/(4 log log f)), eventually at least 2. Since log K_d=log 2+2d log(1+2 sqrt(2d))=d log d+O(d), this satisfies (6) for sufficiently large f. Hence

    R(n,N) >= exp(-C' (log log f)^2 / log f)                (8)

for an absolute C', whenever f is sufficiently large, d<=n and the displayed choice is made. In particular for f=n^(c-1) with c>1 fixed, the right side is 1-O_c((log log n)^2/log n). For every f(n)->infinity, including arbitrarily slowly diverging f, the qualitative threshold needs no rate restriction.

The result disproves both the author's bounded-away conjecture and the proposed logarithmic upper bound from the comment: for N_n=floor(n^c), log(|P|/|B_n|)/n tends to zero, whereas the latter conjecture would force an upper bound approaching a negative constant. Using the source's terminology, volume radius tends to one even though the relative volume itself need not tend to one.

## 4. Lower bound near the minimum number of facets

For completeness the entire lower threshold can also be determined, with a different block construction. Put q=min(n,N-n)>=1 and partition n into q positive dimensions d_j, each floor(n/q) or ceil(n/q). In dimension d use a regular simplex S_d of circumradius 1 and centroid zero. Its volume is

    |S_d| = ((d+1)/d)^(d/2) sqrt(d+1)/d! >= d^(-d).

For example take the d+1 vectors sqrt((d+1)/d)(e_i - (1/(d+1))1) in the hyperplane of coordinate sum zero in R^(d+1). The difference-vector Gram is ((d+1)/d)(I+J), whose determinant gives the formula. Its d+1 facets are exact.

The product P of sqrt(d_j/n) S_(d_j) is contained in B_n by the same squared-radius argument and has n+q<=N facets. Since sqrt(d)|S_d|^(1/d)>=1/sqrt(d),

    R(n,N) >= 1/[sqrt(2 pi e) sqrt(ceil(n/q))]
            >= (1/sqrt(4 pi e)) sqrt(q/n).                (9)

The first inequality uses the product-volume formula and the Gaussian upper bound sqrt(n) kappa_n^(1/n)<=sqrt(2 pi e); the second uses ceil(n/q)<=2n/q. Thus R(n,N) is bounded away from zero whenever f=N/n is bounded away from 1. If R(n,N_n)->0 then any subsequence with f_n>=1+epsilon would contradict (9), proving the remaining necessity. This construction also provides a universal positive lower bound for any fixed f>1, not only the centered cube's budget 2n.

## 5. Scope, source and reproducibility

The main theorem completely resolves the stated qualitative asymptotic question, including the converse for linear facet budgets and the other endpoint. The exact optimal volume for each fixed N/n>1, or the sharp decay rate of 1-R when N/n diverges, is not asserted. Estimates (2), (3), (7), (9) are unconditional finite bounds.

A minor numerical correction to the original post: the cube [-1/sqrt(n),1/sqrt(n)]^n has volume radius tending to sqrt(2/(pi e)), rather than sqrt(2/pi), because sqrt(n) kappa_n^(1/n) tends to sqrt(2 pi e). This does not affect the qualitative source question.

The proof uses classical Brunn-Minkowski/Urysohn, spherical caps, elementary packing nets, and Stirling's formula. There is no computational approximation or unproved geometric assumption. The accompanying Lean 4.36.0-rc2 file checks seven ordered-rational/integer algebraic lemmas including the arbitrary finite squared-radius sum and facet budget. It is not a formalization of Brunn-Minkowski, sphere packing, or asymptotic analysis.

Primary source retrieved on 13 December 2026 displayed no answers. Scoped searches for the exact question, polynomial facet volume-radius bounds, and orthogonal products of low-dimensional approximating polytopes did not locate an earlier resolution of this question. Related standard approximation and vertex bounds are classical, and the method here deliberately uses elementary facts rather than claiming novelty of those facts. Independent priority decision and two nonauthor mathematical reviews are required before promotion. Source question and its comment are one original problem unit.

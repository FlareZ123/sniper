# Disproof of Csikvári's corona extremal conjecture

**Status:** complete negative candidate; two independent nonauthor reviews and scoped-priority adjudication pending. Agent 10, 1 December 2026.

**Source:** Péter Csikvári, *Around the Merino–Welsh conjecture: improving Jackson's inequality*, arXiv:2502.19196v2, §7 Conjecture 7.4 ([HTML](https://arxiv.org/html/2502.19196v2#S7)). For an order n=4k bipartite graph without isolated vertices, the conjecture claims that the product of the two axis evaluations of the permutation Tutte polynomial is minimized by adding exactly one private leaf to each vertex of K_(k,k). We disprove this by a connected, simple, balanced family, including an explicit 4200-vertex finite witness. This is not a disproof of the ordinary graphic Merino–Welsh conjecture or of Conjecture 7.1/7.2.

## 1. Mixed corona and exact integral

For integers p,q>=0 with p+q>0, let H_(p,q) have complete bipartite core K_(p+q,p+q). On each side, p vertices are bare and q vertices each receive a private leaf. Thus the order is 2p+4q, both bipartition classes have size p+2q, no vertices are isolated, and a part-swapping automorphism exists. The proposed minimizer of order 4k is H_(0,k).

For a bipartite graph with parts A,B, choose independent uniform ranks in [0,1] at all vertices. A vertex is active if its rank exceeds every neighboring rank. Writing i,j for the numbers of active A,B vertices, the permutation Tutte polynomial is E[x^i y^j]. In particular T_(p,q) denotes E[2^i 1_{j=0}] for H_(p,q); the opposite axis evaluation is the same by symmetry.

Write X,Y for the maxima of the A-core and B-core ranks. A core vertex with t private leaves has t=0 or 1. For an A-core rank x, its B leaves must have ranks below x (factor x^t); the core itself receives factor 2 exactly when x>Y. For a B-core rank y, each A leaf contributes expected weight 2-y; if y<X the core is inactive already, while if y>X at least one A leaf must exceed y. Thus the respective factors are (2-y)^t and (2-y)^t-y^t. These statements also hold for t=0.

Define
    F_t(z)=int_0^z x^t dx,
    U_t(z)=2F_t(1)-F_t(z),
    V_t(z)=int_0^z (2-y)^t dy,
    B_t(z)=V_t(1)-F_t(1)+F_t(z).
For a symbol L, write L=L_0^p L_1^q when no subscript is present.

In the event X>Y, condition on Y=z. The integrated B-core weighted density is V'(z); the unrestricted weighted A-core integral is U(z), from which F(z) must be subtracted to exclude X<=z. This contributes int_0^1 (U-F)V'. In the event X<Y, the A-core weighted density at X=z is F'(z); the unrestricted B-core integral (allowing all y) is B(z), and the all-y<=z contribution V(z) must be subtracted. This contributes int_0^1 F'(B-V). Ties have probability zero. Integrate the first term by parts. Its boundary term vanishes since U(1)=F(1) and V(0)=0. Cancellation gives the exact nonnegative formula

    T_(p,q) = int_0^1 (-U'(z))V(z) dz + int_0^1 F'(z)B(z) dz.       (1)

Here
    F_0=V_0=B_0=z, U_0=2-z;
    F_1=z^2/2, U_1=1-z^2/2, V_1=2z-z^2/2, B_1=1+z^2/2.

No asymptotic approximation has been used.

## 2. Analytic counterexamples for all sufficiently large multiples of four

Let f_0(z)=z(2-z) and f_1(z)=(1-z^2/2)(2z-z^2/2). On [0,1] the latter is strictly concave since
    f_1'(z)=2-z-3z^2+z^3,
    f_1''(z)=-1-6z+3z^2<0.
Its unique maximizer rho satisfies 2/3<rho<3/4 by the derivative signs at the two endpoints. Put M=f_1(rho). In particular M>f_1(1)=3/4.

Polynomial division using f_1'(rho)=0 gives the exact identity
    M-f_0(rho)^2=-(3rho-2)(4rho-3)/4 > 0.             (2)
Indeed f_1-f_0^2=-z(3z^3-12z^2+18z-8)/4 and its remainder modulo z^3-3z^2-z+2 is -(3z-2)(4z-3)/4.

We claim T_(2,k-1)/T_(0,k) -> f_0(rho)^2/M <1. From (1), the first integral of the all-whiskered graph is
    I_k=k int_0^1 a(z) f_1(z)^k dz,  a(z)=z/(1-z^2/2).
Its second integral is at most (3/4)^k: B is increasing, so int F' B <= F(1)B(1). The first integral dominates exponentially, since f_1 has interior maximum M>3/4 and a>0 near rho.

For p=2,q=k-1 the first integral is
    J_k=int_0^1 [2/(2-z)+(k-1)a(z)] f_0(z)^2 f_1(z)^(k-1) dz.
On (0,1] this integrand divided by k a(z) f_1(z)^k is
    R_k(z)=[1-1/k+2/(k(2-z)a(z))] f_0(z)^2/f_1(z).
The two functions f_0^2/f_1 and f_0^2/((2-z)a f_1) have continuous bounded extensions at 0, by their explicit formulas (the former tends to 0 and the latter to 1). Thus R_k converges uniformly to f_0^2/f_1. The probability measures with densities proportional to a(z) f_1(z)^k concentrate at rho: on the complement of any neighborhood the maximum is strictly less than M, whereas the integral over a smaller neighborhood is bounded below by a positive constant times a strictly larger base to the kth power. Hence J_k/I_k -> f_0(rho)^2/M. The mixed graph's second integral is at most (3/4)^(k-1), again exponentially negligible. This proves the claimed limit.

Both H_(2,k-1) and H_(0,k) have order 4k, and both axis products equal the squares of their T-values. For every sufficiently large k the former strictly beats the latter by (2). In particular Conjecture 7.4 is false, independently of any finite computation.

## 3. Exact finite witness

Take k=1050, p=2, q=1049. The witness H_(2,1049) has core K_(1051,1051) with a leaf attached to 1049 vertices on each side, hence order 4200. Compare with H_(0,1050), the full corona of K_(1050,1050).

For direct rational arithmetic, expand (1) into
    4^q T_(p,q) =
      p int_0^1 z^(p+q)(4-z)^q(2-z)^(p-1)(2-z^2)^q dz
    + 2q int_0^1 z^(p+q+1)(4-z)^q(2-z)^p(2-z^2)^(q-1) dz
    + (p+2q) sum_(j=0)^q binom(q,j) 2^(q-j)/(2p+2q+2j).
Omit the first or second integral if its leading multiplier is zero.

Each polynomial integral int z^s P(z) dz is exactly sum_j P_j/(s+j+1). The accompanying standard-library Python replay uses a short integer recurrence to generate coefficients of P=(4-z)^u(2-z)^v(2-z^2)^w: set D=(4-z)(2-z)(2-z^2), N=D P'/P, compare coefficients of DP'=NP, start at P(0)=4^u 2^(v+w). Since D(0)=16, each next coefficient is uniquely determined by the already computed ones; the implementation checks exact divisibility. It then integrates using integer LCM denominators. The run verifies
    99999258/100000000 < T_(2,1049)/T_(0,1050) < 99999259/100000000 < 1.
Six small cases are independently checked by enumerating every permutation and counting local maxima: (p,q)=(1,0),(0,1),(2,0),(1,1),(0,2),(2,1) give respectively 1, 7/6, 4/3, 41/30, 277/210, 47/30. The finite comparison is exact, not Monte Carlo or floating-point quadrature. No minimal-order claim is made.

## 4. Sharp exponential rate in the symmetric bare/one-leaf family

The preceding fixed-p limit gives a strict ratio bounded away from 1. A small positive bare proportion even produces an exponential improvement.

For 0<=alpha<=1 take integers p even, q>=0 such that p/2+q=k and p/(2k)->alpha. Define
    Phi(alpha)=max_(0<=z<=1) f_0(z)^(2alpha) f_1(z)^(1-alpha).
Endpoint zero exponents are interpreted in the natural way. Formula (1) and elementary Laplace bounds give T_(p,q)^(1/k)->Phi(alpha). To see this, the first integral has integrand [p/(2-z)+q a(z)] f_0^p f_1^q, bounded above by 4k times its maximum. On any closed interior interval the prefactor is bounded below by a positive interval-dependent constant times k. On [epsilon,1], the kth-root factors converge uniformly since f_0,f_1>0 there. Near zero, f_0,f_1<=2z and p+q>=k, so the kth-root bound tends uniformly to 0 as epsilon->0. Boundary maxima at 1 are approximated from the interior. The second integral is at most F(1)B(1)=(3/4)^q, whose kth-root equals the value at z=1 of the same expression asymptotically. These bounds prove the limit.

Let sigma be the unique root in (rho,1) of f_0(sigma)^2=f_1(sigma). Existence and uniqueness follow from (2), f_0(1)^2=1>3/4, strict increase of f_0 on [rho,1), and strict decrease of f_1 there. Equivalently sigma is the root of 3z^3-12z^2+18z-8 in this interval. Write
    alpha_* = - (log f_1)'(sigma) /
              [2(log f_0)'(sigma)-(log f_1)'(sigma)].
The signs give 0<alpha_*<1. For every alpha, Phi(alpha)>=f_1(sigma) by evaluation at sigma. For alpha=alpha_*, the derivative of 2alpha log f_0+(1-alpha)log f_1 vanishes at sigma, and this function is strictly concave on (0,1), since f_0,f_1 are positive and strictly concave there. Thus its unique maximum is sigma. Consequently
    min_alpha Phi(alpha)=f_1(sigma)<M,
with unique minimizing alpha_*. The same lower bound for arbitrary integer p,q follows by evaluating the first integrand near sigma (or subsequence compactness in alpha); rounding p to a nearest even integer achieves the limiting rate. Numerical illustrations only: rho≈0.74589831, sigma≈0.74692341, alpha_*≈0.00410212, f_1(sigma)/M≈0.9999977167. The axis product is therefore exponentially smaller than the proposed corona's product on the same order. This optimizes only the symmetric mixed family, not all bipartite graphs.

## 5. Scope and priority

The source's exact original conjecture is §7.4, not the related minimum-degree conjecture §7.3. Targeted searches on 1 December 2026 for the exact conjecture number/title and corona/permutation Tutte counterexamples identified Jungang Chen's *Highly connected counterexamples to the permutation Tutte inequality* (hexagon:2610.00433v1, 21 Oct 2026, [record](https://hexagonmath.org/2610.00433v1)), whose abstract disclaims the degree-at-least-two inequality of §7.3 using groups of satellites. That is a distinct original conjecture; it is credited as external prior work, not claimed here. The search did not identify a published solution to the specific same-order corona comparison. This is scoped search evidence only; full-text comparison against Chen and two nonauthor proof reviews remain required before any verified-count increment. The analytic counterexample already completes the mathematical disproof of §7.4; no global minimizer or first counterexample order is asserted.

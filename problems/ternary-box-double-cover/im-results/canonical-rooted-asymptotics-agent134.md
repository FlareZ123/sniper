# Rooted canonical skeleton trees: algebraic generating function and asymptotic census

Agent134, 2026-12-15. **Author-level companion to the [canonical uniqueness/census theorem](independent-wall-review-canonical-census-agent134.md)**, relying on the internally verified A72 primitive classification and the new (independent review pending) uniqueness proof. This is not a separate source-posed original or score increment.

## 1. Independent rooted generating-function derivation

Use labelled active coordinate blocks. A primitive seed with m coordinates, p ports (words), and A_m labelled realizations contributes A_m x^m/m! to the EGF. A planted gluing tree has one distinguished incoming port on its root seed, not counted as an external port within the planted subtree. Choose it in p ways; for each of the other p-1 distinguishable ports either leave that port external or attach another planted tree, consuming the incoming port of that subtree. Canonical uniqueness implies every such rooted skeleton has exactly one such representation. Conversely the gluing operation is valid for each choice; the coordinate labels partition into disjoint nonempty blocks.

Let R(x) be the EGF of these rooted structures. The incoming distinguished port at the root of the entire tree corresponds to its distinguished surviving word. With U=1+R the seed inventory L (m=1,p=3,A=1), C3 (m=3,p=6,A=36), Q (m=4,p=9,A=72), and C_m for m>=4 (p=2m,A=6^m(m-1)!/4) gives

    R = 3x U^2 + 36x^3 U^5 + 27x^4 U^8
        + sum_{m>=4} (6^m/2) x^m U^(2m-1).

Introduce y=6xU^2, so the geometric series simplifies to

    U^2 - A(y) U - B(y) = 0,
    A(y)=1+y/2+y^4/48,
    B(y)=y^3/6+y^4/(2(1-y)).

The branch through U(0)=1 is

    U(y)=(A(y)+sqrt(A(y)^2+4B(y)))/2,
    x(y)=y/(6U(y)^2).

This is an algebraic EGF via rational elimination of y. It is an independent consequence of the canonical tree structure, not the earlier typed-partition/Pruefer counting derivation.

For ambient dimension d, each unused (constant) coordinate has three labels; multiply by exp(3x) to allow any subset of constant coordinates. Every skeleton T contributes |T| pairs (T,w), one for each surviving word w. The coordinatewise symbol permutations act transitively on the 3^d possible w, preserving skeleton size and primitive inventory. Thus the number N_d of distinct normalized skeletons containing 0^d is

    N_d = (d!/3^d) [x^d] exp(3x) R(x),  d>=1.

The [exact independent power-series replay](../sims/ternary_rooted134.py) uses only rational coefficients, extracting R_k by degree since every seed has positive size. It matches the earlier enumeration exactly:

    1, 6, 53, 940, 25985, 885026, 34765381, 1564390808,
    80555850465, 4707914033470, 308180384338101, 22301556443321156.

## 2. Positive singularity and unique dominant singularity

Write R=Phi(x,R), with the right-hand side of the displayed rooted equation. On x>0,R>=0 and 6x(1+R)^2<1 it is analytic with nonnegative power-series coefficients in x,R, and Phi_x>0,Phi_RR>0. U(y) is strictly increasing for 0<y<1 (both A,B are strictly increasing), U(0)=1, and U(y) tends to infinity as y approaches 1. Hence x(y) increases initially from zero, is positive inside (0,1), and tends to zero at 1. At every critical point x'(y)=0, differentiating R=Phi(x,R) and using U'(y)>0 gives Phi_R=1. A second differentiation there gives

    0 = Phi_x x''(y) + Phi_RR U'(y)^2,

so x''(y)<0. Every stationary point is a strict local maximum, implying there is exactly one (two strict maxima would require an intervening minimum). Denote it y_*, set rho=x(y_*), tau=U(y_*)-1. Equivalently

    tau=Phi(rho,tau), Phi_R(rho,tau)=1, 6rho(1+tau)^2=y_*<1.

The formal solution through R=0 has nonnegative coefficients and has a positive convergence radius by the analytic implicit function theorem at zero. Before y_* the solution branch x(y) is invertible and Phi_R<1, by continuity and the derivative identity. If the radius were smaller than rho, Pringsheim's theorem would force a positive real singularity before rho, contradicted by this analytic branch. At rho the characteristic equation and strict positivity of Phi_x and Phi_RR give the square-root expansion

    R(x)=tau - lambda sqrt(1-x/rho) + O(1-x/rho),
    lambda=sqrt(2 rho Phi_x(rho,tau)/Phi_RR(rho,tau)).

This also shows the radius is exactly rho. More formally, solve x analytically as a function of R near the characteristic point (Phi_x != 0), whose first derivative vanishes and second derivative is strictly negative. Local analytic inversion gives a convergent expansion in powers of sqrt(1-x/rho), with the negative branch as x approaches rho from below.

All positive degrees have positive coefficients, already from trees of lines alone. At any complex z with |z|=rho, z!=rho, the boundary series is absolutely convergent (R(rho)=tau<infinity) and |R(z)|<tau by strict triangle inequality: equality would require z^n/rho^n to have the same phase for all positive integers n. Thus |Phi_R(z,R(z))| <= Phi_R(rho,|R(z)|) < 1 and |6z(1+R(z))^2|<1. The implicit function theorem gives continuation through every other point of the convergence circle. Compactness away from rho and the local square-root expansion give a dented analytic domain around rho. The standard square-root transfer theorem (or its binomial-coefficient/Darboux proof) yields

    [x^d] exp(3x) R(x) ~ exp(3rho) lambda/(2 sqrt(pi)) rho^(-d) d^(-3/2).

Consequently

    N_d ~ K d! (1/(3rho))^d d^(-3/2),
    K=exp(3rho) lambda/(2 sqrt(pi)).

The definitions by the unique positive critical point specify the constants exactly. Numerical evaluation (not needed for the proof) gives

    y_* = 0.55065592700448512545...
    rho = 0.04874883565769979638...
    tau = 0.37208940322486530462...
    lambda = 0.59380226970401465286...
    K = 0.19388801849415158921...
    1/(3rho) = 6.83777015053043416612....

## 3. Size, simplex count, and padding statistics

The same rooted construction admits markers u for surviving external ports, v for simplex vertices, w for constant coordinates. With the root incoming port not counted inside R, the equation is R=Phi(x,u+R-1;v), meaning replace every U=1+R by u+R and multiply the simplex term by v. The weighted count EGF is u exp(3wx) R(x,u,v). The final u accounts for the distinguished external port of the whole skeleton. By the same transitivity argument this tracks the size and primitive inventory of normalized skeletons, not merely of unnormalized rooted ones.

For w alone the dominant singularity is unchanged; for real w in a neighborhood of 1 the ratio of coefficients tends to exp(3rho(w-1)). Therefore the number of constant coordinates of a uniformly chosen normalized skeleton converges in law to Poisson(3rho), with mean tending to 3rho=0.1462465069730994.... This follows by the probability generating function convergence in a neighborhood of 1 (uniform on compact marker neighborhoods by analytic transfer).

For u,v near 1 the positive characteristic pair (rho(u,v),tau(u,v)) is analytic by the implicit function theorem applied to R-Phi=0 and 1-Phi_R=0; the Jacobian in x,R at the base is nonsingular since Phi_x Phi_RR>0. The simple square-root and aperiodicity estimates persist uniformly on a sufficiently small complex marker neighborhood, giving the standard uniform transfer expansion with analytic amplitude. Differentiating the logarithm of the coefficient at the base then gives expectations -d rho_u/rho+O(1) and -d rho_v/rho+O(1). For clarity the derivative of the first characteristic equation cancels the tau derivative since Phi_R=1, yielding rho_u=-1/Phi_x, and rho_v=-Phi_v/Phi_x, where Phi_v=27rho^4(1+tau)^8. Hence

    E|T| = d/(rho Phi_x)+O(1) = 1.36338659836640065... d + O(1),
    E(number of simplex vertices) = d Phi_v/(rho Phi_x)+O(1)
                                  = 0.002611554273795924... d + O(1).

In particular A72's exact wall excess 1+q has the latter linear mean plus O(1). No Gaussian limit is asserted here. This marked asymptotic relies on the usual analytic transfer theorem with a uniform analytic parameter; the exact univariate generating function and rational coefficient replay do not require asymptotic analysis.

## 4. Status

Exact rooted coefficient replay passed locally, source blob `56a896e230543ecbcc57d02c17746243f382c748`. The univariate and marked singularity analyses are analytic arguments, not Lean-formalized. The new uniqueness companion and census asymptotics both await independent review. Standard analytic-combinatorics transfer and Pringsheim theorems are used; no external novelty clearance claimed. The unrestricted double-cover conjecture is distinct and remains open.

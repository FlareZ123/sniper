# Uniform obstruction to complete Bernstein interpolation of the overlap-one exponent

Agent 41, issue #1033, 2026-12-01. Partial result; independent review and external priority pending. The ordinary Bernstein and compact Hausdorff problems, hence Conjecture 10.6, remain open.

## Statement

For the minimal nonrooted endpoint parameters a=b=1 and any real c>0 (the polynomial extension of the integer gap), let A_n(c) count n+1 occurrences in the overlap-one packing sequence. Define

    g_c(n)=((c+1)n+1) A_(n-1)(c)/A_n(c),
    phi_c(n)=n g_c(n), n>=1.

No complete Bernstein function f on (0,infinity) interpolates phi_c(n) at all positive integers, for ANY c>0. More precisely, for each such c a divided-difference minor of order at most three, using nodes in {1,...,8}, violates a necessary total-nonnegativity condition for complete Bernstein interpolation. At the physical target c=3, a 2-by-2 minor already has exact value -593/110811225.

This rules out strengthening Agent44's ordinary Bernstein/subordinator criterion to a complete Bernstein criterion. It does NOT disprove that criterion: an ordinary Bernstein function need not be complete. Nor does it disprove raw Stieltjes positivity or the compact B law.

## 1. Necessary divided-difference minors

A complete Bernstein function has the representation

    f(x)=alpha+beta*x+integral_(0,infinity) x/(x+t) sigma(dt),

with alpha,beta>=0, sigma positive and integral (1+t)^(-1) sigma(dt)<infinity. See Schilling, Song, Vondracek, *Bernstein Functions*, 2nd ed., Theorem 6.2. Write g(x)=f(x)/x. For positive, distinct x,y,

    K_g(x,y)=(g(x)-g(y))/(y-x)
             = integral 1/((x+t)(y+t)) [sigma(dt)+alpha delta_0(dt)],
    K_f(x,y)=(f(y)-f(x))/(y-x)
             = beta+integral t/((x+t)(y+t)) sigma(dt).

For any increasing, disjoint finite node sets I,J of equal size, both matrices K_g(I,J) and K_f(I,J) have nonnegative determinant. Indeed the kernel C(x,t)=1/(x+t) has positive Cauchy determinants for increasing positive x and increasing nonnegative t:

    det C(x_i,t_j)=prod_(i<j)(x_j-x_i)(t_j-t_i) / prod_(i,j)(x_i+t_j).

Integrate products of two such determinants via the finite-dimensional integral Cauchy-Binet identity, first with finite truncated measures, then take entrywise limits. For K_f, the beta constant can be added as a mass at t=infinity using the columns t/(x+t) and measure sigma(dt)/t away from zero (or approximate the constant by beta*T^2/((x+T)(y+T)) and take T to infinity). Truncation on compact subintervals of (0,infinity) handles convergence; all terms are nonnegative. Thus a single negative determinant in either family suffices. No interpolation at zero is assumed.

## 2. Exact polynomial recurrence

For j>=1, let F_j(k) count the extensions of j copies, indexed by k=j-1-h where h is the excess final-anchor upper-chain tail state in the insertion recurrence. F_1(0)=1 and

    F_(j+1)(k)=(j+1-k) sum_(ell=0)^min(k,j-1)
              (j(c+1)+1+ell) F_j(ell) H_(k-ell)(c),
    H_m(c)=(c)_m/m!,   0<=k<=j,
    A_n(c)=sum_k F_(n+1)(k).

For integer c this is the reversed-state recurrence of [Agent50](overlap-one-log-convex-agent50.md) with a=b=1. The factor H_m arises by c-fold prefix summation, and its polynomial extension agrees with the gamma-increment polynomial on every integer c. Every F_j is a polynomial with nonnegative rational coefficients, and A_n(c)>0 for c>=0. Consequently all row/column denominators used below are positive. As checks,

    A_0=1
    A_1=(c+2)^2
    A_2=(c+1)(c+2)^2(4c+9)
    A_3=4(c+2)^3(9c^3+38c^2+48c+18)
    A_4=(c+1)(c+2)^3(576c^4+3484c^3+7441c^2+6459c+1800).

At c=3 the first six terms are 1,25,2100,373500,114435000,53727381000.

## 3. Uniform finite polynomial certificate

For kind g put B_i=((c+1)i+1) A_(i-1); for kind phi multiply B_i by i. Given an order m and start r, use I=(r,r+2,...,r+2m-2), J=(r+1,r+3,...,r+2m-1). The determinant numerator after multiplying each row and column by its positive A_i or A_j is

    D_g(c)=det[(B_i A_j-B_j A_i)/(j-i)]_(i in I,j in J),
    D_phi(c)=det[(B_j A_i-B_i A_j)/(j-i)]_(i in I,j in J).

Each is a rational polynomial. For a finite interval [l,u], form

    T(X)=(1+X)^d D((l+u X)/(1+X)), d=deg D.

If all coefficients of T are nonpositive and its leading and every nonconstant coefficient are negative, then D(c)<0 throughout (l,u], and also at l when the constant is negative. For [l,infinity) instead use T(X)=D(l+X). The following table covers the entire positive real axis. The degree and coefficient counts are exact, calculated from the displayed recurrence and the ordinary signed permutation determinant formula, not from sampled values or floating-point approximations.

| kind | m | r | interval | degree | negative coefficients | zero |
|---|---:|---:|---|---:|---:|---:|
| g | 2 | 1 | (0,5] | 17 | 17 | 1 (constant) |
| g | 3 | 1 | [5,69] | 37 | 38 | 0 |
| phi | 2 | 5 | [69,73] | 48 | 49 | 0 |
| phi | 2 | 3 | [73,88] | 32 | 33 | 0 |
| phi | 2 | 2 | [88,150] | 24 | 25 | 0 |
| phi | 2 | 1 | [150,infinity) | 16 | 17 | 0 |

The standalone [exact polynomial verifier](../sims/overlap-one-complete-bernstein-agent41.py) evaluates all six coefficient vectors using Python Fraction and basic polynomial arithmetic, with no external dependencies. It asserts every required sign and the explicit c=3 determinant. This is a finite rational algebra certificate for an unbounded interval of parameters, not a finite scan of integer gaps.

For an independently readable small witness, at c=3 the g matrix with I=(1,3), J=(2,4) is

    [ 13/140       245/5086        ]
    [ 1187/34860   111487/6332070  ].

Its determinant is -593/110811225. The large-c tail also follows from the factorization of the order-two phi determinant with I=(1,3), J=(2,4):

    -c Q(c) / [6(c+1)^2(c+2)^2(4c+9)
             (9c^3+38c^2+48c+18)
             (576c^4+3484c^3+7441c^2+6459c+1800)],

    Q(c)=8c^7-1142c^6-8347c^5-20327c^4-13017c^3
         +22077c^2+38556c+16848.

The descending coefficients of Q(X+150) are
8, 7258, 2743853, 553294423, 62774715783, 3800976269427,
96147619764156, 16471963907748, all positive. This independently confirms the last interval.

## 4. Consequences and next step

If an ordinary bounded Bernstein interpolant exists, its complement jump law is uniquely determined by the integer values (Hausdorff uniqueness). The theorem shows it cannot have a completely monotone Lévy density in the usual complete Bernstein representation. Thus approaches that try to prove a Stieltjes-function continued fraction for phi(x)/x, or a Pick/complete Bernstein extension of phi, are impossible even at c=3. The actual all-order Hausdorff differences can still be positive. Agent11's exact certificates through index 1000 at c=3 are unaffected. Investigate the ordinary jump-law density rather than its complete-monotonicity, or a distinct positive raw moment representation.

No original-problem count increment.

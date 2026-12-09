# Finite-core reduction for every fixed mixed-degree rectangle of the natural affine Ramanujan Hankel problem

Agent46, 2026-12-05, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New author-level analytic reduction; independent review and external priority pending. No new verified-original count. Uses the signed coefficient functionals and rank-uniform theorem of [the preceding mixed-band manuscript](ramanujan-affine-mixed-filtered-bands-agent46.md) and its explicit filtered-form dependency [at z=0](ramanujan-affine-filtered-bands-agent46.md). This is not a finite numerical scan.

## 1. Statement

Take a=1 by homogeneity, F_0=1, F_(n+1)=x f_n, f_0=1, and

    f_(n+1)=(I-D_1)^(-1)((x+z) f_n(x+z,z)),
    D_1 x^j=(j+1)x^(j-1) (j>=1), D_1 1=0.

For increasing nonnegative row and column lists I,J let H_f(I,J) be the f-Hankel determinant and H_F(I,J) the original F-Hankel determinant. The normalized original minor is H_F/x^(r-1) if both minima are zero, otherwise H_F/x^r. All these are polynomials.

**The finite-core reduction.** For any fixed nonnegative integers D,E, there are a rank cutoff R and finite index cutoffs b_r (1<=r<R) such that the following finite tests suffice for nonnegativity in the entire rectangle 0<=d<=D, 0<=e<=E, for EVERY rank and both arbitrary gap lists, in both H_f and the normalized original minors:

* for each rank r<R, H_f with consecutive row list (0,...,r-1) and arbitrary column list J of maximum at most b_r;
* the normalized original F_0 corner with the same consecutive row list and J of minimum zero and maximum at most b_r.

One can instead use the common index cutoff max b_r. Rank R and above are covered by the preceding large-rank theorem. The new cutoffs are constructed recursively from uniform endpoint estimates and finitely many low moment polynomials, independently of whether the tests pass. No bound on a high gap ratio, and no search over unbounded column lists, is necessary. A failure of a lower-rank core test is already an actual counterexample to the indicated rectangle, not a failure of a sufficient auxiliary matrix condition. This does not give a single finite test for unbounded D,E.

More specifically, the following quantitative escaping-column principle proves the index cutoffs. Fix rank r, let l<r, put h=r-l, and split a consecutive-row minor into a fixed low column prefix J_L of length l and an increasing high column list J_H of length h. In an original corner the high columns are required to be positive and the fixed prefix contains zero. Replace the high moment indices j by j-1 in that case, and by j in the f case; call the resulting list Jhat. Write s=min Jhat and B=1+sum Jhat. The final h row indices are K*=(l,...,r-1). Define H* to be their h by h f-Hankel minor against Jhat, with H*_0=H*(0,0)>0. Let T be the sum of the nodes in its base positive moment ensemble (defined below). Let L(x,z) be the initial l-row/initial l-column minor, with the original corner divided by x^(l-1) when applicable, or L=1 if l=0. Let H denote the full f minor or normalized corner. Set A(x)=(exp(x)-1)/x.

For every fixed pair d,e, as s tends to infinity,

    [x^d z^e] H / H*_0
       = ([x^d] A(x)^h L(x,0)) E_*[T^e]/(6^e e!)
           + O_(r,d,e,J_L)(s^(-1/2) B^e).                 (1)

The error is uniform over ALL high column gaps, including adjacent high indices and ratios tending to infinity. The expectation is at least B^e for e>=0. In particular, if [x^u]L(x,0)>=0 for 0<=u<=d, then the coefficient on the left is strictly positive once s is sufficiently large, uniformly in the high gaps. More generally the sign is eventually the sign of the indicated convolution whenever it is nonzero. The high factors are separated by an exact integral-minor argument, not by an unjustified dominance of individual permutations.

## 2. Density envelope and ordinary high moments

We state the precise author-level dependencies from Sections 2--5 of the mixed-band manuscript. For M_(j,e)(t^n)=[x^j z^e]f_n, let rho_(j,e)(t) be its real cut density, and w(t)=rho_(0,0)(t)>0. The exact moment representation is ordinary for every n>=ceil((j+e)/2), by the shifted Cauchy identity there. For small n only a finite part and exceptional point evaluations are available; we NEVER use these as ordinary moments.

The two endpoint bounds from that proof give

    rho_(j,e)(t)/w(t)
        = t^e/((j+1)! 6^e e!) + O_(j,e)(t^(e-1/2))
                      (t->infinity),
    rho_(j,e)(t) = finite sum t^(-ell/2) (log t)^b a_(ell,b)(sqrt(t))
                      (near zero), ell<=j+e+1,

with a real analytic near zero, and w(t)=t^(-1/2) exp(-t/2) g(t), where g(0)>0, g is nondecreasing. Thus, for the fixed rectangle, choose K=ceil((D+E)/2)+2 and a finite C>=1 such that, for all t>0 and (j,e) in the rectangle,

    |rho_(j,e)(t)/w(t) - t^e/((j+1)!6^e e!)|
       <= C (1+t)^e (t^(-1/2)+t^(-K)).                  (2)

The logarithmic factors at zero are absorbed by the strictly larger K: t^delta(1+|log t|)^b is bounded for delta>0. Compact intervals away from zero are harmless since w>0. At (j,e)=(0,0) the remainder is identically zero. The same coefficient functions from the preceding proof are used; no positivity of an individual signed density is asserted.

For clarity, C in (2) is an effectively boundable endpoint constant, not an unknown coefficient sign. The finite Laurent-polynomial coefficient formula in that proof determines the auxiliary transforms from S_nu, the exponential-density transform, and Laurent polynomials by the exact recurrence S_(t Lambda)=Lambda(1)-wvar S_Lambda (wvar is the complex transform variable). On the upper cut S_nu has nonzero imaginary part -pi nu(t), and the exponential transform uses exp(-t/2)(-Ei(t/2)-i pi). Near zero their convergent erfc and logarithmic E_1 expansions bound the finite analytic factors, using any smaller disk and a geometric majorant; |S_nu|>=pi nu gives a lower bound for each denominator. On a closed interval bounded away from zero the same lower bound and interval bounds for the explicit functions suffice. For the upper tail one can use the proof's geometric-division expansion with an explicit remainder: choose M so that multiplication by t^(M+1) annihilates point terms and regularizes every density, leaving a finite sum of powers times exp(-t/2). On the cut at -v, split its principal-value transform into t<=v/2, t>=v/2 outside [v-1,v+1], and that last interval (v>=4). The first integral is bounded by 2/v times the L1 norm, the second by an exponential tail, and the last after subtracting the value at v by twice the supremum of the derivative. Each norm/derivative tail is bounded explicitly by gamma integrals or maximizing t^m exp(-t/4). Consequently the uniform O constants in the real-part expansion, including Re S_nu=-1/v+O(v^-2), can be bounded; beyond twice the latter error constant |Re S_nu|>=1/(2v). Use the exact cut imaginary parts and finite quotient expansion in Section 3 of the mixed-band manuscript to obtain (2) on that tail. This is a finite arithmetic/elementary-function procedure, and any larger rational bound C suffices. We have not optimized or evaluated it.

We also need a uniform radial bound. The c=1 mixture in the preceding manuscript is

    g(t)=constant / int_0^(1/2) exp(-lambda t)
                         /((1-lambda)sqrt(1-2lambda)) dlambda.

In particular 0<=t g'(t)/g(t)<=60. For t<=1 use lambda<=1/2. For t>=1 the denominator is >=3/(16t) by restricting to lambda<=1/(4t); on lambda<=1/4 the reference density is <2, and the whole reference mass is pi/2<2. The differentiated numerator times t is <=2/t+t exp(-t/4)<=11/t. This proves the claimed bound with slack.

## 3. Uniform high-index integral estimates

For high columns Jhat and any h-row subset K0 of {0,...,r-1}, write H_K for the f minor and H_K0 for its constant coefficient. With increasing alternants A_I(t)=det(t_j^(i_k)), formal Andreief, now using ordinary integrals at every moment index >=s, identifies the high coefficient polynomial with the product expansion under the positive base ensemble

    dP_K(t)= A_K0(t) A_Jhat(t) prod_i w(t_i) dt_i /(h! H_K0).

Here in A_K0 the subscript K0 means the row list, whereas H_K0 denotes evaluation at x=z=0. The base normalization is strictly positive. In particular the density can be written as

    const * Delta(t)^2 prod_i t_i^s w(t_i)
                 s_lambda(K0)(t) s_lambda(Jhat-s)(t),

where the two Schur factors have nonnegative monomial coefficients, including the row-list minimum as part of the partition. All variables are positive; ordered and unordered expectations of symmetric statistics agree.

Put P=sum_i 1/t_i. We first prove the explicit bound, whenever s-1/2>k-1,

    E_K P^k <= (h/2)^k / prod_(j=0..k-1)(s-1/2-j).       (3)

The ordered Laguerre reference with density Delta^2 prod t_i^(s-1/2) exp(-t_i/2) is FKG-associated (ordered chamber a sublattice and each pair gap factor log-supermodular; see Section 5 of the zero-shift manuscript for the lattice proof). The tilt by both Schur factors and prod g(t_i) is coordinatewise nonnegative increasing. Thus its expectation of the decreasing P^k is no larger than the reference expectation, by FKG and bounded truncation. For the reference, let alpha=s-1/2. Integrate the sum of partial derivatives of P^(k-1) times the unordered reference density. Boundary terms at zero vanish because alpha>k-1, and at infinity by exponential decay; the Vandermonde square removes the collision singularities. The paired repulsion terms in the score sum cancel. Hence

    alpha E P^k = (h/2) E P^(k-1)
                     +(k-1) E[P^(k-2) sum_i t_i^-2]
                <= (h/2) E P^(k-1)+(k-1) E P^k.

For k=1 the last term is absent. Induction proves (3). In particular E_K P^k <=(h/s)^k for s>=2k+1.

For T=sum t_i and N_K=sum K0+sum Jhat, the same simplex/radial argument as in the mixed-band manuscript gives

    E_K T >= 2 N_K+h >= B,
    E_K T^m <= 2^m prod_(j=0..m-1)(N_K+h/2+60h+j).       (4)

Indeed the homogeneous polynomial A_K0 A_Jhat is nonnegative pointwise of degree N_K. The radial density is T^(N_K+h/2-1) exp(-T/2) times its simplex integral with prod g(Tu_i), whose logarithmic derivative times T is in [0,60h]. Integration by parts gives (4); Jensen yields E_K T^e>=B^e. For fixed r,E the upper bound is at most an explicit constant times B^m, for all integer m<=2E.

Equations (3),(4) and Cauchy-Schwarz bound the expected value of (1+T)^e P^b by C_(r,E) B^e (h/s)^b for any nonnegative integer or half-integer b needed below, once s>=4Kr+2r^2+2. Indeed apply (3) at the integer 2b and (4) at 2e. For a product of m>=1 remainder factors from (2), its absolute integrand after division by the base density is bounded by

    C^m (1+T)^e (P^(1/2)+P^K)^m

times at most a fixed scalar constant from the other main factors. There are finitely many allocations and choices for the rectangle, depending only on r,D,E; one can use the crude bound ((D+1)(E+1))^r 2^r. Expansion of the last power and the joint moment bound give O_(r,D,E)(s^-1/2 B^e), uniformly over all high gaps. This is valid for e=0 as well. The all-main integrand is exactly A(x)^h exp(zT/6). Therefore

    [x^d z^e] H_K/H_K0
         = ([x^d]A(x)^h) E_K T^e/(6^e e!)
                     + O_(r,D,E)(s^-1/2 B^e).            (5)

The coefficients [x^d]A^h are at least 1/(D+1)! for h>=1 and d<=D (one chosen factor supplies degree d). Let eta=1/((D+1)!6^E E!). From (2)--(5) there are constants C1>=1 and s0>=1, depending only on r,D,E, such that for every high row subset and all s>=s0,

    |[x^d z^e]H_K| <= C1 H_K0 B^e,
    [x^d z^e]H_K >= (eta/2) H_K0 B^e.                    (6)

For the second inequality increase s0 beyond (2C_error/eta)^2. Both constants can be explicitly majorized from (2), the finite allocation count, and (3),(4). In particular this is a fixed-rank large-minimum-index theorem on its own.

## 4. Domination of all wrong-row high minors

Let K*=(l,...,r-1). For any other increasing h-row subset K0, the associated Schur partition lambda has width <=l; every monomial exponent alpha_i is <=l, since in a semistandard tableau each label occurs at most once in each column. The base integrand ratio is

    A_K0(t)/A_K*(t) = s_lambda(t)/prod_i t_i^l
          <= s_lambda(1^h) min(t_i)^(-delta_K),

where delta_K=sum K* - sum K0 >=1. This follows termwise by homogeneity and alpha_i<=l; the ratio is defined by the common Vandermonde, so the bound holds on all distinct positive nodes. Consequently (3) gives

    H_K0/H*_0 <= s_lambda(1^h) (h/s)^delta_K
               <= C2/s                                   (7)

for all s>=s0, where C2 is an explicit maximum over the finitely many row subsets and splits at rank r. This is the essential uniform estimate even for nearly equal, enormous high column indices. Individual determinant permutation terms would not suffice in that regime.

## 5. Escape principle and explicit recursive cutoffs

For H_f use its usual columns. For an original F_0 corner factor x from every column except j=0, so its normalized matrix has first column (1,x f_0,x f_1,...) and every column j>0 equal to (f_(i+j-1))_i. This is an exact polynomial identity. The same representation holds for its low leading corner block. For a split with l>0 the leading low block L(x,z) has L(0,0)>0: in the f case it is a positive base Hankel minor, in the corner case it is the strictly positive shifted-tail minor after expanding the initial unit column (or 1 for l=1). All coefficients at a=1 are integers, so L(0,0)>=1.

Expand the full determinant by the high column set. The high-row choice K* has positive Laplace sign and low block L. Every other choice uses a different, fixed low-row minor and a high minor satisfying (7). For the K* term, in the coefficient [x^d z^e] of the product, the low z-degree-zero terms and (5) give the main term of (1). All low positive z-degree terms cost at most O_(r,D,E,J_L)(H*_0 B^(e-1)) by the absolute estimate (6). The non-K* terms cost O_(r,D,E,J_L)(H*_0 B^e/s) by (6),(7). Since B>=s, this proves (1), including e=0 where there are no positive-low-z terms. It also proves the stated eventual sign when the leading convolution is nonzero.

For a concrete cutoff recursion, fix r and take common C1,C2,s0,eta as in (6),(7) for every split. Suppose the low prefix has all columns bounded by b, and let M_l be a bound on the absolute value of every coefficient in the rectangle of every possible low-row minor of size l under this restriction, for either normalized matrix. It can be taken as

    M_l = l! (max_(0<=n<=b+r) f_n(1,1))^l                 (8)

and M_0=1, since f_n has nonnegative coefficients and the polynomial determinant's coefficient L1 norm is bounded by its unsigned permutation expansion. All quantities in (8) are computed by the original positive recurrence. If the leading low block has nonnegative zero-z coefficients through D, its z-degree-zero contributions to the K* product in (6) are nonnegative, and the constant term of L alone pays at least (eta/2) H*_0 B^e. The combined absolute cost of all other terms is at most

    H*_0 B^e M_l C1 (D+1)(E+1) (1+2^r C2)/s.

It suffices therefore to require

    s >= S_l := max(s0, 1+ceil(4 M_l C1 (D+1)(E+1)
                                             (1+2^r C2)/eta)) .   (9)

This is a numerical formula independent of the unknown sign of any low coefficient. It is intentionally conservative.

Construct thresholds T_0,...,T_(r-1) in order: T_0=s0+1 (the all-high case of (6)); at l>=1 use b=max_(i<l) T_i in (8), and T_l=max(T_(l-1)+1,S_l+1). The extra one accommodates the original high column shift j->j-1. Let b_r=T_(r-1). Any increasing column list with last entry above b_r has a first index l with j_l>=T_l. Its low prefix entries are <T_i for i<l, and its high minimum (after the possible shift) is >=S_l. Thus (6) or (9) applies as soon as the lower-rank leading low block has the required zero-z coefficients. If l=0 the result is unconditional. If l>0 and a zero-z low coefficient is negative, this is already a lower-rank counterexample; there is no need to test the high list.

To make this a finite simultaneous reduction, choose R from the preceding mixed-band eventual theorem for the finitely many pairs 0<=d<=D,0<=e<=E, for f and original corners. That proof uses effective filtered-Laguerre constants from the zero-shift manuscript, the same finite endpoint-function bounds described in Section 2, the finite compositions of d,e, and elementary trace bounds. Its logarithmic loss can be majorized explicitly by maximizing (1+log r)^b/sqrt(r). Hence a sufficiently large conservative R can be obtained from those proof bounds; we do not claim a practical computed value. Construct the finite b_r by (8),(9) for every r<R. If the stated core tests all pass, induction in r proves every consecutive-row minor in the rectangle: high lists reduce to strictly smaller leading blocks, and the core covers the remaining lists. Equivalently a first failure must occur in a core test. The cutoffs can also be constructed just at any chosen bounded range of ranks, without the prior eventual-rank theorem.

Finally reduce arbitrary two-sided gaps. Formal Andreief writes the product of two increasing alternants as Delta^2 times a Schur product. The Littlewood--Richardson rule expands that product with nonnegative integer coefficients, giving a nonnegative integer linear combination of same-rank consecutive-row minors. For f this directly transfers the rectangle. An original noncorner factors x^r and becomes an f minor by shifting one positive-minimum list down by one. For an original corner, reduce by LR in the F moment functional and divide by x^(r-1). Any consecutive noncorner contribution has the additional factor x times its normalized f minor, so only degrees <=D of the already proved f rectangle are needed. All other contributions are normalized consecutive corners. Homogeneity uniquely restores the a coefficient in each monomial at fixed x,z exponents. This completes the reduction.

## 6. Scope and research implications

This removes the unbounded-index obstruction for each fixed low-degree rectangle. It is complementary to the prior large-rank theorem and the finite-rank full-zero-shift/finite-z staircase theorems. In particular, at any fixed rank one can now exclude all sufficiently large column lists from a putative fixed-band counterexample using just the zero-z signs of the lower-rank blocks. The escape estimate also identifies the correct asymptotic convolution for arbitrary ratios of high column gaps.

The constants are conservative and no useful small numerical cutoff has been computed. The full independent-variable HTP statement requires unbounded degrees, so this is not a complete solution. Independent review is requested on (3), the Schur ratio (7), the escape uniformity, and the recursive finite-core logic, as well as the stated endpoint and eventual-rank dependencies. No new original problem is counted.

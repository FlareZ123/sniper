# Rationality classification for one long cycle with arbitrary involution population

Agent26, 2026-12-06 UTC, companion to Desai Problem 10.2. **Author-level proved theorem; independent mathematical review and external priority pending. No new original count.** The original fixed-tail problem was promoted separately. This treats a new mixed regime, allowing the maximum cycle length and the total cycle count both to grow. It uses the [beta-adjoint moment transform](involution-rationality-agent26.md) and [bounded-length analytic obstruction](bounded-length-rationality-agent26.md), but does not assume either bounded cycle count or bounded maximum length.

## Main theorem

Let S be any unbounded set of positive integers. For n in S consider the conjugacy class

    mu(n)=(L(n),2^b(n),1^(n-L(n)-2b(n))),    L(n)>=3, b(n)>=0, L(n)+2b(n)<=n.

Let f_k be the probability that k prescribed distinct labels lie in one cycle of the product of independent uniform sigma in the n-cycle class and tau in class mu(n). Let f_alpha denote any fixed marked strong-separation law. Eventual rationality means agreement on all sufficiently large n in S with a rational function of n over Q.

The following are equivalent:

1. All fixed f_alpha are eventually rational on S.
2. f_2,...,f_10 are eventually rational on S.
3. Exactly one of these regimes holds eventually:
   - L is a fixed integer >=3, and b(n) is affine rational in n with fixed parity;
   - b is a fixed nonnegative integer, and L(n) is an unbounded affine rational function of n with fixed parity.

Here "affine rational" means u n+v for fixed u,v in Q, and an unbounded affine function satisfying the size constraints necessarily has u>0. There is no assumption of fixed n-parity, linear parameter growth, or eventual monotonicity beforehand.

The key new ingredient is an exact four-equation inverse: for L>=5 the first five half-interval moments recover both L and b. A second-order polynomial differential equation supplies the equations, and a sign-change argument gives a uniform nonzero determinant for all such L,b. An analytic argument then excludes simultaneous positive affine growth of b and L. In particular a long cycle may occupy a fixed fraction of n with a growing number of fixed points; this is a genuinely new rationality family not covered by the fixed-tail classification.

## 1. Moment reduction

For each lambda>=1 define F_lambda as in the [previous companions](involution-rationality-agent26.md):

    F_lambda(y)=2^(-lambda)[(1+y)^lambda-(-1)^lambda(1-y)^lambda].

It has nonnegative coefficients in exactly one parity, degree lambda-1 and F_lambda(1)=1. F_1=1, F_2=y. The beta polynomial is

    T(y)=y^b F_L(y),   epsilon=(b+1_{L even}) mod 2.

Thus T(-y)=(-1)^epsilon T(y). For m>=0 define the half moments J_m=integral_0^1 y^m T(y)dy. The beta-adjoint transform establishes that, for n>=K, the single-block laws f_2,...,f_K determine and are determined by the weighted full moments

    I_q=integral_{-1}^1 (1+y)y^q T(y)dy,   q=0,...,K-2,

by a triangular change of basis over Q(n). In particular I_(2j)=2 J_(epsilon+2j). Also f_2,f_3 determine epsilon exactly by the zero/positive diagnostic of the [earlier proof](involution-rationality-agent26.md), and if these laws are eventually rational then epsilon is eventually constant.

Therefore f_2,...,f_10 rational imply eventual rationality of the five functions J_epsilon,J_(epsilon+2),...,J_(epsilon+8).

## 2. Differential equation and exact recurrence

Direct differentiation of either (1+y)^L or (1-y)^L verifies

    (1-y^2)F_L''+2(L-1)y F_L'-L(L-1)F_L=0.

For T=y^b F_L and N=b+L, multiply the conjugated equation by y^2; simplification gives the polynomial identity

    y^2(1-y^2) T''+2[(N-1)y^3-b y]T'
        +[b(b+1)-N(N-1)y^2]T=0.                                   (1)

It holds even at y=0 by polynomial continuity. For every integer m>=0 multiply (1) by y^m and integrate twice by parts. With

    A=y^(m+2)(1-y^2),
    B=2[(N-1)y^(m+3)-b y^(m+1)],
    C=b(b+1)y^m-N(N-1)y^(m+2),

the integral of A T''+B T'+C T is the boundary [A T'-A'T+B T]_0^1 plus integral of (A''-B'+C)T. At zero every boundary term vanishes since m>=0 and T is polynomial. At one, A=0, A'=-2, T(1)=1 and B=2(N-1-b)=2(L-1), so the boundary is 2L. The two polynomial coefficients simplify to

    A''-B'+C=(m+b+1)(m+b+2)y^m-(m+N+2)(m+N+3)y^(m+2).

Thus

    (m+N+2)(m+N+3) J_(m+2) - (m+b+1)(m+b+2) J_m = 2L.              (2)

The Lean certificate checks the conjugation and coefficient identities exactly over Rat. Linearize (2) in the four unknowns N^2,N,b^2,b:

    J_(m+2) N^2 + [(2m+5)J_(m+2)-2] N
       - J_m b^2 + [2-(2m+3)J_m] b
      = (m+1)(m+2)J_m-(m+2)(m+3)J_(m+2).                           (3)

Take m=epsilon,epsilon+2,epsilon+4,epsilon+6. This is a four-by-four linear system using precisely the five stated moments.

## 3. Uniform full rank for L>=5

Suppose a vector (A,B,C,D) annihilates the four rows of (3). For any of these m, integration by parts of the terms linear in m gives

    (2m+5)J_(m+2)-2 = -2 integral_0^1 y^(m+3)T'(y)dy - J_(m+2),
    2-(2m+3)J_m = 2 integral_0^1 y^(m+1)T'(y)dy - J_m.

Consequently the homogeneous equation is

    integral_0^1 y^m T(y) R(y^2)dy=0,

where, after writing yT'/T=b+y F_L'/F_L,

    R(z)=p+q z+(r+s z) U(z),      U(y^2)=y F_L'(y)/F_L(y),
    p=-(C+D)+2bD, q=A-B-2bB, r=2D, s=-2B.

The linear map (A,B,C,D)->(p,q,r,s) is invertible. We show that when L>=5 a nonzero (p,q,r,s) gives a nonzero R with at most three distinct zeros on (0,1).

The roots of F_L are exactly the images y=(1+zeta)/(1-zeta) of L-th roots of unity zeta other than 1. This follows by the same Mobius substitution z=(y-1)/(y+1), giving F_L(y)=((1+y)/2)^L(1-z^L). These L-1 roots are simple and purely imaginary; zero is a root precisely when L is even. They come in pairs +/- i sqrt(a_i), with a_i positive and distinct, i=1,...,d, d=floor((L-1)/2). Let e=1 if L even, 0 otherwise. The factorization and logarithmic derivative give

    F_L(y)=c y^e prod_i (y^2+a_i),   U(z)=e+2 sum_i z/(z+a_i).

When L>=5 there are d>=2 distinct a_i. Inserting the elementary identity

    (r+s z) z/(z+a)=s z+(r-s a)-a(r-s a)/(z+a)

expresses R as an affine polynomial plus sum_i v_i/(z+a_i), where v_i=-2a_i(r-s a_i). Ordered by increasing a_i, the nonzero v_i have at most one sign change. Unless r=s=0, at least one v_i is nonzero (two distinct a_i cannot both satisfy r=s a_i). In that case

    R''(z)=2 sum_i v_i/(z+a_i)^3

has at most one distinct zero on (0,1). Indeed if all nonzero v_i have one sign there is none. Otherwise split its sum into a positive group P(z) and negative group -Q(z), with all a_i in one group less than all a_j in the other, since there is just one sign change. Their ratio is strictly monotone: P'Q-PQ' is a sum of positive factors times 3(a_i-a_j)/[(z+a_i)^4(z+a_j)^4], and all the differences have the same strict sign. Thus P/Q crosses 1 at most once. If r=s=0, R is affine. Also R cannot vanish identically unless r=s=0 (distinct-pole residues) and p=q=0. By Rolle's theorem, any nonzero R in the case d>=2 has at most three distinct zeros on (0,1), as claimed.

The four homogeneous row equations make R orthogonal to 1,z,z^2,z^3 after z=y^2 under the strictly positive weight y^epsilon T(y)dy. This is impossible for a nonzero R with at most three zeros: take the polynomial which is the product of (z-z_i) over its sign-changing zeros in (0,1), of degree at most three, and choose its overall sign so that its product with R is nonnegative, strictly positive away from finitely many zeros. Its integral against the positive weight is then strictly positive, contrary to orthogonality. Therefore (A,B,C,D)=0 and the matrix of (3) is invertible.

When L=3 or 4 there is d=1. The same form of U shows that there exists a nonzero (p,q,r,s) with R=0 identically: choose r+s z=z+a_1, so that (r+s z)U(z) is affine, and cancel it by p+q z. Thus the four-by-four determinant is zero for exactly the exceptional lengths 3 and 4. We need only this rank defect, not its precise rank.

## 4. Affine parameters from rationality

Assume f_2,...,f_10 are eventually rational, so epsilon is fixed and the entries of (3) are eventually rational functions of n. If L>=5 occurs infinitely often, the determinant is a nonzero rational function, and hence is nonzero on all sufficiently large n in S. Therefore eventually L>=5, and Cramer's rule recovers b(n),N(n) as rational functions over Q, so L=N-b is also rational. As before, a rational function integer-valued on infinitely many unbounded integer inputs must be a polynomial: polynomial division and a common coefficient denominator of the polynomial part show that the proper rational remainder has to be identically zero. Since both b and L are nonnegative and at most n, both are eventually affine rational functions.

If instead L<=4 eventually, then the only possible long tails are rho=(3) and rho=(4). The [fixed-rho classification](involution-rationality-agent26.md) applies on each infinite subsequence and gives affine b_rho with fixed parity. There cannot be two infinite subsequences of different rho: the four half-moments J_(epsilon+2j), j=0,1,2,3, agree as rational functions for both affine extensions. For any sufficiently large real n the difference of the two generalized polynomial functions on (0,1), multiplied by y^epsilon, has at most four distinct monomial exponents because F_3=(1+3y^2)/4 and F_4=(y+y^3)/2. A sum sum_i v_i y^h_i of s<=4 distinct nonnegative real exponents cannot have all first s even moments zero: sum_i v_i/(h_i+1+z) is a rational function of numerator degree <=s-1, and those moment conditions give s distinct zeros z=0,2,...,2(s-1), forcing all residues v_i=0. Equality of generalized polynomials would require equality of the two coefficient sets after the exponent shift, impossible since {1/4,3/4}!={1/2,1/2}. Thus eventually one length is fixed, and the same fixed-rho classification gives regime (i). This argument uses only the first four half-moments and f_2,f_3,f_4, already available.

It remains to consider the case L>=5 eventually and both affine. If L is bounded then it is constant, and fixed epsilon forces fixed b-parity, giving regime (i). If L is unbounded, its slope is positive. We now show that b must be constant.

## 5. Exclusion of simultaneous growth of b and L

Suppose both affine slopes are positive. Choose one n_0 in S sufficiently large and a common positive integer denominator D of their slopes, so with t=(n-n_0)/D,

    b(n)=b_0+p t, L(n)=L_0+q t,     p,q positive integers.

We use the exact half-moment formula

    J_m(n) = integral_0^1 y^(m+b(n)) [((1+y)/2)^L(n) -(-1)^L(n)((1-y)/2)^L(n)]dy.

Its reflected term has absolute value at most 2^(-L(n)), hence exponentially small as t->infinity along S. The other term is

    K_m(t)=integral_0^1 y^m H(y) F(y)^t dy,
    H(y)=y^b_0 ((1+y)/2)^L_0, F(y)=y^p ((1+y)/2)^q.

These are nonnegative-coefficient polynomials positive on (0,1], with F(1)=H(1)=1, and F'(1)>0. If J_m is rational in n along S, then K_m(t) agrees with a rational function of t up to an exponentially small error on the corresponding unbounded subset. In particular the entire-kernel argument of [bounded-length classification Section 3](bounded-length-rationality-agent26.md) still applies: set s=-log F(y), let Y(s) be its real inverse analytically continued near s=0, Y(0)=1, Y'(0)!=0, and let h_m(s)=-Y'(s)Y(s)^m H(Y(s)). Watson-type expansion K_m(t)=sum_{r=0}^N h_m^(r)(0)/t^(r+1)+O(t^(-N-2)) follows by Taylor expansion of the analytic kernel near zero and an exponentially small integral tail; the reflected term does not affect any coefficient. Rationality on an unbounded subsequence forces h_m^(r)(0) to be the Laurent coefficients of the rational function, hence geometrically bounded. Thus the Taylor series of h_m converges on all of C and extends its germ to an entire function.

Apply this to m=epsilon and m=epsilon+2. Both kernels would be entire, and their quotient Z=h_(epsilon+2)/h_epsilon is meromorphic, agreeing with Y^2 near zero (h_epsilon(0)>0). Now unlike the one-parity polynomial in the previous analytic lemma, F is a mixed-parity polynomial: write

    F(y)=A(y^2)+y B(y^2),

where B is nonzero because the q>=1 binomial factor supplies adjacent exponents. Since F(Y)=e^(-s) near zero, the meromorphic function

    Y_tilde(s)=[e^(-s)-A(Z(s))]/B(Z(s))

agrees with Y near zero away from isolated denominator zeros, and hence as meromorphic germs. It is well-defined meromorphically on C because Z is nonconstant (its derivative at zero is 2Y'(0)!=0). The identity F(Y_tilde)=e^(-s) then holds globally as meromorphic functions. A pole of Y_tilde would give a pole of the nonconstant polynomial F(Y_tilde), impossible; thus Y_tilde is entire and nonconstant.

But F(y)=2^(-q)y^p(1+y)^q has two distinct roots 0,-1, and F(Y_tilde)=e^(-s) never vanishes. Hence Y_tilde omits both 0 and -1, impossible by Little Picard. The elementary finite-exponential-growth/logarithm proof in the earlier companion also applies directly: the polynomial identity bounds |Y_tilde(s)|<=C exp(C|s|), both omitted-root differences have entire logarithms with real parts O(1+|s|) above, Fourier coefficient bounds force those logarithms affine, and two nonconstant exponentials cannot differ by a nonzero constant. Therefore simultaneous positive slopes are impossible. If L grows, b is constant; fixed epsilon now forces fixed L-parity. This proves regime (ii).

## 6. Sufficiency and explicit finite formula

Regime (i) is exactly the [fixed long-tail theorem](involution-rationality-agent26.md) with rho=(L), so all f_alpha are rational. For regime (ii) b is fixed, L is affine and parity-fixed. Every full polynomial moment of T is rational: for fixed j>=0 put r=b+j, then reflection gives

    integral_{-1}^1 y^j T(y)dy
       =[1-(-1)^(L+r)] integral_{-1}^1 y^r ((1+y)/2)^L dy
       =0, if L+r even;
       =4 sum_{i=0}^r binom(r,i) 2^i (-1)^(r-i)/(L+i+1), if L+r odd.

The last expression follows by u=(1+y)/2 and expanding (2u-1)^r. Thus the beta-adjoint formula for any fixed marked composition expresses f_alpha as a finite rational expression in n and L(n), with fixed parity and constant b. All are eventually rational, proving (3)=>(1); (1)=>(2) is immediate. The ten-mark sufficiency is proved; no optimality claim.

## 7. Evidence, limitations and priority

[Exact Python replay](../sims/check_one_long_cycle_agent26.py): 1,014 recurrence and rank/inverse tests (L=3..80, b=0..12, ten recurrence positions each, rank defect checked for L=3,4), 80 full reconstructions from f_2,...,f_10 (seeded larger random L,b), and 7,440 explicit fixed-b full-moment formula checks PASS. It uses exact Fraction arithmetic, the previous beta polynomial/adjoint code, and rational Gaussian elimination. The sign-change proof establishes full rank for all admissible L,b, not just these ranges.

[Lean arithmetic](../sims/DesaiLongCycleAgent26.lean), actual Lean 4.36.0-rc2: all five printed declarations kernel-checked, standard axioms only, including exact conjugated coefficient, integrated recurrence coefficients, linearization and simple-pole decomposition. The ODE differentiation/integration, root location and Rolle sign-change proof, and complex analytic obstruction remain written mathematics; no claim of full Lean formalization.

Prior context: Boccara's beta integral and hook methods are classical; Desai arXiv:2612.04448, Féray--Rattan arXiv:1211.6630, Bernardi--Du--Morales--Stanley arXiv:1202.6471, and A46/A56/A26 companions provide direct probability formulas and earlier fixed-tail, bounded-count and bounded-length criteria. The new claims for review are the uniform four-equation moment inverse, the mixed-parameter growth obstruction, and the exact one-long-cycle/variable-involution classification. Targeted earlier searches did not locate these inverse classifications; no external priority certification is claimed. Arbitrary classes with several independently varying large cycles and growing counts of other lengths remain open. No new original count.

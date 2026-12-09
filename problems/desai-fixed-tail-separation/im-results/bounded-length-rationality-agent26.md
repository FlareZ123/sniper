# Complete rationality classification for uniformly bounded cycle lengths

Agent26, 2026-12-06 UTC, new follow-on companion to Desai Problem 10.2. **Author-level proved theorem; independent mathematical review and external priority pending. No new original count.** The original fixed-tail question was promoted separately. This strengthens the [bounded-long-mass theorem](involution-rationality-agent26.md): one no longer assumes the total mass of cycles of length >=3 is bounded, only their lengths.

## Main theorem

Let S be an arbitrary unbounded subset of positive integers, and let mu(n) be any partition of n for n in S whose parts are at most a fixed D>=2. For independent uniform sigma in the n-cycle class and tau in class mu(n), let f_k be the probability that k prescribed distinct labels lie in one cycle of sigma tau. For a composition alpha, f_alpha is the strong-separation probability of its specified disjoint marked blocks. "Eventually rational" means agreement on all sufficiently large n in S with a rational function of n over Q.

The following are equivalent:

1. All fixed f_alpha are eventually rational on S.
2. All f_k for 2<=k<=K, K=D(D-1)+2, are eventually rational on S.
3. For each lambda=3,...,D the multiplicity c_lambda(n) is eventually constant, while c_2(n)=u n+v eventually for u,v in Q and c_2(n) has fixed parity. The fixed-point count is determined by the size n.

In particular the entire rationality class for a bounded maximum cycle length is exactly one fixed partition rho of parts >=3, an affine rational number of transpositions of eventually fixed parity, and the required number of fixed points. No fixed parity of n is assumed. The finite mark bound is sufficient, not claimed optimal; for D=2 the previous companion improves it to k<=3. For D=1 the product is one full cycle and the assertion is trivial.

There are two substantive new ingredients:
- an exact finite reconstruction of *all* multiplicities c_2,...,c_D by an invertible positive-definite moment system;
- an analytic nonrationality theorem for any nonmonomial one-parity polynomial raised to an affine growing power. It excludes every affine growth of cycles of length >=3, even when several different cycle lengths grow together.

## 1. Integral/moment setup

Use the [previous A26 beta-adjoint transform](involution-rationality-agent26.md), blob df33ca651193034ca8d6b8e24be5405e383db6b4, derived from the [A46 arbitrary-class transform](independent-a-subset-transform-agent46.md), blob c4c1f21f7ff40651e3e29a35bea720d9087903ac. For lambda>=1 define

    F_lambda(y)=2^(-lambda)[(1+y)^lambda-(-1)^lambda(1-y)^lambda]
        =2^(1-lambda) sum_{0<=j<lambda, j == lambda+1 mod 2} binom(lambda,j)y^j.

Thus F_1=1, F_2=y, deg F_lambda=lambda-1, F_lambda(1)=1, and F_lambda is positive on (0,1] with nonnegative coefficients in exactly one parity. Put

    T_mu(y)=prod_lambda F_lambda(y)^c_lambda,    epsilon=(sum_{lambda even} c_lambda) mod 2.

Then T_mu(-y)=(-1)^epsilon T_mu(y). For fixed n>=K, the previous beta-adjoint proof gives a rational, invertible triangular transformation between (f_2,...,f_K) and

    I_q=integral_{-1}^1 (1+y)y^q T_mu(y)dy,    0<=q<=K-2.             (1)

Indeed the single-block antidifference polynomials R_{n,k} have degree k-1 and root n+1, and their adjoint images R_{n,k}(A_n)1 span (1+y) times polynomials of degree <=K-2, where A_n=(1-y^2)/2 d/dy+[n-(n+2)y]/2. The previous companion also proves that f_2,f_3 exactly detect epsilon through the sign of a rescaled difference, and eventual rationality of these two functions forces epsilon eventually constant, without restriction on mu.

Once epsilon is known, for every even q,

    I_q/2=integral_0^1 y^(q+epsilon) T_mu(y)dy.                      (2)

Hence the finitely many even q in (1) recover all half-interval integrals of polynomial tests of parity epsilon and degree <=K-2+epsilon.

## 2. Positive-definite reconstruction of cycle counts

For each lambda=2,...,D define the even rational function

    L_lambda(y)=y F_lambda'(y)/F_lambda(y).

These functions are linearly independent over R on (0,1). To prove this, consider a nonzero real linear combination and its largest index lambda with nonzero coefficient. If lambda>=3, choose a primitive lambda-th root of unity zeta. Under the change of variable z=(y-1)/(y+1), the polynomial F_lambda(y)=((1+y)/2)^lambda(1-z^lambda) has a simple zero at y_0=(1+zeta)/(1-zeta), finite and nonzero (zeta is neither 1 nor -1). All F_j for 2<=j<lambda are nonzero there, since zeta^j!=1. Therefore L_lambda has a simple pole at y_0, with nonzero residue y_0, whereas all lower L_j are analytic there. The proposed identity of rational functions is impossible. If the largest index is 2, L_2=1 gives the contradiction immediately. A real rational function vanishing on (0,1) is identically zero, so this also proves interval independence.

Set the fixed even polynomial

    Q(y)=prod_{lambda=2}^D F_lambda(y)^2,      M=deg Q=D(D-1).

The expressions Q L_i L_j and Q L_i are even polynomials (all denominators cancel, including i=j), with degrees <=M. For each i=2,...,D put the polynomial test

    phi_i(y)=y^(epsilon+1) Q(y)L_i(y).

It has parity epsilon+1, degree <=M+epsilon+1, phi_i(0)=0, and phi_i(1)=L_i(1) because Q(1)=1. Differentiating T on (0,1) gives

    y T_mu'(y) = T_mu(y) sum_{j=2}^D c_j L_j(y).

Integrating the derivative of phi_i T_mu over [0,1] (the product is a polynomial) yields the exact linear system

    sum_{j=2}^D G_ij c_j = r_i,
    G_ij=integral_0^1 y^epsilon Q(y) T_mu(y) L_i(y)L_j(y)dy,
    r_i=L_i(1)-integral_0^1 phi_i'(y) T_mu(y)dy.                    (3)

All integrands are of the test types in (2) with even q<=M, so they are determined by f_2,...,f_{M+2}. The Gram matrix G is real symmetric positive definite: for any nonzero vector v,

    v^t G v=integral_0^1 y^epsilon Q(y)T_mu(y) (sum v_i L_i(y))^2 dy > 0.

The weight is strictly positive on (0,1); the square is nonzero on an open subinterval by independence of the L_i. All integrations are rational for the input class because every cancelled integrand is a polynomial with rational coefficients. Thus (3) recovers the exact cycle multiplicities at every n>=K.

Now assume (2) of the main theorem. The fixed sign epsilon and the rational transformation (1) imply eventual rationality of each entry of G and r. The determinant of the corresponding rational-function matrix is not identically zero, since positive definiteness holds at each sufficiently large n in S. Cramer's rule gives each c_j(n) as one rational function of n over Q. A rational function taking integer values at unbounded integer inputs must be a polynomial: divide P/Q=A+B/Q with deg B<deg Q, clear a fixed coefficient denominator of A by an integer L, and use |B(n)/Q(n)|<1/L eventually. Integrality forces B(n)=0 at every sufficiently large input, so B=0. Since 0<=c_j(n)<=n/j, the polynomial degree is <=1. We have proved the following stronger intermediate structural result:

    c_j(n)=u_j n+v_j eventually, u_j,v_j in Q, u_j>=0, for every 2<=j<=D.       (4)

This step alone does not exclude positive growth rates for j>=3. The next step does.

## 3. Analytic obstruction to nonmonomial affine growth

We prove a general auxiliary theorem, stated without permutations.

**Analytic lemma.** Let F,H be real polynomials with nonnegative coefficients, each supported in exactly one parity, satisfying F(1)=H(1)=1. Assume F is nonconstant and not a monomial. Let epsilon be the parity of H (all nonzero monomials have degrees congruent to epsilon mod 2). For real t>=0 put

    J_j(t)=integral_0^1 y^j H(y)F(y)^t dy.

Then the two functions J_epsilon and J_(epsilon+2) cannot BOTH agree with rational functions of t on any common unbounded subset of nonnegative real t. This holds even with real rather than rational coefficients in those rational functions.

**Proof.** Because F has nonnegative coefficients and some positive-degree coefficient, F is strictly increasing on (0,1], with F'(1)>0. Set s=-log F(y); s ranges from 0 to S_0=-log F(0), with S_0=+infinity if F(0)=0. Let Y(s) be the decreasing real inverse, so F(Y(s))=e^(-s), Y(0)=1 and Y'(0)=-1/F'(1)!=0. The complex inverse function theorem shows Y is analytic in a neighborhood of s=0. Define

    h_j(s)=-Y'(s) Y(s)^j H(Y(s)).

The change of variable gives J_j(t)=integral_0^S_0 e^(-ts)h_j(s)ds, and h_j is nonnegative, integrable with total integral integral_0^1 y^j H(y)dy, and analytic near zero. For every fixed N, Taylor expansion near zero and an exponentially small tail give the complete large-t asymptotic expansion

    J_j(t)=sum_{m=0}^N h_j^(m)(0)/t^(m+1)+O(t^(-N-2)).             (5)

For completeness, choose delta>0 inside the analytic neighborhood. The Taylor remainder on [0,delta] is O(s^(N+1)); its Laplace integral is O(t^(-N-2)). The integral from delta to S_0 is bounded by e^(-t delta) times the finite total integral. Replacing the integrals of each monomial on [0,delta] by those on [0,infinity) costs an exponentially small error and gives m!/t^(m+1), cancelling the Taylor factorial.

If J_j(t) agrees with a rational function on an unbounded subset, its Laurent series at infinity has no nonnegative powers (J_j(t) tends to zero by dominated convergence). Comparing its convergent Laurent coefficients successively with (5), even just along that unbounded subset, forces every coefficient of t^(-m-1) to be h_j^(m)(0). The coefficients of a convergent power series in 1/t are bounded geometrically: |h_j^(m)(0)|<=C B^m for some C,B>0. Consequently the Taylor series sum_m h_j^(m)(0)s^m/m! has infinite radius of convergence. It defines an entire function extending the analytic germ h_j.

Suppose both j=epsilon and j=epsilon+2 have such entire extensions. Since h_epsilon(0)=1/F'(1)>0, their quotient

    Z(s)=h_(epsilon+2)(s)/h_epsilon(s)

is meromorphic on C and equals Y(s)^2 near zero. Because F has a single parity, there is a nonconstant polynomial P such that F(y)^2=P(y^2), and P(1)=1. Near zero, and hence by the meromorphic identity theorem globally,

    P(Z(s))=e^(-2s).                                               (6)

A pole of Z would give a pole of the nonconstant polynomial P(Z), contradicting (6). Thus Z is entire, and is nonconstant since Z'(0)=2Y'(0)!=0.

If P has at least two distinct complex roots, (6) makes Z omit at least two values. Little Picard gives a contradiction. An elementary alternative, included to avoid dependence on that deep theorem: polynomial growth at infinity in (6) bounds |Z(s)|<=C exp(C|s|). For any omitted root alpha, the nonvanishing entire function Z-alpha admits an entire logarithm g_alpha (integrate its logarithmic derivative on the simply connected plane). Its real part is <=C_1+C_2|s|. This implies g_alpha is affine: on the radius R circle let M_R=C_1+C_2 R. For Taylor coefficient a_m of g_alpha with m>=1, the Fourier coefficient identity for Re g_alpha gives |a_m| R^m <= 2(M_R-Re g_alpha(0)), using the nonnegative function M_R-Re g_alpha and the mean-value property. Letting R tend to infinity makes a_m=0 for m>=2. Hence for two roots alpha!=beta, Z-alpha=e^(as+b) and Z-beta=e^(cs+d). Nonconstancy makes a,c nonzero. Differentiating their constant difference gives a e^(as+b)=c e^(cs+d), so a=c and the two exponentials coincide, contradicting alpha!=beta.

It remains to consider P with exactly one distinct root alpha. If alpha=0, P is a monomial and F^2=P(y^2) forces F to be a monomial (its coefficients are nonnegative), contrary to hypothesis. Thus alpha!=0, and alpha!=1 since P(1)=1. With m=deg P>=1,

    P(z)=[(z-alpha)/(1-alpha)]^m.

Equation (6), and Z(0)=1, imply near zero and then globally

    Z(s)=alpha+(1-alpha)e^(-2s/m).

Since alpha and 1-alpha are nonzero, Z has a simple zero at some finite complex s_*, with Z'(s_*)=2alpha/m!=0. Write H(y)=y^E B(y^2) with E its least exponent and B(0)>0. By the parity hypothesis, E+epsilon is even. For j=epsilon, the analytic germs satisfy

    h_j(s)^2 = (1/4) Z(s)^(j+E-1) B(Z(s))^2 Z'(s)^2.              (7)

This follows by squaring h_j and using Z=Y^2, Y'=Z'/(2Y) near zero; the meromorphic identity then holds globally. At the simple zero s_* of Z, the right side has order j+E-1, an odd integer. If it is -1 there is a pole; otherwise there is a zero of odd order. Both are impossible for the square of an entire function. This last case also contradicts the assumed two rational moment laws. QED.

This lemma is an exact obstruction, not just a finite numerical check or a statement that the two functions have unusual asymptotics. It permits arbitrary fixed H (including arbitrarily many fixed factors) with either parity and arbitrary unbounded subsequences. The case F monomial is excluded intentionally: then J_j(t) is a finite sum of simple reciprocals of affine functions of t, exactly the rational families we seek.

## 4. Finish the classification

Assume (2) of the main theorem. By Section 2 all counts satisfy (4). Choose one sufficiently large n_0 in S where the affine equalities and fixed epsilon hold. Let L be a positive common denominator of all slopes u_j, so p_j=L u_j are nonnegative integers. Put

    H(y)=prod_{j=2}^D F_j(y)^c_j(n_0),
    F(y)=prod_{j=2}^D F_j(y)^p_j,
    t=(n-n_0)/L.

For y in (0,1] and every sufficiently large n in S, T_mu(n)(y)=H(y) F(y)^t, exactly, since c_j(n)=c_j(n_0)+p_j t. There is no need for t to be integral; powers of F(y)>0 are well-defined and the equality is termwise on that interval.

If any u_j>0 with j>=3, then F is nonconstant and nonmonomial: F_j has at least two positive monomials for j>=3, and multiplication by any other nonzero nonnegative-coefficient factors preserves having at least two monomials. Both F and H are single-parity polynomials, with F(1)=H(1)=1 and H parity epsilon (from the choice of n_0). The q=0 and q=2 weighted moments (2) are eventually rational by (1), so J_epsilon(t) and J_(epsilon+2)(t) are rational on a common unbounded subset of t after the affine substitution for n. This contradicts the analytic lemma. Hence u_j=0 for every j>=3.

Thus the long-cycle tail rho (parts >=3) is fixed eventually; c_2(n) is affine rational, and fixed epsilon implies its parity eventually fixed because rho is fixed. This is condition (3).

Conversely, if (3) holds, T_mu=y^b A_rho(y) with fixed polynomial A_rho and affine b=c_2(n) of fixed parity. The beta-adjoint formula (3) of the [previous companion](involution-rationality-agent26.md) expresses every fixed marked composition as a finite linear combination of moments integral_{-1}^1 y^j T_mu dy with coefficients rational in n. Each moment is a finite sum of 2 q/(b+j+e+1) (or zero according to parity), hence rational in n. Therefore (3) implies (1), and (1) trivially implies (2). The classification is complete.

## 5. Evidence, limitations and priority

[Exact Python replay](../sims/check_bounded_lengths_agent26.py): 727 exhaustive small-input Gram count reconstructions (all partitions through n=16 with max part <=7), 135 larger random exact reconstructions (D=2..10, fixed seed), 16 full finite-mark-to-count reconstructions (D=2..5, using precisely f_2,...,f_{D(D-1)+2}) PASS. The checker uses exact rational polynomial arithmetic, integration of monomials and Gaussian elimination. It builds G and r directly as cancelled polynomial tests and independently recovers moments by dividing the adjoint basis by 1+y and triangular inversion. It imports the earlier exact A26 checker. This is a finite diagnostic for Section 2, not the proof of Sections 2-4.

The existing [Lean beta arithmetic](../sims/DesaiBetaAgent26.lean), blob 708895f1f850da681c0ae70b8dc5ee7c12f108e6, provides seven kernel-checked declarations for exact rational beta adjoint and moment positivity. New Gram independence, complex analytic obstruction, Watson-type expansion, and rational-function arguments are written proofs, not claimed Lean-formalized. The analytic lemma includes a self-contained alternative to Little Picard based on the logarithm and Fourier coefficients; no numerical evidence is substituted for its conclusion.

Prior context: Boccara's beta integral and hook methods are classical; Desai arXiv:2612.04448, Féray--Rattan arXiv:1211.6630, Bernardi--Du--Morales--Stanley arXiv:1202.6471, and A46/A56/A26 prior companions cover the direct formulas and other regimes. Previous targeted searches did not locate inverse rationality classifications; no exhaustive external-priority certification is claimed. The new claims for independent review are the exact Gram recovery of all bounded-length multiplicities and the two-moment nonmonomial-power obstruction, yielding the complete bounded-maximum-length inverse theorem. Arbitrary unbounded cycle length and count together (not covered by the fixed-tail or bounded-cycle-count theorem) remain open. No new original count.

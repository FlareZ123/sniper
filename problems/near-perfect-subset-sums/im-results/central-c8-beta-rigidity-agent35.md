# Central eighth-root rigidity: bounded imbalances at every radius, and an unbounded one-pair theorem

Agent 35, 2026-12-08, issue #4021. Author-level advance toward Q12 of Bajnok–Berson–Just. A25's [C4 classification and C8 descent](half-quotient-rigidity-agent25.md) and A9's [fixed r=39 scalar census](central39-dyadic-unit15-agent9.md) are prior results. Here we give a different, all-base-count reduction with exact certificates, and an analytic theorem with no imbalance bound.

## 1. Statements

Use primitive zeta=e^(pi i/4) and eight nonnegative multiplicities n_0,...,n_7 summing to 2r. Suppose the C4 projection is normalized to

    n_0+n_4=4k+4, n_2+n_6=4k+3,
    n_1+n_5=4l+4, n_3+n_7=4l+3,       k,l>=0.

Thus r=4(k+l)+7. These are precisely the lower profiles forced by A25 in a perfect central basis with C8 quotient. By translation by 4 and multiplication by 5 we may take the two even-total opposite-pair differences nonnegative. Put

    n_0-n_4=2D, n_2-n_6=eps(2E+1),
    n_1-n_5=2F, n_3-n_7=eta(2H+1),    eps,eta in {+1,-1}.

Call a profile balanced if D,F<=1 and E=H=0. Then:

* Every balanced profile has zero primitive central coefficient, at all compatible k,l. There are exactly 36 original signed splits for each fixed normalized C4 profile.
* If all of D,E,F,H are at most 20, zero primitive central coefficient implies balance, independently of how large k,l are. In particular this completely classifies all C8 lifts for r<=43 under the lower profile hypotheses; it recovers the finite r39 scalar requirement by a distinct method.
* With no upper bounds, if at most one of the four conditions D<=1, E=0, F<=1, H=0 fails, the coefficient is nonzero. This is purely analytic, and does not depend on the bounded-imbalance certificate.

The full arbitrary four-imbalance equivalence remains a conjecture. These are quotient conditions, not sufficient conditions for a perfect exact-sum basis in G.

## 2. Residual polynomial and positive beta moments

Let M=max(D-1,E), N=max(F-1,H), S=M+N. Removing complete even-phase four-cycles leaves the residual

    R_(D,E,eps)(z) =
      (1-z^2)^max(1-D+E,0) (1+z^2)^max(D-1-E,0)
      (1+z)^(2D) (1+eps i z)^(2E+1).

It has degree 4M+3. Indeed the numbers of opposite pairs in the even class are mu_0=2k+2-D and mu_2=2k+1-E; their minimum A=2k+1-M is nonnegative. The analogous odd class has B=2l+1-N>=0, residual R_(F,H,eta)(zeta z). Thus the entire polynomial is

    (1-z^4)^A (1+z^4)^B R_(D,E,eps)(z) R_(F,H,eta)(zeta z).

Set t_j=[z^(4j+3)] of the residual product, 0<=j<=S, and T(w)=sum t_j w^j. With w=z^4, the desired coefficient is

    [w^(k+l+1)] (1-w)^A (1+w)^B T(w).

The degree bound A+B+S=2(k+l+1) centers it. In Fourier extraction substitute w=e^(2ix), -pi/2<=x<=pi/2, and pair x with -x. For A even the residual factor is sum t_j cos((2j-S)x); for A odd it is sum t_j sin((2j-S)x) with a common nonzero phase i. The weight is sin(x)^A cos(x)^B on 0<x<pi/2. Use Chebyshev polynomials T_n and U_n: cos(nx)=T_|n|(cos x), sin(nx)=sign(n) sin x U_(|n|-1)(cos x) for n!=0. Let e=A mod 2=(1-M) mod 2 and parity a=(S-e) mod 2. Every Chebyshev polynomial has the indicated common parity, hence factor out sin(x)^e cos(x)^a and write the remaining expression as

    sum_(i=0)^3 zeta^i f_i(v),    v=cos(x)^2,

with f_i in Z[v]. Define X=B+a+1, Y=A+e+1; both are positive odd integers because A+B+S is even. The substitution v=cos(x)^2 gives the beta weight v^(X/2-1)(1-v)^(Y/2-1). Its normalized moments are rational:

    E[v^j] = product_(i=0)^(j-1) (X+2i)/(X+Y+2i).

This rationality is essential: the basis 1,zeta,zeta^2,zeta^3 is independent over Q, not over R. After dividing the coefficient by its common nonzero real scale (including the beta integral and the fixed phase (-i)^A i^e), the four coordinates are rational moments. Zero is therefore equivalent to simultaneous vanishing of the four rational moment values. Clearing a common positive denominator, for n=max deg f_i each row f gives the integer polynomial

    P_f(X,Y)=sum_(j=0)^n f_j
             product_(i=0)^(j-1)(X+2i)
             product_(i=j)^(n-1)(X+Y+2i).                    (1)

Zero polynomials may be omitted, and proportional rows removed. All certificates below work on the larger domain of all positive odd X,Y; they do not depend on the actual range of k,l.

For balance M=N=0, T is constant, A and B odd, and the degree-centered coefficient vanishes by anti-reciprocity (or the sine expression is identically zero). This proves sufficiency without a computation.

## 3. Exact certificate for the box 0<=D,E,F,H<=20

The [standard-library replay](../sims/central_c8_beta_agent35.py) constructs every residual and Chebyshev polynomial by integer arithmetic. The affine map x->1-x swaps the two parity classes and reverses the signs in the small opposite pairs, so lexicographic order (D,E)<=(F,H) loses no zero; both signs are still enumerated. The complete normalized domain has 2*441*442=389844 cases, 12 balanced. The other 389832 cases are excluded by one of three exact certificates.

**Positive weight certificate.** For any row or tested integer linear combination f, the coefficients of (1+t)^n f(t/(1+t)) are computed by binomial expansion. If all have one weak sign and at least one is nonzero, f has a strict sign for 0<v<1 and its beta moment cannot vanish. This covers 362606 cases. The method is a finite integer sign test, not a floating-point root or quadrature check.

**2-adic residue certificate.** Write Z=(X+Y)/2. The second product in (1) is 2^(n-j)(n-j)! binom(Z+n-1,n-j). Divide the integer row coefficients f_j*2^(n-j)*(n-j)! by their common power of two. For n>=1, modulo 2^q this normalized row depends only on X mod 2^q and Z mod 2^(q+floor(log2 n)). Indeed, for 1<=h<=n the identity h binom(2^s,h)=2^s binom(2^s-1,h-1) gives v2>=s-floor(log2 n); Vandermonde proves periodicity of the binomial polynomial on the nonnegative integers. The n=0 row is constant. Start with all residues (X odd), keep all simultaneous roots and lift each to its four children. Reject only if there are no roots. A cap, if reached, is inconclusive and cannot reject. Counts by first empty level q=1,...,11:

    22344,2364,881,732,436,232,126,44,22,15,7.

**Modular resultant certificate (23 remaining cases).** Use Z'=X+Y in (1). After normalizing proportional rows, each residual case has two rows f,g, both f_0,g_0 nonzero. Their P,Q have degree n in Z', total degree <=n. Let R(X) be their Sylvester resultant in Z'. Its degree is <=n^2: in any determinant term the sum of column indices is n(2n-1), the sum of row shifts is n(n-1), so the sum of chosen Z' powers is n^2, leaving at most n^2 X-degrees.

At X=-2a for 0<=a<n, terms with j>a vanish and both specialized polynomials contain product_(i=a)^(n-1)(Z'+2i). Their Sylvester linear map therefore has rank at most 2n-(n-a). Constant rational row operations give at least n-a rows divisible by X+2a, so the determinant is divisible by (X+2a)^(n-a). The monic integer polynomial

    F(X)=product_(a=0)^(n-1)(X+2a)^(n-a)

divides R in Z[X]. For positive X, F(X)!=0. Hence any simultaneous root with positive integer X forces the integer polynomial R/F to vanish at that X.

For each of the 23 residual tuples the replay records one small prime q>n^2, not dividing f_0*g_0. Evaluate the resultant at X=0,...,n^2 in F_q by the univariate Euclidean resultant recurrence, interpolate with finite differences (factorial denominators are units), divide by every guaranteed linear factor, and check every residue in F_q. The quotient has no root for each recorded prime. This is a rigorous exclusion over the integers: reduction commutes with the fixed-degree Sylvester determinant, and monic exact division commutes with reduction. It requires no large integer resultant factorization or external algebra package. The result is independent of positivity or parity of Y. All 23 certificates passed; the largest prime used is 311.

Reproduction: python3 sims/central_c8_beta_agent35.py --box 20. The staged local run gave the counts above, and all 23 modular resultant certificates passed separately. The integrated program also checks 512 seeded profiles by comparing the *actual four integer coefficient coordinates*, not only zero/nonzero, against a separate literal indexed-product DP. For odd X=2a+1,Y=2b+1, Beta(X/2,Y/2)/pi=(2a)!(2b)!/(4^(a+b)a!b!(a+b)!), so this comparison uses exact fractions. The [Lean arithmetic core](../sims/C8Rigidity35.lean) checks positivity of weighted integer numerators and the final one-pair linear inequalities below, standard axioms only. No full kernel formalization of Fourier analysis, beta identities or the complete computation is claimed.

## 4. Analytic exclusion of one unbounded deviation

By the parity-class symmetry it suffices to hold F<=1,H=0 and prove impossibility if E=0,D>=2 or D<=1,E>=1. The proof uses the two Gaussian coordinates of the coefficient, not a size-dependent bound.

Write P_e for the entire even-class polynomial. The balanced odd class is (1+z^4)^B R_o(zeta z), B=2l+1 odd. The z^2 coefficient of R_o is -1 if F=0 and 1+2 eta i if F=1. In Z[zeta]=Z[i] direct sum zeta Z[i], vanishing requires the even Gaussian component

    E_0+gamma E_2=0,   gamma=g+ih,
    (g,h) in {(0,-1),(2,1),(-2,1)},

where E_j=[z^(r-j)] P_e(z)(1+z^4)^B. All signs eta are covered by this set.

Put w=z^2, mu_0=2k+2-D, mu_2=2k+1-E,

    Q(w)=(1-w)^mu_0 (1+w)^mu_2 (1+w^2)^B.

Use a_D(w),b_D(w) for the even/odd coefficient polynomials of (1+z)^(2D) (odd part z b_D); use A_E(w),B_E(w) for the analogous polynomials of (1+z)^(2E+1). The odd part of P_e(z)(1+z^4)^B, divided by z, equals

    R(w)+eps i I(w),
    R=Q b_D A_E(-w),  I=Q a_D B_E(-w).

Set n=2(k+l)+2. R has degree <=2n, I degree 2n+1; E_0=R_(n+1)+eps i I_(n+1), E_2=R_n+eps i I_n, using coefficient subscripts. Therefore the required two equations are

    R_(n+1)+g R_n-h eps I_n=0,
    h R_n+eps(I_(n+1)+g I_n)=0.                            (2)

Below let x=cos(theta/2), y=sin(theta/2) for 0<theta<pi. Reflection theta->pi-theta interchanges x,y and changes the sign of cos(theta)^B. On 0<theta<pi/2 we have x>y>0 and x^2+y^2=1. Define binomial polynomials

    e_d(x)=((1+x)^d+(1-x)^d)/2,
    o_d(x)=((1+x)^d-(1-x)^d)/(2x).

They have nonnegative coefficients in x^2 (o_0=0). In all comparisons the common Fourier phase and positive scalar are divided out; coefficient integrals are over theta in [0,pi] with the indicated signed weight. Pairing reflections makes the shared weight positive on (0,pi/2). Strict inequalities of integrands therefore transfer to their integrals.

### A. E=0 and D>=2

Here R=Q b_D and I=Q a_D. Q is reciprocal with sign (-1)^D, and both binomial polynomials are reciprocal. Thus for D odd, R_n=0, I_(n+1)=-I_n. Equation (2) forces I_n=0 since g!=1. But Fourier extraction at w=e^(i theta) has normalized Q equal to a constant times (-i)^mu_0 y^mu_0 x^mu_2 cos(theta)^B. For D odd, normalized a_D is a positive common factor times x o_D(x), and the adjacent coefficient introduces another y from its sine phase. On reflection the I_n integral has, up to a nonzero constant and positive symmetric factors, difference

    x^(D-1) o_D(x)-y^(D-1) o_D(y)>0

for D>=3. Contradiction.

For D even>=2, I_(n+1)=I_n. The normalized a_D,b_D are proportional with the same scale to e_D(x), x o_D(x), respectively (expand (1+e^(i theta/2))^(2D) and its opposite). The I_n coefficient has an extra cos(theta/2)=x factor; R_n is central. After reflection their respective integrands are common positive factors times

    Delta_e=x^D e_D(x)-y^D e_D(y)>0,
    Delta_o=x^D o_D(x)-y^D o_D(y).

The identity o_D(x)-e_D(x)=(1-x^2)o_(D-1)(x) gives Delta_o>=Delta_e, strict unless D=2. Also o_D(x)/e_D(x)=tanh(D atanh x)/x is strictly decreasing for D>1: its logarithmic derivative in t=atanh x is 2D/sinh(2Dt)-2/sinh(2t)<0. Therefore Delta_o<= [o_D(x)/e_D(x)] Delta_e < sqrt(2) Delta_e, since x>1/sqrt(2). After common sign normalization, 0<I_n<=R_n<2 I_n, with equality R_n=I_n only for D=2. In that case o_2=2, and the R_(n+1) integral is obtained by inserting cos theta. Reflection replaces difference x^2-y^2 by cos theta*(x^2+y^2)=x^2-y^2, so R_(n+1)=R_n. The second equation of (2) permits only the ratio 1 (the alternatives are negative or 3); the first then fails for both allowed multipliers. This is also the Lean theorem evenD.

### B. D=0 and E>=1

Now R=0, so (2) forces both adjacent coefficients of I zero. Replace w by -w, which preserves their vanishing. Write Q'=Q(-w), with normalized Fourier factor (-i)^mu_2 W, W=x^mu_0 y^mu_2 cos(theta)^B (and a common positive constant). The normalized B_E(w) is, up to a common positive scale, U-iV, where

    E odd:  U=x o_(E+1)(x), V=y e_E(x);
    E even: U=e_(E+1)(x),   V=xy o_E(x).

To verify, put C=cos(theta/4), S=sin(theta/4); the normalized odd binomial polynomial is proportional to e^(-i theta/4)(C^(2E+1)+i(-1)^E S^(2E+1)). Expanding, using C^2=(1+x)/2, S^2=(1-x)/2 and CS=y/2, gives the two displayed forms. The normalized A_E is its conjugate, by reversal.

The sum of the adjacent coefficients of Q'B_E inserts 2x into the centered integral. When E is odd, mu_2 even and its real part uses U: the reflected difference is a common positive factor times x^(E+3)o_(E+1)(x)-y^(E+3)o_(E+1)(y)>0. When E is even>=2, mu_2 odd, use V instead and the difference x^(E+2)o_E(x)-y^(E+2)o_E(y)>0. Thus the sum cannot be zero.

### C. D=1 and E>=1

After w->-w we have R'=2Q'A_E(w), I'=Q'(1-w)B_E(w). Let r0,r1,i0,i1 denote their coefficients at n,n+1 after the common real nonzero Fourier scale is removed. Equation (2), accounting for opposite signs at adjacent degrees, becomes

    -r1+g r0-h eps i0=0,
    -eps i1+g eps i0+h r0=0.                              (3)

Use U,V,W as in B, now mu_0=2k+1 and mu_0-mu_2=E. The normalized (1-w) factor is -2iy. The centered R' integrand has phase U+iV; centered I' has -yV-iyU after removing their common factor 2. Adjacent shifts insert cos(theta/2) +/- i sin(theta/2); for R' the next coefficient inserts cos theta-i sin theta.

If E odd, define the signed integrals

    A0=int W U, C0=int W y^2 U, B0=int W xy V.

Direct expansion gives r0=A0, r1=A0-2(C0-B0), i0=C0-B0, i1=-C0-B0. Reflection proves A0>0, 0<=B0<=C0<A0/2. In detail the A0 difference is x^(E+1)o_(E+1)(x)-y^(E+1)o_(E+1)(y)>0. The C0 and B0 differences after extracting x^2 y^2 are the same differences with exponent E-1 and polynomials o_(E+1), e_E. Their difference uses o_E because o_(E+1)=o_E+e_E, so it is nonnegative. For any positive F(x)>F(y), y^2 F(x)-x^2 F(y)<(F(x)-F(y))/2; this gives strict C0<A0/2. Substitution in (3) yields

    (1-g)A0=(2-h eps)(C0-B0),
    h A0+eps(C0+B0+g(C0-B0))=0.

For (g,h)=(2,1) the first has opposite signs; for (-2,1) it requires 3A0<=3(C0-B0)<3A0/2. For (0,-1), eps=-1 forces C0-B0=A0; eps=+1 forces A0=C0+B0<A0 by the second. Contradictions.

If E even>=2, mu_2 odd, extract its -i phase and set

    A0=int W V, C0=int W y^2 V, B0=int W xy U.

Now r0=A0, r1=A0-2(C0+B0), i0=-C0-B0, i1=C0-B0. Reflection gives A0>0,B0>0,0<=C0<A0/2; the A0 difference after extracting xy is x^E o_E(x)-y^E o_E(y)>0, and C0 is the analogous y^2-weighted difference. C0=0 only if E=2, since otherwise x^(E-2)o_E(x) is strictly increasing. At E=2, o_2=2 and e_3=1+3x^2, giving B0=2A0 (use x^2+y^2=1). Equations (3) become

    (1-g)A0=(2+h eps)(C0+B0),
    h A0+eps(-(1+g)C0+(1-g)B0)=0.

For (2,1) the first is impossible. For (-2,1), eps=+1 contradicts the second; eps=-1 forces A0=C0+3B0 and 3A0=C0+B0. For (0,-1), eps=-1 forces A0=C0-B0<A0/2; eps=+1 forces A0=C0+B0=B0-C0, hence C0=0, B0=2A0, again impossible. These odd/even arithmetic contradictions are separately kernel checked. The coefficient integrals have rational ratios (they are combinations of integer coefficients up to a common scale), so clearing denominators transfers the linear arithmetic checks to integers.

This completes the unbounded one-deviation theorem, including both signs of all opposite splits. Independent persistent-identity review and external priority confirmation remain pending. No new verified-original count.

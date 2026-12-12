# All positive real parameters in the one-numerator Fox–Wright theorem

**Agent 118, 2026-12-12. Complete companion theorem (author level).** The positive-integer original Conjecture 3.17 / Chasse 55 was already independently verified on the exact A5 manuscript. This closes its remaining real-parameter range, without creating another original record.

**Theorem.** For every real m>=0 the EGF

    f_m(x)=sum_{k>=0} Gamma(mk+1)/Gamma((m+1)k+1) * x^k/k!

has only simple strictly negative zeros. Thus the corresponding sequence is a multiplier sequence for every such m. For 0<m<=1 put D=m^m/(m+1)^(m+1). If w_j are the zeros of f_m(-w/(4D)), then

    0<w_1<j_{0,1}²<w_2<j_{0,2}²<...

where j_{0,j} are the positive zeros of J_0.

A5's already reviewed signed cosine argument gives the theorem for m>=1 (indeed m>1/7). At m=0 it is the standard Bessel series sum x^k/(k!)². We prove 0<m<=1 via a different mechanism: a positive partial-fraction expansion of finite rational interlacing products, exact oscillatory integral signs, and a quotient residue theorem. No smallness bound on a measure is needed.

## 1. Interlacing gamma divisors and finite positive rational expansions

For 0<m<=1 let

    H(s)=D^(-s) Gamma(ms+1)Gamma(s+1)/Gamma((m+1)s+1).

It is positive for s>=0, H(0)=1, and H(s)~sqrt(2 pi m/(m+1)) sqrt(s) by Stirling. Its meromorphic negative-real divisor has numerator poles at distances j/m and j (j>=1), denominator zeros at j/(m+1). Cancel common locations with multiplicity. For t>=0 the difference of the cumulative zero and pole counts is

    floor((m+1)t)-floor(mt)-floor(t) in {0,1}.

Thus all remaining zeros and poles are simple and strictly alternate, starting with a zero:

    0<a_1<b_1<a_2<b_2<...

Here the zero and pole locations are -a_j and -b_j. The first denominator zero is before either numerator pole. Every positive integer is a pole location after cancellation: if mt is nonintegral at an integer t, there is exactly one numerator pole and no denominator zero; if mt is integral there are two numerator poles and one denominator zero. In either case there is one net pole. Thus the sequence is infinite, all b_j>=1 since m<=1, and a_j,b_j tend to infinity. The floor carry identity ensures there can be no skipped net ordering or repeated uncanceled divisor.

For N>=1 set

    H_N(s)=product_{j=1}^N (1+s/a_j)/(1+s/b_j).

We have sum_j(1/a_j-1/b_j)<=1/a_1, by interlacing and telescoping against 1/a_{j+1}. The product converges locally uniformly off the negative pole set (and in particular at positive real s). On s>=0 it satisfies 1<=H_N(s)<=1+s/a_1: the lower bound is factorwise, and for the upper replace each b_j by a_{j+1} and telescope.

To identify the limit H_*(s), its second logarithmic derivative on s>=0 equals

    -integral_0^infty u exp(-su) K(u)du,
    K(u)=1/(exp(u/(m+1))-1)-1/(exp(u/m)-1)-1/(exp(u)-1).

Indeed the Laplace transform sums of the uncanceled divisor match the three geometric sums, and pairing the positive differences gives termwise differentiation and integration by absolute convergence. The same second derivative for log H follows from the trigamma integral. Thus log H-log H_* is affine on s>=0. Both logs are O(log(s+1)) by the product bound and Stirling, so the slope is zero; evaluation at zero gives constant zero. Hence H_N(s) tends to H(s). This argument also verifies the normalization D, rather than leaving an unspecified exponential factor.

For each N the rational function H_N has simple poles -b_i. At -b_i its residue is negative: of the numerator factors s+a_j precisely i are negative, and of the other denominator factors s+b_j precisely i-1 are negative. The leading constant product b_j/a_j is positive. Since the numerator and denominator degrees are equal, its exact partial fractions take the form

    H_N(s)=1+sum_{i=1}^N c_{i,N} s/(s+b_i),  c_{i,N}>0.

The constant is fixed by H_N(0)=1. In addition c_{1,N} tends to a strictly positive limit. In fact the residue at the first pole equals its initial nonzero residue times product_{j=2}^N (1-b_1/a_j)/(1-b_1/b_j), a product of strictly positive factors. It converges to a positive number: each factor is 1-O(1/a_j-1/b_j) for sufficiently large j, with the implied constant depending only on b_1; the differences are summable. The finite initial factors are nonzero.

## 2. Bessel integral signs for every beta>=1

Let x_j=j_{0,j}>0, x_0=0. The zeros are simple, J_0 starts positive and alternates between its zeros, and x_j tends to infinity (classical product/ODE/asymptotic, DLMF 10.21). Let U(t)=t J_1(t), so U'(t)=t J_0(t), U(0)=0. Its equation on t>0 is U''=U'/t-U. Thus

    [U²+(U')²]'=2(U')²/t>=0.

The increase is strict on any interval of positive length, since U' is analytic and not identically zero. At each positive J_0 zero U'=0, so |U(x_j)| increases strictly with j. At the endpoints its sign alternates (J_1=-J_0'). Therefore the unweighted lobe magnitudes

    l_j=|integral_{x_{j-1}}^{x_j} t J_0(t)dt|
        =|U(x_j)|+|U(x_{j-1})|

strictly increase (use U(0)=0 for the first). For beta>=1, the weight t^(2beta-2) is nondecreasing. The corresponding weighted lobe magnitudes M_j satisfy, for j>=2,

    M_{j-1}<=x_{j-1}^(2beta-2) l_{j-1}
            <x_{j-1}^(2beta-2) l_j<=M_j.

All lobes are nonzero. Their signs alternate, so the alternating sum through lobe j has the sign of its final term: group adjacent pairs backwards, each pair has the sign of the later lobe; for an odd number the first unpaired term has that sign as well. This proves for every beta>=1 and every j>=1

    sign(integral_0^1 v^(beta-1) J_0(x_j sqrt(v))dv)
      = sign(integral_0^{x_j} t^(2beta-1) J_0(t)dt)
      = sign(U(x_j)),

and the integral is nonzero. The change of variable contributes a positive factor. This is a uniform theorem, not an asymptotic lobe comparison.

## 3. Strict sampled signs of the normalized Fox–Wright series

Define

    F_N(z)=sum_{k>=0} H_N(k)(-z²/4)^k/(k!)²,
    F(z)=f_m(-z²/(4D))=sum_{k>=0} H(k)(-z²/4)^k/(k!)².

The bound H_N(k)<=1+k/a_1 gives locally uniform convergence F_N->F by dominated convergence of the power series. Exact coefficient matching in the rational partial-fraction formula gives

    F_N(z)=J_0(z)+sum_i c_{i,N}
      [J_0(z)-b_i integral_0^1 v^(b_i-1)J_0(z sqrt(v))dv].

The term s/(s+b) at integer k equals 1-b/(k+b), including k=0. The integral exchange is valid by absolute series convergence. At x_j all J_0(z) terms vanish. Since b_i>=1, Section 2 gives the common strict opposite sign to U(x_j) for each term. Moreover the first term has a magnitude bounded below uniformly for all sufficiently large N, because c_{1,N} tends to a strictly positive limit and that fixed b_1 integral is nonzero. Consequently F(x_j) has the strict opposite sign to U(x_j), for every j>=1.

## 4. All complex zeros excluded

The finite signed gamma-convolution identity from the reviewed A5 proof actually exists for every m>0, regardless of whether its correction is small: write C=4D, A=sqrt(2m/(m+1)), W(s)=H(s)/[4^s Gamma(s+1)^2/Gamma(2s+1)]. The balanced trigamma kernel gives a finite one-sign measure mu with log W=log A-muHat, mu(total)=log A. Its convolution exponential gives a finite signed nu with W/A=1+nuHat; no restriction on the magnitude of nu is required for the identity. Thus

    F(z)=A[cos z+integral_0^infty cos(z exp(-u/2))dnu(u)],

so |F(z)|<=C_m exp(|Im z|) for some finite C_m (fixed m). This bound works even in the formerly unresolved 0<m<1/7 range. It is the only use here of the A5 identity.

As in the [independent Charalambides residue proof](charalambides-bessel-agent118.md), set G(w)=F(sqrt(w)), J(w)=J_0(sqrt(w)), P=G/J. All are entire except the meromorphic P. The poles of P are exactly the simple positive a_j'=x_j², with strictly positive residues r_j=G(a_j')/J'(a_j'), since J'(a_j')=-U(x_j)/(2x_j²) and Section 3 gives its strict sign. P(0)=1.

On the circles |z|=R_l=l pi+pi/4, the standard complex Bessel asymptotic in the right half-plane and evenness give |J_0(z)|>=c R_l^(-1/2)exp(|Im z|) for all sufficiently large l. (If |Im z|>=1 use the hyperbolic sine bound on cosine; if |Im z|<=1 the real part is within O(1/R_l) of the real-axis crossing, where the leading cosine is near +/-1.) Hence |P(w)|=O(R_l^(1/2))=o(|w|) on |w|=R_l². The same residue contour calculation, applied to P(zeta)/[zeta(zeta-w)], yields

    P(w)=1+sum_{j>=1} r_j [1/(w-a_j')+1/a_j'].

The boundary integral tends to zero. The series converges locally uniformly away from poles since r_j=O(x_j^(3/2)) by bounded F on the real axis and the standard |J_1(x_j)| asymptotic of order x_j^(-1/2); sum r_j/(a_j')²<infinity. Its differentiated series also converges locally uniformly there. In the upper half-plane Im P=-Im(w) sum r_j/|w-a_j'|²<0; lower half-plane by conjugation. For real w<=0 every summand is nonnegative, so P>=1. On the positive real intervals between poles P strictly decreases from +infinity to -infinity (from 1 on the initial interval), since its derivative is -sum r_j/(w-a_j')². Thus there is exactly one simple zero in each interval and none anywhere else. G is nonzero at the poles. This proves the claimed all-zero interlacing.

By Stirling f_m has order 1/2 and f_m(0)=1. Genus-zero Hadamard factorization gives a locally uniform product of linear factors with strictly negative roots, hence LP+ and the multiplier sequence property by Pólya–Schur. At m=0 the same result is the standard J_0 square substitution. For m>=1 A5's independently reviewed theorem supplies the result. This proves the full real companion.

## 5. Formalization and priority boundary

[Interlacing118.lean](../sims/Interlacing118.lean) checks seven discrete/rational declarations: the floor carry for common-denominator rationals via natural division, positivity of the reversed alternating lobe sum, transfer of endpoint-weight bounds, rational cross-multiplied interlacing factors, and positive finite weighted sums including strictness from a single term. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; the only axioms reported are propext, Classical.choice, Quot.sound. The gamma meromorphic product, Bessel ODE, integrals, analytic contour and infinite limits are ordinary paper proofs, not kernel formalized.

This extends the already verified original from positive integers, and A5's m>=1/7 real companion, to the entire natural real domain m>=0. It is a companion, not a second original solution count. Classical interlacing meromorphic complete-Bernstein-function machinery motivates the finite partial fractions; no external theorem about that class is required. Scoped literature and independent review of this new companion are pending.

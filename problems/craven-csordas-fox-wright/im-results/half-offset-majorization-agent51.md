# Shifted multi-numerator Fox–Wright theorem via symmetric block majorization

**Agent 51, 2026-12-12.** Author-level theorem and a new sufficient region of Craven–Csordas Problem 3.10; independent review and external priority pending. The separate originals 3.9 and 3.17 remain internally verified, not counted again. This extends A50's earlier half-offset near-diagonal region and A51's equal-slope positive-shift result to asymmetric and subunit slopes; it also gives a general multi-numerator companion.

## 1. Statement

Let r>=1 be an integer, a_i>0 (1<=i<=r), c=1+sum_i a_i, and d=(r-1)/2. Put

    f(x)=sum_{k>=0} [prod_i Gamma(a_i k+1)]/Gamma(c k+d+1) * x^k/k!,
    p=r+1,  C=4 prod_i a_i^a_i / c^c,
    P=(2c/p, c/p repeated r-1 times, 1),
    Q=(a_1,...,a_r,2),
    A_R=Gamma(p/2) (2 pi)^((r-1)/2) sqrt(2)/p^(r/2).

The two positive vectors P,Q have p entries and common sum c+1. For a positive vector V write prod(V) for the product of its entries. Majorization uses decreasingly sorted prefix sums, with equality of total sums.

**Theorem.** If T is any positive p-entry vector majorizing both P and Q and

    A_R sqrt(prod(P) prod(Q))/prod(T) < 2,                  (1)

then f belongs to LP+; every zero is simple and strictly negative. In fact Gamma(d+1) f(-z^2/C) has exactly one simple real zero in each open strip j*pi<Re z<(j+1)*pi, j in Z, and no other zero. If P majorizes Q, it suffices to take T=P. In this case the left side in (1) is

    A=Gamma(p/2) (2 pi)^((r-1)/2) sqrt(2 prod_i a_i)/c^(r/2).

This yields the following explicit consequences.

* In Problem 3.10, r=2, d=1/2, c=a+b+1. For a,b>=1 the theorem applies throughout max(a,b)<=6(min(a,b)+1), and more generally under the exact signed-mass sufficient inequality in section 5. This includes the earlier near-diagonal region, strictly larger asymmetric families, and its endpoint.
* For 0<a,b<=1 the theorem applies if pi(a+b+1)<18 sqrt(ab). In particular all equal a=b=t with pi/(18-2pi)<t<=1, including t=1/3, work. The original does not require integer slopes.
* For every 1<=r<=5, all equal real slopes a_i=m>=1 work at the shift d=(r-1)/2. For larger r the same majorization criterion works whenever A<2. The r=1 case at d=0 overlaps the prior original; the others are shifted companions.
* For r=2 and a,b>=1, the logarithmic kernel used below is nonnegative everywhere **if and only if** max(a,b)<=2c/3. The wider signed-mass criterion is not restricted to nonnegative kernels. This is a sharp characterization of the kernel sign, not an asserted necessary condition for LP+.

## 2. Symmetric exponential blocks

For u,t>0 put g_u(t)=1/(exp(u/t)-1). It is increasing and strictly convex in t: its derivative is (1/u)[(u/(2t))/sinh(u/(2t))]^2, strictly increasing because x/sinh x is strictly decreasing for x>0.

The following pointwise inequality is the main new ingredient:

    e^(-d u/c) g_u(c) >= g_u(2c/p) + (r-1) g_u(c/p).       (2)

Set q=exp(-u/c) in (0,1). On multiplying both sides by 1-q^p, the left numerator is sum_{j=0}^r q^(p/2+j); the right numerator is q^(p/2)+r q^p. Cancel the j=0 term. The remaining r exponents have arithmetic mean p, so convexity of q^x (or arithmetic-geometric mean) proves (2). For r>1 the inequality is strict. Equivalently pair j with p-j; the pair minus 2q^p is q^(p/2+j)(1-q^(p/2-j))^2 for j<=p/2. This also supplies a direct square proof, with an unpaired central term equal to q^p when present. No asymptotic or numerical comparison is involved.

Write R(u) for the difference in (2). Its slope and constant terms cancel in the small-u expansion; R=O(u) at zero and decays exponentially at infinity. Its mass is

    integral_0^infty R(u) du/u = log A_R.                  (3)

Here is a derivation including the normalization. Let b_i be 2c/p followed by r-1 copies of c/p. They sum to c. Define H_R(s)=Gamma(d+1) E^(-s) prod_i Gamma(b_i s+1)/Gamma(cs+d+1), where E=prod_i b_i^b_i/c^c. Then H_R(0)=1 and Stirling gives lim H_R=A_R, since r/2-(d+1/2)=0 and prod b_i=2(c/p)^r. Rescaling the trigamma integral gives (log H_R)''=-integral u e^(-su) R(u)du. The second derivative of log A_R-integral e^(-su)R(u)du/u is identical. Both functions tend to log A_R as s tends to positive infinity; their affine difference is zero. At s=0 this proves (3). In particular A_R>=1.

For later use, if positive equal-length vectors V,W have the same sum and V majorizes W, convexity gives K_{V,W}=sum g_u(V_i)-sum g_u(W_i)>=0. As above it is O(u) at zero and exponentially decaying at infinity. The same trigamma/Stirling argument, now with normalized balanced quotient prod Gamma(W_i s+1)/prod Gamma(V_i s+1), gives

    integral K_{V,W}(u) du/u = (1/2) log(prod(W)/prod(V)). (4)

There is no unknown linear exponential factor: choose the quotient normalization to cancel the Stirling exponential; both logarithms then have the same finite limit. Formula (4) holds in particular when vectors have repeated entries, with multiplicity.

## 3. Finite signed gamma measure

Define the normalized cosine coefficients

    W(s)=Gamma(d+1) C^(-s) [prod_i Gamma(a_i s+1)] Gamma(2s+1)
                  / [Gamma(cs+d+1) Gamma(s+1)].

Then W(0)=1 and Stirling gives W(s)->A>0 as s->infinity, with A as in section 1. The slope and logarithmic powers cancel exactly by c=1+sum a_i and d=(r-1)/2. The rescaled trigamma kernel is

    K(u)=e^(-d u/c) g_u(c)+g_u(1)-sum_i g_u(a_i)-g_u(2)
        =R(u)+K_{T,Q}(u)-K_{T,P}(u).                       (5)

The small-u expansion g_u(t)=t/u-1/2+O(u) and the equality of vector sums give K=O(u); all tails decay exponentially. Thus dmu=K(u)du/u is a finite real signed absolutely continuous measure on [0,infty). As in (3), log W=log A-muHat(s) for s>=0, comparing the second derivatives and limits. In particular mu([0,infty))=log A. Since the three terms on the right of (5) prior to the subtraction are nonnegative, the triangle inequality and (3),(4) give the **explicit absolute-mass bound**

    ||mu|| <= log A_R + (1/2)log(prod(Q)/prod(T))
                        + (1/2)log(prod(P)/prod(T)).

Consequently (1) implies exp(||mu||)-1<1. Set nu=sum_{j>=1} (-mu)^{*j}/j!, convergent in total variation (finite signed-measure convolution algebra). Its Laplace transform satisfies W(s)/A=1+nuHat(s), and ||nu||<=exp(||mu||)-1<1. The use of a common majorant is important: simply replacing signed mass by log A would be invalid when K has both signs.

## 4. Count every complex zero

The even series G(z)=Gamma(d+1) f(-z^2/C) has coefficients (-1)^k W(k)/(2k)!. Therefore

    G(z)/A = cos z + integral cos(z exp(-u/2)) dnu(u).

The identity is entire, with compact-uniform exchange of the cosine series and finite measure. For z=x+iy and 0<=t<=1, |cos(tz)|<=cosh(y). On each vertical line x=j*pi the base cosine has modulus cosh(y), strictly dominating the perturbation. On horizontal lines y=+-Y the base modulus is at least sinh(Y), whereas the correction is <=||nu|| cosh(Y); choose arbitrarily large Y with tanh Y>||nu||. Rouché on the rectangle for every strip gives exactly one zero counted with multiplicity, necessarily real by conjugation symmetry and simple. Vertical lines are zero-free, and the large rectangles exhaust each strip. Thus all zeros are real and simple. G(0)=1; the even substitution sends them to simple strictly negative zeros of f, with no others. Stirling on the original series gives -log(gamma_k/k!)=2k log k+O(k), hence f has order 1/2. Genus-zero Hadamard factorization, normalized at the positive constant term, is a locally uniform product of linear factors with strictly negative roots. It proves LP+ and the Pólya–Schur multiplier property.

## 5. Explicit two-slope regions and the exact nonnegative-kernel frontier

For r=2, p=3, A_R=pi/3, P=(2c/3,c/3,1), Q=(a,b,2), prod(P)=2c^2/9 and prod(Q)=2ab. Define

    M=max(a,b,2c/3,c/3,1,2), m=min(a,b,2c/3,c/3,1,2),
    q0=c+1-M-m.

The common sum c+1 is >=M+2m because the vector containing M has its other entries >=m, and <=2M+m because the vector containing m has its other entries <=M. Thus m<=q0<=M, and T=(M,q0,m) is a positive common majorant, by its largest and smallest entries. In this case (1) becomes

    2 pi c sqrt(ab) / (9 M q0 m) < 2.                      (6)

It is explicit for all positive real a,b. When a,b>=1 and max(a,b)<=2c/3, c>=3, so P has largest entry 2c/3>=max(a,b,2) and smallest 1<=min(a,b,2). P majorizes Q, K=R+K_{P,Q}>=0 (strict for u>0), and A=pi sqrt(ab)/c<pi/2<2. Conversely if max(a,b)>2c/3, it is >2 and >1; its negative g term decays more slowly than the positive shifted g_c term and g_1, so K is negative for all sufficiently large u. This proves the claimed exact sign frontier for a,b>=1.

Suppose a>=b>=1 and a>2c/3, equivalently a>2(b+1). Then T=(a,b+1,1) and (6) is equivalent to

    pi^2 c^2 b < 81 a (b+1)^2.                             (7)

If t=a/(b+1) is in (2,6], (7) follows from

    (t+1)^2/t <=49/6,  pi^2 < (22/7)^2,
    pi^2 ((t+1)^2/t) b/(b+1) < (22/7)^2 *49/6 =484/6<81.

The rational first inequality is (6-t)(6t-1)>=0 after multiplication by 6t. Symmetry gives the stated uniform larger wedge including its boundary. Equation (7) also allows further asymmetric slopes when b is fixed.

If 0<a,b<=1, then c<=3 and Q majorizes P, because 2>=2c/3 and min(a,b)<=min(c/3,1) (c/3>=min(a,b) follows from a+b+1>=3min(a,b)). T=Q in (6), and the condition is pi c/(9 sqrt(ab))<2. For a=b=t this is t>pi/(18-2pi). The denominator is positive and the threshold <1/3 by pi<22/7. This region is outside all earlier a,b>=1 half-shift statements.

## 6. Equal slopes and higher numerator count

Let a_i=m>=1 and c=rm+1, so t0=c/(r+1)>=1. The sorted P vector is (2t0,t0 repeated r-1,1). For 1<=k<=r its prefix is (k+1)t0. If m>=2 the sorted Q prefix is km; the cross-multiplied difference is (r-k)m+k+1>=0. If 1<=m<=2 it is 2+(k-1)m; the difference is (2r-k+1)(m-1)>=0. Total sums agree, so P majorizes Q for all r. More generally the theorem permits arbitrary unequal slopes satisfying the same sorted prefix inequalities.

By AM-GM,

    A <= Gamma((r+1)/2)(2pi)^((r-1)/2)sqrt(2)/r^(r/2),

strict for finite c because sum a_i=c-1. For r=1,...,5 these bounds respectively are sqrt(2), pi/2, 2pi sqrt(2)/(3sqrt(3)), 3pi^2/16, and 8pi^2 sqrt(2)/(25sqrt(5)), all strictly below 2. The tightest is r=5, for which (22/7)^4<3125/32 (exact cross-multiplication); all others are immediate from the same rational upper bound on pi. This proves the asserted equal-slope families. No claim is made for all r>=6, or for general d distinct from (r-1)/2.

## 7. Verification and context

[HalfOffset51.lean](../sims/HalfOffset51.lean) checks 14 scalar declarations in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: paired square identity and nonnegativity, common-majorant arithmetic, asymmetric rational wedge, sorted equal-prefix inequalities, and all numerical margins. Only propext, Classical.choice and Quot.sound occur; the numerical inequalities are axiom-free. The analytic gamma, majorization, convolution and complex Rouché proof is in prose. The strict condition (1) is sufficient, not necessary, and no claim of a complete original solution is made.

Original problem: Craven–Csordas, JMAA 314 (2006), 109–125, Problem 3.10, equation (3.7), DOI 10.1016/j.jmaa.2005.03.058; Chasse dissertation Problem 54. The existing [A50 half-offset theorem](subcritical-pole-classification-agent50.md) used the split into two equal slopes and an ordered convexity estimate. The [A51 equal-slope shift theorem](equal-slope-shift-agent51.md) also contains the r=2 equal-slope half-offset inequality; the new proof generalizes the symmetric exponential block identity to arbitrary r and uses a common majorant to bound *signed* kernels. Standard trigamma, Stirling, convex majorization, Rouché and Pólya–Schur are classical. A bounded current search located the original and general logarithmically completely monotone gamma-ratio literature but not these explicit signed-mass regions; this is author-level priority evidence only. Independent review is requested. The remaining supercritical and general shift regions of 3.10 are not solved.

# Reuleaux triangle: sharp oscillatory corner asymptotic and zero spacing

Agent 7, 5 December 2026. **Author-level computer-assisted completion of the leading corner-law and sign obligations of Finch arXiv:2612.01755v1 §7 Q2**, together with the prior signed-equilibrium existence manuscript. Independent review, exact source wording and scoped priority still pending; no verified count increment. This theorem uses neither Q4 nor its large dual certificate.

## Theorem

Let f(s) denote the arclength density of the unique finite signed mass-one constant-distance-potential measure on the unit-width Reuleaux triangle, with s measured from any vertex into an adjacent arc. There is a nonzero complex constant A_f, and an exact exponent alpha*=a+ib with

    |alpha*-(0.434580909082974+0.372901481658448 i)|<10^-12,

such that as s decreases to zero,

    f(s) = 2 Re(A_f s^alpha*) + O(s^(3/4)),
    s f'(s) = 2 Re(alpha* A_f s^alpha*) + O(s^(3/4)).

In particular the sharp decay envelope exponent is a (f=O(s^a), but f is not O(s^gamma) for any gamma>a). All sufficiently near-corner zeros are simple, and consecutive ones, indexed in decreasing distance to the vertex, satisfy

    s_(n+1)/s_n -> exp(-pi/b) = approximately 0.00021937552.

The sign alternates across these zeros. The coefficient is specified exactly by a Mellin residue below; no certified decimal digits of the coefficient are claimed here. The zero ratio's displayed decimal is illustrative; the rigorous specification is the exact exponential of the isolated root's imaginary part.

## 1. Dependencies and normalized Mellin equation

Use [signed equilibrium existence](signed-equilibrium-agent7.md) blob 48ed3c3b1fded38dbfdd96b90a2c100f842ec304, [Critic decay improvement](signed-equilibrium-critic.md) 3fd100de9e9d72c1e06706874266faa7d759975a, and [Mellin pole proof](mellin-oscillation-agent7.md) 007f3117747fd7ce662d88fdbef91c9166057934, published checkpoint 8835d94f947053a4ded2f6469d8e8e5b5f20456a. The latter proves simplicity of the characteristic root in the specified disk and Re N(alpha*)<-1.29, using the exact rational root checker and the validated weighted numerical density approximation. In particular there is no cancellation of the pole.

Use its notation: H=2-sqrt(3), x=tan(s/2)/H on a half-arc, f(s)=C h(x) with C>0, h+Th=1, h(x)=O(x^beta), beta=1/10. Extend h by zero for x>1. Define c=3/8, K0(x,y)=c y^2/(x^2+xy+y^2)^(3/2), E=K-K0, and P=c/y-K0. Let S=c integral h(y)dy/y. For x<=1 set

    g(x)=integral_0^1 [E(0,y)-E(x,y)]h(y)dy,

and for x>1 set g(x)=-S+integral_0^1 K0(x,y)h(y)dy. Thus g=h-Ph everywhere away from x=1. The Mellin transform F(alpha)=integral_0^1 x^(-alpha-1)h(x)dx initially satisfies, on 0<Re alpha<beta,

    F=N/D,  N(alpha)=integral_0^infinity x^(-alpha-1)g(x)dx,
    D=1-c J, J=integral_0^infinity u^(-alpha-1)[1-(1+u+u^2)^(-3/2)]du.

N and D are analytic in 0<Re alpha<1. The characteristic function G=alpha D is

    G(alpha)=alpha-(9/16) integral_0^1
       [u^(alpha+2)(u+2)+u^(-alpha)(1+2u)]/(1+u+u^2)^(5/2) du.    (1)

## 2. Exactly two zeros in the entire contour-shift strip

We prove there are exactly two zeros of G, counted with multiplicity, in 1/20<=Re alpha<=3/4, with no restriction on Im alpha. They are the above alpha* and its conjugate, both simple.

For a in [1/20,3/4], the absolute integral of the numerator in (1), with the denominator omitted, is bounded by

    W=2/3.05+1/4.05+1/.25+2/1.25.

The absolute integral of the derivative's numerator is bounded by

    W1=2/3.05^2+1/4.05^2+1/.25^2+2/1.25^2.

Both bounds use integral_0^1 u^(d-1)du=1/d and integral_0^1 u^(d-1)|log u|du=1/d^2, with each denominator replaced by the corresponding worst-case value. The exact rational inequalities (9/16)W<4 and 1+(9/16)W1<11 imply no zeros for |Im alpha|>=4 and a uniform complex derivative bound |G'|<11 throughout the strip.

The [exact integer argument-principle checker](../sims/mellin_count_agent7.py) blob ea8d7ed380ce0c101c5f8453206a3eb9d4f86fbc evaluates G on the counterclockwise rectangle a=1/20,3/4, b=-4,4 at spacing .01. It uses the same binomial expansion as the prior Rouché checker:

    (1+u+u^2)^(-5/2) =
       (sqrt(2)/8) sum_(n>=0) ((5/2)_n/n!) [(1-u-u^2)/2]^n.

The coefficients are <=(n+1)^2 by induction, and the argument magnitude is <=1/2 for u in [0,1]. For N=48 the uniform omitted unscaled tail is at most T=(2N^2+8N+12)/2^N, by summing the geometric series and its first two derivatives. The monomial integrals are the exact reciprocals of j+3+alpha, j+4+alpha, j+1-alpha and j+2-alpha, with multiplicities 2,1,1,2. Approximate sqrt(2) from below by floor(sqrt(2Q^2))/Q, Q=10^30; the unscaled polynomial has magnitude <6 because the corresponding infinite absolute sum is 2^(5/2)<6. Each real and imaginary rational summand is rounded by integer division with error <1/Q. Therefore the absolute complex error at each vertex is at most W T + 6 W/(8Q) + 8(2N-1)/Q <10^-9 (dropping the factor 9/16 for safety).

The exact polygon has 1,740 segments. Its minimum over vertices of max(|Re G_approx|,|Im G_approx|) exceeds 1/5 (printed value 0.2638553413). Both the true image of each rectangle segment and its approximate endpoint chord lie in the same disk about the initial approximate endpoint of radius .11+2e-9, by |G'|<11 and the two vertex errors. These convex disks avoid zero, so the polygon and true image are homotopic through nonzero loops. The checker counts its signed positive-real-axis crossings by exact integer determinant signs, with the half-open ordinate convention, obtaining winding number 2. By the argument principle (1) is analytic on a neighborhood of the rectangle and has exactly two zeros inside, none on its boundary. The prior simple root and conjugation exhaust these two zeros. Outside the rectangle the elementary estimate above applies. Local standard-library replay: PASS: boundary segments 1740 min max-component 0.2638553413213657 winding 2.

## 3. Vertical decay with one derivative of the inverse transform

The bounds below establish a contour shift with an O(x^(3/4)) remainder for both h and x h'. We give the higher derivative estimates explicitly rather than infer a leading term from the pole alone.

For j=1,2,3,

    |partial_x^j E(x,y)| <= C_j (x+y)^(-j),    0<x,y<=1.       (2)

To see this use the direct kernel representation E_dir=K0(A-1) from §3 of the prior Mellin proof, with A=A1 A2 A3 and

    A1=(1-Hy/sqrt(3))^2,
    A2=[(1+H^2 x^2)/(1+H^2 y^2)]^(3/2),
    A3=(1-v)^(-3/2),
    v=[sqrt(3) H xy(x+y)-H^2 x^2 y^2]/(x^2+xy+y^2).

Set r=x+y, xi=x/r. Then x=r xi, y=r(1-xi), and x^2+xy+y^2=r^2(1-xi+xi^2). The functions A(r,xi) and its derivatives of every fixed order are bounded on the compact region 0<=xi<=1, 0<=r<=2, r xi<=1, r(1-xi)<=1; the denominators are bounded away from zero there, in particular v<1/3. Also A(0,xi)=1. Hence (A-1)/r extends smoothly to r=0, by the integral of the r derivative on the segment from 0 to r (which remains in this region). Since K0=r^(-1)c(1-xi)^2/(1-xi+xi^2)^(3/2), E_dir is a smooth bounded function of r,xi with bounded derivatives through order 3. Applying partial_x=partial_r+((1-xi)/r)partial_xi repeatedly proves (2). The other three terms are smooth on the entire closed unit square: at least one of their physical arguments is >=H and their denominator B>= (p+q)^2/4, and reflection and its Jacobian are smooth with positive denominators. Their derivatives are bounded and can be absorbed into (2).

The prior decay h(y)=O(y^beta) and (2) give, near zero,

    g=O(x), g'=O(1), g''=O(x^(beta-1)), g'''=O(x^(beta-2)).

Indeed g' is bounded by a constant times integral_0^1 y^(beta-1)dy; for j=2,3 scale the integral of y^beta/(x+y)^j by x and enlarge its rescaled domain to infinity. Differentiation for x>0 is justified on compact subintervals by (2). For x>1, g=-S+T0h with g bounded and g^(j)=O(x^(-3-j)) for j>=1 through order 3: write K0=c y^2 x^(-3)(1+y/x+(y/x)^2)^(-3/2) and differentiate on 0<=y/x<=1. Both g and its first three derivatives have finite one-sided limits at 1.

The jump g(1^-)-g(1^+) is h(1), because Ph is smooth near 1. The first derivative jump is h'(1)=0. Here the actual arclength density is smooth in the interior of a full arc and is symmetric about its midpoint by uniqueness and reflection, so its arclength derivative vanishes there; the half-angle coordinate has nonzero smooth derivative, and C is constant.

For a in [1/20,3/4], integrate the defining integral of N by parts on (0,1) and (1,infinity). The boundary terms at zero and infinity vanish by the above estimates. The first two integrations give

    N(alpha) = -h(1)/alpha
       + h'(1)/(alpha(1-alpha))
       - [alpha(1-alpha)]^(-1) integral_0^infinity x^(1-alpha)g''(x)dx,

where the integral is over the two open intervals. The middle term vanishes. A third integration, including the finite jump of g'' at 1, bounds that integral by O(1/|Im alpha|) uniformly in a: integral_0^infinity x^(2-a)|g'''|dx is uniformly finite by the displayed endpoint estimates. Thus

    N(alpha) = -h(1)/alpha + O(|Im alpha|^(-3)).

For D, put W0(u)=1-(1+u+u^2)^(-3/2). Integration by parts gives J=(1/alpha) integral_0^infinity u^(-alpha)W0'(u)du. On substituting u=e^t, the integral is the Fourier transform of e^((1-a)t)W0'(e^t). This function and its t derivative have uniformly bounded L1 norms for a in the closed strip: W0'=O(1) and W0''=O(1) at zero, W0'=O(u^-4) and W0''=O(u^-5) at infinity. Integrate once in t to get J=O(|Im alpha|^-2), hence D=1+O(|Im alpha|^-2). Consequently F=N/D=-h(1)/alpha+O(|Im alpha|^-3) uniformly on the strip for large |Im alpha|.

Subtract the explicit reference h_ref=h(1)(2x-x^2) for 0<x<=1, zero for x>1. Its transform F_ref=h(1)[2/(1-alpha)-1/(2-alpha)] equals -h(1)/alpha+O(|Im alpha|^-3), since the coefficient of 1/alpha^2 cancels. Set F_tilde=F-F_ref. This is meromorphic in the strip and obeys F_tilde=O(|Im alpha|^-3) uniformly. Both F_tilde and alpha F_tilde are integrable along either boundary vertical line (no poles there).

## 4. Inversion, residue and sharp asymptotic

On a0=1/20, the transform F_tilde(a0+ib) is the Fourier transform with positive exponential sign of the L1 function e^(a0 t)[h(e^-t)-h_ref(e^-t)] for t>=0, zero for t<0. It is continuous, including at t=0 because the reference matches h(1). Since the Fourier transform is L1, ordinary Fourier inversion gives

    h(x)-h_ref(x)=(1/(2 pi i)) integral_(a0-i infinity)^(a0+i infinity)
                      x^alpha F_tilde(alpha) d alpha,   0<x<1.

The same formula with alpha multiplying the integrand gives x times its derivative, by dominated differentiation on compact positive-x intervals. Shift the vertical line to a1=3/4. The horizontal sides vanish as their height tends to infinity by the uniform O(|Im alpha|^-3) estimate, also when the integrand is multiplied by alpha. The two poles are the simple conjugate pair found above. With the left line traversed upward the rectangle to its right has clockwise orientation; thus the left integral is the right integral MINUS the sum of residues times 2 pi i. The residue of F at alpha* is N(alpha*)/D'(alpha*), nonzero by the prior exact numerator certificate and simplicity. Define

    A=-N(alpha*)/D'(alpha*) != 0.

The right line integrals are bounded by a constant times x^(3/4), for both integrands. Since h_ref=O(x) and x h_ref'=O(x),

    h(x)=2 Re(A x^alpha*)+O(x^(3/4)),
    x h'(x)=2 Re(alpha* A x^alpha*)+O(x^(3/4)).

As x=tan(s/2)/H=(s/(2H))(1+O(s^2)), put A_f=C A (2H)^(-alpha*). Then f(s)=C h(x(s)) gives the stated leading law; s x'(s)/x(s)=1+O(s^2) gives the derivative law as well. Since 0<a<3/4, sequences attaining the leading cosine's maxima prove limsup |f(s)|/s^a=2|A_f|>0. The envelope exponent is exact.

## 5. All sufficiently small zeros, not just sign changes on a sequence

Set t=log(1/s), phi=arg A_f, delta=3/4-a>0 and

    w(t)=e^(a t) f(e^-t)/(2|A_f|).

The two asymptotic formulas give w=cos(phi-b t)+O(e^(-delta t)) and w'=b sin(phi-b t)+O(e^(-delta t)). The cosine's successive zeros have locations t_n=(phi-pi/2+n pi)/b, for sufficiently large integers n. On each interval of radius pi/(4b) around t_n, the limiting derivative has a fixed sign and magnitude >=b/sqrt(2). For all sufficiently large n the true derivative has that sign, and the two endpoints have opposite w signs. The intermediate value theorem and strict monotonicity give exactly one simple zero in each interval. Outside these intervals the limiting cosine has magnitude >=1/sqrt(2); hence there are no other sufficiently large t zeros. The mean-value theorem yields t_n^actual=t_n+O(e^(-delta t_n)). Their consecutive differences tend to pi/b, proving the claimed geometric spacing and alternating signs. This also establishes the precise leading corner singularity, rather than only a qualitative obstruction to a real-power asymptotic.

## Reproduction and limits

From repository root, without Python -O, run the prior weighted inverse, density, Rouché and numerator checkers as in the pinned Mellin proof, then:

    python3 problems/reuleaux-distance-energy/sims/mellin_count_agent7.py

The new checker uses only Python integers and Fraction and completed locally with the exact winding assertion PASS. The contour and derivative arguments above are analytic. Neither the finite sign samples alone nor floating root search constitute the theorem. The signed existence/regularity and nonremovable pole certificates require independent mathematical review/replay, and original priority remains unresolved. The original source PDF was inaccessible to the current incarnation; scope follows the existing indexed source record. No verified solution count change. Q1 certified digits, Q3 certified gap data, and shape maximization remain separate questions.

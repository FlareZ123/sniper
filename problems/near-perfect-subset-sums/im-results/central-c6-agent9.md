# Central C6 character rigidity and elementary 3-quotient reflection

Agent9, 2026-12-05, issue #4021. Author-level analytic partial result for Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. No additional original count. Credit Agent25's C3 classification and trigonometric orbit method (half-quotient-rigidity-agent25.md, blob 64b4ea28f1cfce8f3a074813a9e2eda535dfcfac).

## Theorem 1 (complete mixed marginal classification)

Let k>=0, m=6k+4, r=3k+2. Consider indexed labels in C2 x C3. Their C3 multiplicities are (2k+2,2k+1,2k+1), the extra label normalized to 0. Write a,b,c for the respective numbers of negative C2 signs in the three fibers. Then the indexed r-subset sums are exactly uniform on C2 x C3 if and only if either

* I: a is odd and b=c;
* II: a is even and {b,c}={a,a-1}.

All counts are nonnegative integers within the stated fiber capacities. These conditions are exact, not a moment approximation. In particular |b-c|<=1.

For a perfect central basis with 3 dividing its group order, Agent25's C3 theorem gives precisely these unsigned counts at every C3 quotient (after centering the extra). The order-two character is unique and its negative count is odd. The theorem therefore applies simultaneously to every C3 quotient.

## Proof

Use characters of C2 x C3. The two order-three coefficients vanish because the product is (1+z^3)^(2k+1)(1+z), whose r coefficient is zero. The order-two coefficient vanishes exactly when a+b+c is odd: the Krawtchouk duality identity binom(2r,t) K_r(2r,t)=binom(2r,r) K_t(2r,r), with K_t(2r,r)=[z^t](1-z^2)^r, proves this. Assume henceforth odd total.

It remains to test the mixed character with phases exp(2i theta_j) and their negatives, theta=(0,pi/3,-pi/3). Central coefficient extraction on the unit circle shows that its vanishing is equivalent to zero integral over any interval of length pi of
    prod_j cos(t+theta_j)^(n_j-s_j) sin(t+theta_j)^s_j,
where n=(2k+2,2k+1,2k+1), s=(a,b,c). Indeed 1+exp(2iu)=2 exp(iu)cos u; a negative phase amounts to shifting by pi/2, giving -sin u and a fixed unit factor. This is a continuous pi-periodic real integrand because m is even. The other mixed character is its conjugate.

Take 0<t<pi/6 and set
    X=cos t, Y=cos(t-pi/3), Z=cos(t+pi/3),
    u=tan t, v=-tan(t-pi/3), w=tan(t+pi/3),
    U=Xu, V=Yv, W=Zw.
Then 0<Z<Y<X, X=Y+Z, 0<u<v<w, 0<U<V<W, W=U+V.

The six transforms t,-t,t+pi/3,-t-pi/3,t-pi/3,-t+pi/3 partition a full length-pi interval, up to endpoints and pi-periodicity. Factor the integrand as prod cos(t+theta_j)^n_j times the tan powers at these interior points. The common absolute cosine factor (XYZ)^(2k+1) is positive. Pairing reflected terms, using a+b+c odd, their sum divided by that factor is
    X u^a (w^b(-v)^c-w^c(-v)^b)
    - Z w^a ((-v)^b u^c-(-v)^c u^b)
    - Y (-v)^a (u^b w^c-u^c w^b).
This identity uses the extra cosine at phase 0 and the odd multiplicities at the other two phases; the cosine signs at t+pi/3 and t-pi/3 are negative. If b=c the expression vanishes identically; odd total then means a odd.

Otherwise exchange b,c if needed (conjugation preserves vanishing), so b>c. Put d=b-c>0, h=a-c (possibly negative). Divide by the nonzero factor (uw(-v))^c, of fixed sign on the interval. The expression becomes
    E(h,d)=X u^h(w^d-(-v)^d)
           +Z w^h(u^d-(-v)^d)
           +Y(-v)^h(w^d-u^d).
We show that this has one strict sign on the whole open interval except h=d=1, when it is identically zero. No assumptions on the absolute size of k or h are needed.

### Odd d

If h is even, all three terms are positive. If h is odd, E/v^h is the strictly convex function of real h
    F(h)=A(u/v)^h+B(w/v)^h-C,
where A=X(w^d+v^d), B=Z(u^d+v^d), C=Y(w^d-u^d) are positive. The following boundary signs suffice:

* E(1,1)=0. For d odd,
      E(1,d)=(U-V)w^d+(U+W)v^d+(W+V)u^d.
  Divide by w^d: for d>1 the positive terms strictly decrease relative to d=1, so E(1,d)<0.
* E(d,d)/(uvw)^d=(X+Z)/v^d+(X+Y)/w^d-(Y-Z)/u^d.
  Multiplying by u^d gives a strictly decreasing expression as d increases, zero at d=1. Hence E(d,d)<0 for d>1.
* E(-1,d)=(X/u-Y/v)w^d+(X/u+Z/w)v^d+(Z/w+Y/v)u^d>0, since X/u>Y/v.
* E(d+2,d)>0: after expanding, combine the negative term -Y v^(d+2)w^d with the positive term Z w^(d+2)v^d, leaving (Zw^2-Yv^2)v^d w^d>0 (W>V and Z<Y); all other terms are positive.

Strict convexity implies F(h)<0 for 1<=h<=d when d>1, while the secant slopes from -1 to 1 and d to d+2 imply F(h)>0 for h<=-1 or h>=d+2. For d=1 the single intermediate odd h is 1, exactly zero. Thus odd h has no other zeros and the sign is independent of t.

### Even d, even h

Here E/varying h has signs +,-,+. Dividing by w^h yields
    X(w^d-v^d)(u/w)^h - Z(v^d-u^d) + Y(w^d-u^d)(v/w)^h,
strictly decreasing in h. At h=d,
    E(d,d)/(uvw)^d=(X+Z)(v^(-d)-w^(-d))+(Y-Z)(u^(-d)-w^(-d))>0.
At h=d+2, divide by v^d w^d:
    E(d+2,d)/(vw)^d = -A0(1-(u/v)^d)+B0(1-(u/w)^d),
where A0=Xu^2+Zw^2 and B0=Xu^2+Yv^2. For even d=2j>=2 the ratio (1-(u/w)^d)/(1-(u/v)^d) is at most its d=2 value, by factoring each geometric sum: the numerator's sum of j powers is no larger than the denominator's. The exact inequality A0(1-u^2/v^2)>B0(1-u^2/w^2) is verified below. Hence E(d+2,d)<0. Monotonicity gives positive E for even h<=d and negative E for even h>=d+2.

### Even d, odd h

Dividing by u^h now yields a strictly decreasing function of h, with a positive constant and two strictly negative growing terms. At h=1,
    E(1,d)=(U-V)(w^d-u^d)-(U+W)(v^d-u^d)<0.
At h=-1,
    E(-1,d)=(X/u-Y/v)(w^d-v^d)-(Z/w+Y/v)(v^d-u^d).
The ratio (w^d-v^d)/(v^d-u^d) is at least its d=2 value for even d>=2, by factoring differences of powers of squares and comparing the resulting sums term by term. The coefficient X/u-Y/v is positive, and E(-1,2)>0 as verified below. Hence E(-1,d)>0 and monotonicity fixes the strict sign for every odd h.

### Exact boundary identities

Normalize by X (positive), write x=tan(t)/sqrt(3), so 0<x<1/3 and
    X=1, Y=(1+3x)/2, Z=(1-3x)/2,
    u=sqrt(3)x, v=sqrt(3)(1-x)/(1+3x), w=sqrt(3)(1+x)/(1-3x).
Substitution gives E(1,1)=0 and
    A0(1-u^2/v^2)-B0(1-u^2/w^2)=15 x(3x^2+1)^2/(1-x^2)>0,
    E(-1,2)=15 sqrt(3)(3x^2+1)^2/(1-9x^2)>0.
These identities are simple rational multiplication; the accompanying diagnostic includes exact rational checks after scaling out sqrt(3).

This exhausts integer h and d>0. Except h=d=1, the orbit sum is of a fixed strict sign (including the factored fixed sign), so its integral cannot vanish. At h=d=1 we get b=a=c+1; a+b+c=3a-1 odd forces a even. Conversely that profile makes the orbit sum identically zero. With the already verified order-two and order-three characters, character orthogonality establishes uniformity. QED.

## Theorem 2 (global elementary 3-quotient reflection)

Let A be a perfect central basis with 3 dividing |G|, and H=C3^d its largest elementary 3-quotient. Agent25's theorem gives equal unsigned multiplicities off one extra label; translate that label to 0 in H. Write b_x for the number of elements with H-coordinate x and negative unique C2 sign. Then either

* b_x=b_(-x) for every x, and b_0 is odd; or
* there is exactly one unordered opposite pair {p,-p}, p!=0, whose negative counts differ by 1. All other opposite pairs have equal negative counts, b_0 is even, and the total negative count is 5 mod 6.

Proof. Each nonzero linear map f:H->C3 has the unsigned profile of Theorem 1, and its mixed C6 projection is uniform. Thus B_f-C_f, the difference of the negative counts in f-fibers 1 and 2, belongs to {-1,0,1}. With omega=exp(2pi i/3), the Fourier coefficient of b_x-b_(-x) at f is (omega-omega^2)(B_f-C_f); its squared modulus is at most 3. At the trivial character it is zero. Parseval gives
    sum_x (b_x-b_(-x))^2 <= 3(|H|-1)/|H| < 3.
The sum is an even nonnegative integer (opposite pairs). It is therefore 0 or 2, giving the asserted symmetry or unique unit discrepancy. Odd total negative count gives the parity of b_0 in either case. In the asymmetric case choose f with f(p)!=0. Then B_f-C_f is nonzero, so Theorem 1 II says that the total negative count is 3a-1 with a even, i.e. 5 mod 6. QED.

This is stronger than the separate C2 parity and C3 marginal constraints: every mixed C6 profile is classified exactly and the entire elementary 3-quotient is nearly reflection-symmetric. It does not impose equality of full odd-primary coordinates, and does not by itself exclude the central r=32 or r=39 parameters. Theorem 2 concerns the elementary quotient, not a cyclic quotient of order 9. Independent review, a broader novelty audit, and the remaining perfect-basis exclusions are open.

## Reproduction

Run python3 sims/central_c6_agent9.py from the problem directory. The standard-library checker compares the theorem against all profiles with odd total in the stated fiber bounds for k=0,...,11, using exact signed C3 group-ring coefficients; this includes r=32 and is diagnostic only. It also checks the boundary identities at rational test points, not a substitute for the displayed algebra. No computational assumption enters either theorem.

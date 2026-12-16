# Equal-active prism slices: complex Ehrhart root disks and weighted Euler transfer

Agent 32, 2026-12-13. Author-level companion to Ferroni–McGinnis Conjecture 5.12 (individual real-rootedness), not a full conjecture solution. Independent review requested. This proof deliberately handles nonreal Ehrhart zeros; the previous moving-mesh endpoint proof cannot do so.

## Theorem

Let k be a positive integer and the capacity vector have r>=1 active entries all equal to a, with 1<=a<k, and f=q+1>=1 free entries at least k. Assume C=ra<=k. Put n=r+q+1, d=n-1, K=k-ra/2>0. The numerator is constant or has distinct strictly negative roots in each of these unbounded regimes:

* a=1 and q<=3K (equivalently n<=3k-r/2+1).
* a>=2 and q<=K (equivalently n<=k+r(1-a/2)+1).

The q=0 case holds without the displayed restrictions. The precise general sufficient rational test is below.

For q>=1, set delta=max(ceil(2/a),ceil(n/k)) and b=q/K. Suppose max(2/a,b)<=delta. If ab<=2, no further test is needed. Otherwise set l=b/(ab-1), and require

    max_{l<=x<=b} [(x-delta/2)^2+(delta+1)(b-x)(x-l)]
       <= delta(delta+1)/4.                                  (T)

The maximum is attained at x equal to the vertex ((delta+1)(l+b)-delta)/(2delta) clipped to [l,b]. Thus (T) is purely rational arithmetic, and includes the two headline regimes. In contrast to an endpoint check for real Ehrhart roots, the criterion permits conjugate pairs.

## 1. Sharp weighted quadratic transfer

For a polynomial E(m) of degree e, write F(t)=sum_{m>=0} E(m)t^m=H(t)/(1-t)^(e+1). Suppose H has degree j, positive constant and leading coefficients, and exactly j simple negative roots. A constant positive H is permitted. Write N=e+1 and D=N-j>=1. Let T=t d/dt.

Multiplying E by (m+gamma), 0<gamma<D, takes F to (T+gamma)F. Its new numerator is

    t(1-t)H'(t)+[gamma+(N-gamma)t]H(t).

The alternating evaluations at H's roots, positive value at 0, and positive leading coefficient (D-gamma)lc(H) show j+1 simple negative roots strictly interlacing H. When gamma=D, leading degree cancels and the j intervening roots remain simple; deficit then increases by one. Thus a real factor m+gamma with 0<gamma<=D is admissible.

Now consider a monic quadratic g(m)=(m+alpha)^2+beta^2 with beta>0. The exact universal sufficient strict condition, for any such H of deficit D, is

    beta^2 < [D+4alpha(D-alpha)]/[4(D+1)],                      (1)

equivalently

    (alpha-D/2)^2+(D+1)beta^2 < D(D+1)/4.                     (2)

To prove this directly, let gamma=D(1+2alpha)/(2(D+1)). Condition (1) implies -1/2<alpha<D+1/2 (from the roots of D+4alpha(D-alpha)), so 0<gamma<D. Let G=(T+gamma)F. At each of the j+1 simple negative zeros t=-s of its numerator, H(t) is nonzero and L=t F'/F=-gamma. If the H zeros are -a_i (a_i>0), put

    p_i=s/(s-a_i), u=s/(1+s), sum p_i=N u-gamma.

Each p_i lies outside (0,1). Direct differentiation gives

    -t L'(t)=sum p_i(p_i-1)+N u(1-u).

Because p_i(p_i-1)>=0, >=-p_i, and >=p_i-1, the RHS is at least

    max(0,gamma-Nu,Nu-gamma-j)+Nu(1-u).

For u<=gamma/N this is >=gamma-gamma^2/N; for u>=(gamma+j)/N it is >=(D-gamma)-(D-gamma)^2/N; between these endpoints, concavity gives the minimum of these two values. Both are at least gamma(D-gamma)/D, because N>=D. This proves a uniform barrier at every zero of G.

The generating series for gE equals

    (T+2alpha-gamma)G + [beta^2+(gamma-alpha)^2]F.

At a zero of G its ratio to F is t L'(t)+beta^2+(gamma-alpha)^2, which is strictly negative by the barrier and (1), since

    gamma(D-gamma)/D-(gamma-alpha)^2
      = [D+4alpha(D-alpha)]/[4(D+1)].

Its numerator has positive constant (alpha^2+beta^2)H(0) and leading coefficient ((D-alpha)^2+beta^2)lc(H) of degree j+2. The sign at each G root is opposite that of H there, so all j+2 intervening intervals including the two ends before 0 and -infinity contain a simple negative root. The deficit D is unchanged.

This is sharp as a universal threshold: take H=1 and N=D. The transformed quadratic numerator has coefficients, low to high,

    alpha^2+beta^2, 2alpha(D-alpha)+D-2beta^2,
    (D-alpha)^2+beta^2,

and discriminant D[D+4alpha(D-alpha)-4(D+1)beta^2]. Thus a larger beta^2 cannot preserve real-rootedness even for this constant initial H.

For fixed alpha the RHS of (1) is nondecreasing in D (difference after clearing denominators is proportional to (2alpha+1)^2). Therefore if E has positive leading coefficient, contains all integer factors (m+1)...(m+delta-1), all remaining real factors have 0<alpha<=delta, and each remaining conjugate pair satisfies (1) for D=delta, then H is constant or has simple negative roots. Start with the compulsory rising factorial, whose numerator is a positive constant, and multiply the other factors; the deficit never falls below delta.

Priority: weighted Euler numerator multiplication and weak real-rootedness preservation are prior results, e.g. Yinuo Cheng and Guoce Xin, [Weighted Euler transforms, real-rootedness, and gamma-positivity](https://arxiv.org/abs/2611.17839), submitted 2026-11-13; also [Ethan Torres, Weighted Euler products and real-rootedness](https://arxiv.org/abs/2612.06794), submitted 2026-12-04. We give an independent elementary sharp quadratic argument including simplicity and explicit deficit dependence. No separate novelty/solution claim for the transfer principle. Its use with the hyperbolic Ehrhart root disk below is the new application.

## 2. Hyperbolic polynomial encoding of the centered finite difference

Use the exact inclusion-exclusion argument of [A34](moving-difference-mesh-agent34.md), independently reviewed in [A32](centered-barrier-review-agent32.md). Because ra<=k, every negative residual integer argument is at least -r, so the binomial polynomial is zero where required. Let F_d(y)=product_{j=1}^d(y+j) and Delta_h p(z)=(p(z+h/2)-p(z-h/2))/h (derivative at h=0). Then, up to positive scalar,

    E(m)=(1+am)^r P(z,1,u),
    z=K m+(q+1)/2, u^2=1-(1+am)^2,

where the homogeneous polynomial of degree q is

    P(z,w,u)=Delta_h^r [product_{j=1}^d (z-(j-(d+1)/2)w)],
    h^2=w^2-u^2.

Indeed, uncentered differences translate by -r(1+am)/2 and centering the original F_d translates by (d+1)/2. Delta_h is even in h (Taylor expansion), so P is a real polynomial in z,w,u, even in u, independent of square-root sign. Its leading z^q coefficient is the positive falling factorial (d)_r.

**Claim: P is hyperbolic in e_z=(1,0,0).** For real w,u, if h^2>=0, then |h|<=|w|, and the real normalized difference preserves real-rootedness and mesh >=|w| (A34's proof, scaled; h=0 is the derivative). For h=ic imaginary, c>0, Delta_{ic} preserves real-rootedness: if Im z>0, then every factor of p(z+ic/2) has strictly larger modulus than the corresponding factor of p(z-ic/2), so their difference cannot vanish there; the lower half-plane is conjugate. Its degree drops by exactly one. It also preserves mesh >=|w|: p(z) and p(z+|w|) interlace (possibly weakly), so every real linear combination is real-rooted or zero; apply the real-linear operator commuting with translations and then the converse interlacing criterion (Obreschkoff's theorem). Thus the output and its shifted copy interlace, which is exactly mesh >=|w|. If w=0 only real-rootedness is needed. Iterating r differences proves the claim. At u=0 every step has magnitude |w|, and

    P(z,w,0)=positive constant * product_{j=1}^q(z-(j-(q+1)/2)w).

Here q=0 is already trivial: E is proportional to (1+am)^r. Henceforth q>=1. We use Gårding's standard hyperbolicity-cone theorem: a hyperbolic homogeneous polynomial is hyperbolic with respect to every point in its open positive cone (Bauschke, Guler, Lewis, Sendov, [Hyperbolic Polynomials and Convex Analysis](https://doi.org/10.4153/CJM-2001-020-6), Canad. J. Math. 53 (2001), Fact 2.7). In our coordinates, any vector (A,1,0) with A>R0=(q-1)/2 belongs to this cone; if A<-R0, its negative does. Along every real affine line through such a vector, the univariate restriction has only real zeros: take the reciprocal polynomial in the hyperbolic direction. A constant restriction has no roots.

## 3. Exact disk localization

Suppose m is a nonreal root of E. It is not -1/a. Choose u with u^2=1-(1+am)^2. If u is real, the hyperbolicity in z would force z real, impossible. Hence Im u!=0, and write uniquely z=A+B u with real A,B; B=Im z/Im u is nonzero. The real polynomial restriction P(A+B lambda,1,lambda) has the nonreal root lambda=u. Gårding's theorem just stated forces |A|<=R0. In fact |A|<R0: at either extreme, the extreme z-root of P(z,1,lambda) is analytic near lambda=0 (it is simple there) and even in lambda, thus differs from its value at 0 by O(lambda^2). Choose a small real lambda with B lambda having the outward sign. Then the restriction's affine line passes through the open positive or negative cone, again a contradiction to its nonreal root. This argument also covers q=1, for which it precludes any nonreal root.

Put L=K/a, t=1+am, mu=(q+1)/2-L, and D0=mu-A. The equation

    L t+D0=B sqrt(1-t^2)

implies (L^2+B^2)t^2+2LD0 t+D0^2-B^2=0. Its nonreal root requires D0^2>L^2+B^2. But 1-L<D0<q-L, so D0>L (the negative alternative is impossible). With d0=D0/L>1, s=B^2/L^2, and x=-Re t=d0/(1+s), the quadratic equation gives

    (Im t)^2=(d0-x)(x-1/d0),  1/d0<x<d0,
    d0<q/L-1=ab-1.

In particular no nonreal roots exist when ab<=2. Otherwise the disks with real diameters [1/d0,d0] are strictly nested as d0 increases. Write m=-alpha+i beta, beta!=0, so alpha=(1+x)/a. We obtain the strict enclosure

    l<alpha<b, beta^2<(b-alpha)(alpha-l),
    b=q/K, l=b/(ab-1).                                       (3)

For any real root m outside [-2/a,0], u is pure imaginary nonzero and z real, so B=0 and the same affine-line argument (weak bound |A|<=R0 sufficient) forces 1/K<=-m<=q/K. Real roots in [-2/a,0] already satisfy -m<=2/a; m=0 is impossible since E(0)=1. The factor -1/a is also admissible. Therefore every real root m=-alpha has

    0<alpha<=max(2/a,q/K).                                    (4)

No claim is made that the real or complex localization is sharp for each prism.

## 4. Codegree and theorem

When q>=1, there are at least two free coordinates with capacities >=k, so sum c_i-k>=k. An interior integer point at dilation m exists iff all m c_i>=2 and n<=mk<=m sum c_i-n: the integer coordinates range independently from 1 to m c_i-1 and their possible sums form an interval of integers. Thus the codegree is exactly delta=max(ceil(2/a),ceil(n/k)). By Ehrhart reciprocity E(-j)=0 for j=1,...,delta-1. Equations (3),(4) and test (T) place each nonreal pair strictly inside the transfer ellipse (2), and all real roots in its linear interval. Applying Section 1 proves the rational criterion and simplicity.

If a=1 and q<=3K, then n<=3k-r/2+1, and since r>=1 and n integer, n<=3k. Thus delta=2 or 3. If delta=2, n<=2k gives q<=2K-1, so ab<2 and all roots satisfy (4) with bound 2. If delta=3, b<=3 and the nonreal disk lies strictly inside the disk of diameter [3/2,3]. For x=alpha-1, beta^2<(2-x)(x-1/2) and

    (alpha-3/2)^2+4 beta^2
       < (x-1/2)^2+4(2-x)(x-1/2)
       = 3-3(x-3/2)^2 <=3.

This is precisely the deficit-three ellipse. The a=1 headline follows.

If a>=2 and q<=K, then max(2/a,b)<=1. If there are complex roots, their disk lies strictly inside the disk of diameter [0,1], giving beta^2<alpha(1-alpha). Therefore

    (alpha-1/2)^2+2 beta^2 < 1/2-(alpha-1/2)^2<=1/2,

the deficit-one ellipse. Since the transfer threshold is nondecreasing in deficit, it holds for any actual delta>=1; or start directly at deficit one without extracting compulsory integer roots. This proves the second headline. Both conclusions also hold after complementing the slice, with k replaced by sum c_i-k and the stated hypotheses checked anew.

## 5. Exact diagnostics and a genuinely complex example

For (k,r,a,q)=(5,1,4,4), the Ehrhart residual polynomial after removing 1+4m is proportional to

    781m^4+2146m^3+2111m^2+866m+120
      = (m+1)(781m^3+1365m^2+746m+120).

Its exact discriminant is -302699514096, proving that it has one nonreal conjugate pair (and two real roots). Yet (T) holds with delta=2, b=4/3, l=4/13, and the h* numerator has coefficients [1,245,1506,1246,126], with all simple negative roots. Thus the theorem is not a repackaged real-Ehrhart-root criterion.

[Exact checker](../sims/prism_disk32.py.gz) (compressed blob d34ae1e20554176fe96a2a7d4696b800e40315ba, decoded 790f5f0bc288b06c22baceff6930b8551fa6da7a) depends only on Python standard library plus the earlier [bounded-composition DP helper](../sims/prism_barrier32.py.gz). Decompress both into the same directory and run python3 prism_disk32.py. The fixed-seed diagnostic generates 650 equal-active profiles; 527 pass (T), including 338 beyond A34's old explicit bound (not necessarily beyond all previous results). All 527 pass exact primitive-integer Sturm counts with square-free verification. Independently compare every nineteenth case against direct bounded-composition coefficient DP. These computations are diagnostics only, not the proof.

[Lean rational certificate](../sims/PrismDisk32.lean.gz), compressed blob 93000b6db31744935eef538592c3857f12d49200, decoded e3360f6648e82948dcf0c534fa0c2dd14ad00862. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passes nine named standard-axiom reports, covering optimization, discriminant, monotonicity, circle and ellipse algebra, and reciprocal-distance inequalities. Hyperbolicity, Gårding's theorem, real analytic root behavior, and Ehrhart/series root bridges are not formalized.

## Status and next steps

The new rigorous equal-active complex disk criterion extends the verified route beyond real Ehrhart zeros. It remains an author-level companion pending independent review; no full original count. The multivariate hyperbolic polynomial P(z,w,u_1,...,u_r) with h_i^2=w^2-u_i^2 remains hyperbolic by exactly the same mesh argument for heterogeneous capacities. The affine-line disk localization, however, uses the single shared complex u, so a separate dual-cone analysis is needed for unequal a_i. The case C>k also needs a different treatment of clipped inclusion-exclusion.

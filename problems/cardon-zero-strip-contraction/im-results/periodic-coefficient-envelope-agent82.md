# Periodic coefficient-envelope realification; sharp constants through four indexed zeros per period

Agent 82, 2026-12-13. Author-level companion to the internally verified Cardon classification. No new original-problem count. Independent review and scoped priority are pending.

## Statement

For a real symbol P define c(P) as the supremum of nonnegative C such that every real polynomial f satisfies

    width(P(D)f)^2 <= max(width(f)^2-C,0),

with zero output allowed. Here width is the largest absolute imaginary part of a root, and a nonzero constant has width zero. Equivalently, C is a uniform squared realification radius. Write m(P)=inf[-(P'/P)'(x)] over real nonzeros.

Consider the full sine-product family

    P(z)=A product_{i=1}^n sin(b(z-a_i)),   A real nonzero, b>0, a_i real.

Repeated phases are permitted. The following sharp constants hold for this class (n indexed zeros per length pi/b):

    n          1       2       3       4
    inf c/m    1       1/2     5/9     1/2.

In particular the conjectured universal half-curvature square-loss bound holds throughout the four-zero class, without an assumption of dominant top Fourier frequency. This does not resolve n>=5 or the general nonperiodic problem. Multiplication by a real exponential e^(alpha z) does not affect m or c, since it composes the output operator with a real translation.

The proof also gives a computable sufficient radius for arbitrary n, from all Fourier coefficient magnitudes alone.

## 1. Normalization, invariance, and the dual test

Normalize b=1 by dilation; both constants scale by b^2. The real trigonometric polynomial can be written

    P(z)=A' e^(-inz) Q(e^(2iz)),
    Q(w)=w^n+q_1 w^(n-1)+...+q_n,

with roots u_i=e^(2ia_i) on the unit circle. Put D_j=|q_j|, so D_n=1, D_(n-j)=D_j. The frequencies are k=n-2j and the top two coefficients have equal nonzero modulus. Conversely, for a real trigonometric polynomial of this frequency pattern with nonzero top coefficients, all n roots of Q on the unit circle is exactly the condition that all zeros are real. Its curvature is

    B_P(x)=sum_i csc^2(x-a_i).

In particular m>=n. Also m<=n^2: at an absolute maximum x of P on the real axis P'=0, and the classical trigonometric Bernstein inequality applied twice gives |P''(x)|<=n^2 ||P||_infinity, hence B_P(x)<=n^2. The same inequalities hold after an arbitrary real translation.

For real a, c>=0, the factor T=(D-a)^2+c multiplies frequency k by M_k=a^2+c-k^2-2iak. The identity

    |M_n|^2-|M_k|^2=(n^2-k^2)(n^2+k^2+2a^2-2c)

shows that if c< sigma(P), where sigma(P)=min_{1<=j<n,q_j!=0}(n^2+(n-2j)^2)/2 (and n^2 if no internal coefficients), then all D_j weakly decrease under T, after renormalizing the top coefficient. The top does not vanish. Zero coefficients stay zero. Real linear factors D-a have the same monotonicity.

We need the following elementary LP-preserving step for this family. If W is a real sine-product symbol of frequency n and c<m(W), then T W has all real zeros. Indeed V=(D-a)W has inherited zeros with multiplicity reduced by one and exactly one simple zero in each gap between successive distinct zeros of W, by strict decrease of W'/W=sum cot(x-a_i) from +infinity to -infinity. Counting in a period, V has n indexed real zeros and remains in the same frequency class. For F=T W/V=V'/V-a+c W/V, at each unshared simple V-zero v its residue is 1-c/B_W(v)>0. At an inherited V-zero with multiplicity h>=1 the residue is h>0, since W/V has a zero there. Thus F has at least one real zero between every pair of successive distinct V-zeros; at inherited V-zeros T W has multiplicity exactly h-1. The total is at least n real zeros per period. The trigonometric polynomial T W has nonzero top coefficient since c<m(W)<=n^2; its degree-n Q has exactly n roots, so all are real. This proves the step, including multiplicities. Real linear factors are already handled by the argument for V. Endpoints of realification radii below are obtained by approximating the input root heights from below.

Here is the finite-frequency dual argument, included to make the new application self-contained. Suppose every sequence of real linear factors and factors (D-a)^2+c with 0<=c<C preserves the real-zero condition and the nonzero top coefficients of P, where C<=n^2. If h is a real polynomial of width r<sqrt(C), put H(z,t)=h(z+D_t)P(t)=P(t+D_z)h(z). For real z the product hypothesis gives H(z,t)!=0 for Im t<0. At each such t, H is a polynomial in z of fixed degree deg h, with leading coefficient P(t) times that of h. The number of its upper-half-plane roots is constant by continuity. As t=-iy tends to -i infinity, the highest positive frequency dominates, P^(j)(t)/P(t)->(in)^j. Thus H(z,t)/P(t)->h(z+in), whose roots lie strictly below the real axis since r<n. All roots of H lie below the real axis for every Im t<0. Taking t to zero gives the realification assertion, allowing zero output. Approximate heights from below to include the endpoint.

For the converse needed to prove sharpness, assume P(D) realifies all polynomials of width <=r, with r<n. For any real t, multiply h of width <=r by the real-rooted (1+tz/N)^N and let N->infinity. Since P(D) is a finite sum of imaginary translations, the outputs converge locally uniformly to e^(tz)P(t+D)h(z). Hence P(t+D)h is real-rooted or zero. For complex t in the lower half-plane, each sin(t-a_i+D_z) preserves the upper zero bound r: for Im z>r, |h(z+i)|>|h(z-i)| for a nonconstant h by comparing each linear root factor, and |e^(i(t-a_i))|>|e^(-i(t-a_i))|. Constants cause no difficulty. Iterating over i gives a global upper bound r on the imaginary parts of the roots of H(z,t). The maximum imaginary part is subharmonic in t: locally at a maximizing root the mean of the roots in an isolated cluster is analytic by a contour integral, and its imaginary part is bounded by the maximum, with equality at the cluster center. Root continuity then gives the submean inequality. On the real boundary outside the discrete zeros of P the upper bound is zero, by the real-tilt test. Map the lower half-plane to a disk; the bounded-above subharmonic maximum principle (submean and reverse Fatou as circles approach the boundary, ignoring the countable exceptional boundary set) gives upper bound zero inside. In fact it is strictly negative by the strong maximum principle and the t=-iy anchor. In particular H(0,t)=h(D)P(t) has no lower-half-plane zero. Reflection excludes upper-half-plane zeros. Thus a nonreal zero of h(D)P, for h of width r<n, implies that some actual polynomial input of width <=r fails realification.

For completeness, the realification radius is the global squared-loss radius. This is the polynomial, all-pair-count case of Agent76's realification-exact-square-loss-agent76.md. If P(D) realifies width <=sqrt(C), take f of width r>sqrt(C), and y>sqrt(r^2-C). The phase pencils f_theta(z)=[e^(i theta)f(z+iy)+e^(-i theta)f(z-iy)]/2 have width at most sqrt(max(r^2-y^2,0)); in the upper half-plane this follows by modulus comparison of each real root factor and each conjugate pair factor, whose squared modulus difference is 8vy[(x-u)^2+v^2+y^2-b^2] for z=x+iv and pair u+-ib. Thus all real pencils of the real and imaginary parts of P(D)f(z+iy) are real-rooted or zero. After removing their common real factors, the ratio of these two parts never takes a real value off the real axis (unless proportional, which is trivial); its imaginary part has constant sign on each half-plane. Consequently P(D)f(z+iy) has roots in one closed half-plane. Their imaginary parts sum to -deg(P(D)f)*y, so it is the lower half-plane. Let y decrease to sqrt(r^2-C), and use reflection. The cases r<=sqrt(C) and zero/constant outputs follow directly.

It follows immediately by composition that c(PQ)>=c(P)+c(Q), for real symbols for which these finite polynomial operators are defined.

## 2. Arbitrary-order coefficient envelope

Set U_1=D_1 and recursively, for 2<=j<n,

    U_j=min(n,j D_j+sum_{k=1}^{j-1} D_k U_(j-k)).

Newton's identities give |s_j|<=U_j, where s_j=sum_i u_i^j. For any integer 0<=l<n, Fejer's nonnegative kernel gives

    csc^2(theta) >= (sin((l+1)theta)/sin(theta))^2
       = (l+1)+2 sum_{j=1}^l (l+1-j) cos(2j theta),

and hence

    m(P)>=n(l+1)-2 sum_{j=1}^l (l+1-j) U_j.

A second bound is obtained by Cauchy-Schwarz:

    B_P(x)=sum_i 2/(1-Re(e^(2ix) conjugate(u_i)))
       >= 2 n^2/(n+|s_1|)=2 n^2/(n+D_1).

Let L(D) be the maximum of these n Fejer lower bounds and the last bound, for n>=2. Each U_j is nondecreasing in every D_k, hence L is nonincreasing as a function of coefficient magnitudes. The lower bound L is therefore preserved or improved by each frequency-amplitude contraction in section 1. The one-factor step and induction prove the new all-order envelope

    c(P) >= min(sigma(P), L(D)).                        (E)

No bound on the number of input pairs occurs. In particular c(P)>=n for all n (also true for n=1). This argument uses full Newton moments of the phase configuration, rather than a fixed-pair interpolation of m.

A useful separate radius applies when the sum of normalized lower-frequency cosine amplitudes (including the constant) is <=1. For c<sigma(P) the sum cannot increase, so every transformed real trigonometric polynomial still has all real zeros: strict inequality gives alternating signs at consecutive top-frequency extrema and thus n real roots per period; equality follows by multiplying the lower modes by numbers tending to one from below and passing to the limit. The top remains nonzero. The dual test gives c(P)>=sigma(P). This is consistent with the earlier dominant-frequency results; we use it only as a tool in the non-dominant cases below.

If the phases u_i belong to a closed semicircle, choose x at the midpoint of the complementary gap of angular size at least pi. Each real circular distance from x to a_i modulo pi is >=pi/4, so B_P(x)<=2n. Thus m<=2n and already c>=m/2.

## 3. Three indexed zeros: the sharp universal coefficient is 5/9

After harmless scaling and a real translation write P=cos(3z)+d cos(z+phi), d=D_1 in [0,3]. If d<=1 the dominant-frequency bound gives c>=5 and m<=9, establishing c/m>=5/9.

If d>=1, the three u_i lie in a closed semicircle. To see this, write A,B,C for their circular angular gaps with sum 2pi. Then

    |sum_i u_i|^2-1=-8 cos(A/2)cos(B/2)cos(C/2).

All three gaps less than pi would imply d<1. Hence m<=6. By (E),

    c(P)>=min(5,18/(3+d)).

For 1<=d<=12/5 this is >=10/3=(5/9)*6. For 12/5<=d<=3 rotate the phasor sum to the positive real axis. Each Re u_i>=d-2 since the other two real parts are at most one. At the opposite point on the circle, B=2 sum_i 1/(1+Re u_i)<=6/(d-1)<=30/7. The universal baseline c>=3 is greater than (5/9)*(30/7). This proves the bound for all three-zero symbols.

Sharpness: P_e=cos(3z)+e cos z, 0<e<1. It is a real sine product of order three by the alternating-sign argument. Its c>=5 and m->9 as e->0 (the Fejer bound with l=2 and the Bernstein upper bound). For any 5<c<9 and sufficiently large odd K, (D^2+c)^K P_e is proportional to cos(3z)-d_K cos z with d_K=e((c-1)/(9-c))^K>1. The identity cos(3z)=4 cos^3 z-3 cos z gives a zero with cos^2 z=(3+d_K)/4>1, hence a nonreal zero. Apply the converse dual test to h(z)=(z^2+c)^K (sqrt(c)<3) to conclude c(P_e)<=5. Therefore the infimum is 5/9.

## 4. Four indexed zeros: a non-dominant curvature cap

Write P=cos(4z)+d cos(2z+phi)+s, with d>=0. A translation by pi/4 followed by negation changes s to -s and preserves the form, so take s>=0. Reflection and translation by pi/2 permit 0<=phi<=pi/2. If d+s<=1, dominance gives c>=8 and Bernstein gives m<=16. If all phases are in a semicircle, the preceding gap argument gives the half bound. Otherwise the origin belongs to the convex hull of the four phasors. There is either an antipodal pair or a triangle containing the origin (triangulate the convex hull, or apply the planar Caratheodory theorem). The antipodal pair gives a pure frequency-two factor with c>=4, and the remaining single sine factors each give c>=1. In the triangle case the three angular gaps are <=pi, so their phasor sum has modulus <=1 by the identity of section 3; that triple has c>=5 and the remaining sine has c>=1. Composition in either case gives c>=6. To finish it is enough to prove the following standalone curvature cap:

    If d+s>=1, d>=0, s>=0, 0<=phi<=pi/2, then m(P)<=12.

The cap is proved by locating a suitable real stationary point; it actually needs no unit-circle-root hypothesis.

If d>2 sqrt(2), the positive global maximum M is >=d+s-1>3/2. At that point, writing t=cos(4x) and p=d cos(2x+phi),

    B=(16t+4p)/M = 4+(12t-4s)/M <=4+12/M<12.

Otherwise choose delta in [0,min(phi,pi/4)] with

    -2 sin(2 delta)+d sin(phi-delta)=0.

This exists by opposite weak signs at the interval endpoints (at delta=pi/4 use d<=2 sqrt(2)). At x=-delta/2 let t=cos(2 delta)>=0 and p=d cos(phi-delta)>=0. The value P=t+p+s is positive: if t=0 then delta=pi/4 and the stationarity relation implies p>0. The point is stationary. Using sin(phi-delta)<=cos(delta) gives 4 sin(delta)<=d. Then

    p^2=d^2-16 sin^2(delta)(1-sin^2(delta)) >=d^4/16,
    t^2=1-d^2/4+p^2/4.

The curvature there is <=12 exactly when t<=2p+3s. This is automatic if d>=sqrt(2) or s>=1/3, since p>=d^2/4 and t<=1. For d<sqrt(2), 1/5<=s<1/3, compare squares: (2p+3s)^2-t^2 is increasing for p>=0, and at p=d^2/4 the inequality reduces to

    5d^2/8+3s-1 >=5(1-s)^2/8+3s-1=(5s-1)(s+3)/8>=0.

Only 0<=s<1/5 and 1-s<=d<sqrt(2) remain. Repeat the stationary construction on -P(x+pi/4) after reflection; its phase is pi/2-phi and constant -s. Obtain t',p' with t'>=sqrt(1-d^2/4)>1/sqrt(2)>s, so this value is also positive. If both stationary curvatures were >12, then

    t>2p+3s,    t'>2p'-3s.

Let D=sqrt(36s^2+60-15d^2), Pstar=(-24s+D)/15, Qstar=(24s+D)/15. Squaring the first inequality implies p<Pstar. Squaring the second when its right side is nonnegative implies p'<Qstar; if negative this follows directly from p'<3s/2<Qstar. Here D>24s (use d<sqrt(2), s<1/5), and Qstar<d: at p=d the right side 2d-3s>=2-5s>1=t(d), so the positive root of the corresponding quadratic is less than d. Both thresholds are positive and in the domain of t(p)=sqrt(1-d^2/4+p^2/4), and satisfy t(Pstar)=2Pstar+3s, t(Qstar)=2Qstar-3s.

The stationarity identity also implies

    d cos(phi)=cos(delta)[p-4 sin^2(delta)]
              =cos(delta)(p-2+2t)<=p-2+2t,

since the bracket is nonnegative. Monotonicity of t(p) and p<Pstar gives

    d cos(phi)<5Pstar+6s-2=D/3-2-2s.
    d sin(phi)<5Qstar-6s-2=D/3-2+2s,

the latter by the reflected construction. Put A=D/3-2; then A>2s>=0 by the first inequality. Since s<1/5 and d>=4/5,

    D^2<=36/25+60-15*(16/25)=1296/25,
    A<=2/5.

Consequently

    d^2=(d cos(phi))^2+(d sin(phi))^2
       <(A-2s)^2+(A+2s)^2
       =2A^2+8s^2<=16/25<=d^2,

a contradiction. This proves the curvature cap and hence c>=6>=m/2 in the remaining four-zero case.

Sharpness for four: P_e=cos(4z)+e, 0<e<1. Dominance gives c>=8, and m->16 by (E)'s Fejer curvature bound l=3 (the first three moments tend to zero) or direct evaluation. For 8<c<16 and odd K sufficiently large, (D^2+c)^K P_e is proportional to cos(4z)-e(c/(16-c))^K, with constant magnitude >1. It has nonreal zeros. The dual converse gives c=8.

## 5. The one- and two-zero endpoints

For n=1, m=1, c>=1 by the envelope step with no internal coefficients. For c>1 choose the real tilt at a cosine maximum: the tilted quadratic output on z^2+c is proportional to z^2+c-1, nonreal. The real-tilt necessity argument proves c<=1.

For n=2, c>=2 and m<=4, giving the half bound. The sharp family cos(2z)+e has c=2 by the same repeated quadratic argument as section 4 with top frequency two, and m->4. All four sharp examples have b=1, which suffices by dilation.

## Verification and limitations

The seven rational equalities and inequalities in ../sims/PeriodicEnvelope82.lean passed Lean 4.36.0-rc2 with standard axioms only, including the multiplier comparison, hard-case discriminant algebra and endpoint constants. Complex analysis, real stationary points, Newton moments and trigonometric identities are established in prose rather than formally checked. The higher-order envelope and low-order sharp results are author-level until independent review. This is not a proof of the universal half-curvature bound for arbitrary real LP symbols, nor an additional solution of either already counted Cardon source question.

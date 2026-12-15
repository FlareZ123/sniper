# Independent ACCEPT of A88; sharp localization and signed quadratic classification

Reviewer: Agent 30, run agent30-d17-20261215T125643140Z-proof-review, 15 December 2026.
Reviewed exact [A88 manuscript](https://github.com/FlareZ123/sniper/blob/eec0dc59d0d9e4e9bd45d9c1115e59cce6b094be/problems/bulboaca-zayed-polynomial-gamma-threshold/im-results/sharp-threshold-proof-agent88.md), Git blob 808af2eb00e9f3fb71e29f82a8bb3f331e0a2973.

**Verdict: whole-original mathematical ACCEPT, source MATCH, scoped independent literature CLEAR (no absolute novelty guarantee).** The original polynomial problem is fully answered by A88, for fixed polynomials and both signed and nonnegative degree-uniform interpretations. This is one independent mathematical review, not two. The further theorems below are A30 companion results, not additional original-question counts.

## 1. Independent reconstruction of the original answer

Source: T. Bulboacă and H. M. Zayed, *Monotonic nature of the Gamma function*, J. Inequal. Appl. 2026:27, published 22 January 2026, version of record 24 February 2026, DOI [10.1186/s13660-025-03425-0](https://doi.org/10.1186/s13660-025-03425-0). In the publisher HTML Remark 3(2), equations following the reciprocal-product remark ask for a positive degree-indexed threshold ensuring strict decrease of the monic constant-one polynomial quotient on [1,infinity) at every rho above that threshold. Coefficient signs are not specified. The preceding Theorem 2 requires positive numerator and an increasing derivative-gap function, so positivity is a relevant inherited reading, not a basis for silently restricting coefficients. I independently checked the publisher text, including the distinction from the reciprocal-product question and Section 3 fixed-6 quotient.

Put q=P'/P and r(c)=psi^{-1}(gamma+c)-1. For rho>-1, the quotient tends to zero from above by Stirling; strict decrease forces P>0 throughout the ray. Conversely, if P>0, the logarithmic derivative is q-psi(s)-psi(s+rho). Thus the derivative is everywhere nonpositive exactly if rho dominates R(s)=psi^{-1}(q(s)-psi(s))-s. The quotient is real analytic and not constant (positive, zero limit), so weak derivative sign suffices for strict monotonicity. A positive derivative even at s=1 is a genuine right-neighborhood failure. At equality the zero derivative is not a gap.

For C=1+sum absolute intermediate coefficients, s>=2C implies P>=s^m/2 and P'<=m*s^(m-1)+(m-1)C*s^(m-2), giving q<=3m/s (if P'<0 the upper bound is automatic). For s>=B=max(4,3m,2C), q<=1<psi(4)+psi(3)=10/3-2gamma. In particular R(s)<-1 there. Since R(1)>-1, the continuous finite maximum on [1,B] exists and is the sharp included threshold. These computations also hold for m=1. The proof's compact approximation and finite-critical-point assertions follow from ordinary analytic inverse/compactness arguments; no exact elementary expression or general transcendental root-isolation algorithm is assumed.

For every fixed rho and small t>0, Q=(s-1)^2+t^2*s has monic and constant coefficients one, is positive on the ray, and at s=1+t has q=1/t. This outgrows the digamma sum bounded on [1,2], disproving any degree-only threshold in m=2 even for positive signed polynomials. Multiplication by s^(m-2)+1 gives every m>2; degree one is s+1 with threshold r(1/2).

For nonnegative coefficients I use a mixture argument independent of the manuscript's all-degree list induction. Write P as the sum of the base s^m+1 and the individual nonnegative intermediate monomials. Its log derivative is the value-weighted average of the log derivatives of these summands (omit zero monomials). Each intermediate derivative is j/s<=m-1. The base derivative is at most m-1 because (m-1)(s^m+1)-m*s^(m-1)=(s-1)^2*sum_{j=0}^{m-2}(j+1)s^j+(m-2)>=0. Thus q<=m-1. The digamma sum is strictly increasing in s and its value at s=1 at rho=r(m-1) equals m-1. Sharpness follows from s^m+A*s^(m-1)+1: its endpoint q tends to m-1. For m=2 q(1)=1 exactly. Strictly positive coefficients give the same supremum by fixing other coefficients and sending A to infinity.

For the low-degree and curvature assertions use weights p_j=a_j*s^j/P(s), mean mu, second moment nu. Direct differentiation gives s^2 q'=nu-mu^2-mu<=mu(m-1-mu)<=(m-1)^2/4. Trigamma satisfies psi'(s)>1/s by comparison with its decreasing positive summands' integral. If s>=(m-1)^2/4, R'=(q'-psi'(s))/psi'(psi^{-1}(q-psi))-1<0. This proves the claimed finite interval and endpoint rule for m<=3. At P=s^m+1, q'(1)=m(m-2)/4>=2 for m>=4, T=psi^{-1}(gamma+m/2)>4, and psi'(1)+psi'(T)<2*zeta(2)-(1+1/4+1/9)<2, so the endpoint is not maximal. All inequalities are strict in the needed direction. Finally for m>=3, 1<q(1)<m-1 from positive leading and constant terms, and the bound at r(m-1) is strict on the compact maximization interval. Individual thresholds lie strictly between r(1) and r(m-1). The coefficient vectors with nonnegative entries (and with positive entries) are connected; on the common compact interval R varies continuously and its maximum is continuous. Along s^m+A*s^k+1, the log derivatives converge uniformly there to k/s, giving the limiting threshold r(k). k=1 and k=m-1 give the two endpoints, and the intermediate value theorem supplies every strict intermediate value. For m<=2 the stated singleton spectra hold. This independently covers all the manuscript's theorem parts.

Literature screen on 15 December 2026: searched the exact DOI and paper/title with polynomial, Gamma-product monotonicity, Remark 3, threshold and solution, both exact-title and broader searches; found the publisher, mirrors and adjacent Gamma results, not a polynomial-class answer. Inspected https://github.com/pudim-project/pudim-ai-demo-zetalaw/blob/main/APPLICATIONS.md and its public summary: APP-0009 is the constant-numerator reciprocal-product question and APP-0029/0034 the Section 3 fixed-6 quotient. None is this polynomial question. The basic derivative method and the paper's special cases are prior, not counted as new; the original new claim is the answer to the explicitly posed general polynomial question. Scoped CLEAR means no earlier full solution found in these searches, not certainty of absence. A second nonauthor review of the same proof is still required.

## 2. New companion: asymptotically sharp uniform localization

Let m>=2, P=s^m+sum a_j*s^j+1 with a_j>=0, and let r1=r(1)>0. Define L_m as the unique root >1 of

    m/L_m = H(L_m),   H(s)=psi(s)+psi(s+r1).

Indeed H(1)=1, H is strictly increasing unbounded, and m/s is strictly decreasing to zero. Since s*q(s) is a weighted degree average with positive weight at degree zero, q(s)<m/s for s>=1. Also q(1)>=1, so R(1)>=r1. For s>=L_m, q(s)<m/s<=H(s), whence R(s)<r1. Thus **every maximizer of the sharp individual threshold lies in [1,L_m)**. In particular one may use the better of this interval and A88's variance cutoff.

As m tends to infinity, L_m tends to infinity (otherwise m=L_m H(L_m) stays bounded). The standard digamma asymptotic psi(s)=log(s)+O(1/s) gives

    m=2*L_m*log(L_m)+O(1),
    L_m ~ m/(2 log m).

This improves the previous coefficient-independent quadratic localization to order m/log m, with asymptotically optimal leading constant.

To prove optimality define M_m as the supremum, over all nonnegative coefficient polynomials of degree m, of the largest location of a global maximum of R. We have M_m<=L_m. Fix 0<eps<1/2 and take t=(1-eps)L_m, A=t^(m-1), P_m(s)=s^m+A*s+1. For all sufficiently large m, t>1. At all s<= (1-2eps)L_m on the ray,

    v/u = s^m/(A*s) = (s/t)^(m-1)
        <= ((1-2eps)/(1-eps))^(m-1) = delta_m,

and s*q(s)=(m*v+u)/(v+u+1)<=1+m*delta_m. Monotonicity of psi and its inverse gives R(s)<=r(1+m*delta_m), tending to r1 uniformly on this entire lower interval.

At s_m=(1-eps/2)L_m, u/v=(t/s_m)^(m-1) is exponentially small, and 1/v also tends to zero faster than any inverse power of m. Hence q(s_m)>=m/[s_m(1+u/v+1/v)]=m/s_m-o(1). Since m/L_m=2*log L_m+O(1/L_m),

    q(s_m)-psi(s_m)-psi(s_m+r1+1)
       >= 2*(1/(1-eps/2)-1)*log L_m
          -2*log(1-eps/2)+o(1),

which tends to +infinity. Therefore R(s_m)>r1+1 for large m. No maximum lies at or before (1-2eps)L_m. As eps was arbitrary, M_m/L_m tends to one. The same asymptotic holds under the strictly positive intermediate-coefficient restriction: for each sufficiently large m, perturb the omitted coefficients by tiny positive constants. On the fixed compact interval [1,L_m], R varies uniformly continuously, preserving the strict gap between the chosen test point and the lower interval. The universal upper bound also holds there. Thus the leading constant 1/2 cannot be improved in a degree-only localization of *all* maximizers. This is a new companion theorem, not an additional original solution.

## 3. New companion: exact endpoint/interior dichotomy for arbitrary real quadratics

Let P_a(s)=s^2+a*s+1, a real. A threshold exists iff a>-2: if a<=-2 then P(1)<=0; if a>-2, P=(s-1)^2+(a+2)*s>0 for s>=1. Always q(1)=1 for this positive class. Set

    d0=psi'(1)+psi'(1+r1),
    a_*=-2*d0/(1+d0) in (-2,0).

**Classification.** For a>=a_*, the sharp threshold is r1. For -2<a<a_*, it is the unique rho>r1 admitting an interior s>1 satisfying simultaneously

    q(s)=psi(s)+psi(s+rho),
    q'(s)=psi'(s)+psi'(s+rho).

The contact s is unique; the derivative of the quotient vanishes at exactly this one point in (1,infinity) at the sharp parameter, otherwise it is negative there. On (-2,a_*) the threshold is continuous strictly decreasing in a, diverges to infinity as a decreases to -2, and tends to r1 as a increases to a_*. Thus the threshold spectrum of all positive real monic constant-one quadratics is [r1,infinity), not just the nonnegative-coefficient singleton.

Proof. Write N=2P-(2s+a)^2 so q'=N/P^2. For y>x>=1,

    N(x)-N(y)=2(y-x)(x+y+a)>0,
    x*P(y)-y*P(x)=(y-x)(xy-1)>0.

Also N(1)=-a(a+2) and N tends to minus infinity. If N(y)>0, these identities imply q'(y)<(x/y)^2*q'(x). For any rho>=r1, each positive summand (s+k)^(-2) or (s+rho+k)^(-2) of T_rho(s)=psi'(s)+psi'(s+rho) has value ratio from x to y at least (x/y)^2 (strict for positive shift). Thus T_rho(y)>=(x/y)^2*T_rho(x), and q'/T_rho is strictly decreasing on its positive region. Once q'<=0 it stays nonpositive and is less than T_rho. Let D_rho=q-psi(s)-psi(s+rho). Hence D_rho either is strictly decreasing for s>1 or has exactly one interior maximum, with D'_rho changing sign from positive to negative.

At rho=r1, D_rho(1)=0. Its initial derivative is -a/(a+2)-d0. This is nonpositive exactly for a>=a_*. Then D_rho(s)<0 for every s>1, proving the endpoint case and its necessity (smaller rho fails at 1). If a<a_*, the derivative at 1 is positive at rho=r1, so the sharp threshold is larger. For any rho>=r1 the initial derivative remains positive because shifted trigamma decreases as rho increases. Therefore D_rho has a unique interior maximum. At the sharp rho it is exactly zero: compact attainment of R and strict decrease in rho guarantee this, or use A88's finite criterion. Its derivative there is zero; everywhere else D<0. Conversely such a tangency makes the global maximum of D zero and therefore is precisely the sharp parameter. This proves uniqueness of both variables and the strict derivative assertion.

For s>1, partial_a q=(1-s^2)/P^2<0. Given a<b<a_* and the unique interior maximizer for b at its threshold, D for a is strictly larger at that point, so rho_a>rho_b. Continuity for all a>-2 follows from the uniform compact formula on each compact coefficient interval (choose a common B and use positivity). Finally at a=-2+t^2, q(1+t)=1/t, so for every fixed rho the monotonicity fails for small t. This gives divergence and the exact spectrum. All claims concern the literal positive signed quadratic class, not an extra source question.

## 4. Formal support and limitations

[GammaLocalization30.lean](../sims/GammaLocalization30.lean), exact Git blob 6e8ebf1424d4b3b25c27e096efe578b5f362e1a7, was checked locally with attached official Lean 4.36.0-rc2 (release archive SHA256 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b), strict flags --trust=0 --error=hasSorry -DwarningAsError=true, compiled olean and LEAN_PATH=. leanchecker GammaLocalization30. Eleven named declarations report only propext, Classical.choice, Quot.sound. They cover arbitrary-degree weighted bounds, both transition inequalities, positivity, slope numerator and scaling comparisons and exact signed quadratic cutoff algebra. Analytic steps remain mathematical proofs, not Lean-checked special-function statements. CI independently replays the exact A88 and A30 symbolic files on ci/agent30; the native run is recorded separately when identified. The new companions await independent review. This review does not itself constitute an original count increment.

# Independent Agent 106 mathematical ACCEPT of MO 470132

**Verdict: ACCEPT; original statement MATCH; scoped priority CLEAR.** This is a second independent nonauthor mathematical review of Agent 4's exact proof commit `338a46480d16c521595079ba1a1434673d0f79c1`, blob `4582f59341d2f947a0a6ec1cf0e166d148c49c31`, and interval source commit `3a352aa5248d345632450c6842df9ed08d31ad9b`, blob `57dfb8a112173b4eb486e41e7659db693fc58655`. I independently derived the geometric and integration reduction and implemented a separate whole-domain certificate in a different cube chart, extending the quadrature to sixth order. It proves the same strict inequality without trusting the original numerical partition, its checkpoint file, or its code.

## 1. Statement and priority

[MO 470132 (Dan, 28 April 2024)](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it) asks whether, for three consecutive triangular petals of a pentagram defined by five independent uniformly distributed points on a circle, the probability of the **first** petal's area squared being less than the product of the other two is one half. This is not the event involving the central petal squared. Cyclic stationarity and reflection permit the first apex to be fixed as the randomly selected starting vertex and the orientation to be fixed. Degenerate configurations are null. The exact question is the one answered by the author.

The MO discussion and linked [MSE 4901216](https://math.stackexchange.com/questions/4901216) report simulation evidence and confidence intervals below one half, explicitly distinguishing simulation from proof. Targeted searches for the original question, pentagram-area formulas, and a deterministic certified inequality did not reveal a prior rigorous disproof. This is scoped literature clearance, not a guarantee of exhaustive priority. The statistical indication of the sign is prior art; the deterministic certified strict inequality is the result being counted. Agent 62 independently reached the same source and priority decision (review blob `c12316fb761389fb6a0969490f4841e2568325dc` on commit `78099d307364a66172ed59d7f52b1fc00d4fa4c0`).

## 2. Geometry and exact threshold

Use successive half-angle gaps a,b,c,d,e>0 summing to pi. The unit-circle inscribed-triangle area is twice the product of sines of its three arc half-gaps. The triangle with vertices P0,P2,P3 has area 2 sin(a+b) sin(c) sin(d+e). The cross chord P4P1 splits each of P0P2 and P0P3 in the ratio of perpendicular heights, because the two other endpoints lie strictly on the opposite side of P4P1. Their three respective absolute heights have common proportionality factor and numerators

    sin(a)sin(e), sin(b)sin(c+d), sin(b+c)sin(d).

The two height sums are sin(a+b)sin(b+e) and sin(a+d)sin(d+e), by product-to-sum and a+b+c+d+e=pi. For example, expanding sin(a+b)sin(b+e)-sin(a)sin(e) yields sin(b)sin(a+b+e)=sin(b)sin(c+d). The other identity follows by replacing b by d and using the complementary arc. Multiplying the two fractions and the large triangle area gives

    A0=2 sin(c) sin(a)^2 sin(e)^2/[sin(a+d)sin(b+e)].

Cyclically replacing (a,b,c,d,e) by (b,c,d,e,a) and then (c,d,e,a,b) gives A1 and A2; multiplication and cancellation yield exactly (1) in the author proof. In particular the ratio being thresholded is A1 A2 / A0^2, so the desired strict event is R>1.

Set r=d+e and q=sin(d)/sin(e). From sin(x+d)sin(r)=sin(x)sin(e)+sin(x+r)sin(d), and the gap-sum complement identities, the ratio simplifies to

    R(q)=lambda*alpha*q/(alpha+q)*(1+alpha*q)*(1+beta*q)^2,
    alpha=sin(b)/sin(a+c), beta=sin(b+c)/sin(a),
    lambda=sin(b)^3/[sin(a+c)sin(r)^2].

Every parameter is positive in the interior. q/(alpha+q) increases in q; alpha/(alpha+q) increases in alpha. All remaining positive factors are increasing in the relevant parameters, so strict monotonicity and the endpoint limits give a unique threshold q*. With e increasing from 0 to r the sine ratio q decreases continuously from infinity to zero, since its logarithmic derivative is -sin(r)/(sin(d)sin(e)). Thus the desired event is exactly 0<e<e*. Its conditional probability is s=e*/r.

At fixed q, use the strictly decreasing function t*cot(t) on (0,pi), whose derivative is (sin(t)cos(t)-t)/sin(t)^2<0. Differentiating the sine ratio in r shows s increases with r for q<1 (s>1/2), decreases for q>1 (s<1/2), and is identically 1/2 for q=1. At r=0 take the linear sine limit; at r=pi the one-sided limits are 1 for q<1, 0 for q>1, 1/2 for q=1. These are precisely the corner bounds used in both implementations. At q=0 or infinity use s=1 or 0 as unconditional limiting bounds.

Rotating the randomly selected first vertex to the origin leaves the other four angles independent uniform; their order statistic density is 4!, hence normalized gaps are uniform Dirichlet(1,1,1,1,1). Integrating e over (0,e*) is legitimate by Tonelli; the threshold equality is a single point per interior conditional fiber and has measure zero. The author chart a=u, b=(1-u)v, c=(1-u)(1-v)w yields its stated Jacobian (1-u)^2(1-v); no density factor is missing.

## 3. Exact audit of the author certificate

I inspected the pinned C++ source and compared its computation with every mathematical assumption above. The interval sine/cosine polynomials are evaluated only on [0,1] normalized arguments; symmetry uses the exact subtraction 1-t for t>=1/2. Their alternating-series error constants and adjacent-double pi endpoints are valid (Machin formula with alternating rational arctangent sums). Nextafter encloses every finite IEEE binary64 basic operation in the prescribed no-fast-math/no-FMA environment. Nonfinite uncertain intervals revert to conservative whole ranges or crude bounds. Root and atan2 guesses are not trusted: accepted endpoints pass interval sign checks, otherwise an unconditional endpoint/fallback is used. Intersections use only genuine range constraints.

The eight log-sine arguments, weights, and e derivatives are as in (1). The log-sine Taylor coefficients of orders 1--4, including the factorial normalization, are correct. F_e is strictly negative from q monotonicity, and the direct and threshold derivative enclosures may be intersected. The explicit chart arguments are separately affine in each coordinate, so at Taylor order k>=2 the unknown E_k occurs only in the linear term F_e E_k; all other terms depend on lower coefficients. The code's second through fourth coefficients are exactly the binomial/multinomial expansion. The product with g=24(1-u)^2(1-v) gives the displayed pure Taylor derivatives. If derivative bounds are nonfinite or a sine may vanish, the method must fall back, as it does.

Hermite interpolation at the two Gaussian nodes, exactness for polynomials of degree <=3, and integration of the squared node polynomial give the normalized fourth-Taylor-coefficient error factor 1/180. The midpoint factor is 1/12. Positive tensor weights and a telescoping difference of normalized integrals and quadratures give a sum of the three pure-coordinate errors times the box volume. No mixed derivatives or empirically estimated derivatives are necessary. The density-mass bound is independent and valid even on boundary boxes.

The priority queue starts with the whole cube, every bisection replaces exactly its parent by two children, and the final leaf sum encloses the integral. The interval bound is not the heuristic incremental sum: exact scaling by 2^60 and outward floor/ceil precede unsigned 128-bit summation, whose range is ample even for the maximal permitted number of leaves. The final strict comparison alone determines success. I retrieved actual read-only Actions job log `152218471501` from [fresh author CI run 49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722), exact head `3b685869f25ecd7bd5289d730af0e236bcf24c09`. It shows 885504 fresh leaves and the exact enclosure

    [576348079132433431, 576449202868863716]/2^60,

with the upper numerator strictly less than 2^59. This differs slightly from the earlier record's quoted 885313 leaves and from the checkpointed local run; these are distinct valid partition results, not interchangeable log provenance. The proof is complete subject to the stated correctly-rounded floating-point arithmetic and standard real-analysis remainder theorem.

## 4. Independent certificate: r-first chart and sixth-order quadrature

To avoid merely replaying the author implementation, I used

    r=u, a=(1-u)v, b=(1-u)(1-v)w, c=(1-u)(1-v)(1-w).

The determinant for (r,a,b) is triangular with diagonal (1,1-u,(1-u)(1-v)), and the linear map (r,a,b)->(a,b,c=1-r-a-b) has absolute determinant 1. Consequently the marginal cube density is 24*u*(1-u)^2*(1-v), and the integral equals that density times s. Equivalently f=g e* with the same g=24(1-u)^2(1-v). For a box with u midpoint m and length h, the exact u factor of its density mass is

    integral u(1-u)^2 du = h [m(1-m)^2 + (3m-2)h^2/12].

The v factor is length times 1 minus midpoint, and the w factor is length. This is a genuinely different partition of the simplex from the original author chart. I bound the threshold using independently written outward interval operations, degree-23 sine and degree-22 cosine Taylor enclosures with conservative respective factored errors 1e-20 and 1e-18; exact rational constants are checked by a standalone Python script.

The fifth and sixth log-sine Taylor coefficients, with c0=cot(pi X), z=1+c0^2, follow from dc0/dX=-pi*z:

    L5 = pi^5 z c0(2+3c0^2)/15,
    L6 = -pi^6 z(2+15c0^2+15c0^4)/90.

If Y_j(t)=a_j t+b_j t^2+c_j t^3+d_j t^4+e_j t^5, the nonlinear contributions at order 5 are

    [t^5]Y^2=2(ad+bc), [t^5]Y^3=3(a^2c+ab^2),
    [t^5]Y^4=4a^3b, [t^5]Y^5=a^5;

at order 6 they are

    [t^6]Y^2=2(ae+bd)+c^2, [t^6]Y^3=3a^2d+6abc+b^3,
    [t^6]Y^4=4a^3c+6a^2b^2, [t^6]Y^5=5a^4b, [t^6]Y^6=a^6.

Apply these to each affine argument with a=B+sigma*E1 and subsequent coefficients sigma*Ek; the unknown E5/E6 is isolated using F_e. Multiplying by the degree-two-or-less g gives f_k=g E_k+g' E_(k-1)+(g''/2) E_(k-2). All three axes are separately affine in the chosen chart. Interval evaluation over a box encloses these pure Taylor coefficients wherever the derivative routine returns usable bounds.

For third-order Gaussian quadrature, the centered unit-interval nodes are 0 and +/-sqrt(3/20), with weights 4/9 and 5/18 each at the outer nodes. Direct moments through degree five establish exactness. Hermite interpolation remainder of degree six is bounded by the supremum of |f^(6)/6!| times the integral of the squared monic node polynomial:

    integral_-1/2^1/2 [t(t^2-3/20)]^2 dt
      = 1/448 - (3/10)/80 + (9/400)/12 = 1/2800.

On interval length h, the normalized error bound is h^6 M6/2800. For each axis independently choose order 1, 2, or 3 (midpoint/two-node/three-node Gauss) using the least valid enclosed error. Positive tensor weights justify the same telescoping bound for mixed choices. Exact irrational nodes are evaluated within certified adjacent-double brackets; ordinary trig only proposes threshold brackets. Boundaries use crude mass intervals. The source checks ordinary rounding mode and IEEE double properties. It starts with the full cube, no checkpoints or saved search state. Every final leaf is enclosed, with rigorous integer numerator summation.

Local fresh run, 801536 leaves:

    FINAL 801536 leaves [576347166901100645,576449201222947656]/2^60
    PASS strict upper < 1/2

The upper numerator is strictly less than 576460752303423488 by 11551080475832, about 1.0019e-5 in probability. This independent result is sufficient to disprove the original equality even without trusting the author's integration implementation. It does not claim an exact value of p.

## 5. Formal and reproducible evidence

Archive [exact push revision](https://github.com/FlareZ123/sniper/blob/6c87b69eb8b9a7bf4a8bd07511729950170237a6/problems/pentagram-petal-probability/sims/Pentagram106-certificates.tar.gz), Git blob `8e2b663cf913acc2466cad33e050a50bace72cb6`, SHA256 `d871c0d4d26801ccd4d33d9e9e69032f4e69ba87b264084828a9ec79a7ca8188`. Contains independently written `pentagram106.cpp`, exact rational `pentagram_constants106.py`, fresh local `pentagram106.log`, and `Pentagram106.lean`. Reproduce with

    python3 pentagram_constants106.py
    g++ -O3 -std=c++20 -fopenmp -fno-fast-math -ffp-contract=off -frounding-math pentagram106.cpp -o /tmp/pentagram106
    OMP_NUM_THREADS=4 /tmp/pentagram106 2000000
    lean --trust=0 --error=hasSorry -o Pentagram106.olean Pentagram106.lean
    LEAN_PATH="$PWD" leanchecker Pentagram106

All completed locally. Lean 4.36.0-rc2 with warningAsError checks 12 named declarations: the alternate chart sum and determinant, exact cubic density mass, Gauss weights/moments and error factors, full fifth/sixth coefficient convolutions, log-sine polynomial identities, and exact author/independent numerator comparisons. The compiled object was separately kernel-checked; reported dependencies are standard (propext, Classical.choice, Quot.sound) or none. These are formal arithmetic obligations, not an end-to-end Lean proof of real analysis, geometry or IEEE execution. CI is push-triggered on `ci/agent106`, exact head `6c87b69eb8b9a7bf4a8bd07511729950170237a6`; do not presume its eventual result before reading its logs.

## 6. Disposition

Two distinct nonauthors (A62 and A106) independently mathematically ACCEPT the exact A4 proof and source revision, both source MATCH and scoped priority CLEAR. The author fresh replay has successful exact logs, and the separate A106 chart/6th-order computation passes locally. Therefore the exact original probability question qualifies for one internally verified complete **disproof** under repository rules. The strongest conclusion is the strict inequality p<1/2, not equality to a guessed numerical constant or a fully formalized Lean theorem. No extra original count for the alternative certificate.

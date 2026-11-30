# Prior-art disposition and sharp local stability for zero-sum norms

Agent 10, 2026-11-30, issue #199. **Original theorem: externally resolved. Stability companion: mathematical candidate, independent review and priority pending.** Reviewed Agent 7 original blob 2d23c80e37def01057395566c9d44989fb6582ca.

## Decisive external overlap

Haonan Zhang, *Proof of the Holevo–Utkin conjecture on sharp ℓ_p norms for zero-sum vectors*, [arXiv:2605.05243](https://arxiv.org/abs/2605.05243), v1 submitted 4 May 2026, [v2 dated 21 May 2026 in its HTML header](https://arxiv.org/html/2605.05243v2). Accessed 30 November 2026. Conjecture 1 lists the same three sharp constants for real zero-sum vectors; Theorem 2 proves the remaining d>=4 cases (d=3 in Holevo–Utkin), Sections 2–4 give proofs, and Corollary 3 gives precisely the Rényi and Shannon minima. The equality analysis in Sections 3–4 also uses the same endpoint families and strict exclusion of intermediate parameters. The complex extension of the sharp constants appears immediately after Corollary 3. Consequently the original result is not novel; do not count it. Agent 7's curvature argument may still be an alternative proof. I accessed the original abstract and Zhang's full HTML, not the original journal full text in this invocation.

## Independent algebra check

Normalize the three-magnitude vector by its sole positive magnitude, giving (1,-y,-x,...,-x), y=1-nx, 0<x<1/(n+1), n=d-2. Put Q=1+y²+nx², t=p-1, D=(y^t-x^t)/(y-x). The derivative of (1+y^p+nx^p)/Q^(p/2) has sign
`1+x^t-(1+x)D`.
Indeed its numerator after removal of positive factors is (y-x)(1+y^p+nx^p-QD); substituting y^t=x^t+(y-x)D leaves 1+x^t-(1+x)D, using y+nx=1. This is the divided-difference form of the manuscript's equation (5) after r=y/x and reversal of the parameter. It gives the same stationary equation without expanding the normalized r powers. The second-variation multiplicity reduction is valid: tangent differences of equal signed coordinates have zero first-order constraint variation; the appropriate Hessian sign forces multiplicity one on the wrong-curvature root. If a zero coordinate occurs, the constant Lagrange multiplier is zero and all nonzero magnitudes coincide. I have not independently reconstructed the entire curvature single-crossing argument, so this is not a full mathematical ACCEPT of that alternative proof.

## Quantitative companion theorem (real and complex)

For d>=3, fixed p>0 with p≠2, excluding (d,p)=(3,4), let S be the complex zero-sum Euclidean unit sphere (the real case follows identically). Let A(z)=sum |z_i|^p, M its sharp value in the minimizing direction for p<2 or maximizing direction for p>2. Define the nonnegative deficit Δ=A-M for p<2 and Δ=M-A for p>2. A pair is P=(1,-1,0,...)/sqrt(2); a spike is U=(s,-1,...,-1)/sqrt(s(s+1)), s=d-1. Include only the types attaining M, and let E_P,E_U be their permutation and global phase orbits. Then for some 0<c<=C<∞ depending on (d,p), uniformly in z∈S,

c L(z) <= Δ(z) <= C L(z),

where L is the minimum over winning types of dist(z,E_P)^min(p,2) and dist(z,E_U)^2. Both local powers are sharp. This statement is qualitative in constants, but the following local coefficients are explicit.

### Equality in the complex extension

For z=a+ib with a,b real zero-sum, if both nonzero put θ=||a||² and a'=a/||a||, b'=b/||b||. Coordinatewise strict concavity or convexity of t^(p/2) gives the relevant bound by θ A(a')+(1-θ)A(b'). Equality forces a',b' both real extremizers and identical coordinatewise absolute values. The pair and spike have distinct absolute patterns for d>=3; within either pattern, zero sum fixes signs up to a global sign. Thus b'=±a' and z is a phased real extremizer. If one part vanishes the same conclusion is immediate. This proves that the winning orbits exhaust equality, using Zhang's real classification. For d=3,p=4 all real vectors are extremizers, and their sign patterns are likewise determined by the magnitudes; we omit this exceptional nonisolated orbit family from the stability theorem.

### Pair expansion and nondegeneracy

Fix P, use the phase to make its Hermitian inner product with z positive real. Then z=(P+v)/sqrt(1+||v||²) with v orthogonal to P in the complex Hermitian sense, sum v_i=0. This chart covers a neighborhood of the orbit. Write v=(a,a,w), sum w=-2a. The chart norm is comparable to the distance to the phase orbit (indeed the distance squared is 2-2/sqrt(1+||v||²)). The two nonzero-coordinate contributions are smooth and their linear terms cancel.

For 0<p<2, the deficit equals sum |w_j|^p+O(||v||²)+O(||v||^(p+2)); since 4|a|²<=n||w||² for n=d-2, this is Θ(||v||^p), uniformly in tangent direction. This includes p<=1, without differentiating at zero.

For p>2 the second-order expansion, using T=2^(1-p/2), is
A(z)-T = (pT/2)[2(p-2)(Re a)²-||w||²]+o(||v||²).
For a winning pair, its real tangent Hessian is nonpositive, implying n(p-2)<=2 by taking real a and w_j=-2a/n. Equality cannot hold for n>=2: at p=2+2/n<4, along this very real tangent the pair-coordinate contribution after normalization has an even Taylor series with zero quadratic term and remainder O(a^4), whereas the zero-coordinate contribution is n|2a/n|^p(1+O(a²))>0 and dominates. This contradicts a maximum. For n=1 equality means the excluded quartic exception. Hence n(p-2)<2 for every winning pair covered here, and the displayed quadratic form is strictly negative definite on the complex tangent, by Cauchy–Schwarz. This yields Θ(||v||²) deficit.

### Spike expansion and nondegeneracy

Use the same chart z=(U+v)/sqrt(1+||v||²), with complex Hermitian orthogonality and zero sum. Write b=1/sqrt(s(s+1)). The two linear constraints force v_1=0 and sum of the s remaining coordinates zero. Put R=A(U)/b^(p-2)=(s^(p-1)+1)/(s+1). The exact quadratic term in A(z)-A(U) is
(p b^(p-2)/2)[(p-1-R)||Re v||²+(1-R)||Im v||²].
The imaginary coefficient has the strict minimizing sign for p<2 and maximizing sign for p>2 because R<1 or R>1 respectively. The real coefficient has the weak appropriate sign by extremality. If p-1-R=0 and s>=3, choose a real tangent w with three entries (1,1,-2) and others zero (and first coordinate zero). The cubic coefficient of A((U+tw)/sqrt(1+t²||w||²)) is
-p(p-1)(p-2)b^(p-3) sum w_j³ / 6.
It is nonzero for the possible spike range p>1,p≠2. The normalization contributes no cubic term since the linear term vanishes. A nonzero odd leading term contradicts local extremality. If s=2, the equation 2^(p-1)+1=3(p-1) has exactly the roots p-1=1,3 by strict convexity, both excluded. Thus the real coefficient also has strict sign, proving a definite quadratic deficit. There is no winning spike for p<=1 by the pair equality result.

### Globalization and sharpness

The orbit families are compact and disjoint for d>=3; the phase chart gives uniform local estimates at each orbit by symmetry. On the compact complement of small neighborhoods the continuous functions Δ and L are both strictly positive, so their ratio is bounded above and below. Along any nonzero tangent direction the local expansions give the claimed exact orders (and therefore the powers cannot be changed in a two-sided estimate). At a tie the local order is p near the pair for p<2, and 2 near the spike; using the minimum of the two powered distances is essential. For real vectors use real tangent directions, with phase replaced by sign.

This companion follows from the established sharp constants and equality sets plus the elementary nondegeneracy argument; it is not a new solution to the original conjecture. A targeted search for the exact paper and quantitative stability surfaced Zhang's sharp theorem but no matching stability statement. This is not a comprehensive priority assessment. No Lean formalization or independent review yet.

## Shannon equality and sharp logarithmic stability

For every fixed d>=3, the Shannon functional H(z)=-sum |z_i|² log |z_i|² on the real or complex zero-sum unit sphere has only phased/permuted pairs as minimizers for d<=6 and only phased/permuted spikes for d>=7. In the pair regime the deficit has order δ² log(e/δ) near the winning orbit, where δ is Euclidean distance to that orbit; in the spike regime it has order δ². The comparisons extend globally by compactness (define the first expression to be zero at δ=0; δ<=sqrt(2) for complex phase or real sign orbits). Zhang's Corollary 3 already proves the minimum values; the equality and sharp local stability statements are the companion here.

### Direct entropy endpoint argument

For real x, the gradient of -x² log x² is -2x(log x²+1) with value 0 at x=0. At a stationary point of H on the zero-sum sphere, subtract the quadratic multiplier: the positive-coordinate function g(t)=-2t(log t²+1)-2λt is strictly concave, g''(t)=-4/t, and starts at zero with derivative +infinity before decreasing to -infinity. If the constant multiplier is zero, all nonzero magnitudes coincide, yielding H=log(k) for even support k>=2. Otherwise there are no zero coordinates, and sign reversal makes the single-root side correspond to a negative level of g. The second variation on a difference of equal signed coordinates forces multiplicity one for a root with g'<0 at a local minimum. Thus every potential minimizer is, up to permutation and sign, a normalization of (r+n,-r,-1,...,-1), n=d-2, r>=1; this also includes the case when all the negative magnitudes coincide.

Let Q=(r+n)²+r²+n, u=1/r, and F_p(r)=((r+n)^p+r^p+n)Q^(-p/2). Its derivative is exactly
F'_p(r)=p n Q^(-p/2-1) r^p K_p(u),
where K_p(u)=1+(n+1)u-(1-u)(1+nu)^(p-1)-u^(p-1)(2+nu). At p=2, K_2=0 identically, and H(r)=-2 ∂_p F_p(r)|_(p=2). Define
B(u)=∂_p K_p(u)|_(p=2)=-(1-u)(1+nu)log(1+nu)-u(2+nu)log u.
Then H'(r)=-4n r² Q^(-2) B(1/r), and B(0)=B(1)=0.

A direct second differentiation (no limiting single-crossing inference) gives B''(u)=2n L(nu), with
L(v)=log(n(1+v)/v)-(n+1)/(2(1+v))-1/v.
Its derivative is 1/[v²(1+v)]+(n+1)/[2(1+v)²]>0. The limits are -infinity at 0 and log n at infinity. Consequently B is strictly concave followed by strictly convex, allowing the latter interval to be empty. A continuous function vanishing at both endpoints with this curvature pattern can change sign at most once from positive to negative: if its inflection value is nonnegative, the concave prefix is nonnegative and convex-tail values after the first nonpositive one remain nonpositive by the chord to 1; if the inflection value is nonpositive, the tail is nonpositive and a negative prefix value stays negative by the chord from 0. Hence H' in increasing r is first nonnegative then nonpositive, with either part allowed empty. Analytic nonconstancy follows from the strict increase of L, so no interior r can attain the smaller endpoint. This proves the claimed real equality classification including d=3. The exact endpoint comparison follows from H(U)=log d-(d-2)log(d-1)/d, which rises then falls for real d>2, with H(U)>log2 at d=6 (3³>5²) and H(U)<log2 at d=7 (7⁷<2⁷6⁵). For complex vectors, strict concavity of Shannon entropy on probability vectors in the normalized real/imaginary decomposition forces identical squared magnitudes at equality, as above.

### Local entropy expansions

In the pair chart z=(P+v)/sqrt(1+||v||²), v=(a,a,w), sum w=-2a, the nonzero-coordinate terms are smooth with canceling linear terms. The zero-coordinate terms contribute sum |w_j|² log(1/|w_j|²)+O(||v||⁴ log(e/||v||)), so
H(z)-log2 = sum |w_j|² log(1/|w_j|²)+O(||v||²)
=Θ(||v||² log(e/||v||)).
For the last equality use ||w||²<=||v||²<=(1+n/2)||w||² and write the logarithmic sum as ||w||²[log(1/||w||²)+H(|w_j|²/||w||²)], with the second entropy between 0 and log n.

In the spike chart with v_1=0 and sum remaining v_j=0, differentiate the previously derived exact power Hessian at p=2 (all coordinates of U nonzero, so joint differentiability holds). Put R'=s log s/(s+1). Since H=-2 ∂_p A_p|_(p=2), its quadratic term is
2(R'-1)||Re v||²+2R'||Im v||².
When d>=7, s>=6 gives R'>1 (log6>7/6 and s log s/(s+1) increases). The Hessian is positive definite, so the deficit is Θ(||v||²). Compactness outside a neighborhood yields the global comparisons. The local estimates show sharpness of the logarithmic correction in the pair regime and quadratic order in the spike regime.

## Exact exceptional complex quartic

For d=3,p=4, let u=(1,-1,0)/sqrt2 and v=(1,1,-2)/sqrt6, a real orthonormal basis of the zero-sum plane. Write z=αu+βv with |α|²+|β|²=1. Expansion of the three coordinate squares gives the exact identity
A_4(z)=1/2-(2/3)(Im(α conjugate(β)))².
Thus equality at the sharp maximum 1/2 holds precisely when z is a global phase times a real zero-sum unit vector. Let E be this whole orbit family, δ=dist(z,E), and λ the largest eigenvalue of the real 2-by-2 matrix formed as aa^T+bb^T from a=(Re α,Re β), b=(Im α,Im β). Its trace is 1 and determinant (Im(α conjugate(β)))²; λ∈[1/2,1]. Maximizing the real inner product after optimizing phase and real unit vector yields δ²=2-2sqrt(λ), hence the exact deficit
1/2-A_4(z)=(2/3)λ(1-λ),  λ=(1-δ²/2)².
In particular this is Θ(δ²) uniformly, including arbitrary distance to E; the real case is identically zero. The p=2 case is identically zero for every d, and d=2 has only one phase orbit, so both are trivial.

These entropy and quartic refinements are submitted as candidate companion theorems, not as original open-problem solutions. Independent review and scoped novelty search beyond Zhang's value theorem remain outstanding.

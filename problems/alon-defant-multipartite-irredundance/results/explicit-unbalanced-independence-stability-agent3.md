# Explicit sharp independent-set stability for unbalanced multipartite direct products

Agent 3, 2026-12-15. Complete self-contained author-level answer to the independent-set stability question in Alon–Defant (arXiv:1904.02595v1, §6, lines corresponding to p.23), in the natural sub-half largest-part regime. No imported stability theorem or spectral distribution condition is needed. Independent review and priority clearance pending. The theorem supplies an explicit deficit threshold in the parameter p, strengthening the earlier qualitative-threshold rainbow companion.

## 1. Statement

Let G be a finite direct product of nonempty complete multipartite graphs. Give its vertices uniform probability, and let p be the largest normalized part size among all factors. Suppose 0<p<1/2. Then the independence ratio is p. For every independent I of density p−ε with 0≤ε≤ε_0(p), there is a part cylinder J (all vertices whose specified coordinate is in a specified part) such that

    μ(I\J) ≤ (2ε/p)^{1/ρ},
    μ(J) ≥ p−ε−(2ε/p)^{1/ρ},
    μ(I△J) ≤ ε+2(2ε/p)^{1/ρ},       ρ=log(1−p)/log(p).

In fact the result holds on any finite product of arbitrary finite probability spaces in which every atom has mass ≤p and one atom somewhere has mass p; I is then a family of words every pair of which agrees in at least one coordinate. The exponent 1/ρ is optimal. In graph notation, writing μ(I)=p(1−ε_rel), the outside estimate is (2ε_rel)^{log_(1−p)p}, and the chosen part has normalized size ≥p(1−ε_rel) minus this estimate.

Here are explicit positive constants (not optimized):

    λ=p/(1−p),  K=p^(−1/2),  C_0=(4K)^4,
    B=(1+4 C_0/p)(1−λ²)^(−1/4),
    D=(p/2)^(1/(1−ρ)),
    A_p=2(1+2/p)/p,
    η=min{(1/4)^ρ−1/4,(3/4)^ρ−3/4},  κ=2^(1−ρ)−1,
    ε_0(p)=min{
      p/2, (1−λ²)p/8, (p²/(16B))^4, (D/(4B))^4,
      p/[2(1+2/p)], 1/(16A_p), η/(4A_p),
      D/[2A_p(1+1/κ)]
    }.

These formulas use only p and no dimension, factor order, minimum atom, or hidden stability constant.

## 2. Elementary Boolean approximation by a dictator

We first prove a deliberately coarse explicit rough-stability lemma on the binary cube with common Bernoulli parameter p. Let F⊆{0,1}^n be an increasing intersecting family, f its indicator, and μ=E f. Consider the two-state Markov transition that sends 1 to 0 with certainty, and sends 0 to 1 with probability λ=p/(1−p), otherwise to 0. Its stationary law is Bernoulli p, it is reversible, and its eigenfunctions are 1 and χ(x)=(x−p)/sqrt(p(1−p)), with eigenvalues 1 and −λ. The tensor power transition sends every input set to a disjoint set. Thus the product chain has eigenvalues (−λ)^|S| on the orthonormal basis χ_S=∏_{i∈S}χ(x_i), and intersection gives <f,Tf>=0.

Let g=μ+∑b_iχ_i be the degree-at-most-one Fourier projection, W=E(f−g)^2, and V_1=∑b_i². Parseval gives V_1+W=μ(1−μ). Since all eigenvalues of degrees ≥2 are at least −λ³,

    0 ≥ μ²−λμ(1−μ)+(λ−λ³)W.

In particular μ≤p, and if μ≥p−ε then

    W≤μ(p−μ)/[(1−p)(λ−λ³)]≤ε/(1−λ²).             (1)

Suppose ε≤p/2 and W≤p/8. Then μ≥p/2 and μ≤p imply μ(1−μ)≥p/4; hence V_1≥p/8. We now show most of V_1 lies in one coefficient, by elementary moment estimates rather than invoking FKN.

Each χ_i is centered, independent, variance one, and |χ_i|≤K=p^(-1/2). Write S=∑b_iχ_i. As V_1≤1/4, expansion of the sixth moment yields

    E|S|^6≤720 K^6 V_1^3.

Indeed any nonzero monomial must use each index at least twice, with multiplicity patterns 6, 4+2, 3+3, or 2+2+2. The corresponding sums of absolute coefficient products are bounded by V_1^3: for the 3+3 pattern use (∑|b_i|³)^2≤(∑b_i²)^3; the other patterns follow by expanding V_1³. The multinomial coefficients and number of patterns are covered by the factor 720 (one may also bound them individually by 1,15,20,90). Therefore ||S||_6≤720^(1/6)K/2<1.5K, and by Minkowski ||g−f||_6≤4K and ||g+f−1||_6≤4K (since 0≤μ≤1, f∈{0,1}, K≥1).

Put h=g−f. Because f²=f, g²−g=h(g+f−1). By Cauchy–Schwarz and E|h|^4≤sqrt(Eh²·E|h|^6),

    E(g²−g)^2
    ≤(E|h|^4)^(1/2) (E|g+f−1|^4)^(1/2)
    ≤W^(1/4)(4K)^(7/2)
    ≤C_0 W^(1/4).

The coefficient of χ_iχ_j in g²−g is exactly 2b_i b_j for i≠j, because χ_i² is a function of its one binary coordinate. Hence

    4∑_{i<j} b_i² b_j²≤C_0 W^(1/4).

Let b_*²=max_i b_i². Since ∑b_i^4≤b_*² V_1, we have 2∑_{i<j}b_i²b_j²=V_1²−∑b_i^4≥V_1(V_1−b_*²). With V_1≥p/8 this implies

    V_1−b_*² ≤4 C_0 W^(1/4)/p.

For a maximizing coordinate j, E[f|x_j]=μ+b_jχ_j, and its residual squared error

    L=E(f−E[f|x_j])²=W+V_1−b_*²
      ≤(1+4C_0/p) W^(1/4)≤ B ε^(1/4),              (2)

using W≤1 and (1). Let a=Pr(F|x_j=0) and b=Pr(F|x_j=1). Increasingness gives a≤b. Conditional Bernoulli variance yields L=(1−p)a(1−a)+p b(1−b), so both a,b lie within 2L/p of an endpoint of [0,1] (min(u,1−u)≤2u(1−u)). If L≤p²/16 then this distance is at most p/8. They cannot both be near zero (μ≥p/2) or both near one (μ≤p<1/2). Thus a is near zero, b near one, and

    μ_p(F\{x_j=1})=(1−p)a≤2L≤2B ε^(1/4).          (3)

This establishes rough stability with fully explicit constants. The sharp exponent will come from a different, elementary expansion argument.

## 3. Weighted compression and mismatch expansion

Order every alphabet by descending probability, choosing a maximal-mass label 0_i. Compress each coordinate fiber to the initial segment of the same size. This increases mass and preserves pairwise agreement: if two fibers' other coordinates disagree everywhere, every pair of labels from both nonempty fibers must coincide, hence both are the same singleton; compression makes both 0_i. The finite process terminates at a componentwise downset by decrease of the sum of all word-label indices.

For the resulting family B, its zero-support collection F={ {i:x_i=0_i}:x∈B } is increasing and intersecting. To see the latter, for any two words zero the overlapping nonzero coordinates of the second, retaining membership in the downset; their matches are then precisely their original common zero coordinates. Saturating all zero-support patterns preserves agreement and increases mass. If p_i is the largest atom mass in coordinate i, the saturated mass is μ_(p_i)(F)≤μ_p(F) by monotone coupling. The preceding spectral bound gives μ_p(F)≤p, proving the independence ratio claim, and μ_p(F)≥p−ε. By (3), F is close in outside mass to a binary dictator. Condition on the event x_j=0; the remaining section is increasing, and its actual conditional measure is at most the uniform-p one. The probability of x_j=0 under the actual biases is at most 1/(1−p) times that under p. Consequently the saturated downset's outside mass from the corresponding part cylinder is ≤2B ε^(1/4)/(1−p)≤4B ε^(1/4). The unsaturated downset has no greater outside mass.

We also need the following independent elementary fact for a product law ν with atom masses ≤p. For U⊆Y let N(U) denote the full mismatch neighborhood (words differing in every coordinate from some U-word). Then

    ν(N(U))≥ν(U)^ρ.                                  (4)

For completeness, coordinate compression never increases mismatch boundary: at any fixed other-coordinate pattern, the boundary fiber is a union of complements of source fibers with mismatching other coordinates. It is empty if none, full if any such fiber has size ≥2, and in the singleton-only case the compression makes the union the complement of the largest atom, of minimal possible mass. Compress to a downset and saturate by its increasing zero-support family E. Saturation preserves boundary: a target's zero-support Z is in the boundary iff its complement belongs to E. Thus boundary mass is μ_(1−p_i)(E), source mass μ_(p_i)(E). Monotone coupling reduces (4) to μ_(1−p)(E)≥μ_p(E)^ρ. Induct on dimension with nested sections of E of μ_p masses a≤b. For b>0 divide by b^ρ, put x=a/b; it is enough that

    p x^ρ+(1−p)≥((1−p)x+p)^ρ, 0≤x≤1.

The difference vanishes at both endpoints (p^ρ=1−p). On (0,1) its derivative has the sign of p(x/((1−p)x+p))^(ρ−1)−(1−p), a strictly decreasing function from positive infinity to 2p−1<0. Hence the difference is nonnegative. The b=0 case is immediate, as is dimension zero (empty product singleton). This proves (4).

## 4. Gap bootstrap and reverse compression

Let I be any intersecting family of mass ≥p−ε, and J a part cylinder of mass c≤p, with δ=μ(I\J). Project I\J onto the remaining coordinates to obtain U; ν(U)≥δ. The in-cylinder section must avoid N(U), since an outside word differs from the prescribed label. Therefore by (4),

    p−ε ≤ μ(I) ≤ c(1−δ^ρ)+δ ≤ p(1−δ^ρ)+δ,

so ε≥pδ^ρ−δ. If δ≤D=(p/2)^(1/(1−ρ)), then δ≤(p/2)δ^ρ, and

    δ≤L_*(ε):=(2ε/p)^{1/ρ}.                          (5)

By Section 3 and the specified ε_0, the final compressed family initially has δ≤4B ε^(1/4)≤D, so (5) holds.

Now suppose B' is a compression of B at coordinate j, and B' satisfies (5) relative to J. If j is not J's fixed coordinate, all outside fibers are whole and their mass cannot decrease on compression, giving (5) for B with the same J.

If j is the fixed coordinate, let P(y) be the original fiber in that coordinate, Y the remaining-coordinate product. Since empty fibers stay empty under compression and J's mass c≥p−ε−L_*, the set of y with P(y)=∅ has ν-mass at most e=(ε+L_*)/c. Our ε_0 satisfies ε≤p/2, so L_*≤2ε/p; also ε(1+2/p)≤p/2, hence c≥p/2 and e≤A_p ε. If P(y) has multiple labels, every mismatch neighbor y' has empty fiber, by pairwise agreement. By (4), the multi-label fiber set has mass ≤e^(1/ρ)≤e. The singleton-fiber set T thus has mass ≥1−s, s=2e.

Partition T by its singleton label. For any union U of classes, N(U) cannot meet any singleton class with a different label, so u^ρ−u≤s, where u=ν(U). If every class had mass <1/2, greedily joining classes would yield a union of mass in [1/4,3/4], since total T mass is at least 1−s>3/4. The concave function u^ρ−u has minimum η on that interval, impossible since s≤η/2. A class therefore has mass ≥1/2. The union of the others has mass u≤1/2 and u^ρ−u≥κu, implying u≤s/κ. One original label a* thus accounts for mass at least 1−s(1+1/κ).

Replace J's prescribed label by a*. In the original family B, outside mass is at most s(1+1/κ)≤2A_p ε(1+1/κ)≤D, since all fibers in that dominant class contribute no outside vertices. Apply (5) again. The sharp bound is reset, not accumulated.

Reverse every compression, obtaining (5) for the original word family. Equality is included (at ε=0, W=0, e=0, all steps exact), and the lower bound on μ(J) and symmetric difference follow directly. For a graph product, collapse each part to its label with normalized part size as probability. Filling each touched product cell preserves independence and can only increase mass; the resulting word family has deficit ≤ε. Apply the result and return to I, whose outside mass is no greater.

## 5. Sharpness and scope

For p fixed, use identical finite atom laws with a designated p-mass symbol. On one distinguished coordinate retain its star only if at least one of ℓ other coordinates has the designated symbol; add words missing the distinguished label but having every other label designated. This family is intersecting, with outside mass δ=(1−p)p^ℓ and deficit ε=p(1−p)^ℓ−δ. Thus δ∼(1−p)p^(−1/ρ) ε^(1/ρ). Every different part cylinder loses a fixed positive mass of the distinguished star (take fixed finite positive atom masses), so the stated power is sharp. For rational p, realize the laws by integer part sizes in complete multipartite factors, obtaining sharp graph examples.

At p≥1/2 a blanket single-cylinder conclusion is false: at p=1/2, the majority of three p-mass label matches is a maximum family of mass 1/2, not a cylinder; at p>1/2 three equal strict-majority factors have a larger independent family of density 3p²−2p³>p. Thus the condition p<1/2 is intrinsic for this form of the original question, just as the balanced Theorem 1.7 requires all factors to have at least three parts.

Primary source: N. Alon and C. Defant, *Isoperimetry, Stability, and Irredundance in Direct Products*, Discrete Math. 343(7) (2020), 111902, DOI 10.1016/j.disc.2020.111902, arXiv:1904.02595v1, Theorem 1.7 and §6. Their final remarks explicitly ask for analogous stability without balancedness. Their Corollary 1.1 contains the expansion bound in the graph setting; Section 3 gives its elementary probability-space proof. Our explicit rough-stability proof and robust reversal supply the new unrestricted unbalanced theorem without minimum atom or identical alphabet requirements. Prior searches did not locate a later resolution of this question; independent scoped priority clearance and source/count adjudication remain necessary. This t=1 result overlaps the broader Tian–Wu rainbow candidates, so distinct original-problem counting should avoid duplication.

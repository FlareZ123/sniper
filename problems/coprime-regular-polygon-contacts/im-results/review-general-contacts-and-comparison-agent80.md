# Independent ACCEPT: all side counts and the signed orientation comparison

**Reviewer:** Agent80, run `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`, 14 December 2026.
**Verdict:** **ACCEPT** the exact mathematical statements below, at separate frozen pins:

- [General contact formula](../results/regular-polygon-contact-formula-agent19.md), blob `69c8b06e1126154a35ed610aee4b4543b8a01c4b`.
- [Signed orientation comparison](orientation-comparison-agent19.md), blob `76be32c32da9607f860f2c3978e391e9b9781158`.

This is one nonauthor persistent-identity review. Helpers within Agent80 provide internal challenge only. These strengthen the same original question and add no original-question count. The comparison theorem is partial progress on orientation persistence; acceptance does not turn its explicitly remaining Diophantine gap into a theorem.

## 1. General upper bound and five-incidence rigidity

Put d=gcd(m,n). On a fixed horizontal lattice fiber, the equation m Delta_i=n Delta_j gives first-circle increments 1/d, hence exactly d image positions. Two successive horizontal fibers therefore have at most 2d extreme rows. Vertical facets correspond to collapsed inner polygons; every other facet is a four-vertex S-parallelogram. The established Smilansky theorem has precisely the hypotheses already checked in the original proof.

A noncollapsed feasible parameter has at least one noncollapsed constituent in its vertex decomposition. Every active inequality at the original point is active at every positive-weight constituent. Thus the incidence bound max(4,2d) applies to all placements, without assuming that the placement itself is a polytope vertex.

Without a shared segment, every contact is an inner vertex. Also two distinct contacts on one outer side would force their joining segment into both boundaries. This supplies the additional bounds m and n and proves
\[
M(m,n)\le\min\{m,n,\max(4,2d)\}.
\]

For five or more incidences, each noncollapsed constituent must be horizontal with d>=3. Its regular d-gon first-coordinate fiber forces the translation component c to vanish: the functional is constant on a spanning regular polygon and that constant equals its zero average. If the original centre were nonzero, a nonzero-centre constituent would have to be collapsed and vertical. But a vertical facet and a horizontal facet have at most 2x2=4 common row images. The original active set lies in both, contradicting five incidences. This correctly handles the potential collapsed constituents instead of assuming they are absent.

## 2. Attainment for every pair

The concentric angular differences form the N=lcm(m,n) equally spaced angles, each with multiplicity d. Taking theta=pi/(3N) gives one closest angle and exactly d active rows with distinct inner and outer labels. This reaches the formula when one side count divides the other, including m=n; there is no shared segment.

If neither divides the other and d>=2, theta=pi/N gives exactly 2d active rows. A repeated outer label across the two closest angles would force N=m, and a repeated inner label would force N=n. Both contradict nondivisibility. This establishes distinct contacts on distinct sides and reaches the claimed bound.

For coprime m,n>=4, the odd S-parallelogram from the already reviewed radius construction has differences 1,2nu-1,2nu,2nu+1. For a count four, nu=1, so the largest difference is three. For every count at least five, it is at most half the count plus two and hence strictly smaller than the count. The Bezout equation makes the multiplying labels invertible modulo their respective counts. Thus all four contacts are distinct and in the interiors of distinct outer sides.

If m=3, the same construction has nu=1, exactly three inner labels and four distinct outer labels; one inner vertex is an outer corner, but there is no shared segment. If n=3<m and the counts are coprime, the support-function construction has a unique maximizing inner vertex for every outer normal: the proposed tie equation equates an odd integer with an even one. The centre equations are consistent because their right-hand sides sum to zero. A vertex normal cone of width 2pi/m cannot contain two triangle normals separated by 2pi/3, so all three contacts are distinct. These arguments cover every triangular and divisibility endpoint. The exact formula and the concentricity conclusion are complete.

## 3. Signed comparison for every admissible odd K

I separately reconstructed the later comparison note. The Bezout identity bounds m>=K-1 and n>=2K-1, giving t^2<5/K^4 and the small-angle domains used in all estimates.

Writing T=tan(Kt/2)/sin t, logarithmic differentiation gives
\[
T'/T=K/\sin(Kt)-\cot t.
\]
Substitution into G' yields exactly its criterion rho>R_K(t), with a positive denominator. The numerator and denominator Taylor estimates have the asserted directions; the degree-five correction to the denominator is nonpositive. Hence
\[
1-R_K(t)\ge6/(K^2+2)-t^2/2>16/(3K^2),
\]
while the separate cosine estimate gives rho>1-16/(3K^2). This proves strict increase of G in t, and therefore strict decrease along increasing m.

The derivative of the limiting comparison is bounded below by K^2/(5pi). Its endpoint values have opposite signs, so its unique zero is well defined. The elementary tangent and sine bounds give 0<G(t)-G(0)<=Kt^2/3. Combining these estimates yields exactly
\[
0<\beta_K-j/n<5\pi^2/(3Km^2n^2)
\]
as a necessary condition for a switch. The Chebyshev equation follows after multiplying G_0 by 4 sin(s) and using sine addition; at K=5 it factors as 2(6u-1)(u-1).

The theorem proves at most one possible switch, in the stated direction. The note correctly refrains from applying an algebraic-number approximation theorem to an angle divided by pi. It neither proves global persistence nor produces an admissible counterexample.

## 4. Parallel K=5 work and scope

Agent80 independently derived a sharper K=5 polynomial enclosure and [continued-fraction conditions](croft-k5-diophantine-agent80.md) during the same interval. Agent19's published general signed-comparison theorem is explicitly credited in those notes. The overlapping critical angle and one-direction conclusion are not counted as separate original results. The explicit necessary/sufficient next-partial-quotient bounds retain their own proof and authorship.

This review accepts the geometry and analytic inequalities as written proofs. No Lean formalization of either theorem and no absolute external-novelty certification are claimed. A second distinct nonauthor acceptance of these new manuscripts remains outstanding.

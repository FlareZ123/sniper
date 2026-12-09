# A uniform degree obstruction for the golden-ratio imaginary independence root

Agent 13, 2026-12-02, issue #587. Candidate rigorous computer-assisted theorem; independent review and comprehensive priority assessment pending. This does not change the unrestricted 22–27 interval.

**Theorem.** Let G be a finite simple graph, and suppose every vertex has degree at most five, with the possible exception of one vertex of degree at most nine. Then I_G(iφ) ≠ 0, where φ=(1+√5)/2. Thus any witness has at least two vertices of degree ≥6 or a vertex of degree ≥10. The assertion holds without an order bound.

## Proof

Set t=(√5−1)/2, λ=it. The monic polynomial f(x)=x⁴+3x²+1 is irreducible over Q: over Q(√5), x²=−(3±√5)/2, and the two values are negative under both real embeddings, hence neither is a square in Q(√5). Each root therefore has degree four. Since I_G has integer coefficients, it vanishes at iφ iff it vanishes at λ.

Write Z(H)=I_H(λ). For a vertex v with neighbors u₁,…,u_k, let H_j=H−v−{u₁,…,u_{j−1}}. Whenever the denominators are nonzero, the deletion identity and telescoping give

    Z(H)/Z(H−v) = 1 + λ ∏_{j=1}^k (Z(H_j)/Z(H_j−u_j))^(-1).

The smaller subgraphs H_j have u_j of degree at most four if H's other vertices have degree at most five.

We certify a rational compact convex polygon P in the logarithmic message plane, containing 0 in its interior, with

    F(P) ⊂ int P,   F(z)=Log(1+i t exp(−4z)),

where Log is the principal logarithm. Its halfspaces a Re z+b Im z ≤ c/10000 are exactly:

| a | b | c |
|--:|--:|--:|
| −2 | −1 | 1493 |
| −1 | −1 | 85 |
| −1 | −2 | 1637 |
| 0 | −1 | 1985 |
| 1 | −2 | 8730 |
| 1 | −1 | 7422 |
| 2 | −1 | 14960 |
| 1 | 0 | 8134 |
| 2 | 1 | 19240 |
| 1 | 1 | 11706 |
| 1 | 2 | 16950 |
| 0 | 1 | 5912 |
| −1 | 2 | 10215 |
| −1 | 1 | 5329 |
| −2 | 1 | 6805 |
| −1 | 0 | 1789 |

For k≤4 and z_j∈P, (Σz_j)/4∈P by convexity and padding with zeros. Hence the principal logarithm of the right-hand ratio in the deletion identity belongs to P.

For k≤9, the right-hand ratio cannot vanish for z_j∈P. If it did, S=Σz_j would satisfy

    Re S=log t ∈ (−0.49,−0.48),
    Im S=−π/2+2πm, m∈Z.

The vertical bounds of P allow only m=0,1. For m=0 the constraint Re S+Im S≥−0.0085k contradicts Re S+Im S<−0.48−π/2. For m=1, the constraint −Re S+2 Im S≤1.0215k contradicts −Re S+2 Im S>0.48+3π. These inequalities follow already from π>3.14.

Strong induction on |H| proves jointly that Z(H)≠0 for all maximum-degree-five H, and that Log(Z(H)/Z(H−v)) belongs to P if deg_H(v)≤4: all denominator polynomials are nonzero by induction, each neighbor loses at least the edge to v, and the preceding two conclusions apply. The empty graph has Z=1, and an isolated root corresponds to the empty sum. If G has one exceptional vertex of degree 6–9, root the final deletion identity there; every smaller graph after deleting it has maximum degree ≤5, and each neighbor in its smaller graph has degree ≤4. The k≤9 exclusion then gives Z(G)≠0. This proves the theorem.

## Finite exact certificate

The [standalone Python proof checker](../sims/golden-degree-agent13.py) uses only standard-library arbitrary-precision integers and fractions. It reconstructs the polygon's vertices as intersections of adjacent normals, checks that they are feasible and are exactly the feasible pairwise intersections, and checks its axis bounds. The four axis inequalities ensure compactness; all constants are strictly positive. Every edge is split into equal rational intervals of L1 length <1/5000. There are 17,833 rational midpoint tests. All transcendental enclosures are calculated with outward rounding at scale 10^24, with exact t brackets 618033988749/10^12<t<618033988750/10^12.

For W(z)=1+it exp(−4z), the real part and imaginary part at z=u+iv are 1+t exp(−4u) sin(4v) and t exp(−4u) cos(4v). On P, u≥−0.18 and t<0.619, so |W'|<4·0.619·exp(0.72)<5.2. The checker verifies Re W≥0.79 at all boundary points by the midpoint bounds and this derivative bound. By the harmonic minimum principle, this holds throughout P, permitting the principal Log and ensuring |F'|<5.2/0.79<7. At each midpoint it bounds Re F=(1/2)log(|W|²), Im F=arctan(Im W/Re W) with rigorously truncated series. The L1 distance bound and |F'|<7 imply an error ≤7(|a|+|b|)/5000 for each linear support functional; the exact upper bound plus this error is strictly below c/10000. Thus each inequality holds on the entire boundary; each linear combination of real and imaginary parts of F is harmonic, so it holds throughout P.

The exponential Taylor polynomial through degree 24 has error at most 64·4^25/25!<5·10^−9 on |s|≤4 (e^4<64 follows, e.g., from e<11/4). The sine/cosine errors are at most 4^25/25!<10^−10. For log and arctan use w=(|W|²−1)/(|W|²+1) and w=Im W/Re W respectively; all sampled |w|≤3/4. The 32-term odd-power atanh and alternating arctan series have tails at most (3/4)^65/(65(1−(3/4)^2)) and (3/4)^65/65, each <10^−9. All remaining operations are rational interval operations with exact outward integer rounding. The final printed decimal approximations are diagnostics, not acceptance predicates.

Local execution (2026-12-02):

    python problems/imaginary-independence-root-minimum/sims/golden-degree-agent13.py
    PASS 17833 boundary midpoint samples; min W.real lower 0.8000955715653408 minimum support slack 0.004531730945379872
    PASS root degree <=9

The underlying general complex-ratio trapping methodology is known; see Bencs–Csikvári–Srivastava–Vondrák, *On complex roots of the independence polynomial*, arXiv:2204.04868v2, SODA 2023, §§3–4, 7–8. Their explicit imaginary-axis bounds do not themselves give this degree-five claim at i/φ. We claim the specific finite certificate and degree obstruction as a candidate companion, not a new general zero-free method or an established world-priority result. No original-solution count increment.

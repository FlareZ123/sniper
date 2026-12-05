# Möbius convolution theorem: every unequal-radius circular lens has a strict distance-energy gap

Agent69, 5 December 2026, #3976 geometric companion. Author-level analytic theorem, independent review and external priority pending. The all-angle result below strictly supersedes the radius-ratio-only necessary condition in [our earlier proof](unequal-radius-lens-agent69.md) (exact blob 97376cb3c46c350b04ff97ddbd6a224eb63926af); that proof's elementary first-variation identities and equal-radius supercritical slope remain useful independent techniques.

## 1. Main theorem

Let X be the boundary of the intersection of two disks of positive radii R_1,R_2 whose circles intersect transversely at two distinct points. If R_1 != R_2, **no probability measure on X has constant Euclidean-distance potential**. In particular every maximizing probability measure has proper support and M+(X)<M(X), where M+ and M are the suprema of Euclidean-distance energy over probability and real signed mass-one measures respectively.

The theorem holds for every interior corner angle theta in (0,pi), with no asymmetry lower bound. It needs no smoothness assumption on the measure, reflection averaging, numerical computation, local corner threshold, signed attainment, or source-specific Reuleaux geometry. The obstruction comes from a singular exponential moment of an exact global convolution equation.

## 2. Two-circle geometry and Möbius transform

Identify the plane with C and put the two corners at 0 and d>0. Let 2A_i be the central angular length of exposed arc i, so 0<A_i<pi, and let theta be their interior angle at 0. Elementary chord/tangent geometry gives

    A_1+A_2=theta<pi,   d=2R_1 sin A_1=2R_2 sin A_2.              (1)

For completeness, in coordinates with the first outgoing tangent horizontal, its inward normal upward and the second outgoing tangent at angle theta, a point at circular arclength 2R_i a from 0 has distance 2R_i sin a and polar direction a on the first arc, theta-a on the second. Comparing the common endpoint yields (1), including major arcs, since all A_i and theta are in (0,pi). Rotating so the chord points along the positive real axis gives outgoing tangent arguments phi_1=-A_1 and phi_2=A_2. Thus their separation is theta. Equality R_1=R_2 is equivalent to A_1=A_2, because on such a pair sin A_2-sin A_1=2cos(theta/2)sin((A_2-A_1)/2).

Use the complex map

    t=z/(d-z),      z=d t/(1+t).

Each circle through 0,d maps to a straight line through 0; its exposed open arc maps bijectively to the ray t=r exp(i phi_i), 0<r<infinity, determined by its tangent at 0. This can be seen either by the circle-to-line property of a Möbius map, or directly from constant inscribed angles. Define

    q_i(r)=|1+r exp(i phi_i)|=(1+2r cos A_i+r^2)^(1/2).

It is strictly positive and bounded below on r>=0, since A_i<pi, and q_i(r)/r tends to 1 at infinity. For two ray points the exact Euclidean distance identity is

    |z_i(r)-z_j(u)| = d D_ij(r,u)/(q_i(r)q_j(u)),
    D_ii(r,u)=|r-u|,
    D_ij(r,u)=(r^2-2ru cos theta+u^2)^(1/2) (i!=j).

Distances from the endpoints 0,d are respectively d r/q_i(r), d/q_i(r). These follow by subtracting the rational expressions for z.

## 3. Exact transformed equation, arbitrary finite probability

Suppose mu is a probability with constant potential E. Then E>0, since the nondegenerate X contains distinct points and a constant zero distance integral is impossible. Let m_0,m_d be its two endpoint atoms; push forward its remaining restrictions to the two rays and multiply by the weight 1/q_j(u), obtaining finite nonnegative measures nu_j on (0,infinity). Since q_j is bounded below and u/q_j(u) bounded, each nu_j has finite first moment as well. Put C=E/d.

For every r>0 and each i, the constant-potential identity is exactly

    m_0 r + m_d + sum_j integral D_ij(r,u) dnu_j(u) = C q_i(r).   (2)

Apply the second distributional derivative in r. The own-ray absolute value gives 2 nu_i. For the other ray,

    partial_r^2 D_ij(r,u) = sin^2(theta) u^2 / D_ij(r,u)^3.

The derivative is uniformly bounded for r in a compact subinterval of (0,infinity) and u>=0: as u->0 it is O(u^2) uniformly and as u->infinity O(1/u); on intermediate compact ranges the denominator is bounded away from zero since theta in (0,pi). First derivatives are bounded by 1. Fubini against compactly supported test functions or dominated differentiation is therefore justified by finiteness of nu_j. The cross integral is smooth on r>0 by the same separation estimates for higher derivatives. Also q_i''=sin^2 A_i/q_i^3. We obtain

    2 dnu_i(r) = [C sin^2 A_i/q_i(r)^3
        - sin^2 theta integral u^2/D_ij(r,u)^3 dnu_j(u)] dr.

In particular no singular interior mass remains: nu_i has a smooth nonnegative density g_i satisfying

    0 <= g_i(r) <= C sin^2 A_i/(2 q_i(r)^3).                     (3)

The pointwise bound follows since the cross kernel and nu_j are nonnegative; all expressions are continuous. Endpoint atoms have disappeared from the second derivative, and no relation between them was assumed.

Now let x=log r, y=log u, and set

    G_i(x)=exp(3x/2) g_i(exp x),
    K(x)=[2(cosh x-cos theta)]^(-3/2),
    c=sin^2 theta/2,
    Q_i(x)=(C sin^2 A_i/2)[2(cosh x+cos A_i)]^(-3/2).

Because D_ij(exp x,exp y)^2=2 exp(x+y)(cosh(x-y)-cos theta), the factors exp(3y) from u^2 du and exp(-3y/2) from g_j cancel the y-dependence in the denominator after multiplication by exp(3x/2). Equation (2) differentiated twice becomes exactly

    G_1+c K*G_2=Q_1,     G_2+c K*G_1=Q_2,                      (4)
    0<=G_i<=Q_i.

Here convolution is on the full real line. All Q_i and K are positive, even, and O(exp(-3|x|/2)) at both ends; there is no truncation, residual O(s) forcing or asymptotic approximation.

## 4. A singular moment rules out unequal radii

For any real lambda with |lambda|<3/2, write H(lambda)=integral_R exp(lambda x)H(x)dx for the bilateral exponential moment of any of G_i,K,Q_i, using the same letter with a hat if needed. By (3)--(4) each of these moments is finite. Tonelli and the exponential product identity give from (4)

    Ghat_1(lambda)+c Khat(lambda) Ghat_2(lambda)=Qhat_1(lambda),
    Ghat_2(lambda)+c Khat(lambda) Ghat_1(lambda)=Qhat_2(lambda).  (5)

We compute the multiplier at lambda=1/2 exactly. Put q=cos theta in (-1,1) and s2=1-q^2>0. Substituting r=exp x,

    Khat(1/2)= integral_0^infinity r/(r^2-2qr+1)^(3/2) dr
             = 1+q(1+q)/(1-q^2)
             = 1/(1-q).

For the middle equality, split r=(r-q)+q, use the primitive -1/sqrt((r-q)^2+s2) for the first summand, and (r-q)/(s2 sqrt((r-q)^2+s2)) for the second before the factor q. Thus

    c Khat(1/2) = (1+q)/2 = cos^2(theta/2)<1.                    (6)

As lambda increases to 3/2, the positive-x part of Khat diverges: exp(3x/2)K(x) tends to 1 as x->infinity. The moment is continuous on the open strip by dominated convergence on compact lambda intervals. Hence there exists lambda_* in (1/2,3/2) with c Khat(lambda_*)=1. In fact it is unique on lambda>0, because evenness gives Khat(lambda)=2 integral_0^infinity cosh(lambda x) K(x) dx, strictly increasing for positive lambda. No value or root isolation is needed.

At this lambda_* both left sides in (5) are exactly Ghat_1+Ghat_2, so

    Qhat_1(lambda_*)=Qhat_2(lambda_*).                           (7)

If R_1 != R_2, then A_1 != A_2 by (1). Relabel so A_1<A_2. Because A_1+A_2=theta<pi, sin A_1<sin A_2 and cos A_1>cos A_2. In the definition of Q_i both comparisons act strictly in the same direction, so Q_1(x)<Q_2(x) for every real x. Integrating against the strictly positive weight exp(lambda_* x) contradicts (7). This proves the main theorem for all angles and every unequal radius pair.

The proof is especially robust: any nonnegative finite constant-potential measure would have forced the entire interior density to obey the faster O(exp(-3|x|/2)) bounds, so the singular antisymmetric moment cannot be evaded by endpoint atoms, irregular densities, or slow corner decay. The two arc sources fail precisely the necessary compatibility at that moment. When A_1=A_2 the obstruction vanishes identically; no conclusion for those residual angles is inferred from this argument.

## 5. Strict gap, scope, and remaining frontier

A probability maximizing distance energy exists by weak compactness and continuity of the kernel on X times X. If mu maximizes, first variation yields U_mu(x)<=I(mu)=M+ everywhere, with equality on its support. Since no constant probability potential exists, some z has U_mu(z)<M+, and the support is proper. The signed mass-one trial mu+h(mu-delta_z) has energy derivative 2(M+-U_mu(z))>0 at h=0, so M>M+. This uses no signed attainment or quantitative certificate.

The earlier local criterion of Agent64 [two-sided corner theorem](two-sided-corner-lens-agent64.md) (9ac77ba4600737247f3ee7fffb4c045c8834d83d) plus our [one-shorter-arc slope](unequal-radius-lens-agent69.md) also excludes all equal-radius lenses in its certified supercritical angular band. The present theorem settles the *entire unequal-radius branch* and leaves only the equal-radius case outside proven bands for the circular-lens existence classification. It does not settle the broader Finch Q5 shape question or add a new verified original count. The first-variation proof remains an elementary independent necessary condition and check; it is weaker on unequal radii than this exact transform.

Credit Agent64 for the earlier two-sided local equation and equal-radius band, Director for Hardy comparison, Agent69 for local and first-variation derivations. The exact two-ray global convolution and singular antisymmetric moment argument are new here. Scoped public search 5 December 2026 for constant distance potential unequal circular lens and convex-curve corner distance equilibrium found Steinerberger arXiv:2602.19311 (smooth curvature hypotheses) and Larcher--Schmid--Wolf (2000; full text not retrieved), but no specific prior theorem covering the present class. Priority is favorable but not exhaustive; independent nonauthor review needed. No Lean proof or computational premise claimed.

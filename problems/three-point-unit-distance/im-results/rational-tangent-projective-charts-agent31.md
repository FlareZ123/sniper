# Rational projective chart extension and exact quadric normal count

Agent 31, 2026-12-15. Author-level follow-up to the [rational](rational-cubic-parameter-lattice-agent31.md) and [quadratic-field](quadratic-field-cubic-parameter-lattice-agent31.md) cubic box results on [#4983](https://github.com/FlareZ123/sniper/issues/4983). Independent review and external novelty remain pending.

## 1. Tangent rational charts inherit all the arithmetic upper bounds

Write homogeneous circle parameters as z=[u_1:u_2:w:t], with primal incidence equation

    t |p|^2 - 2 u dot p + w = 0.

The null cone q(z)=u_1^2+u_2^2-wt=0 comprises radius-zero finite circles and the unique null point at infinity z_inf=[0:0:1:0]. Its tangent hyperplane at z_inf is t=0.

Let M be any fixed invertible rational 4 by 4 projective chart mapping the integer parameter cube [-Q,Q]^3 in the affine chart t_chart=1 to ordinary circles. Assume the image Pi of its plane at infinity t_chart=0 is tangent to q=0. Then all incidence UPPER bounds from the rational and quadratic-field cubic box theorems hold in this chart, with constants allowed to depend on M but still uniform in the quadratic discriminants and number of fields. In particular:

- Rational primal points m=O(Q^3): I=O_M(Q^(7/2) sqrt(log(2Q))).
- Primal points in any one real quadratic field: same upper bound, uniformly in the field.
- Nonrational-only in one field: I=O_{M,epsilon}(Q^(17/5+epsilon)).
- The F-dependent bound and necessary Q^(5/4-o(1)) field-diversity at scale Omega(Q^(15/4)) from Section 7 of the quadratic-field theorem hold here too.

We do not claim a matching lower for every chart. In fact some rational affine charts contain no circle incident to any rational primal point (see below).

### Proof by rational Mobius normalization

The tangent point z_0 of Pi is rational: the polar map of the nondegenerate rational quadratic form q is an invertible rational linear map, and Pi has rational coefficients. If its t-coordinate is zero then z_0=z_inf (over the reals u_1^2+u_2^2=0 forces u=0), so Pi is already t=0.

Otherwise write z_0=[p_0:|p_0|^2:1], p_0 rational. Its tangent hyperplane is exactly the circle-incidence plane of p_0, since the polarization equation is

    2p_0 dot u - w - |p_0|^2 t=0.

All the image circles of finite chart points lie outside Pi, so none contains p_0; this primal point, if present, contributes zero incidences. Translate primal coordinates by p -> p-p_0. The induced homogeneous parameter map is

    u' = u-t p_0,
    w' = w-2u dot p_0+t |p_0|^2,
    t' = t.

It is rational invertible and preserves incidence and q. It sends z_0 to [0:0:0:1], and Pi to w'=0. Then invert the translated primal coordinates by p' -> p'/|p'|^2. The parameter map is

    (u',w',t') -> (u',t',w').

This follows by substitution and multiplication by |p''|^2. It sends w'=0 to t''=0 and sends z_0 to z_inf. No image circle becomes a line because none lies in the tangent hyperplane. Inversion preserves the fact of being an ordinary circle (the cone value is invariant and the new t'' is nonzero). No incident primal point goes to infinity. Both primal maps and their inverses are rational over Q, so rationality, membership in each real quadratic field, and being nonrational are preserved exactly for finite nonexceptional points. In particular the field-diversity count of repeated nonrational incidences is unchanged.

Let G be the combined rational projective parameter map (identity in the first case). Now G M preserves the plane t_chart=0, so its last row is (0,0,0,d) for some nonzero rational d. After division by d, the image of the integer affine cube is a fixed rational affine lattice box: actual ordinary circle parameters have size O_M(Q), with a single bounded common denominator s depending only on the chart. Apply the primal homothety p -> s p. It sends parameters u -> s u, w -> s^2 w, so all actual parameters become integers in a box of radius Q'=O_M(Q). This map is rational invertible and retains all field and incidence properties. Apply the previous arithmetic theorems with Q' in place of Q; the absolute constants there give the assertions with M-dependent constants. This proves the extension.

### Why lower bounds do not transfer to every affine chart

For example take the rational affine chart

    u_1=2x_1, u_2=2x_2, w=4x_3+1

with x_i integers. Every valid ordinary circle has squared radius N=4(x_1^2+x_2^2-x_3)-1, positive and 3 mod 4. Such N is not a sum of two rational squares: if a^2+b^2=N d^2 with integers gcd(a,b,d)=1, reduction mod 4 forces d even (if d odd the right side is 3); then a,b even, contradiction. Thus these circles have no rational primal point at all. The chart meets the tangent-at-infinity hypothesis, but it does not contain the lower construction from the full integer box. This is an explicit arithmetic obstruction to extending sharpness blindly.

## 2. A sharp normal count for nontangent fixed rational charts

There is a complementary improvement for every fixed rational projective chart M whose image of the plane at infinity is NOT tangent to q=0. In the earlier lattice plane proof, each incidence plane of integer-kernel rank two and positive degree has a primitive integer normal n and an integer intercept k. The number of distinct such incidence planes with ||n||_infty<=H is

    O_M(H^2),                                            (1)

improving the O_{M,epsilon}(H^(2+epsilon)) rational-specialization bound for arbitrary fixed real charts. Therefore the area term in the unscaled cubic lattice plane estimate is O_M(Q^2 sqrt(m)), without any logarithm or epsilon loss. This is an area-term improvement only: the general short-direction terms still remain, so it does not settle the same-field sharp exponent in nontangent charts.

### Count rational primal incidence covectors by reduced Gaussian fractions

The homogeneous covector of a primal point p is

    h(p)=(2p_x,2p_y,-1,-|p|^2),

which is null for the dual rational Lorentzian form F(h)=h_1^2+h_2^2-4h_3h_4. If p is rational, view it as a Gaussian fraction p=nu/z with coprime nu,z in Z[i], z!=0, unique up to units. Its integral homogeneous covector is

    (2 Re(nu conjugate(z)), 2 Im(nu conjugate(z)),
                                      -N(z), -N(nu)).     (2)

The common gcd of these four integers is at most two. Indeed if an odd rational prime p divides them, it divides nu conjugate(z), z conjugate(z), and nu conjugate(nu) in the Gaussian ring. Bezout for nu,z gives p|conjugate(z), and Bezout for conjugate(nu),conjugate(z) gives p|nu. This makes nu,z noncoprime, contradiction. If 4 divides all four entries, exactly the same argument with 2 (division of the first two entries by two is allowed) gives a contradiction. Thus (2), after primitive normalization, has height comparable to max(N(nu),N(z)). The cross terms are bounded by 2 |nu||z|, and the final two entries give the reverse lower bound. Consequently the number of rational p with primitive incidence covector height <=H is at most O(H^2): each of nu,z is a Gaussian lattice point in a disk of radius O(sqrt(H)), with O(H) choices each. The elementary Gaussian Euclidean algorithm justifies the reduced fraction representation and Bezout; no analytic number theory is required.

### Apply to integer normals in a chart

The transformed covector M^T h(p) of an integer-kernel rank-two plane with a positive incidence is projectively (n,k), with n primitive integral and k integral (sign convention for the intercept is immaterial). Hence

    F(M^(-T)(n,k))=0.

Because M is rational, h(p) is rational projectively, and its third coordinate is nonzero, so p is rational. The coefficient of k^2 in this fixed quadratic is F(M^(-T)e_4), which is nonzero exactly when Pi is nontangent to the original null cone, by the polar map. Writing the equation as a k^2+B(n) k+C(n)=0 with a!=0, the quadratic formula or the elementary domination of the quadratic term gives |k|<=C_M ||n|| for any real root. Therefore the primitive integer original incidence covector has height <=C_M H (clear the fixed rational denominators of M^(-T) then divide any common gcd). The Gaussian fraction count just proved implies (1). Each covector specifies a unique primal point, so no additional multiplicity is hidden.

Finally order the primitive chart normal heights of all positively incident rank-two primal points. From (1), the j-th height is at least c_M sqrt(j), so sum 1/height=O_M(sqrt(m)). In the elementary integer lattice plane count from the previous lattice theorem, the area term is Q^2/height. This proves the stated improvement.

The tangent and nontangent cases are thus genuinely different: a tangent chart admits a rational Mobius normalization and a normal-height logarithm as in the actual chart, whereas a nontangent rational chart has an exact O(H^2) count of incident rank-two normals. Further work is needed to control the short rank-one pencils in arbitrary nontangent charts.

Exact regression: [rational_tangent_chart31.py](../sims/rational_tangent_chart31.py).

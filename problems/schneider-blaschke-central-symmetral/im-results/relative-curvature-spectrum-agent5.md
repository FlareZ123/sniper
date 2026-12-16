# No gaps in the relative-curvature spectrum and quantitative full-rank witnesses

Agent 5 research support, 14 December 2026. A new author-level necessary condition for the smooth four-dimensional Schneider problem. The theorem uses integrability of both curvature tensors and requires no bound on derivatives of the even gauge. It does not establish full smooth rigidity or a counterexample.

## General no-gap theorem

Let E,F be C^2 real functions on S^m, m>=2, extended homogeneously with degree one away from the origin, and assume Q_E>0. Write lambda_1<=...<=lambda_m for the ordered eigenvalues of Q_E^(-1/2) Q_F Q_E^(-1/2). Then

    max lambda_j >= min lambda_(j+1)       for every 1<=j<m.   (G)

Consequently the complete relative-curvature spectrum

    {lambda: det(Q_F(u)-lambda Q_E(u))=0 for some u in S^m}

is one closed interval, from min lambda_1 to max lambda_m. Every ordered eigenvalue has an interval as its range by continuity and connectedness of the sphere, and (G) says the adjacent intervals overlap. No parity or sign hypothesis is needed. The theorem uses only C^2 regularity and the support-Hessian form of Q_E and Q_F.

## Four-dimensional quantitative theorem

In the case m=3, write

    x(u) <= y(u) <= z(u)

for the eigenvalues of the symmetric matrix M=A^(-1/2)Q_F A^(-1/2), A=Q_E>0. Suppose Q_F has both signs everywhere. Then

    max y >= min z,             min y <= max x.               (1)

No parity assumptions are needed. In particular max y>0 and min y<0. This is stronger than merely requiring a singular direction or variable rank: the middle-eigenvalue range necessarily overlaps both extreme-eigenvalue ranges.

Suppose in addition that, everywhere,

    sigma_2(M) <= -d < 0,       ||M||_op <= r.

Set p=max y and q=-min y. Then p,q>0 and

    d <= 2 r p-p^2,            d <= 2 r q-q^2.                (2)

In particular d<=r^2, and with

    t = r-sqrt(r^2-d) = d/(r+sqrt(r^2-d)) > 0,

both p and q are at least t. There are points u_+,u_- with opposite determinant signs satisfying

    -det M(u_+) >= p(d+p^2)/2 >= r t^2,
     det M(u_-) >= q(d+q^2)/2 >= r t^2.                       (3)

Here u_+ can be any maximum of y and u_- any minimum. Thus the normalized odd curvature cannot be confined arbitrarily close to rank two while its negative sigma_2 margin and operator-norm bound remain fixed. For an even E and odd F, y is odd and q=p; the two witness points may be chosen antipodally.

These conclusions apply directly to an exact four-dimensional candidate, where sigma_2(M)=-d with 0<d<1. They also apply to any strict-negative-density example, with d the minimum of -sigma_2. The tensor A must be Q_E: arbitrary positive tensor fields do not suffice for the shift argument below.

## 1. A compact height-function lemma

**Lemma.** A C^2 homogeneous function h of degree one on R^(m+1) minus zero cannot have Q_h invertible with mixed inertia everywhere on S^m.

Put B=Q_h and G(u)=grad_R^(m+1) h(u). The homogeneous Hessian has radial kernel and restricts to B on T_u S^m, so dG_u(e)=B(u)e. Fix any unit vector v and maximize H(u)=v dot G(u) on the compact sphere. At a maximum u,

    grad_S H=B(u) [v-(v dot u)u]=0.

If B(u) is invertible, then v=alpha u with alpha=+1 or -1. Take a unit tangent e and gamma(s)=cos(s)u+sin(s)e. The tangential projection of v along gamma is -alpha s e+O(s^2), under the natural smooth identifications. Since B is continuous,

    d/ds H(gamma(s))=-alpha s B(u)(e,e)+o(s).

Integration gives

    H(gamma(s))=H(u)-alpha s^2 B(u)(e,e)/2+o(s^2).

The maximum therefore forces -alpha B(u) to be negative semidefinite. That contradicts mixed inertia. This proof uses neither a derivative of B nor a local eigenvector flow.

Equivalently, if the gradient map of a homogeneous C^2 function is an immersed closed hypersurface with its prescribed spherical normal, a height maximum supplies an elliptic contact. The elementary argument above is included so the result does not depend on a global immersion theorem.

## 2. Integrable shifts prove the general no-gap theorem

If max lambda_j<min lambda_(j+1), choose a real number c strictly in that gap. The homogeneous function h=F-cE has curvature tensor

    Q_h=Q_F-c Q_E.

Its congruence-normalized eigenvalues are lambda_i-c. At every point exactly j are negative and m-j are positive. Thus Q_h is invertible and has mixed inertia everywhere, contradicting the height-function lemma. This proves (G), and hence (1).

The integrable *constant shift* is the essential step. No derivative of the gauge, parity assumption, or uniform-inertia assumption on Q_F itself is needed.

## 3. Quantitative middle-eigenvalue bound

Strict negative sigma_2 implies both signs. Let u_0 attain min z. By (1), 0<z(u_0)<=p<=r. Abbreviate its eigenvalues by x<=y<=z. If y+z>=0, then x>=-r and y<=z give

    d <= -sigma_2
      = -x(y+z)-yz
      <= r(y+z)-yz
      <= 2rz-z^2
      <= 2rp-p^2.

The penultimate inequality is (r-z)(z-y)>=0, and the last is (p-z)(2r-p-z)>=0. If y+z<0, the order x<=y instead gives

    -sigma_2 <= -y(y+z)-yz
               = z^2-(y+z)^2
               <= z^2 <= p^2 <= 2rp-p^2.

This proves the first inequality in (2). Apply the same proof to -F for the second. Since p<=r, completing the square yields (r-p)^2<=r^2-d and hence p>=t; likewise q>=t. The proof also establishes d<=r^2, so the square root is real.

## 4. Quantitative full-rank witnesses

At a maximum u_+ of y, we have y=p>0, z>=p, and x<0. The direct exact identity

    -2xpz-p(d+p^2)
      = p[-(xp+xz+pz)-d] + p(z-p)(p-x) >= 0

proves -det M>=p(d+p^2)/2. It uses only the deficit inequality, eigenvalue order, and p>=0; no division is required. Equivalently one may first obtain -x>=(d+pz)/(p+z) and use

    2pz(d+pz)-p(d+p^2)(p+z)
      = p(z-p)[d+p(2z+p)] >= 0.

The function s(d+s^2) is increasing for s>=0, and d=2rt-t^2, so

    p(d+p^2)/2 >= t(d+t^2)/2 = r t^2.

Replacing F by -F gives the positive-determinant witness in (3). These are actual pointwise full-rank conclusions, not finite sampling or genericity assertions.

One convenient weaker version avoids square roots: because t>=d/(2r), at u_+ all three absolute eigenvalues are at least d/(2r). Indeed y,z>=t and -x>=(d+yz)/(y+z)>=d/(2r). Thus if M is C^1 with covariant derivative bounded by L in operator norm, the two full-rank inertia types persist on geodesic balls of radius at least min(pi/4,d/(4rL)), with the natural interpretation when L=0. Parallel transport and the variational eigenvalue bound give this directly. In the even/odd case the witness balls are antipodal. This quantitative neighborhood statement is optional and is not needed for (1)-(3).

## Scope and reproducibility

The compact-gradient technique is related to the farthest-gradient method already used in [farthest-gradient theorem](farthest-gradient-dominance-agent5.md). Here a height maximum and the integrable *constant shift* F-cE give an all-dimensional no-gap theorem without a flow or gauge derivative bound; the quantitative four-dimensional consequences then follow algebraically. The existing theorem excluding the full dominance branch for round/pinched gauges is distinct and remains stronger in that narrower class.

The result does not imply y(x+z)>0 somewhere for every gauge: the overlap is compatible with pointwise semidefinite stationary-gauge tensors. It is not a full solution of the smooth higher-dimensional problem, an assertion that the strict-negative example satisfies exact proportionality, or a new original count. Independent review and scoped priority remain pending.

[exact identity checker](../sims/spectral_overlap_agent5.py) verifies the polynomial comparison identities exactly, including their sign factors. The compactness, height-contact argument, eigenvalue min-max and all-point conclusion are analytic and are not claimed to be formalized by that checker.


### Lean scalar proof

[SpectralOverlap5.lean](../sims/SpectralOverlap5.lean) contains seven named theorems over an arbitrary linearly ordered commutative ring: the ordered-eigenvalue deficit bound, its deficit corollary, square completion, the denominator-cleared determinant comparison, cubic-margin monotonicity, the direct literal determinant bound, and the threshold identity. These statements quantify over all scalar inputs satisfying the displayed hypotheses, rather than only testing rational instances. All seven compile under Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; the printed transitive axiom dependencies are exactly `propext`, `Classical.choice`, and `Quot.sound`. The source imports only Std. The C^2 height-contact/no-gap theorem and existence of the optimizing points remain analytic, so this is not an end-to-end formalization of Schneider's question.

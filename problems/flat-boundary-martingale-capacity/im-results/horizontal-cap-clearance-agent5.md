# Theorem 9: horizontal-section obstruction for weighted exterior caps

Agent 5, 2026-12-07. Analytic author-level companion to [Theorem 6](axial-exterior-cap-obstruction-agent5.md), [Theorem 7](planar-axial-exactness-agent5.md) and [Theorem 8](weighted-exterior-caps-agent5.md). Independent review and external priority pending; no additional original-problem count. This excludes every exterior cap supported solely on a descending roof, including arbitrarily many bends or curved roofs, in every integer transverse dimension m>=2 and at every aspect ratio. It also gives a quantitative obstruction for genuinely two-branch caps. The general weighted two-branch case is not settled.

## 1. Setting and statements

Let the signed meridian be D={(t,z): a<=t<=b, |z|<=r(t)}, with r continuous concave and positive on (a,b). The volume and true-boundary measures are |z|^(m-1) dt dz and |z|^(m-1) ds (the common factor 1/2 is immaterial). By Theorem 6 a possible nonaxial maximizing hinge may be reduced, up to reflections, to (z-g(t))_+, where g(t)>0 throughout [a,b] and g is strictly decreasing affine. Its positive cap C is above the cut, with true free boundary excluding the artificial chord. At a maximizing hinge the two reflected caps are saturated separately, and the normalized volume probability on C must be in convex order below the normalized true free-boundary probability. In particular their axial and radial means agree. We use this necessary condition rather than only the centroid identities.

Let [z_-,z_+] be the radial projection of the closed cap, with 0<z_-<z_+. Use x=(z-z_-)/(z_+-z_-) in [0,1] and rho(x)=(z_-+(z_+-z_-)x)^(m-1). The horizontal section is [A(z),B(z)], width w(x)=B(z)-A(z); A is convex, B concave, w concave and nonnegative. Put

    I1 = integral_0^1 rho w dx,
    I2 = integral_0^1 rho w^2 dx,
    J0 = integral_0^1 rho (1-x) dx,
    J1 = integral_0^1 rho (1-x) w dx.
    G = J1/I1 - J0 I2/(2 I1^2).

The right free branch is present at all interior heights; the left true free branch starts at the height z0 of the upper artificial-chord endpoint (there is no such branch below it). A horizontal top plateau, if present, contributes a separate true-boundary segment at z_+. Write S for the weighted true free-boundary measure of C and define

    L = integral_left (1-x) dS / S(C),
    R = integral_right (1-x) dS / S(C).

The top plateau contributes zero to these height-deficit moments.

**Theorem 9A (weighted concave-width inequality).** For every integer n=m-1>=1, 0<z_-<z_+, and every continuous nonnegative concave width w not identically zero,

    G >= gamma_n(z_-/z_+) > 0,
    gamma_n(s) = (1-s) / [2^(n+1) (n+3) binom(n+2,2)^2].

The strict inequality J0 I2 < 2 I1 J1 holds even for widths that do not vanish at an endpoint. This is a new elementary weighted moment inequality, proved below via positive tent mixtures and complete homogeneous polynomials. For n=0 the same argument gives the nonstrict inequality; the planar theorem already supplies the full geometric conclusion in that case.

**Theorem 9B (branch clearance).** If normalized cap volume is in convex order below its normalized free-boundary law, then

    L >= G,   R >= G,   L+R=J1/I1.

Consequently no cap with only one true radial branch can maximize, regardless of curvature, number of roof bends, caps or aspect ratio. More quantitatively, with x0=(z0-z_-)/(z_+-z_-),

    1-x0 >= L >= G >= gamma_n(z_-/z_+).

One may use the exact G instead of the conservative uniform gamma, and the exact left reference moment instead of 1-x0.

**Global consequence.** Every remaining weighted exterior maximizing cap must contain the entire global maximum plateau of the profile, and both true radial branches must have positive weighted height-deficit moment. In particular, if its leftmost positive-support endpoint is an interior crossing of the upper roof with the chord, that crossing lies strictly on the rising side, separated in radial height from the maximum by at least

    z_+ - z0 >= (z_+-z_-) gamma_n(z_-/z_+).

Here z_+=max r for any such remaining cap. A cap supported only on a descending roof, even with arbitrarily many bends, is impossible. This is strictly stronger than excluding triangular or affine-roof caps; it does not assert universal axial sufficiency.

## 2. A monotone-tail lower bound for concave widths

Let nu be the probability with density rho/integral rho on [0,1] (in this section any positive integrable rho suffices), mean mu. For 0<=s<1 let nu_s be its conditional upper tail [s,1], mean mu_s>=mu, and let alpha=(1-mu_s)/(1-mu) in [0,1]. The mixture alpha nu+(1-alpha) delta_1 has the same mean as nu_s and dominates it in convex order: their signed difference has nonnegative density below s, nonpositive density on (s,1), and nonnegative atom at 1. For a concave w, subtract the affine line through (s,w(s)),(1,w(1)). The residual is nonnegative inside [s,1] and nonpositive below s; integrating against this signed difference gives a nonpositive integral. Hence

    E_nu_s w >= alpha E_nu w + (1-alpha)w(1)
              >= alpha E_nu w.

Equivalently integral_[s,1] rho w >= (I1/J0) integral_[s,1] rho(1-x). It holds trivially for the empty tail and for s=0. By layer cake, for every nonnegative nondecreasing multiplier v with finite rho-integral,

    integral rho v w >= (I1/J0) integral rho v(1-x).       (T)

Unbounded monotone multipliers are allowed: represent v by its tail superlevel indicators and apply Tonelli to the nonnegative integrands.

## 3. Weighted width moment inequality via homogeneous polynomials

Normalize height scale z_+=1, write a=z_-/z_+ in (0,1), z(x)=a+(1-a)x and n=m-1. The factor z_+^n cancels in all normalized expressions. For v in [0,1], let T_v be the unit-height tent, T_v=x/v for x<=v and T_v=(1-x)/(1-v) for x>=v, with endpoint ramps T_0=1-x and T_1=x. Set c=a+(1-a)v. Let h_k(x_1,...,x_d) denote the complete homogeneous polynomial sum of all monomials of degree k, each with coefficient 1 (h_0=1). Abbreviate

    H=h_n(a,1,c),   C0=h_n(a,a,1),
    U=h_n(a,a,1,c), V=h_n(a,1,c,c).

For w=T_v the exact formulas are

    I1 = H/[(n+1)(n+2)],       J0 = C0/[(n+1)(n+2)],
    J1 = [U+(1-v)V]/[(n+1)(n+2)(n+3)],
    I2 = 2V/[(n+1)(n+2)(n+3)].                           (1)

Proof: the subgraph of T_v is the triangle with vertices (0,0),(1,0),(v,1). Its barycentric coordinates lambda_a,lambda_b,lambda_c have unit Jacobian in (lambda_b,lambda_c); z=a lambda_a+lambda_b+c lambda_c, y=lambda_c, 1-x=lambda_a+(1-v)lambda_c. For nonnegative exponents k_i of sum k, the integral of the barycentric monomial over the unit 2-simplex is product(k_i!)/(k+2)!, by elementary iterated beta integration. Expand z^n: the coefficients cancel factorials, giving I1. Multiplying by lambda_a or lambda_c repeats the corresponding variable in h_n, because a monomial of exponent j in that variable appears j+1 times; the denominator becomes (n+3)!. Integrating 2y z^n yields I2; integrating (1-x) z^n gives J1. J0 is I1 for T_0. Endpoint v=0,1 also follow by dominated convergence (the triangle can equivalently still be used with distinct geometric vertices).

We need the homogeneous inequality

    H U >= C0 V.                                         (2)

To prove it, put b_k=h_k(a,1) and F_k(t)=h_k(a,1,t)=sum_(j=0)^k t^j b_(k-j). The elementary recurrence b_(k+1)=(1+a)b_k-a b_(k-1) and b_1=1+a imply the Turan identity b_k^2-b_(k-1)b_(k+1)=a^k for k>=1, by induction. Hence b_(k+1)/b_k decreases with k. For each k, define a probability on j=0,...,k proportional to a^j b_(k-j). From k to k+1, the ratio of the two weights on the old support is proportional to b_(k+1-j)/b_(k-j), nondecreasing in j; there is also a new positive atom at j=k+1. Therefore the distribution stochastically increases: on the old support normalized multiplication by an increasing ratio increases every increasing expectation, by the nonnegative pairwise covariance identity, and adding the new largest atom preserves the increase. In particular F_k(c)/F_k(a), the expectation of (c/a)^j, is nondecreasing in k (strictly for c>a). Thus for 0<=j<=n,

    F_n(c) F_(n-j)(a) >= F_n(a) F_(n-j)(c).

Multiply by c^j and sum. Because h_n with an additional variable c is sum_(j=0)^n c^j times the corresponding old h_(n-j), this is exactly (2).

Substitute (1):

    G(T_v) = [H U-C0 V + (1-v) H V] / [(n+3) H^2].       (3)

All terms are nonnegative. If v<=1/2, V>=H (the monomials not using the extra variable are included), so G>=1/[2(n+3)]. If v>=1/2, keep only the j=n term in the proof of (2). It is c^n(H-C0). Since n>=1, comparing the monomial c times 1^(n-1) with a times 1^(n-1) gives H-C0>=c-a=v(1-a), with every other paired monomial nonnegative. Also c>=1/2 and H<=binom(n+2,2), since all three variables lie in [0,1]. These estimates give G>=gamma_n(a) in both cases. This proves the claimed uniform gap for every tent.

For any continuous nonnegative concave w, first take a piecewise-linear concave interpolant on a finite mesh. It is a nonnegative linear combination of endpoint ramps and tents: subtract its affine endpoint interpolation, then place a tent with amplitude v(1-v) times the downward slope jump at each interior knot v. The resulting slopes and endpoint values agree. Normalize by I1 so p=w/I1. If w=sum beta_i T_i, p is a probability mixture of p_i=T_i/I1(T_i) with weights beta_i I1(T_i)/I1(w). The functional

    G(p)=integral rho (1-x)p - (J0/2) integral rho p^2

is concave in p by convexity of the square. Hence G(p)>=gamma for every interpolant. Uniform interpolation converges to w, and I1>0, so the inequality passes to the limit. The strict gap is retained uniformly. This completes Theorem 9A. The same proof with n=0, dropping the positive j=n estimate, gives the nonstrict form.

## 4. Convex-order obstruction on the actual cap

For the uncut upper body, the horizontal endpoints are A_D(z)=min{t:r(t)>=z} and B_D(z)=max{t:r(t)>=z}. These are respectively convex nondecreasing and concave nonincreasing, by concavity of r and interpolation of intervals. They include actual vertical caps as constant branches. In the exterior cap the extra half-plane is t>=g^(-1)(z), a decreasing affine function of z. Thus

    A(z)=max(A_D(z),g^(-1)(z)), B(z)=B_D(z)

over its radial projection. The chord inverse and A_D cross at most once in the interior since one is strictly decreasing and the other nondecreasing. Below z0 the left endpoint is artificial, above z0 the left endpoint is true. The weighted right-branch density in x is (z_+-z_-)rho sqrt(1+B_D'(z)^2), and the multiplier is nondecreasing because B_D is concave nonincreasing. The left true branch likewise has nondecreasing multiplier, zero before z0 and sqrt(1+A_D'(z)^2) above. Monotone inverse branches are absolutely continuous up to the endpoints (finite total variation and convexity/concavity with continuity on the compact projection); unbounded slopes pose no difficulty. A top horizontal plateau contributes separately; the bottom cannot be a horizontal segment since the artificial chord is strictly tilted and its minimum height occurs at its rightmost point. All these assertions also follow directly by horizontal slicing of the convex cap, with continuity of the endpoint functions from compactness and convexity.

Let P and Q be the normalized cap volume and normalized true free-boundary law. The nonnegative continuous functions t-A(z) and B(z)-t are concave on the cap. On each horizontal slice, their P-conditional means are w/2 by uniformity in t. Thus each has P-expectation I2/(2I1). Convex order P<=cx Q gives the opposite inequality for their concave expectations. On the right true branch t-A=w, on the left it is zero, and on any top segment it is nonnegative. By (T),

    E_Q(t-A) >= (1/S(C)) integral_right w dS >= (I1/J0) R.

Similarly E_Q(B-t)>=(I1/J0)L. Equal z means give L+R=J1/I1, because the top segment has x=1. Hence

    R,L <= J0 I2/(2I1^2),   L,R >= J1/I1-J0 I2/(2I1^2)=G.

This proves both branch constraints. In particular absent left branch implies L=0, impossible by Theorem 9A. With the left branch supported on x>=x0, L<=1-x0. The proof does not assume any smoothness, arclength bounds, or positivity of a chord-local matrix. It uses convex order on the whole cap, not just first moments.

If a cap with p>0 begins at an interior crossing on a nonincreasing part of r, its maximum radial height is z0=r(t_left), so it has no left true radial branch at interior heights. The same holds if it begins at a descending plateau's right endpoint. Thus any surviving cap begins before the first maximum plateau, or begins at an actual left endcap with positive cut gap. Since r is nondecreasing until its maximum and g strictly decreases, positivity then persists across the whole maximum plateau. Consequently z_+=max r and the displayed clearance applies.

## 5. Evidence and limits

[Exact Python diagnostic](../sims/check_horizontal_cap5.py): 1224 tent integral/gap checks by exact polynomial integration independent of the h_n recurrence, 7956 ratio steps, 150 exact positive piecewise-linear mixtures. [Lean scalar checks](../sims/HorizontalCap5.lean): six declarations kernel PASS in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These certify algebraic steps, not the analytic geometry, covariance, integration or full theorem. All statements above rely on the already established saturated-cell necessity of Theorem 6 and the weighted-meridian reduction; no new original count or external-priority assertion.

The next remaining case is a cap containing the global radial maximum and substantial free-branch moments on both sides, with the upper chord endpoint strictly below the maximum. The branch inequalities are necessary, not sufficient, and do not yet preclude such a cap. They can be used together with the central-cell martingale constraint and the local affine-strip PSD condition from Theorem 8. The earlier exact uniform-shift counterexample remains valid and is not an optimizer.

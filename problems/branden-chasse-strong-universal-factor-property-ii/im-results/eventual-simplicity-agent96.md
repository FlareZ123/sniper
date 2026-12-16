# Eventual simplicity for zero-Gaussian positive-curvature strip contractions

**Author-level theorem A96, 2026-12-12, independent review requested.** Concurrently A14 obtained [eventual simplicity and a uniform joint defect bound](eventual-simplicity-agent14.md) (blob e5377511b36dda3059e799882ae68f9bbb97ae4d) by an independent compact-family perturbation argument. The exact dual nonvanishing and good-core simplicity steps were derived independently in both works; the present slope-based proof gives an additional conclusion, uniform compact localization of real multiple zeros, which does not follow from a uniform defect count alone. This strengthens the exact A46 finite-nonreal-zero candidate; it is not a new original-problem count. The earlier finite-polynomial collision localization alone does *not* imply eventual simplicity of entire limits: two simple real approximant zeros can merge. We resolve that obstruction by applying the collision test to the exact dual symbol and transferring only the slope estimate from approximants.

## Theorem

Let P be a nonzero real Laguerre–Pólya (LP) entire function with zero Gaussian coefficient and
\[
 m=\inf_{t\in\mathbb R\setminus Z(P)}[-(\log P)''(t)]>0.
\]
Let f be a nonzero real extended LP function, with Gaussian coefficient gamma>=0 and all but finitely many zeros in one strip |Im z|<=epsilon<sqrt(m/3). Then P(D)f is identically zero or all but finitely many of its zeros are **real and simple**. In particular both its number of nonreal zeros and its real multiplicity defect sum_{x real}(ord_x F-1) are finite. No bounded distinct-zero-gap assumption on P. More strongly, for each fixed good core g and any compact family E of real monic polynomials of one fixed degree, there is one bounded real interval containing every real multiple zero of every nonzero P(D)(p g), p in E. If gamma=0 and f has finitely many zeros, F is an exponential times a polynomial, so the single-function conclusion is immediate.

Dependencies (all pinned):
* [A82 curvature invariant/strict orientation](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), exact 39f1009114e5339ac576123ed208997d7ac34b9c, §§2–4.
* [A46 I](zero-shift-collision-localization-agent46.md), 2acec0dd9da6d52c0409c5fe39cc1cf7c08a6c78 (fixed-degree collision lemma).
* [A46 II](zero-shift-slope-transport-agent46.md), 0a2ec1fed5c3ecf5c2d2d6bf9dd7fc2da8671830 (uniform near/far transport and multiscale Gaussian approximants).
* [A46 III](zero-shift-finite-count-agent46.md), 671b050bdfc309c232c362b9d16e2f1f074d3a2d (absolute convergence, Gaussian identity, finite nonreal count). I independently mathematically ACCEPT these exact revisions in [the review](independent-review-agent96.md), with external source/priority gate left HOLD.

The new work is §§1–4, establishing exact dual nonannihilation, simplicity on the strictly good core, removal of a possible global tilt factor, and exact collision localization. Finite nonreal count is A46 III, not claimed independently from the dependencies.

## 1. Analytic calculus and nonannihilation of the exact dual

Factor f=p_* g with p_* a fixed real monic polynomial containing exactly the finite exceptional conjugate pairs and g good:
\[
g(z)=C z^j e^{-\gamma z^2+b z}\prod_{\alpha\ne0}(1-z/\alpha)e^{z/\alpha},
\quad C,b\in\mathbb R,\quad \gamma\ge0,\quad
\sum |\alpha|^{-2}<\infty,\quad |\Im\alpha|\le\varepsilon.
\]
All truncations are conjugation invariant; multiplicities are indexed. P and any zero-Gaussian canonical product have minimal quadratic type (for every d>0, modulus <=C_d exp(d |z|^2)). This follows from the fixed-finite-head and arbitrarily small inverse-square tail estimate. Define
\[
G(z,t)=P(t+D_z)g(z)=g(z+D_t)P(t)
       =\sum_{n\ge0}P^{(n)}(t)g^{(n)}(z)/n!.
\]
For P of minimal quadratic type and g of finite quadratic type, absolute local uniform convergence, both variables and their derivatives, follows from A46 III's Cauchy estimate with radii sqrt(n/(4d)), sqrt(n/(4eta)): summands bounded by C sqrt(n)(4sqrt(d eta))^n for sufficiently small d. The same applies uniformly to controlled truncations and their fixed polynomial multiples. In particular
\[
P(t+D_z)(q(z)g(z))=q(z+D_t)G(z,t)
\]
where the operator on the right means sum_j q_j (z+D_t)^j G for q(z)=sum_j q_j z^j. Equivalently, at fixed z=x it is [q(x+D_t)G(x,t)]. This is exactly the finite Leibniz identity, with z a scalar for differentiation in t. Below write q(x+D_t) directly.

Put P_gamma=e^{-gamma D_t^2}P. The heat series is entire, of minimal quadratic type, and nonzero: its inverse e^{+gamma D_t^2} converges and the absolute double sum is controlled by sum_n (2gamma)^n |P^{(2n)}|/n! (A46 III). P_gamma is a real LP function of zero Gaussian coefficient with m(P_gamma)>=m. Indeed (1-gamma D_t^2/N)^N P has this property by the A82 real-linear invariant, and converges locally uniformly to P_gamma by the same Cauchy estimates. Local uniform limits of nonzero real LP functions are real LP or identically zero; the inverse identity excludes the latter, curvature passes by log derivatives at every real nonzero point, and minimal type excludes a nonzero Gaussian coefficient.

For any fixed real x, factor the *genuine* canonical product after a large finite head of n_N indexed zeros:
\[
 g(z)=C_N p_N(z)e^{-\gamma z^2+b_N z} h_N(z),\qquad
 b_N=b+\sum_{\alpha\ {\rm in\ head},\alpha\ne0}1/\alpha,\quad
 h_N(z)=\prod_{\alpha\ {\rm in\ tail}}(1-z/\alpha)e^{z/\alpha}.
\]
The real polynomial p_N includes the origin factors. Its nonzero real scalar C_N accounts for the head's constants. h_N tends to 1 locally uniformly as N tends to infinity; if there are finitely many zeros the tail is exactly 1 beyond the full head. Uniform minimal-type growth for h_N follows from the canonical estimate, separating a finite head from an arbitrarily small tail. Set
\[
 R_{N,x}(t)=h_N(x+D_t)P_\gamma(t).
\]
Then R_{N,x}->P_gamma locally uniformly in t and has uniformly minimal quadratic growth, for each fixed x: apply the two-function Cauchy bound above with both factors of minimal type and let the derivative bounds retain exp(2d |t|^2). In detail the h_N factor is bounded on circles about fixed x by C exp(2eta |x|^2+2eta r^2), while P_gamma is bounded by C exp(2d |t|^2+2d r'^2), and d can be arbitrarily small. For large N, R_{N,x}(i) is nonzero and bounded away from zero since P_gamma(i) is nonzero.

For each such N, R_{N,x} is itself nonzero real LP of zero Gaussian coefficient and curvature at least m: truncate its tail first, use A82 on the real linear and good quadratic factors in h_N(x+D_t), and real translations from its canonical exponentials; take the locally uniform limit, nonzero by the value at i. The absolute controlled convergence justifies this limit, and the curvature passes at every real nonzero point as above. Factorization of the dual is now
\[
 G(x,t)=C_N e^{-\gamma x^2+b_N x}\,
    [p_N(x+D_t)R_{N,x}](t+b_N-2\gamma x).
\tag{1}
\]
To verify (1), first use a finite tail: the exponential e^{-gamma(x+D_t)^2+b_N(x+D_t)} is the scalar times translation e^{(b_N-2gamma x)D_t} followed by e^{-gamma D_t^2}; the factors commute, including p_N and the finite-tail canonical factors. The exact heat/translation identity is justified by the absolute rearrangement in A46 III (expand the Taylor series of the factors, with finite quadratic type against minimal type of P). Passage from finite tails to the full h_N follows by the same locally uniform estimates on the shifted-symbol derivative series and on the finitely many derivatives in p_N. Thus no unproved continuity of a general unbounded differential operator is used. Alternatively (1) follows from the Gaussian identity in A46 III and finite Leibniz differentiation.

The finite p_N(x+D) has real linear and good quadratic factors, since the nonreal parameters have squared imaginary part <=epsilon^2<m/3. Each preserves nonzero real LP and the curvature class by A82. We conclude, for **every real x**,
\[
 Q_x(t):=G(x,t)\text{ is nonzero real LP, zero Gaussian, }m(Q_x)\ge m.
\tag{2}
\]
This excludes the possibility that the exact dual vanishes identically in t at some x. It does *not* require G(z,t_0) to be nonzero identically in z at every fixed real tilt t_0.

Use the controlled g_N=e^{b_N z}r_N(z) approximants from A46 II §6, including the multiscale Gaussian product. Write G_N for their mixed transforms. For every fixed lower-half-plane t the finite approximation is zero-free in the closed upper z-half-plane by A82 strict orientation; its real exponential factor is zero-free. Hurwitz and (2) show that G(z,t) is nonzero as a function of z and has no zeros in the open upper half-plane; (2) supplies the real-axis nonvanishing as well. The conjugate assertion holds for upper t. For real t, any nonzero G(.,t) has only real zeros by the polynomial good-input theorem and local uniform convergence. At every real x, the quotient G_z(x,t)/G(x,t) is real meromorphic in t and Pick in its upper half-plane, as the locally uniform limit of the analogous finite quotients (denominator nonzero there by (2)). The quotient is unchanged by dividing G by any factor depending only on t.

## 2. Simplicity on the good core

### 2.1. Infinitely many genuine canonical zeros

Suppose g has infinitely many zeros, and fix any real tilt t_0 for which H(z)=G(z,t_0) is not identically zero. We show that H has no multiple real zero, hence is simple-real-rooted (constants allowed). Fix a hypothetical multiple real zero x. Use the genuine finite head factorization (1), not the artificial Gaussian roots. The head degree n_N tends to infinity. By Cauchy–Schwarz after removing a fixed finite head of the inverse-square sum,
\[
 |b_N|=o(\sqrt{n_N}).
\]
At fixed x the entire R_{N,x} satisfy a uniform bound C exp(d |t|^2) for any d>0 and |R_{N,x}(i)|>=c>0 for large N. Jensen's formula centered at i gives a uniform zero count O(1+R^2) in |t-i|<=R (apply the formula on radius 2R with R>=1; slightly perturb the radius if necessary). Therefore the order r_N of R_{N,x} at the real point u_N=t_0+b_N-2gamma x is O(1+|b_N|^2)=o(n_N). The constants depend on the fixed x,t_0, which is sufficient for this argument. Choose large N so r_N<=n_N.

Keep the Gaussian/exponential, tail and scalar C_N fixed, and replace p_N by p_N+v q with q(z)=(z-x)^{r_N}, v a small real parameter. The degree stays n_N for sufficiently small |v|, and all its zeros remain strictly inside the good strip |Im z|<sqrt(m/3) by finite polynomial root continuity, since epsilon has strict margin. The remaining tail zeros are unchanged. The resulting input has finite quadratic type and is a good real extended LP function. By realification for the reviewed curvature class (A82 and the controlled convergence in A46 III), its output at the real tilt is real-rooted or identically zero.

Linearity writes these outputs as H+v J. By (1), with q in place of p_N,
\[
 J(x)=C_N e^{-\gamma x^2+b_N x}
                  R_{N,x}^{(r_N)}(u_N)\ne0.
\tag{3}
\]
If H has order s>=2 at x with leading real coefficient c_s nonzero, rescale z=x+|v|^{1/s}w and divide by |v|. The rescaled output converges on compact w-disks to c_s w^s+sign(v)J(x). Choose a sign for which this polynomial has a nonreal root (s=2 choose same sign of constant and leading coefficient; s>=3 at least one sign, indeed both). Rouché on a small disk around such a nonreal root gives a nonreal output root for arbitrarily small real v. Since J(x) nonzero and v nonzero, these perturbed outputs are not identically zero. Contradiction. Thus every nonzero good-core output at a real tilt has only simple zeros. The proof also applies to z^r g for any finite r, since the augmented head and unchanged good tail satisfy the same conditions.

### 2.2. Finite genuine zeros and positive input Gaussian

This case has a shorter dual argument. For gamma>0, P_gamma has only simple real zeros. If a real zero at t=a has order s>=2, the positive-time heat limit as h->0 is
\[
 h^{-s}P_{\gamma-h^2}(a+h w)
    \longrightarrow c_s\sum_{j=0}^{\lfloor s/2\rfloor}
         \frac{s!}{j!(s-2j)!}w^{s-2j}
    =c_s e^{D_w^2}w^s.
\tag{4}
\]
Indeed use the analytic heat series e^{h^2 D_t^2}P_gamma, the semigroup inverse, and Taylor expansion in h,w. The first nonzero h-coefficient is exactly the displayed finite sum. Absolute convergence in a neighborhood follows from the minimal-type Cauchy bounds, so convergence is locally uniform in w. The limiting monic polynomial has zero coefficient of w^{s-1} and positive coefficient s(s-1) of w^{s-2}. If all roots were real, their sum would be zero, and their second elementary symmetric function would equal minus half their squared sum, nonpositive. Contradiction. Rouché would force a nonreal zero of P_{\gamma-h^2}, which is real LP for 0<h^2<gamma. This proves simplicity.

Real linear operators D+a preserve simplicity in the nonzero LP curvature class: at any root of simple U, (D+a)U=U' is nonzero, and away from roots of U the ratio L_U+a has strictly negative derivative at real points. A good quadratic also preserves simplicity. Set V=(D+a)U, W=((D+a)^2+c)U. At every zero nu of simple V, U(nu) nonzero, and the anti-Pick ratio W/V=L_V+a+c/(L_U+a) has residue 1-c/B_U(nu)>0 since c<=epsilon^2<m/3. Therefore W does not share these zeros, and at its real zeros the ratio is analytic with strictly negative derivative by the Herglotz representation. The ratio is nonconstant because V has a zero: V is zero-Gaussian LP with m(V)>=m>0, hence cannot have finitely many zeros (curvature of such a function tends to zero at real infinity). Thus W's zeros are simple. A82 supplies LP membership/nonzero and preserves curvature at every step. Formula (1) with tail 1 now shows that the exact Q_x itself has simple real zeros for every x. In particular ord_0 Q_x<=1, without requiring simplicity of G(.,0) first. If g has finite genuine zeros and gamma=0, eventual simplicity is already automatic as stated above.

## 3. Remove a possible common real tilt factor

In the infinite-zero case do not assume G(.,0) is nonzero. By (2), G is not jointly zero. Let r>=0 be the least t-Taylor order at 0 with coefficient not identically zero in z, and set
\[
 \widetilde G(z,t)=t^{-r}G(z,t)
\]
by analytic continuation through t=0. This is entire jointly, real on real pairs. It has the same strict half-plane orientation for nonreal t, Pick ratio G_z/G, and for real x its section \widetilde Q_x(t)=t^{-r}Q_x(t) is a nonzero real LP function of zero Gaussian coefficient (deletion of indexed real zeros). We do not need its curvature lower bound. By finite Leibniz,
\[
 \widetilde G(z,0)=\frac{1}{r!}P(D_z)(z^r g(z)).
\]
It is nonzero identically by choice of r and has only simple real zeros by §2.1, applied to the good input z^r g. At a real root x of \widetilde G(.,0), the implicit function theorem supplies a local z(t), real for real t, with z(0)=x. For Im t<0 the branch has Im z(t)<0 by strict orientation; it is not constant because \widetilde Q_x is not identically zero. Its first nonconstant Taylor term has real nonzero coefficient and order 1, since any order >=2 would attain imaginary parts of both signs in the lower half-disk. Thus \widetilde G_t(x,0)=-z'(0)\widetilde G_z(x,0) is nonzero. At every real x we have established
\[
 \operatorname{ord}_0 \widetilde Q_x\le 1.
\tag{5}
\]
In the finite genuine zero / positive gamma case take r=0 and \widetilde G=G; (5) follows from §2.2. No global factor deletion is needed in that case, even if G(.,0) were zero.

For exceptional p_* of degree k_*, the exact output
\[
 F(z)=P(D)(p_*g)(z)=
  [p_*(z+D_t)G(z,t)]_{t=0}
  =[(p_*^{(r)})(z+D_t)\widetilde G(z,t)]_{t=0}.
\tag{6}
\]
The last equality is just multiplication by t^r in the dual symbol: for every j>=r, D_t^j(t^r H)|_{t=0}=j!/(j-r)! D_t^{j-r}H(0), and for j<r it vanishes. The identical binomial identity holds with (z+D_t)^j, by Leibniz or conjugating D_t by e^{zt}. If k_*<r, F is identically zero. Otherwise divide p_*^{(r)} by its nonzero leading coefficient and denote the resulting monic real polynomial by p, degree k=k_*-r. A fixed scalar on F has no effect on zeros. This handles the possible identically-zero tilt without an illicit order bound on the unmodified dual. If k=0, F is proportional to \widetilde G(.,0), which is simple in §2.1. In §2.2 with r=0,k=0, the argument below also handles it directly: at a real zero Q_x(0)=0, its order is one, and strict orientation implies F has a simple zero (see last paragraph of §4's small-degree discussion).

## 4. Exact collision localization

We now apply Part I's finite-degree collision *test* to the entire \widetilde G. At fixed real x put Q=\widetilde Q_x, Phi(w)=Q(D_w)p(w), Phi_lambda(w)=[Q(t)/(t-lambda)](D_w)p(w). Equation (5) ensures nonzero polynomials of degree >=k-1 for k>=2, as in A46 I. Its proof of the Pick representation applies unchanged to the quotient \widetilde G_z(x,t)/\widetilde G(x,t)=G_z/G from §1, and its real poles are a subset of zeros of Q (after the global factor cancellation). Since that ratio is real meromorphic, its measure is atomic; the same compensated normal convergence after multiplication by Q justifies all finite jet evaluations. Exact differentiation in z,w of (6) at any real zero gives the same formula
\[
 F'(x)=(1+a_0)\Phi'(x)-\sum_\lambda v_\lambda\Phi_\lambda(x)
\]
(up to the fixed nonzero scalar). No polynomial approximation is invoked for this identity. All fixed-degree Jensen-disk, variance, and degree checks in A46 I depend only on Q being real LP with (5), not on its curvature or on G being a polynomial-exponential in z. Thus the exact same proof yields, at any real multiple root of nonzero F,
\[
 |L_{\widetilde Q_x}(i)+x|\le K_0
\tag{7}
\]
for a constant depending only on p. For completeness in degree k=1, if Q(0)=0, its order one means Phi is a nonzero constant, so x cannot be a zero. Otherwise Phi and all Phi_lambda are linear of nonzero slope; at a zero Phi' nonzero, Phi_lambda(x) nonzero by the derivative relation, and positive logarithmic curvature gives the same sign contradiction. Hence there are no real multiple roots in degree 1. In degree 0 in §2.2, if G(x,0)=0 then Q_x has order one in t; use the implicit function theorem instead for t=t(z) near x, since G_t(x,0) nonzero. This branch is real on the real axis. For Im z>0 its t cannot be in the lower half-plane by strict orientation, and cannot be real (if a nearby real tilt has nonzero output it is real-rooted; a possible identically-zero tilt is a constant branch). If the branch is nonconstant, its first nonconstant Taylor order must be 1, giving G_z(x,0) nonzero. If constant, G(z,0) vanishes identically by analyticity, which is excluded by the theorem's nonzero-output case. Equivalently this uses only nonnegative imaginary part in the upper half-disk, enough to exclude higher order. Thus degree 0 also gives simplicity. In §2.1 degree 0 was already handled directly.

For k>=2, restore the original exact section Q_x=t^r\widetilde Q_x. At any real multiple root (7) gives
\[
 |L_{Q_x}(i)+x|\le K_0+r.
\tag{8}
\]
The key observation is that A46 II §7 localizes the *slope condition itself*: for the controlled finite approximants Q_{N,x}(t)=g_N(x+D_t)P(t), for any fixed bound K there is R_K so that
\[
  |L_{Q_{N,x}}(i)+x|\le K\quad\Longrightarrow\quad |x|\le R_K
\tag{9}
\]
for all sufficiently large N. This is exactly the near/far transport proof: after assuming the bound, no subsequent step uses F_N(x)=F_N'(x)=0. All parameters of the proof are uniform in N and real x; the strengthened |a|>=32 is automatic for large |x|. For finite gamma=0 the result was trivial and (9) is not needed.

For every fixed real x, Q_{N,x}->Q_x locally uniformly with derivatives by the controlled mixed-series convergence. Since Q_x(i) is nonzero by §1, the logarithmic derivatives at i converge. At a real multiple root satisfying (8), take N large enough (allowed to depend on x) so the finite approximation satisfies the slope condition (9) with K=K_0+r+1. Therefore |x|<=R_K, with a radius independent of x. This proves all real multiple roots of nonzero F belong to a compact interval. A nonzero entire function has only finitely many zeros there, counted with multiplicity. A46 III already supplies finitely many nonreal roots. Combining gives eventual simplicity and finite joint defect. For a compact monic family of fixed degree k_*, r depends only on P,g, so the normalized rth derivatives form a compact monic family of fixed degree k_*-r when k_*>=r. The constant K0 in (7) is uniform by the original collision lemma; (9) is uniform as well. If k_*<r all outputs are zero. Degrees 0 or 1 above have no multiple real roots. In the finite-zero gamma=0 case each nonzero output, after dividing the common real exponential, has fixed polynomial degree and fixed nonzero leading coefficient: the order of the fixed symbol at the fixed exponential coefficient determines the same degree loss for all monic p (or all outputs vanish if input degree is smaller). Its other coefficients vary continuously over the compact family, so the elementary monic root bound is uniform. This proves the claimed uniform compact localization in all cases.

## 5. Formal finite algebra and scope

[BrandenCollision96.lean](../sims/BrandenCollision96.lean), verified locally with Lean 4.36.0-rc2, proves 17 declarations with standard axioms only: generic ring identities for the reciprocal numerator, denominator, transport correction and collision derivative; arbitrary-length rational elementary-symmetric sum-of-squares obstruction in (4); rational sign and far-step error inequalities. The proof of (4) uses the same elementary identity over real roots; the formalized algebra is not a kernel proof of the analytic heat limit. No claim is made that the entire theorem has been formalized in Lean.

This extends the zero-Gaussian unbounded-gap branch to the multiplicity conclusion that is classical for positive Gaussian coefficients (Ki–Kim) and established separately for the positive-shift branch in this dossier. It gives a uniform compact location bound for real collisions; A14's concurrent theorem gives an abstract uniform numerical joint defect count by a distinct method. Neither is an explicit sharp numerical multiplicity budget. Source scope/priority of the full Brändén–Chassé §6(2) original remains a separate gate; no count increment for this companion.

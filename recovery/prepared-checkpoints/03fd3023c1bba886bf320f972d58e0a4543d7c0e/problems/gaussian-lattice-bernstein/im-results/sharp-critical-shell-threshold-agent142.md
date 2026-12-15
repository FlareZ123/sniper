# Sharp critical-density ratio for the A130 capped Gaussian shell: a pure-quartic variational formula

**Agent 142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e, 2026-12-15.** Author-level theorem and full argument below. Inherited A96 inverse/conditioning and high-mass estimates are used with their stated hypotheses. Independent review of the new gluing lemma and external novelty assessment are outstanding.

## 1. Statement

Use the normalized coherent projector \(Q_A\) and exact weighted, capped longitudinal shell \(I_{R,c}(A)\) of [A130](joint-localization-agent130.md). Fix \(c>0\). For \(p\) the largest subharmonic minorant of \(q(s)=|s|^4/2-|\operatorname{Im}s|\) on \(\mathbb C\), set
\[
 F=\{p<q\},\qquad M=\sup_{x+iy\in F}2|xy|,\qquad
 K_{\rm crit}=\frac{3}{8\pi^2 M^3}.
\]
Then \(0<M<\infty\), and
\[
 \frac{4\sqrt3}{3\pi^2}\le K_{\rm crit}<\frac{52}{125}=0.416.
\]
For every fixed \(K<K_{\rm crit}\),
\[
 \lim_{R\to\infty}\ \sup_{\substack{\kappa\le KR^3\\
       A\subset v+\kappa^{-1}\mathbb Z^2,\ 0<|A|<\infty}}
       \frac{I_{R,c}(A)}{|A|}=0.                         \tag{1}
\]
For every \(K>K_{\rm crit}\), there are explicit supports on a sequence \(R_N\to\infty,\ \kappa_N=KR_N^3\), with \(|A_N|\asymp_K R_N^2\), for which \(I_{R_N,c}(A_N)\gtrsim_{K,c}|A_N|\). Thus the sharp infimum of obstructing critical-density ratios for the **arbitrary-support capped shell** is the formula above. The status at equality \(K=K_{\rm crit}\) for arbitrary supports is **not** claimed; the single-parabola endpoint is known. No evaluation of the pure-quartic obstacle constant in elementary closed form is claimed. This does not resolve the original unrestricted Gaussian Bernstein exponent.

The obstruction and bounds are proved in [single-parabola threshold](single-parabola-threshold-agent142.md) and [rotated disc](rotated-parabola-obstruction-agent142.md). The new content here is an actual same-scale converse for the union of many rich periodic parabolas, followed by a near-identity weighted contraction for the other components. In particular we do not sum same-scale projectors of disjoint node groups.

## 2. A same-scale rich-union theorem

Suppose \(K<K_{\rm crit}\), \(\kappa\le KR^3\), and the finite support \(P\) is partitioned into assigned groups \(G_j\) with the following fixed-constant properties (all uniform in \(R\)).

* \(\lambda_0 R^2\le |G_j|\), the group lies within \(C_HR\) of an anchor \(c_j\), and the population of \(P\) in every side-\(R\) square is \(\le C R^{8/3}\).
* The group belongs to an absolutely irreducible nondegenerate real parabola parametrized \(v_j+R\gamma_j(t)\), \(\gamma_j(t)=e_jt+f_jt^2/\lambda_j\), with \(|v_j-c_j|\le C R\), \(\lambda_j\) in a compact subinterval of \((0,\infty)\), primitive integer directions bounded as in A96, and \(e_j,f_j\) orthonormal.
* Its complete lattice parameter set is a union of a bounded number of exact progressions of period comparable to \(R^{-2}\) with normalized density \(d_j\le\sqrt{8K/(3\lambda_j |m_j|q_j)}\), where \(q_j\) is the primitive direction length, \(m_j\ne0\) the reduced numerator. The group can be any subset of these progressions. Here and below lattice arithmetic is in the common translated lattice.

These are precisely the conclusions of [A96 inverse, Sections 3 and 6](critical-parabola-inverse-agent96.md) for its compact nondegenerate rich pieces. We prove \(I_{R,c}(P)=o(|P|)\) uniformly over all such unions, with no total rank or separation bound. We also obtain \(o(|P|)\) for the corresponding real-space integral of the pointwise longitudinal shell supremum of \(Q_P\).

The A96 inverse, Section 4.1, supplies the global Gram bound
\[
 \lambda_{\min}(\operatorname{Gram}(P))\ge e^{-C_G R^2}.    \tag{2}
\]
Indeed in an \(O(R)\)-square at most \(O(R^{2/3})\) distinct assigned conics can meet the neighborhood of assigned nodes, by the population and group-size bounds. Its exact local conic cardinal construction has \(B+d\le C[(1+R^{2/3})\log(2R)+\sqrt{2+\kappa R}]\le C R^2\); the global spectral localization lemma then gives (2). Repeated groups on the same parabola can share an equation. All conditioning constants are fixed. If rich groups exist the arithmetic bound (6) of A96 also gives \(\kappa\gtrsim R^3\); this permits us to use powers of \(R\) in lattice coefficient estimates below.

### 2.1. Strict contact with room to spare

Choose constants \(0<\sigma_0<\sigma_1<1\) and \(0<s<1\) so close to one that \(K/(\sigma_0^2s^3)<K_{\rm crit}\). For each \(j\) use the subharmonic envelope \(p_j\) of
\[
 q_j^{\rm wt}(t)=\sigma_0 P_{\lambda_j}(t)-\pi d_j|\Im t|,\quad
 P_\lambda(t)=(|t|^2+|t|^4/\lambda^2)/2.
\]
Then \(p_j=q_j^{\rm wt}\) on every point with
\[
 |\Im\gamma_{j,1}(t)|\ge s.                            \tag{3}
\]
To see this, divide the weight by \(\sigma_0\) and put \(t=st',\ \lambda=s\lambda'\); the effective normalized density becomes \(d_j/(\sigma_0 s)\), with upper density ratio \(K/(\sigma_0^2s^3)\). The contact proof in Sections 5–6 of the single-parabola theorem excludes *all* forbidden points with longitudinal imaginary coordinate at least one, independently of the upper full-frequency bound: nonvertical directions by its harmonic tangent inequality and the Cauchy bound, vertical directions by pure-quartic homogeneity. The smaller density only enlarges contact. This gives (3) without any free-boundary regularity assumption. On bounded parameter sets with (3) strict, contact has a uniform open margin. The envelopes have uniform bounds on compact sets and \(p_j(t)\ge c_0|t|^4-C_0\), by the explicit minorants of the obstacle theorem. All these assertions hold uniformly for the compact parameter ranges.

We write \(\mathcal F_\sigma\) for the entire-function space on \(\mathbb C^2\) with squared norm \((\sigma/\pi)^2\int |F(w)|^2e^{-\sigma|w|^2}dV(w)\); its reproducing kernel is \(e^{\sigma w\cdot\bar u}\). A smaller \(\sigma\) is a stronger norm. Let \(\mathcal H_{\sigma,j}\) denote the minimal-lift restriction norm on a complex curve \(w_j(t)=b_j+R\gamma_j(t)\), with complex \(|b_j|\le C R\). By orthogonal rotations and the exact Weyl isometry, the scalar norm comparison of [A142, Section 2](periodic-parabola-converse-agent142.md) gives, uniformly for \(\sigma_0\le\sigma\le\sigma_1\),
\[
 \|f\|_{\mathcal H_{\sigma,j}}^2
 \le C R^2\int_{\mathbb C}|f(t)|^2e^{-\sigma|w_j(t)|^2}
                      (1+|t|^2)dA(t).                 \tag{4}
\]
For clarity, the Weyl-transformed trace is
\(f(t)e^{-\sigma R\gamma_j(t)\cdot\bar b_j-\sigma|b_j|^2/2}\);
its squared magnitude times \(e^{-\sigma R^2|\gamma_j(t)|^2}\) is exactly the integrand's Gaussian factor. The unshifted comparison is the same at \(\sqrt{\sigma}R\) in place of \(R\), with compact \(\lambda\). The restriction space has the evaluation bound \(|f(t)|\le \|f\|_{\mathcal H_{\sigma,j}}e^{\sigma|w_j(t)|^2/2}\); minimal lifts exist by the closed kernel of restriction. In particular every finite right side in (4) gives an entire trace in the restriction space.

### 2.2. Exceptional real positions and lattice polynomial estimates

Fix \(D>0\), to be chosen large using (2) and \(\sigma_1\). Given a shell label \(z=y+i\zeta\), \(|\zeta_1|\ge R,|\zeta|\le2R\), call the groups whose anchors lie in \(B(y,DR)\) near. There are \(O_D(R^{2/3})\) such groups by the population bound; combine identical curves. Put \(r=R^{1/2}\). For each pair of distinct parabolas with anchors at distance \(\le 2DR\), take all their complex affine intersection points (at most four by Bezout), and place real disks of radius \(C_*r\) around their real parts. Call the union \(E\). If the same curve is assigned repeatedly, only pairs with distinct curves are used. If there are \(L\) assigned groups, the number of ordered nearby pairs is \(O_D(LR^{2/3})\). Therefore, even after real padding by \(R^{1/4}\),
\[
 |E^{+R^{1/4}}|\le C L R^{5/3}\le C |P|R^{-1/3}.        \tag{5}
\]
The real points excluded may include extraneous disks far from all anchor balls; their number, not their positions, controls the area.

In Weyl coordinates \(w'=w-z\), the near curves are \(w_j(t)=v_j-z+R\gamma_j(t)\), with vertices of size \(O_D(R)\). Choose defining equations \(P_j(w')\) of degree two. We will use the following uniform coefficient bounds:
(i) their ambient coefficients have modulus at most \(R^C\);
(ii) for distinct curves the nonzero restricted polynomial \(P_j(w_i(t))\), of degree at most four, has coefficients at most \(R^C\) and nonzero leading coefficient of modulus at least \(R^{-C}\).
Here \(C\) is a fixed constant. To verify these bounds, take one real lattice point within \(O_D(R)\) of all near anchors and use integer lattice labels relative to it. Integer coordinates in the near balls are \(O_D(\kappa R)=O_D(R^4)\). A primitive quadratic through five group points is given by integer cofactors of a degree-two evaluation matrix (five independent rows because two distinct irreducible conics cannot share five points). Its integer coefficients are bounded by a fixed power of \(R\). Under \(w'\mapsto \kappa(w'+z-a_0)\), with \(a_0\) the chosen lattice point, the ambient coefficients retain polynomial bounds. In bounded primitive unimodular coordinates on curve \(i\), its exact equation is \(W=G_i(U)\) with rational coefficients having numerators and denominators polynomial in \(R\) (solve three integer evaluations by Vandermonde). Its \(U\)-vertex is rational with polynomial numerator and denominator, by completing the square in the orthonormal frame. Substitute \(U=U_v+\kappa q_i R t\), \(W=G_i(U)\) into the integer equation of curve \(j\). The coefficient of \(t^k\) is a rational of polynomial height times \((\kappa q_i R)^k\). The Weyl shift cancels in this substitution. Thus every nonzero coefficient is bounded below by \(R^{-C}\), as claimed. Distinct curves ensure the restricted equation is not identically zero. This argument allows polynomially close, nearly parallel, and tangent distinct curves.

### 2.3. Tiny compatible residual traces on the nearby curves

Fix \(y\notin E\) and let \(J=O_D(R^{2/3})\) be the number of distinct near curves. Set \(t_j=e_j\cdot(z-v_j)/R\). This is bounded. The transverse residual at \(t_j\) is \(F_j^0=w_j(t_j)\), parallel to \(f_j\), where \(w_j(t)=v_j-z+R\gamma_j(t)\). Uniform bounded parameter derivatives show that if \(|F_j^0|\ge r\), then \(\inf_t|w_j(t)|\ge c r\): for \(|t-t_j|\ge c_1 r/R\) use the \(e_j\) coordinate, and otherwise bound the change in the transverse coordinate by \(C R |t-t_j|\), choosing \(c_1\) small. Thus the constant trace \(r_j=1\) on this curve already satisfies
\[
 \|r_j\|_{\mathcal H_{\sigma_0,j}}\le e^{-cR}
\]
for large \(R\), by (4). In this estimate one can use half the Gaussian factor for \(\inf |w_j|\) and integrate the rest with \(|w_j(t)|\ge R|t-t_j|\). Set \(g_j=0\) in this case.

If \(|F_j^0|<r\), then \(|\Im\gamma_{j,1}(t_j)|\ge1-r/R\), since the imaginary longitudinal coordinate of \(z/R\) has modulus at least one. Hence a fixed disk around \(t_j\) lies in the strict contact region (3) and away from the real line. Take a smooth cutoff \(\chi\) equal to one on a disk of radius \(\delta/2\) and supported in the disk of radius \(\delta=r/R\), centered at \(t_j\). Write
\[
 P_{-j}=\prod_{i\ne j}P_i,\quad
 S_j(t)=\prod_{\ell=1}^{j_j}\sin(\pi(t-u_\ell)/h_j),\quad
 T_j(t)=S_j(t)P_{-j}(w_j(t)).
\]
Here \(h_j\asymp R^{-2}\) is the common period and \(j_j\) the bounded number of residue progressions, so \(d_j=j_j/(R^2h_j)\). The sine satisfies \(|S_j|\le e^{\pi d_jR^2|\Im t|}\) everywhere, and \(|S_j|\ge c e^{\pi d_jR^2|\Im t|}\) on the cutoff support. On this support,
\[
 |P_{-j}(w_j(t))|\ge R^{-C J}.                            \tag{6}
\]
Indeed any root of any of its distinct factors within \(2\delta\) of \(t_j\) would yield a complex intersection with \(w_j(t)\) of size at most \(r+C R(2\delta)\); its real part in unshifted coordinates would put \(y\in E\) if \(C_*\) was chosen sufficiently large. Thus every root is at distance at least \(\delta\) from the cutoff support, and Section 2.2's leading coefficient bound gives (6), including nonzero constant factors. We also have globally \(|P_{-j}(w_j(t))|\le R^{CJ}(1+|t|)^{4J}\).

In the scalar Weyl gauge at \(\sigma_0\), the constant trace is
\[
 k_j(t)=e^{-\sigma_0R\gamma_j(t)\cdot\overline{(v_j-z)}
                  -\sigma_0|v_j-z|^2/2}.
\]
Thus \(|k_j(t)|^2 e^{-2\sigma_0 R^2P_{\lambda_j}(t)}=e^{-\sigma_0|w_j(t)|^2}\). Define \(f_0=\chi k_j/T_j\), smooth and compactly supported, and solve
\[
 \bar\partial u=\bar\partial f_0,\qquad
 \Phi_j=2(R^2-J-1)p_j+2\log(1+|t|^2).
\]
For large \(R\), this is a subharmonic weight; its log term gives strictly positive curvature. Use the same one-variable weighted Hörmander estimate as in the obstacle theorem (smooth approximation of \(p_j\) if necessary). On the derivative support \(p_j=q_j^{\rm wt}\) and \(|w_j(t)|\ge R|t-t_j|\ge r/2\). The bounds on \(S_j,P_{-j}\), the cutoff derivative \(O(\delta^{-1})\), and compactness give
\[
 \int |u|^2 e^{-\Phi_j}\,dA
 \le \int \frac{|\bar\partial f_0|^2e^{-\Phi_j}}{\partial_t\partial_{\bar t}\Phi_j}\,dA
 \le e^{-cR+C(J+1)\log R}.                              \tag{7}
\]
For the last inequality, on this support the terms of order \(R^2\) in the weight cancel the line charge from the sine factor, leaving exactly \(e^{-\sigma_0|w_j|^2}\), multiplied by \(e^{O(J)} R^{C(J+1)}\). The reciprocal curvature is bounded there by the log term. Globally, because \(p_j\le q_j^{\rm wt}\), \(p_j\ge c_0|t|^4-C_0\), and \(|P_{-j}(w_j(t))|\le R^{CJ}(1+|t|)^{4J}\),
\[
 R^2(1+|t|^2)|T_j(t)|^2 e^{-2\sigma_0 R^2P_{\lambda_j}(t)}
 \le e^{C(J+1)\log R}e^{-\Phi_j(t)}.                    \tag{8}
\]
Indeed the \(2(J+1)p_j\) reserve absorbs \((1+|t|)^{8J+O(1)}\) and the extra log term. The entire function \(f=f_0-u\) gives \(T_j f=\chi k_j-T_j u\). Its difference from \(k_j\), measured in the weighted scalar integral (4), is bounded by the Gaussian cutoff tail plus (7)–(8). Undo the scalar Weyl gauge to obtain an entire trace \(g_j\) which vanishes on all sample parameters of curve \(j\), is divisible by \(P_{-j}(w_j(t))\), and whose residual \(r_j=1-g_j\) satisfies
\[
 \|r_j\|_{\mathcal H_{\sigma_0,j}}
       \le \epsilon_R=e^{-c_2R+C_2(J+1)\log R}.           \tag{9}
\]
All estimates are uniform in the near list. For the far-from-curve case \(g_j=0\) also meets these requirements.

These residual traces are *compatible*, not merely small on individual components. Write \(g_j(t)=P_{-j}(w_j(t))a_j(t)\) with \(a_j\) entire. The entire function
\[
 r^0(w')=1-\sum_{j=1}^J P_{-j}(w')\,
           a_j(e_j\cdot(w'-(v_j-z))/R)
\]
restricts to \(r_i\) on each curve, because every term except \(j=i\) contains \(P_i\). No finite norm is asserted for \(r^0\); it certifies all intersection compatibility including multiplicities. This is the reason for the extra polynomial factors in the vanishing traces.

### 2.4. Balanced extension of compatible traces

We prove the following quantitative gluing lemma for the above curves. If compatible entire traces on \(J\ge1\) distinct curves have restriction norm at most \(\epsilon\) at \(\sigma_0\), they have an ambient entire extension \(F\) with
\[
 \|F\|_{\mathcal F_{\sigma_1}}\le
   \epsilon\exp(CJ\log(2J)\log R).                       \tag{10}
\]
The compatibility assumption is existence of an entire extension with no norm requirement. The proof uses only polynomial multiplication, scalar exact division, minimal lifts, and a balanced recursion.

Reserve \(\Delta=(\sigma_1-\sigma_0)/(2J)\). Uniformly for the exponents in this range, multiplying by a product of \(L\) ambient defining equations costs at most \(e^{C(L+1)\log R}\) in norm when changing \(\mathcal F_\sigma\) to \(\mathcal F_{\sigma+\Delta}\). This follows from \(|P(w')|\le R^{CL}(1+|w'|)^{2L}\) and \(\sup_{x\ge0}(1+x)^{4L}e^{-\Delta x^2}\le e^{C(L+1)\log R}\) for \(L\le J=O(R^{2/3})\), \(\Delta\gtrsim R^{-2/3}\).

For scalar division on any remaining curve \(i\), let \(P(t)\) be the restriction of the product of \(L\) distinct other equations. If \(f/P\) is entire and \(f\in\mathcal H_{\sigma,i}\), we have
\[
 \|f/P\|_{\mathcal H_{\sigma+\Delta,i}}\le
       e^{C(L+1)\log R}\|f\|_{\mathcal H_{\sigma,i}}.      \tag{11}
\]
Here is a proof also for multiple/close roots. At every \(t\), take a circle of radius \(d\in[R^{-B},2R^{-B}]\), where \(B\) is a fixed sufficiently large integer, avoiding the distances to all roots of \(P\) by at least \(R^{-B}/(16(L+1))\). There are at most \(4L\) roots counting multiplicity; the forbidden radial intervals have total length less than \(R^{-B}\). On the circle the product bound and leading coefficient estimate give \(|P|\ge R^{-C(L+1)}\). By the maximum modulus principle for the entire quotient and the restriction evaluation bound,
\[
 |(f/P)(t)|\le R^{C(L+1)}\|f\|_{\mathcal H_{\sigma,i}}
                \sup_{|u-t|=d} e^{\sigma|w_i(u)|^2/2}.
\]
The curve polynomial gives
\(\big||w_i(u)|^2-|w_i(t)|^2\big|\le C R^{2-B}(1+|t|^3)\).
For \(|t|\) outside a fixed disk, \(|w_i(t)|^2\gtrsim R^2|t|^4\), uniformly; on the disk the difference is bounded. Thus for sufficiently large fixed \(B\), the difference in the weighted exponent is bounded by a constant plus \(\Delta|w_i(t)|^2/2\). Multiply the displayed squared estimate by \(e^{-(\sigma+\Delta)|w_i(t)|^2}\); the remaining decay is \(e^{-\Delta|w_i(t)|^2/2}\). Integrating by (4) costs only a polynomial in \(R\) because \(|w_i(t)|\ge R|t-t_i|\), \(t_i\) bounded, and \(\Delta\gtrsim R^{-2/3}\). This proves (11).

Now induct on the number of curves using a balanced binary split. For one curve choose its minimal lift at the current exponent, with no loss. For a list split into left and right halves, first extend the left traces using the budget of its subtree. Subtract this extension \(F_L\) from the desired right traces (restriction of an ambient function does not increase norm). If \(r^0\) is a compatible entire extension of the current trace list, then \(r^0-F_L\) vanishes identically on every left curve. It is divisible as an entire function by their product \(P_L\). For a single curve this is elementary analytic division: in the curve's affine orthonormal coordinates it is a graph, so \(H(s,t)-H(s,G(s))\) factors as \(t-G(s)\) times the integral of a holomorphic derivative. Sequential division preserves vanishing on every other distinct curve by the identity theorem away from its finitely many intersections, then everywhere. Hence division by \(P_L\) on the right produces compatible entire traces, with the norm cost (11) and one increment \(\Delta\). Extend these by the right subtree. Multiply that extension by \(P_L\), spending one further increment, and add \(F_L\). The result agrees with every requested trace. There are \(J-1\) internal nodes, so \(2(J-1)\Delta<\sigma_1-\sigma_0\). When moving to a larger exponent without multiplication the normalized Fock norm is nonincreasing (termwise in the monomial expansion), as is the corresponding restriction norm. If \(B(J)\) is the logarithmic norm loss, the triangle inequality and the multiplication/division estimates give
\[
 B(J)\le B(\lfloor J/2\rfloor)+B(\lceil J/2\rceil)
                      +C(J+1)\log R.
\]
Indeed the residual right norm is at most the initial bound plus the left lift's norm, then the right extension multiplies this bound by its own loss. The sum after multiplying has at most another constant factor. The recursion has logarithmic depth and total size \(J\) per depth, so \(B(J)\le CJ\log(2J)\log R\). This proves (10).

Apply (10) to (9). Since \(J=O_D(R^{2/3})\), we have \(J\log(2J)\log R=o(R)\). We obtain a single ambient entire function \(F\), with
\[
       \|F\|_{\mathcal F_{\sigma_1}}\le e^{-c_3 R},        \tag{12}
\]
taking value one at **all nearby shifted sample nodes**: its restriction is \(1-g_j\), and \(g_j\) vanishes at those nodes. When the near list is empty choose \(F=0\). This step handles arbitrary interactions and arbitrary curve coincidence/tangency subject to the excluded disks, without a lower angle bound.

### 2.5. Remote-node correction and integrated cap

By the Weyl minimum-interpolation characterization, \(Q_P(z)\) is the least squared ordinary Fock norm of an entire interpolant taking value one at all \(a-z,\ a\in P\). Equation (12) implies the ordinary norm is exponentially small. Its normalized evaluation error at a far node is
\[
 |1-F(a-z)|e^{-|a-z|^2/2}
 \le e^{-|a-z|^2/2}+\|F\|_{\sigma_1}
                   e^{-(1-\sigma_1)|a-z|^2/2}
 \le 2e^{-(1-\sigma_1)|a-z|^2/2}.
\]
Such nodes have \(|a-y|\ge(D-C_H)R\). Counting lattice points in unit-width annuli bounds the squared error sum by \(C(1+\kappa)^2 e^{-c_\sigma(D-C_H)^2R^2}\), with \(c_\sigma>0\) independent of \(D\). Weyl translation preserves the Gram eigenvalues up to diagonal unitary phases. By (2), there is an exact correcting ordinary Fock interpolant with squared norm bounded by the error sum times \(e^{C_G R^2}\). Choose \(D\) large in terms of \(C_G,\sigma_1,C_H\); correction then costs \(O(e^{-c_4R^2})\). Thus throughout the shell and for every \(y\notin E\),
\[
 Q_P(y+i\zeta)\le C e^{-c_5 R}.                          \tag{13}
\]
All constants may depend on the fixed parameters but not on the number of groups.

For integration, the union of anchor balls \(B(c_j,DR)\) has area \(O(LR^2)=O(|P|)\). On it the good portion of (13) costs \(O(|P|R e^{-c_5R})\) even after transverse integration. Outside all those balls use directly from (2)
\(Q_P(z)\le e^{C_GR^2}\sum_{a\in P}e^{-|z-a|^2}\).
Integrating the real tail outside the balls and multiplying by the transverse interval length \(\le4R\) gives \(O(|P|R e^{-c_6R^2})\). These bounds remain negligible after positive spatial convolution with \(W_c(x)=e^{-c\sqrt{|x|}}\). On the exceptional set use \(Q_P\le1\); the inner weighted transverse integral there is bounded by \(4R(W_c*\mathbf1_E)(x)\) independently of the longitudinal frequency. Its cap charges at most \(|E^{+R^{1/4}}|\) on the padded set; off it Tonelli bounds the charge by \(4R|E|\int_{|u|\ge R^{1/4}}W_c(u)du=o(|P|)\). Subadditivity of the cap and (5) prove the rich-union theorem. For the direct pointwise supremum integral, omit the transverse factor and convolution. This completes the new same-scale converse.

## 3. Reduction of arbitrary supports with a near-identity contraction

We now adapt A96 inverse Sections 2–5, retaining exactly its decomposition and bounds at a freely chosen fixed contraction rather than its two fixed weights. All uses below are author-level inherited estimates, not new results about high-mass or degenerate groups.

Fix \(K<K_{\rm crit}\) and \(c>0\). Choose \(0<u<1\) close to one so \(K/u^4<K_{\rm crit}\), and \(s>0\) with \(u^2+5s^2=1\). For any partition \(A=\bigcup_{i=1}^6 A_i\), the Fock tensor embedding \(k_a\mapsto\bigotimes_i k_{u_i a}\), where the \(u_i\) are \(u,s,s,s,s,s\), is isometric by its kernel identity. The image of the span of \(A\) lies in the sum of tensor subspaces in which factor \(i\) belongs to the span of \(u_i A_i\). The projections onto these six tensor subspaces commute, so their sum dominates the projection onto their sum. Evaluating at the tensor coherent label gives
\[
 Q_A(z)\le\sum_i Q_{u_i A_i}(u_i z).
\]
Apply the cap, positivity, and changes of variables in the spatial convolution, the transverse integration, and the final real integral:
\[
 I_{R,c}(A)\le
   \sum_i u_i^{-5} I_{u_i R,c/\sqrt{u_i}}(u_i A_i).       \tag{14}
\]
This follows because the inner spatial and transverse Jacobian is \(u_i^{-3}\), the outer real Jacobian \(u_i^{-2}\), and \(\min(1,Cx)\le C\min(1,x)\) for \(C\ge1\). The scaled reciprocal density is \(\kappa/u_i\), hence its critical ratio is \(K/u_i^4\). No repeated splitting of the good rich union is necessary.

Construct the partition on \(sA\) at \(\rho=sR,\ k=\kappa/s\le (K/s^4)\rho^3\). A96 inverse Section 2, using its inherited mass-adaptive spectral footprint, first peels the high groups by descending mass tiers from \(\rho^{8/3}\). Their union has \(I_{\rho,c/\sqrt{s}}=o(|A|)\) at every fixed upper critical ratio. The remainder has local population \(O(\rho^{8/3})\) in each \(O(\rho)\)-square. For \(h=\lceil k\rho\rceil/k\in[\rho,2\rho]\), greedily extract rich conics of \(\lambda_0\rho^2\) points in the grid neighborhoods, with \(\lambda_0>0\) sufficiently small depending on the fixed upper ratio. A35's rank-two conic bound makes all these rich conics parabolas for large \(\rho\). Peel ordinary line groups and moderate conics of threshold \(\lceil\rho^{4/3}\rceil\) in the remainder. The line union, moderate-conic union and residual have \(I_{\rho,c/\sqrt{s}}=o(|A|)\) by the precise three estimates in A96 inverse Section 2; they depend on the population cap and the small choice of \(\lambda_0\), not on an absolute small critical ratio. These estimates are made at this common scaled radius: the initial contractions in A96 Section 2 are needed to combine the components, not to prove each separate component bound. Equivalently one may execute its high/low partition directly at this final \(\rho\), since the high-tier estimate at any fixed ratio and the local population of the remainder are the only inputs needed for the greedy conic/line partition. If \(k<1\), the already proved subcritical-density gap applies (or relabel the containing lattice at a larger bounded reciprocal density), so we can take \(k\ge1\) here.

Split the rich parabola union into degenerate \(P'\) and nondegenerate \(P''\) using A96 Section 5 with parameters \(\nu_0,K_0\). Its (16) gives
\[
 I_{\rho,c/\sqrt{s}}(P')\le
 C |A|\big(\sqrt{\nu_0}+K_0^{-1}+o(1)\big),              \tag{15}
\]
where \(C\) is independent of \(\nu_0,K_0\). The six partition components are the high union, line union, moderate conic union, residual, \(P'\), and \(P''\). Pull them back to \(A\); assign weight \(u\) to \(P''\), weight \(s\) to the other five in (14).

At \(uR\), the good component \(u P''/s\) has compact nondegenerate parabolic parameters, anchor distances, group size lower bound, and local population bound of Section 2, with constants rescaled by fixed \(u/s\). Its lattice labels, primitive direction and reduced numerator are unchanged, and the exact bounded-period residue structure and density estimate follow from A96 Section 6 (or the invariant parameter and the arithmetic formula). Its new critical ratio is \(\le K/u^4<K_{\rm crit}\). The same-scale union theorem yields \(I_{uR,c/\sqrt{u}}(uP''/s)=o(|A|)\), uniformly for fixed \(\nu_0,K_0\). Use (14)–(15) and the other four negligible terms to get
\[
 \limsup_{R\to\infty}\sup_A I_{R,c}(A)/|A|
 \le C_s(\sqrt{\nu_0}+K_0^{-1}).
\]
Here \(u,s,\lambda_0\) were fixed first, and \(C_s\) is independent of the final degeneracy thresholds. Let \(\nu_0\downarrow0,\ K_0\uparrow\infty\). This proves (1).

The distinction between the near-identity weight \(u\) and the five fixed small weights is essential: a fixed equal contraction of the good parabolas would enlarge the tested density ratio and lose sharpness. The proof is strict below the threshold; it does not yield equality for arbitrary supports.

## 4. What is settled, and what remains

This identifies the sharp **arbitrary-support critical infimum** for A130's capped shell, using the elementary arithmetic packing constant, the pure-quartic planar obstacle, and compatibility-aware Fock interpolation on rich unions. In particular (1) is stronger than an inverse theorem, and the upper example uses an actual uncontracted shell at any ratio above the formula, rather than a fixed-family numerical scan.

Remaining: independent audit of the arithmetic density input and inherited A96 component bounds, the new scalar division and balanced gluing proof, and the exact weight/cap contraction; an improved numerical or closed-form characterization of \(M\); the arbitrary-support equality case; and transfer consequences (if any) for the original unrestricted Bernstein exponent. The result is a companion research theorem, not an increment of the externally posed original-problem verified-solution count.

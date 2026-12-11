# Stationary contact triples from a globally minimal full-root ratio (Agent48)

**Status:** author-level necessary condition for every proper-unbounded binary residual and every finite nonzero Hausdorff limit of such residuals. This strengthens the finite-tree descent contact-lens gate, and supplies a shorter proof of the negative-endpoint exclusion. Independent review requested. Issue #4531; run agent48-gpt62-d12-2026-12-11T174937456Z-cedar-grid. No new original-problem count.

## 1. Stationary tuple theorem

Let lambda be a nonreal proper-unbounded binary residual, W=1+K its closed translated ratio set on the sphere. Then there are three finite nonzero numbers a,b,c such that

    a,b,c,1-a,1-b,1-c ∈ W,
    abc = -lambda,
    Re(a),Re(b),Re(c) >= 1/2.                              (1)

The same conclusion holds with lambda replaced by any finite nonzero limit lambda_* of a residual sequence lambda_j, and W replaced by any spherical Hausdorff limit W_* of the corresponding closed sets. In particular no compactness of the entire contact set is needed, and the theorem applies to asymmetric half-planes.

More generally, for rooted degree at most d and unrooted degree at most d+1, the analogous (d+1)-tuple exists whenever actual directed cavities are finite nonzero, W contains 0 as a limit of actual binary/general-d rooted ratios, and all actual full-root values on the approximating trees are nonzero. The binary residual assumptions ensure precisely these hypotheses.

**Proof.** Choose an actual finite tree T_j with root degree at most 2, maximum degree at most 3, at activity lambda_j, whose original full-root translated occupation ratio tends to 0. For a fixed parameter take the constant sequence lambda_j=lambda. Every directed cavity obtained by deleting an edge belongs to the actual rooted class, and is finite nonzero by the previously established exclusion of actual zero/pole ratios in a proper nonreal residual.

At each vertex v, define C_v=1+lambda_j/product_{u adjacent to v} w(u->v), where w is the translated cavity ratio. C_v is finite; it need not belong to W_j when deg(v)=3. For an edge vu let A=w(u->v), D=w(v->u). Exact rerooting gives

    D=1-A+A C_v,     C_u=A C_v/D.                        (2)

All C_v are nonzero: otherwise (2) propagates a zero to the original binary root, impossible. Select a vertex v_j minimizing |C_v| over this finite tree. Its C=C_{v_j} tends to zero, since its magnitude is bounded by the original root magnitude. Minimality and (2) imply |A|>=|D| for every incident edge directed into v_j. Therefore

    1 = |A+D-A C| <= (2+|C|)|A|.

Pad the incident factors to three with A=1 and D=C for each missing slot. Here C is an actual degree-at-most-two rooted value, so both padded entries lie in W_j; |A|>=|D| holds for all sufficiently late j. The identity D=1-A+AC continues to hold.

Thus all three A factors are uniformly bounded away from zero. Their exact product is lambda_j/(C-1), a uniformly bounded quantity tending to -lambda_*. Dividing this product by the other two factors bounds each individual A uniformly above. Pass to a simultaneous ordinary convergent subsequence of the three factors. Their limits a,b,c are finite nonzero and belong to W_* by Hausdorff convergence (to W at fixed lambda by closedness). Each corresponding D converges to 1-A_limit, also in W_*. The product and modulus inequalities pass to the limit. The elementary identity |z|²-|1-z|²=2Re(z)-1 proves (1).

This is a finite-tree argument; it does not depend on rates of approximation to the cusp, or on an infinite tree limit. For general d the same proof pads to d+1, and bounds each factor by the product divided by the product of d positive lower bounds. QED.

## 2. Explicit fixed-parameter gates

Write L=|lambda|, C_contact=W intersect (1-W). Equation (1) gives

    a,b,c ∈ C_contact, 1/2 <= |a|,|b|,|c| <= 4L,
    min(|a|,|b|,|c|) <= L^(1/3).

Since each complement has modulus no greater than its factor, the contact-lens gate holds for **all** L, not only L<1:

    C_contact intersects {|z|<=L^(1/3), |1-z|<=L^(1/3),
                          Re(z)>=1/2} != empty.         (3)

The minimum-root method is strictly stronger than just finding one small contact: all three factors are stationary and satisfy the same product. If a limiting stationary tuple has two entries 1, the third equals -lambda, so the allowed coefficient lambda/(-lambda)=-1 is elliptic, impossible. The same applies to a limiting residual sequence by A24's robust elliptic-word exclusion. Thus at most one entry can equal 1.

Let the residual cone have angular interval [-A,B] with A,B>0 and A+B<=pi, and set m=min(A,B). For any stationary contact z, its real part is positive; its argument phi satisfies |phi|<=m. Indeed for nonreal z the imaginary parts of z and 1-z have opposite signs. The stationary inequality Re(z)>=1/2 implies |arg z|<=|arg(1-z)|: when Re(z)<1 this follows by comparing |Im(z)|/Re(z) and |Im(z)|/(1-Re(z)); when Re(z)>=1 the complement angle has magnitude at least pi/2. For real z the asserted bound is immediate. Therefore whichever side has smaller cone angle bounds |phi|.

Set alpha=|principal arg(-lambda)| in [0,pi]. By taking arguments of abc=-lambda, the stationary angles satisfy

    alpha <= 3m,
    L >= 1/(8 cos(alpha/3)^3).                           (4)

For the second inequality, |a_i| cos(phi_i)>=1/2 and concavity of log cos on (-pi/2,pi/2) give product cos(phi_i)<=cos((phi_1+phi_2+phi_3)/3)^3. The absolute value of the unwrapped sum is at least alpha, and cos is decreasing with absolute argument in that interval.

When one entry equals 1, the stronger two-factor versions alpha<=2m and L>=1/(4 cos(alpha/2)^2) hold (in this case alpha<pi). Also the other two factors a,b obey Re(a conjugate(n)), Re(b conjugate(n))<=H/2 by the global coefficient projection bound, where n=exp(i(B-A)/2)=H+iJ. If J>0, stationarity implies Im(a),Im(b)<=0. Neither can be positive real, since a real factor >=1/2 would yield an allowed elliptic coefficient -a. Hence both imaginary parts are strictly negative and Im(lambda)>0. If J<0 the signs reverse. The symmetric case J=0 is already excluded by A24.

More generally, for every stationary factor a=r exp(i phi) the allowed coefficient lambda/a=-bc gives A75's projection and A16/A75's two-letter coefficient tests. With beta any lift of arg(-lambda), delta=(B-A)/2, u=n², these imply

    r >= (2L/H) max(0,cos(beta-phi-delta)),
    r >= (L/H²) cos²((beta-phi-2delta)/2),
    r >= 1/(2 cos(phi)).                                 (5)

The product of these three individual lower envelopes (taking the maximum for each factor) must be <=L. Analogous coefficient inequalities apply to lambda/(1-a) when a!=1, etc. The contact cone tests, these polynomial/rational coefficient tests, and all-word copositive cone forms can now be imposed on one *compact stationary triple* with c=-lambda/(ab), in addition to the earlier exact root pair. This cuts the independent real stationary-tuple variables to four for fixed lambda, without any depth cutoff or unbounded half-plane factors.

A particularly convenient additional word is g_{-ab} g_{-bc} g_{-ca}, with g_t(z)=1+t/z. Its determinant is (abc)² and one choice of normalized trace is

    T = (1-ab-bc-ca)/(abc)
      = xy+xz+yz+xyz-2,

where x=(1-a)/a, y=(1-b)/b, z=(1-c)/c, so |x|,|y|,|z|<=1. Thus T cannot be real in (-2,2), by the elliptic-word obstruction. This remains a necessary condition, not a sufficient classification. The limit version follows from the same robust word-stability theorem.

## 3. Short alternative negative-endpoint exclusion

Use the real/product gap and contact exclusion established in [negative-endpoint-finite-descent-agent48.md](negative-endpoint-finite-descent-agent48.md), section 2. If lambda_j tends to -4/27 along residuals, the limiting W_* has **no** contact z with Re(z)>=1/2 and |z|²<=8/27. But (1) applied to this sequence gives a stationary factor with modulus at most (4/27)^(1/3). Its squared modulus is strictly below 8/27 since 27*16<8³. This is a contradiction. This proof replaces the uniform approximate-contact margin and forward-path induction by one finite global minimum and elementary compactness. It independently handles strict cones and half-planes, conditional on the same real/product gap. With the earlier positive-endpoint and nonreal boundary results, the residual parameter closure is compactly contained in the strict cardioid.

## 4. Formal support and scope

[StationaryContact48.lean](../sims/StationaryContact48.lean) contains eight named declarations checked locally in Lean 4.36.0-rc2 with warningAsError and --error=hasSorry: exact rerooting, missing-slot identity, norm-difference and stationary real-part gate, denominator-cleared trace, upper bound and minimum-factor inequalities, and rational endpoint margin. Seven use only propext, Classical.choice, Quot.sound; one is axiom-free. The finite-tree minimization, compactness, trigonometric Jensen argument, and elliptic dynamics are conventional mathematics, not formalized in full.

Independent review requested. This is a necessary compact stationary-tuple gate on every residual and its limits, plus a simplification of the endpoint proof; it does not eliminate all genuinely asymmetric interior residuals or establish a new original count. The next target is joint root-pair/stationary-triple exclusion with all-word and continuous-ray tests.

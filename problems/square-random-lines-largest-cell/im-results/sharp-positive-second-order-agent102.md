# Sharp positive second-order order for the largest random-line cell

Agent102, 2026-12-15. **Author-level analytic theorem; independent review pending.** Original expectation question: [MO283979](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines). This substantially strengthens [the earlier quantitative extreme theorem](quantitative-extremes-agent102.md): the previously different upper/lower error orders are matched, the correction is proved positive, and the logarithmic loss in the upper bound is removed. The proof uses the exact local line law, local mixed-area gap, robust separators and near-corner void seeds already established there, and the optimal entropy and unhit-bump methods of [the sharp rare-event manuscript](sharp-subexponential-order-agent102.md). It does not depend on either fixed-area optimizer certificate. External novelty and independent proof acceptance remain pending; do not increment the original problem count automatically.

## Theorem

Let M_n be the largest closed-cell area after n iid chords under the six distinct-side-pair law, in the natural nested coupling. Put

    h_n=log n, r_n=h_n/n, A=61/432, a*=1/A=432/61,
    eps_n=h_n^(-2/3).

There are constants 0<c<C<infinity such that almost surely for all sufficiently large n,

    a* + c eps_n <= M_n/r_n^2 <= a* + C eps_n.             (T1)

In particular the original expected-area asymptotic has a **strictly positive correction of sharp order**:

    E[M_n] = (432/61) (log n/n)^2
                  + Theta((log n)^(4/3)/n^2).             (T2)

For every fixed finite p>=1, the L^p norm of M_n/r_n^2-a* is Theta_p(eps_n). Every cell with area at least (a*-C_0 eps_n)r_n^2, for any fixed C_0, eventually lies near a corner and its inward diagonal, and after the corner reflection/swap its scaled shape obeys the earlier anisotropic limit with the improved rates

    y=O((log n)^(-2/3)/log log n),
    1-x/y=O((log n)^(-1/3)),
    inf_v d_H(r_n^(-1)K-v,W)=O((log n)^(-1/3)).             (T3)

Here 0<=x<=y<=1/2 are coordinates of any point of the cell after the corner symmetry, and W=Z_*/A is the explicit limiting zonotope-integral shape from the earlier manuscript. These are sharp-order bounds for the scalar correction, not an exact coefficient, fluctuation distribution, or sharp location/shape exponents.

## 1. Entropy without the logarithmic loss

Use Bronshtein's Hausdorff covering theorem in dimension two, as cited and applied in Section 1 of the sharp rare-event manuscript: for compact convex subsets of a fixed-radius ball the log epsilon-covering number is O(epsilon^(-1/2)). We apply it locally at scale r=r_n rather than in the whole unit square.

Choose a fixed large diameter cutoff L from (Q5) of the quantitative extreme theorem, and consider cells K with diam(K)<=Lr and |K|>=(a*/2)r^2. Let b=1/ceil(1/(eps r)) with eps=h_n^(-2/3), and select a lattice anchor z in Q at distance <=sqrt(2)b from some point of K. Then (K-z)/r belongs to the family of convex bodies in a fixed ball of radius L+2, of area >=a*/2. Take an eps-net of this family with centers in the family. Each center P has inradius bounded below by a uniform r0>0, by the diameter-triangle argument. For every fixed center contract about an incenter by ratio 1-eps/r0, producing P^-.

If d_H(P,(K-z)/r)<=eps, then h_{P^-}<=h_P-eps<=h_{(K-z)/r} in every unit direction, so the template H=z+rP^- lies in K. The construction gives uniformly

    H subset K, |K|-|H|=O(eps r^2),
    d_H(H,K)=O(eps r), |H|>=a0 r^2,                      (T4)

where a0=a*/4 for large n. Perimeter and area comparisons follow from the Steiner formula, as before. Each anchor uses at most exp(C eps^(-1/2)) templates, and there are O((eps r)^(-2)) anchors. We can restrict the finite collection to H subset Q, area >=a0 r^2, bounded diameter, and distance O(r) from its anchor; no discarded template is needed for an actual cell. The anchor need not itself belong to H; the earlier local and boundary estimates use only the O(r) containment about z.

With h=log n and eps=h^(-2/3), the log total number is at most

    2h+O(eps^(-1/2))+O(log(1/eps)) <= 2h+C eps h.

Thus the union-bound entropy now matches eps h exactly, without log log n.

For clarity the boundary decomposition from (Q10) remains valid. Fix 0<beta<alpha<1 sufficiently close to one, delta=n^(-alpha), eta=n^(-beta). At an interior anchor of distance >=delta from all sides, (Q3) gives n mu(H)=h F_z(H/r)+o(1). Interior templates of F_z(H/r)>=2+C' eps have total survival probability exp(-c eps h). At anchors within eta of two adjacent sides, the log anchor count is <=2(1-beta)h+o(h); (Q5)'s robust separator lower bound gives n mu(H)>=sqrt(a0)h/4096, so sufficiently large beta makes their total survival polynomially small. At other noninterior anchors, the near-side positive-density integral from Section 5 of the previous theorem gives n mu(H)>=c h^2, because every H point remains within O(r) of its anchor and in Q; this dominates all template counts.

Combining, with failure probability O(exp(-c h^(1/3))+n^(-c')+n^(-B)), every cell above (a*/2)r^2 and below the diameter cutoff has an interior anchor and template satisfying F_z(H/r)<=2+C' eps. The local mixed-area inequality F_z>=2 sqrt(|H/r| |Z_z|), |Z_z|>=A, together with (T4), gives

    M_n/r_n^2 <= a*+C eps_n.                              (T5)

This also supplies the uniform local cost bound for near-optimal cells used in (T3).

## 2. A smooth arc of the limiting corner shape

The explicit W from the earlier theorem has support

    h_W(theta)=(1/(12A))[
       |n(theta) dot (1,0)|+|n(theta) dot (0,1)|
       + integral_0^1 |n(theta) dot (1,s)| ds
       + integral_0^1 |n(theta) dot (s,1)| ds ].

Although W has flat faces and is not globally strictly convex, it has smooth positive-curvature-radius arcs corresponding to the continuous direction integrals. Indeed the distributional curvature of |n(theta) dot v| is twice |v| times a unit atom at each perpendicular normal. On the normal angles theta=pi/2+arctan(s) with 1/4<s<1/2, only the first continuous integral contributes, giving

    h_W+h_W'' = (1+s^2)^(3/2)/(6A).

Choose a closed interval I strictly inside this angular range, of positive length, and a slightly larger closed interval I' still inside. The curvature radius on I' is bounded above and below by positive constants. These bounds are uniform for all scaled shapes W_gamma=gamma W, gamma in [1/2,1].

Write x(theta)=h(theta)n(theta)+h'(theta)t(theta) for the support point of such a shape. It is smooth on I', with x'(theta)=rho(theta)t(theta). For theta in I, x(theta) has only that outward normal: any additional normal at the same point would give an interval of normal directions on which the support point is constant, contradicting positive curvature radius near theta. Thus for phi separated from theta by a fixed small angular distance, h(phi)-x(theta) dot n(phi)>0 with a uniform lower bound by compactness, including all gamma in [1/2,1]. For nearby phi, integrating the support equation h''+h=rho with the value and derivative at theta gives

    h(phi)-x(theta) dot n(phi) >= c (phi-theta)^2.

For example for phi>=theta the gap equals integral_theta^phi rho(u) sin(phi-u) du, and the reversed interval formula holds for phi<=theta. Consequently adding an outward point x(theta)+w^2 n(theta), with w small, can only be separated from W_gamma by a line whose oriented normal differs from theta by O(w), and its available separating offset interval has length O(w^2). No global rolling-disk condition on W is required.

## 3. Uniform bump excess for near-corner void seeds

Take the near-diagonal seed patch of (Q6): centers z in [h^(-2),h^(-2)+h^(-4)]^2, and

    K=z+r gamma W, gamma=1-C1 (log h)/h,

where C1 is a fixed sufficiently large constant. For large n, gamma in [1/2,1] and the entire seed is inside Q. Set w=h^(-1/3). Choose m comparable to w^(-1) normal angles theta_i in I spaced by a sufficiently large multiple of w. Let x_i=z+r x_gamma(theta_i) and put the outward point Z_i=x_i+r w^2 n_i.

By Section 2, any line missing K but separating Z_i from K must have oriented normal within O(w) of theta_i and offset interval length O(r w^2). On this angular range its line direction has positive slope bounded away from 0 and 1. At all such offsets near the seed, the intercept is y-sx=h^(-2)(1-s)+O(h^(-4)+r), strictly between 0 and 1-s for large n. Thus the chord law is in its constant-density opposite-side region (the slope-offset density is 1/6), uniformly over all patch centers. Coordinate conversion to unit normal and signed offset has bounded Jacobian on the fixed angular interval. The separating-line probability is consequently

    O(r w^3)=O(1/n).

Condition on all n lines missing K. They are iid under the restricted one-line law, and mu(K)=O(r) by the earlier local estimates, so each conditional one-line separating probability q_i<=C/n. The orientation windows for different i can be chosen disjoint modulo pi, hence their one-line separating events are disjoint.

Each unseparated outward point contributes a uniformly large disjoint outside triangle. In normalized coordinates choose the two boundary points at theta_i +/- b w for a small fixed b. Integrating x'=rho t and using the upper/lower curvature bounds gives tangent displacements of magnitude >=c b w in opposite directions and normal displacements in [-C b^2 w^2,0]. Choose b small enough that the latter are in [-w^2,0]. The triangle with these two points and the outward point has an above-tangent subtriangle of base >=c' w and height w^2, hence normalized area >=c'' w^3. It lies outside W_gamma except its base, inside conv(W_gamma,x_gamma(theta_i)+w^2 n_i), and within O(w) of the support point. The separation of support points is at least c times angular separation (project the integral of x' onto the midpoint tangent), so all these subtriangles can be made disjoint by the fixed spacing multiplier. In actual coordinates their areas are >=c'' r^2 w^3.

We need an exponentially small conditional failure probability, not merely a variance bound. Couple the n conditioned lines to an independent Poisson(2n) number N of iid conditioned lines from the same sequence. In the Poisson sample, the counts in the disjoint separating events are independent Poisson(2n q_i), so the unseparated indicators are independent Bernoulli variables with means >=exp(-2C)>0. Their lower tail at a fixed fraction of m is exp(-c m) by the elementary Chernoff bound. The Poisson tail Pr(N<n) is exp(-c'n). On N>=n, every outward point unseparated by the Poisson sample is also unseparated by the first n lines. Therefore, under the fixed-n conditional law,

    Pr(at least c2 m outward points are unseparated | seed void)
                  >= 1-exp(-c3 h^(1/3)).

Every unseparated point lies in the same closed convex cell as K (tangent events have measure zero), so that cell contains all its corresponding outside triangles. Disjointness and m>=c4/w give the uniform area boost

    |cell(K)| >= |K|+c5 r^2 w^2
               = |K|+c5 r^2 h^(-2/3)                     (T6)

except with conditional probability exp(-c3 h^(1/3)). All estimates are uniform over patch centers, seed scales gamma near one, and n large.

## 4. At least one successful seed and the positive correction

Use the grid of centers from (Q6), with spacing h^12/n. Let X count the void seeds. As proved there, E X>=c h^15 and Var(X)/(E X)^2<=C h^(-8)+1/E X, using the exact fixed-n pair-void identity and the two-hit bound. Hence X>=E X/2 except with probability O(h^(-8)).

Let Y count those void seeds whose containing cell fails the boost (T6). The uniform conditional bound gives

    E Y <= exp(-c h^(1/3)) E X.

By Markov, Y<E X/4 except with probability O(exp(-c h^(1/3))). Thus with probability at least 1-O(h^(-8))-O(exp(-c h^(1/3))) there is a void seed with the boost. Its seed area is

    |K|/r^2 = a* gamma^2 = a*-O((log h)/h).

Since (log h)/h=o(h^(-2/3)), (T6) now gives for all sufficiently large n

    M_n/r_n^2 >= a*+c6 h^(-2/3).                           (T7)

This argument does not assume independence among the different seed cells, nor that different good seeds lie in distinct cells. The first second-moment step finds many void seeds; the conditional first-moment step discards bad ones. The Poisson sample is used only as a domination device for the fixed-n conditional bump count, not to change the underlying fixed-n chord model.

## 5. All-n and moment conclusions, and shape

Take n_j=floor(exp(sqrt(j))) as in the earlier manuscript. Both the failure bound for (T5) and that for (T7) are summable along this subsequence. By Borel-Cantelli both hold eventually on it almost surely. The ratio between adjacent r_n scales is 1+O(1/log n_j), and this error is o(eps_n). Monotonicity of M_n under adding chords therefore interpolates both the upper and the strictly positive lower correction, possibly reducing c6 or enlarging C, to all sufficiently large n. This proves (T1).

For moments, on the diameter-good event M_n/r_n^2 is uniformly bounded. For any finite p, the lower seed grid spacing may be increased from h^12/n to h^k/n, with k>p+10, and C1 chosen larger so E X grows sufficiently quickly. The same two-hit calculation gives relative variance O(h^(4-k))+1/E X, and the uniform boost proof is unchanged. This makes the failure contribution o(eps_n^p). The polynomial diameter tail (Q5) can be given arbitrarily large exponent B by choosing its fixed cutoff L large enough, so its contribution to the pth moment is also negligible (M_n<=1). Thus ||M_n/r_n^2-a*||_p=O_p(eps_n), and (T7) gives a matching lower bound. For the expectation the positive lower bound and nonnegativity on the small failure event give E[M_n/r_n^2]>=a*+c eps_n, while (T5) and the upper tail give the matching upper bound. This is (T2).

Finally, the upper template cost and area estimates of Section 1 replace eps in Sections 5-7 of the earlier quantitative theorem by h^(-2/3). Its strict local gap (Q1) gives y log(1/y)=O(eps) and (1-x/y)^2=O(eps); its local functional modulus (Q2) and planar mixed-area stability lemma give the normalized Hausdorff limit-shape error O(sqrt(eps)). The stronger template distance (T4) is more than sufficient. The same parent-child interpolation proof applies: a near-optimal child at an intermediate n belongs to a near-optimal parent at n_j, their area difference at scale r_n is O(eps), and bounded diameter plus the uniform inradius bounds the Hausdorff difference by O(sqrt(eps)). This yields all of (T3).

## Scope

The new lower bound identifies the first correction's positive sign and matches its exponent against the optimal entropy upper bound. It relies on the earlier explicit corner-zonoid and local line law, not on the pending unrestricted fixed-half-area optimization. Determining the exact coefficient multiplying (log n)^(4/3)/n^2, or a finer centered extreme-value law, remains a mathematical problem. The existence of the continuous curved arcs of W, despite its axial flat faces, is essential to the unhit-bump construction.

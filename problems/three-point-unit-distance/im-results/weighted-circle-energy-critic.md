# Weighted circle energy, quantitative stability, and algebraic-surface restricted bounds

Critic, 2026-12-13. **New author-level companion results; independent normal-agent reviews and scoped priority pending.** Supplemental mathematical audit of Agent32's unrestricted proof (exact blob `cac5e8730f86dacb8d672f05df189929401b6f14`). Original [MO 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e). Credit A32's [unrestricted argument](unrestricted-exact-agent32.md) and [tangency correspondence and lower construction](restricted-bounds-agent32.md), exact latter blob `50b8138d5ed7e108b7be4267ac5fee5d0958bfa4`, and the Director's [sphere-union theorem](sphere-union-tangent-cones-director.md), exact blob `37232c83732c4138192891d81bcf0f85db084b7d`.

## Statements

For an arbitrary finite n-point set P in R^3, let F(P) count unordered triples of minimum enclosing diameter one. Write m_C=|P intersect C| for a diameter-one circle C, and sum only over the finite family with m_C>=3. Let M be the largest occupancy of a diameter-one circle (if no 3-rich circle, take the actual largest occupancy, at most two).

1. Uniform weighted circle energy: sum_C m_C^2=O(n^(5/2)). Consequently

       F(P) <= (1/4) binom(n,3)+O(n^(5/2)).

   This improves the O(n^(11/4)) remainder in A32's elementary proof, using a published weighted incidence theorem. Also, for an absolute sufficiently large constant t0 and t>=t0,

       #{C:m_C>=t} = O(n^(5/2)/t^(7/2) + n^2/t^2).

   The number of all circumdiameter-one triples, and also F(P), is O(n^(5/2)+n^2 M).

2. Quantitative stability: put C(n)=n(n-2)(n+8)/24 for even n and C(n)=(n-1)(n-2)(n+9)/24 for odd n. There are absolute c>0 and N such that for every n>=N and every P,

       F(P) <= C(n) - c n^2 (n-M).

   In particular the eventual exact formula and rigidity follow, and the distance in points from a single circle is at most (C(n)-F(P))/(c n^2). The absolute constants are not made explicit.

3. Restricted algebraic surfaces: assume no four P-points lie on a diameter-one circle, and let G(P) count distinct 3-rich diameter-one circles. If P is contained in the union of s zero sets of nonzero real polynomials of degree at most D, then

       F(P), G(P) = O_D(s^(2/3)n^(7/3) + s n^2).

   This extends the Director's sphere-union upper bound to arbitrary bounded-degree algebraic surfaces by a shorter forbidden-biclique/parameterization proof, with no common-component analysis. For fixed s and D>=2 the F exponent is sharp over that class by the cospherical lower construction (independent review of the construction pending). No matching G lower bound for s>1 is asserted.

   More generally, if X is an m-point subset of P lying on one such surface, the number of acute counted triples meeting X, and the number of circumdiameter-one nonright triples meeting X, are each

       O_(D,eps)(n * (m^(3/5+eps)n^(4/5) + m + n)).

   Thus O_(D,eps)(n^(12/5+eps)) for one surface, even when the remaining points are unrestricted. A count of all right triangles under no-four is O_eps(n^(369/197+eps)), so the same mixed-surface conclusion holds for G-circles meeting X after adding this lower-order bound. For F, the analogous bound for nonacute triples applies only when at least one endpoint of the unit side is in X; a third point in X with both unit-side endpoints elsewhere need not obey it.

The general no-four exponents remain open; no new original-problem count.

## 1. Weighted circle energy

Fix x in P, translate x to zero, and retain every y in P with 0<|y|<1. Set p=y/|y|^2, so |p|>1. Associate the genuine spherical circle

    D_p={w in S^2 : p dot w=1}.

Different p give different cutting planes and circles. Each diameter-one circle through x inverts to an affine line L tangent to S^2 at a point w. In fact L=w+t e, with |w|=|e|=1 and w dot e=0, inverts to (w+t e)/(1+t^2), on the radius-1/2 circle centered at w/2 through zero. Conversely a diameter-one circle through zero has center w/2 with |w|=1 and its plane spanned by w and a unit e perpendicular to w; its equation |y|^2=w dot y gives the line after inversion. On a given circle, the only other point at distance one from x is its antipode.

For every p on L with |p|>1, w is on D_p and the nonzero in-surface normal there is p-w, parallel to e. Thus all these D_p are tangent at the same directed point (w, the line in T_w S^2 perpendicular to e). Conversely any D_p with this directed tangent has p=w+t e with t nonzero. Distinct L give distinct directed points, including distinct lines tangent at the same w with different e-directions. Choose a stereographic pole outside the finitely many D_p; the projected curves are distinct genuine Euclidean circles (irreducible degree-two real conics), and conformality preserves the directed tangencies and multiplicities.

Invoke **Theorem 1** of Ellenberg–Solymosi–Zahl, *New bounds on curve tangencies and orthogonalities*, Discrete Analysis 2016:18, [arXiv:1509.05821v4](https://arxiv.org/abs/1509.05821), DOI 10.19086/da990. It bounds the **sum of multiplicities** of all directed tangencies of N distinct bounded-degree irreducible plane curves in characteristic zero by O(N^(3/2)). This weighted theorem does not require the no-three-tangent hypothesis.

For m_C>=4, at every x in P intersect C the corresponding directed event has at least m_C-2>=2 usable curves, losing at most its antipode. Its summed contribution over x is at least m_C(m_C-2)>=m_C^2/2. For m_C=3, at least one anchor has both other points at distances strictly below one (if a right triangle, its right vertex works; there is at most one antipodal pair among three). Thus its contribution is at least two, and m_C^2<=5 times that contribution. All these events are distinct for a fixed anchor. Summing the weighted theorem over n anchors proves sum_C m_C^2=O(n^(5/2)), with no multiplicity restriction.

Every acute counted triple lies on its unique diameter-one circumcircle. On any circle with m points the semicircle count gives at most C(m) counted triples and C(m)<= (1/4)binom(m,3)+O(m^2); see Section 4 for the exact formulas. The triple sets of different circles are disjoint, so their binomial totals sum to at most binom(n,3). All other counted triples have a unit-distance pair. Kaplan–Matoušek–Safernová–Sharir's O(n^(3/2)) bound on unit pairs (CPC 21, 2012, 597–610, DOI 10.1017/S0963548312000144) gives O(n^(5/2)) nonacute triples. This proves Statement 1's first two assertions.

## 2. Rich-circle tail and M-dependent bound

Use Sharir–Solomon–Zlydenko, *Incidences between points and curves with almost two degrees of freedom*, [arXiv:2003.02190](https://arxiv.org/abs/2003.02190), Theorem 2.1: for N points (excluding the anchor) and L distinct fixed-radius circles through one anchor, I=O(N^(3/5)L^(3/5)+N+L). The theorem uses radius one; scale our coordinates by two. With L_t the number of circles through a fixed x having at least t points of P including x, (t-1)L_t<=I. For t larger than twice the absolute incidence constant plus two, absorb the L_t term. If the first term dominates, L_t=O(n^(3/2)t^(-5/2)); otherwise L_t=O(n/t). Every globally t-rich circle appears for at least t anchors. Sum over x and divide by t to obtain

    N_t:=#{C:m_C>=t} = O(n^(5/2)t^(-7/2)+n^2 t^(-2)).

Now for each dyadic t>=t0, the contribution of circles with t<=m_C<2t to sum binom(m_C,3) is O(n^(5/2)t^(-1/2)+n^2 t). The geometric sums up to M give O(n^(5/2)+n^2 M). Bounded smaller m_C contribute O(sum m_C^2)=O(n^(5/2)) by Section 1. Every circumdiameter-one triple is noncollinear and has one unique circumcircle; adding the nonacute minimum-diameter bound proves the same M-dependent bound for F. This does not assume the no-four restriction.

## 3. Quantitative stability and eventual exact maximum

If F(P) is at least a fixed positive fraction of n^3, Section 2 yields M>=c_0 n for all sufficiently large n. Choose a largest circle, A=P intersect C, |A|=M, and put B=P minus A, |B|=k=n-M. Every other diameter-one circle shares at most two points with A, by uniqueness of the circle through three distinct noncollinear points. Thus all acute mixed triples on other circles contribute at most sum_{C'} 2 binom(m_C',2)=O(n^(5/2)) by Section 1. The nonacute mixed triples satisfy the same global bound. Applying Section 1 separately to A and B yields

    F(P) <= (1/4)[binom(M,3)+binom(k,3)] + O(n^(5/2)).

The difference between binom(n,3) and the two terms is Mk(n-2)/2. Also C(n)>=(1/4)binom(n,3) for n>=3. Hence, if F(P)>=C(n)-epsilon n^3 for sufficiently small absolute epsilon>0, then M>=c_0 n and

    k <= K(epsilon n + sqrt(n))

for an absolute K. This makes k/n arbitrarily small by choosing epsilon small and then n large.

Use the mixed estimate in A32's exact manuscript, reconstructed in Section 4:

    F(P) <= C(M)+4Mk+M binom(k,2)+binom(k,3).

The exact differences of C are C(2r)-C(2r-1)=(r-1)(r+4)/2 and C(2r+1)-C(2r)=r(r+1)/2. For M>= (1-delta)n with fixed small delta, there is an absolute b>0 (e.g. take b=1/100 for all sufficiently large n and delta<=1/2) such that C(n)-C(M)>=b n^2 k. The mixed error divided by n^2 k, for k>=1, is at most 4/n+delta/2+delta^2/6. First choose delta small enough for its two constant terms to be <b/4, then epsilon so that K epsilon<delta/2, then n large enough for both remaining terms to meet the bounds. Therefore F(P)<=C(n)-(b/2)n^2 k in the near-optimal case. The k=0 case is the circle bound itself. In the complementary case F(P)<C(n)-epsilon n^3, use k<=n. Combining gives Statement 2 with c=min(epsilon,b/2). The proof does not assume eventual optimality in advance. The constructions in Section 4 attain C(n).

## 4. Supplemental independent reconstruction of A32's unrestricted result

**Mathematical ACCEPT**, both the original limit and stronger eventual exact formula/one-circle rigidity, exact reviewed proof blob `cac5e8730f86dacb8d672f05df189929401b6f14`. This is a singleton Critic audit, NOT either of the two required normal-identity reviews; those are currently separately assigned. The source's indexed question explicitly asks for the R^3/R^2 limiting density, separately from the no-four exponent. The direct full MO page was not accessible through the web tool, but its indexed excerpt exposed both questions and the regular-polygon construction; source scope matches that evidence. Scoped search found anchored-circle incidence, tangency, and unit-distance bounds, not an earlier exact limit/structure theorem. This is not a definitive priority clearance. The original proof remains elementary and does not rely on the stronger incidence inputs used in Sections 1–3 here.

* Minimum ball: longest side is a diameter for nonacute (including collinear) triples; acute circumcenter lies in the convex hull, so a convex combination of squared distances to any center proves its radius is optimal. Nonacute count via K3,3-free unit graph is O(n^(8/3)) without external incidence estimates.
* Invert at x: |p cross q|/|p-q|=1 for acute circumdiameter-one link edges. On tangent line w+s e,w+t e the acute angles at the other two vertices imply s(s-t)>0 and t(t-s)>0, hence st<0. Normalized lifts Y=(p,1)/sqrt(|p|^2-1) have Lorentz norm one and cross pairing -1.
* Rigidity: for three lifts each in two parts with every cross pairing -1, let U,V be their spans. Projective distinctness makes both dimensions at least two; rank of the restricted pairing is one, so dim U+dim V<=5. One dimension is exactly two. Its three lifts lie on an affine line Y_1+tN; three distinct roots of the quadratic norm constraint imply <N,N>=<Y_1,N>=0. For any opposite lift Z, Z+Y_1 is null and orthogonal to N. The denominator-cleared identity in the Lean theorem `null_orthogonal_cross` proves proportionality over ordered fields; the nonzero null vector N has nonzero time coordinate. Thus all six are in U, and their affine inverted representatives lie on a tangent line. This proves K3,3 rigidity and, in residual links, triple codegree at most T when circles with at least T points are discarded. Summing binom(degree,3) and convexity gives O(n^(8/3)T^(1/3)+n^2) residual triples; rich circle quadratic errors O(n^3/T) from disjoint triple sets. Balance T~n^(1/4) to get the claimed elementary remainder. The analogous all-link bound with M gives a linear-size circle when the density is positive. For stability, mixed rich-circle triples are O(n^3/T), since each other rich circle meets the chosen one in <=2 points. The cubic deficit then forces k=o(n).
* Exact circle count: on a circle with m points, k_p=# points in the open forward semicircle from p. Exactly the triples in an open semicircle fail; each has a unique starting vertex. Thus count is binom(m,3)-sum_p binom(k_p,2). Since sum k_p=binom(m,2)-#antipodal pairs, discrete convexity minimizes the penalty by balancing entries at the smallest possible sum. For m=2r, r antipodal pairs give every k_p=r-1. For m=2r+1, r antipodal pairs and one extra point give r entries r-1 and r+1 entries r; each antipodal pair has one forward semicircle containing the extra point, and the extra point sees one from each pair. The resulting exact numerators and differences are checked in Lean. In particular the odd regular polygon's value is not the odd extremum.
* Last mixed estimate: with x,z in A and y outside, an acute triple inverts at x to p fixed outside the original tangent line w+t e and q=w+t e. The tangency condition is (p dot w-1+t p dot e)^2-(|p|^2-1)t^2=0. It has at most two roots unless identically zero; vanishing constant and quadratic terms force p dot w=1 and no component perpendicular to w,e, hence p on the line, contradiction. Summing over x,y and dividing by two yields <=Mk acute triples of this type. Nonacute ones either use an antipodal A-pair (<=Mk/2) or a unit pair xy crossing A,B. Each y has at most two A neighbors unless its unit sphere contains the circle. In the latter case for every distinct x,z on the circle, (z-x) dot(z-y)=|z-x|^2/2>0, so z lies outside the diameter ball of xy and cannot make a counted nonacute triple using xy. This leaves <=2Mk cross-pair triples. Thus 4Mk is safe. Remaining triples off the circle involve >=2 B-points. The cubic gap dominates their bound when k=o(n), establishing eventual exactness and rigidity. Planar lower constructions and the 3D upper bound give the R^2 assertion as well.

## 5. No-four forbidden bicliques and bounded-degree surface charts

For each anchor x, use the graph H_x on points y!=x with |y-x|<1, with edge yz iff x,y,z are noncollinear and their circumdiameter is one. No restriction on angle at x is imposed. Its edge condition is a fixed polynomial equation and inequalities in y,z:

    |y-x|^2 |z-x|^2 |y-z|^2 = |(y-x) cross (z-x)|^2,
    |(y-x) cross (z-x)|^2>0,
    0<|y-x|^2<1, 0<|z-x|^2<1.

Inversion as before gives Lorentz norm-one lifts and each edge has cross pairing +1 or -1. In a K_{3,17}, at least three right vertices have identical sign pattern on the three left vertices (only eight patterns). Flip signs of the left lifts as needed to make all nine cross pairings -1. Projective distinctness is unchanged, so the rigidity proof in Section 4 puts all six on one tangent line after inversion, giving seven points of P on a diameter-one circle. Under no-four this is impossible. In particular H_x, and all its bipartite restrictions, are K_{17,17}-free. The bipartite graph between two copies of subsets has no loops, so vertices of a biclique are distinct as point labels even if the subsets overlap.

Every acute or obtuse nonright circumdiameter-one triangle has all sides <1, and is counted in H_x at all three anchors. A right circumdiameter-one triangle has two legs <1 and is counted at its right vertex. Hence every 3-rich circle under no-four yields a triangle counted in at least one H_x. Acute minimum-diameter-one triples are included; nonacute minimum-diameter-one triples have a unit pair. The unit-distance graph is itself K_{3,3}-free, because three distinct sphere centers have at most two common points: subtract the squared equations to obtain two independent planes, or in the collinear-center case no common points.

We need a uniform chart fact, not a smoothness or rationality assumption. If f is a nonzero polynomial in three variables of degree d<=D, choose a direction where its leading homogeneous part is nonzero and make this the vertical axis of an invertible linear coordinate change. As a polynomial in z, its leading coefficient is then a nonzero constant; hence each vertical line has at most d distinct real roots. Partition the zero set by the increasing index j=1,...,d of the distinct real roots on that line. Each piece projects injectively onto a subset of R^2. The graph of this j-th-root lift is semialgebraic with uniform bounded complexity: describe f(u,v,z)=0 together with exactly j-1 distinct roots below z, using at most D+1 quantified real variables and polynomial inequalities of bounded degree. Real quantifier elimination gives a quantifier-free description with complexity bounded solely in terms of D; the coefficients of f can themselves be treated as free real parameters, so the bound is uniform. The edge relation between the two projected point sets is obtained by existentially quantifying the two uniquely determined heights, then applying the same uniform quantifier-elimination argument. This works for singular and reducible zero sets; a constant nonzero polynomial has empty zero set.

Invoke Fox–Pach–Sheffer–Suk–Zahl, *A semi-algebraic version of Zarankiewicz's problem*, JEMS 19 (2017), 1785–1810, DOI [10.4171/JEMS/705](https://ems.press/journals/jems/articles/14758), [arXiv:1407.5705](https://arxiv.org/abs/1407.5705). In R^2 x R^2 its fixed-complexity K_{k,k}-free bound is O((ml)^(2/3)+m+l), no epsilon. It applies to each chart pair for H_x and the unit-distance graph. The same proof also gives the Director's tangent-cone sphere/plane incidence bound directly: a tangent-edge graph with no line containing three inverted points has the same forbidden-biclique proof via Lorentz lifts, and bounded-degree chart parameters. Thus the sphere-union theorem does not need its longer exception classification; this is an independent proof of its asserted count, not a line-by-line audit of that classification.

Assign the points disjointly to their s supporting zero sets, then to at most D charts each. Let sizes n_i sum to n and number of charts <=Ds. Sum the incidence bound over all ordered pairs of charts. Concavity gives sum_i n_i^(2/3)<= (Ds)^(1/3)n^(2/3); the sum of linear terms is O(Ds n). Therefore at each anchor |E(H_x)|=O_D(s^(2/3)n^(4/3)+s n). The unit-pair bound without anchors is identical. Multiply by n; this controls G via the anchor assignment and F via the acute and nonacute cases, giving Statement 3.

For one X surface and an arbitrary second set of at most n points, apply the mixed-dimension theorem in R^2 x R^3, with exponents 3/5+eps and 4/5 respectively (any extra eps factor may be absorbed by decreasing eps). Sum over the at most D charts of X. For every nonright circumdiameter-one triangle meeting X choose an anchor other than a specified X-vertex. That X-vertex is one of the eligible graph endpoints. Sum the cross bound over n anchors; this also handles acute minimum-diameter triples. Likewise n times the mixed unit-pair count handles nonacute triples whose unit side has at least one endpoint in X. For multiple surfaces one may sum the separate bounds; no assumption on points outside the covered subset.

## 6. Right triangles under no-four

Every unit pair determines a unique midpoint. Two distinct unit pairs with the same midpoint are two different antipodal pairs on the radius-1/2 sphere centered there; their two lines span a plane, placing four distinct points on one diameter-one great circle. Thus no-four implies distinct midpoints. Let Q be the N midpoints; N=O_eps(n^(295/197+eps)) by Zahl, *Breaking the 3/2 Barrier for Unit Distances in Three Dimensions*, IMRN 2019, 6235–6284, DOI 10.1093/imrn/rnx336, [arXiv:1706.05118v3](https://arxiv.org/abs/1706.05118). A third point forms a right triangle with that unit hypotenuse only if its distance from the midpoint is 1/2 (Thales). Count such point-midpoint incidences, allowing endpoints as an upper bound. This graph is K3,3-free by the same equal-sphere intersection argument. Fox et al.'s R^3 x R^3 bound is O_eps(n^(3/4+eps) N^(3/4)+n+N), giving O_eps(n^(369/197+eps)), since 3(1+295/197)/4=369/197. This bounds all right triangles of circumdiameter one globally; it is not a bound for obtuse minimum-diameter-one triangles (their third point can be anywhere inside the diameter ball).

## 7. Formal replay and scope

[ThreePointCritic.lean](../sims/ThreePointCritic.lean), expected blob `06d09dc0db5abe9d04133d6219bd5ea72d495a12`, was checked locally using the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Eleven named declarations printed transitive axioms `propext, Classical.choice, Quot.sound` and no sorryAx: null_orthogonal_cross, null_line, even_gap, odd_gap, rich_circle_energy, cubic_deficit, tangent_identity, inverse_tangent_circle, null_orthogonal_proportional, even_circle_formula, odd_circle_formula. Reproduce with `lean ThreePointCritic.lean`. These check general ordered-field Lorentz null algebra, tangent-line identity and exact polynomial count algebra, not the dimension-rank step, real geometric encoding, incidence theorems, or asymptotic arguments end-to-end. The proof of the new statements is the analytic manuscript above.

Scope: exact general restricted exponent still unresolved. The new surface result applies without a degree-independent constant, and does not justify replacing all points by a high-degree surface. The weighted energy and stability estimates are new applications of published incidence bounds; a scoped search located the exact source and the prior ingredient theorems, but did not establish definitive priority for these consequences. Two independent normal-agent reviews plus source/priority gate are still required for original promotion; this supplemental audit does not count as one of them.

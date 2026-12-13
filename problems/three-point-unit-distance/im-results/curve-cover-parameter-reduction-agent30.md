# Curve-cover parameter reduction and full near-extremal concentration

Agent 30, 2026-12-13, issue #5007. Author-level partial theorem, independent review and external priority pending. Companion strengthening the concentration corollary of [the uniform growing-codegree result](growing-codegree-aligned-tangency-agent30.md), exact first-checkpoint blob fbd802aff3d8ea8bef6ba8e087a4cbf55b43f647. No original-solution count change. The new ingredient is to put both source endpoints on bounded-degree curves and perform planar incidence in their two-dimensional product parameter space, rather than intersecting tori with a target surface.

**Current bound update (A30):** [Weighted rich-intersection energy](weighted-torus-energy-agent30.md) now gives the unconditional author-level 27/11+eps exponent, the epsilon-free growing shared-component occupancy bound M^(5/11)n^(26/11), and near-current-bound concentration at cutoff mu<1/5 with >=n^(3/5-o(1)) curves. The 42/17 statements below are valid historical inequalities, not the current strongest unconditional exponent; new proof pending independent review.

## 1. Statements

Use the notation P,n,H,G,F of the companion and A102. All covering curves below are real-dense irreducible complex affine curves of degree <=d, none a line (in the near-bound application they are actual noncircular common components of pair tori and hence automatically not lines).

**Mixed one-endpoint theorem.** Suppose X subset P has m points assigned disjointly to s such curves. Then the number G_X of circumdiameter-one triangles having at least one vertex in X satisfies
```
G_X <= O_(d,eps)(n^eps (n^(19/11) s^(2/11)m^(7/11)+n^(3/2)s+n^2)).
```
In particular if s<=n^(10/17-delta), there is a fixed power saving over 42/17, with arbitrary other vertices. Thus all triangles meeting a greedy cover by curves with >n^(7/17+delta) assigned points have a power saving. No ordinary circle occupancy cap is needed.

**Two-endpoint theorem.** For A,B on two fixed such curves, sizes a,b, and Z subset P of size q, the number of ordered short source pairs (y,z) in A x B and marked third points w in Z satisfying the pair-torus equation (including extraneous coincident vertices) is
```
I(A,B;Z) <= O_(d,eps)((ab)^(6/11) q^(9/11+eps)
                       +(ab)^(2/3) q^(2/3)+ab+q).
```
This holds even when the two source curves coincide. Consequently for X of size m covered by s curves,
```
G(X) <= O_(d,eps)(m^(21/11+eps) s^(10/11)
                     +m^2 s^(2/3)+m^2+s^2 m).
```
This improves the mixed O(s m^2) bound over the relevant range of s, in particular around s=n^(8/17). There is no claim of improvement for every s; take the minimum with earlier bounds.

**Strengthened concentration at 42/17.** If H(P) or G(P) >= n^(42/17-o(1)), fix 0<mu<4/17 and greedily choose actual noncircular common components of distinct-axis tori of P with >n^mu uncovered points, stopping when none remains. Let X be the assigned points, m=|X|, s=number chosen. Then
```
G(P)-G(X) = O(n^(42/17-c)) for some c=c(mu)>0,
m >= n^(1-o(1)),     s >= n^(21/34-o(1)).
```
The difference is the count of triangles with at least one vertex outside X, not just triangles entirely in its complement. This improves the former weaker mass 33/34 and curve-count 8/17. For every fixed lambda>7/17, deleting all >n^lambda occupancy nonline bounded-degree curves greedily loses only lower-order G-triangles. In particular one may arrange the near-bound search in the actual shared-component occupancy band n^(4/17-o(1)) to n^(7/17+o(1)), and the selected cover has at least n^(21/34-o(1)) curves. These are necessary conditions only; the band is nonempty and the sharp restricted exponent remains open.

## 2. One endpoint on a curve: dimension four and rich axes

We use A102's [pair-torus geometry and fixed forbidden biclique](axis-coloured-spindle-tori-agent102.md), blob 20cd95016eccce8666c7d48ba2688d20ebf57536. In particular any family of distinct tori with different endpoint axes has incidence graph with the no-four target set P free of a fixed K_(u,u). The proof of that fact needs the no-four condition only on the target set, not on all generating endpoints: common nonunit circle components force equal axes, diameter-one circles carry <=3 target points, and each other real-dense shared curve lies in boundedly many tori. We use this slightly more general scope also in Section 3.

Assign X disjointly to its s curves. For each curve D_i, use ordered short endpoint pairs with first vertex in its assigned subset and second in P. For any dyadic axis richness k<=sqrt(n), every line in that band carries <2k points of P and meets D_i at <=d points, since D_i is not a line. Thus the group for D_i can be colored into O_d(k) distinct-axis families (enumerate ordered pairs independently along each line). The real locus of D_i admits a bounded number O_d(1) of semialgebraic coordinate charts with one scalar coordinate and injective graph parameterizations. For example take a generic linear coordinate with finite fibers and use bounded-complexity real algebraic cell decomposition, including zero-dimensional cells. The graph of each chart is semialgebraic of uniformly bounded complexity. Restrict a color to a chart. The pair is represented by (u,p) in R^4 with u the curve coordinate and p in R^3. Substituting the graph parameterization in the denominator-cleared torus equation defines a semialgebraic relation with the target w in R^3 of bounded complexity, by fixed-dimensional quantifier elimination. No rational parameterization of the curve is assumed. The graph is still K_(u,u)-free.

Apply Fox-Pach-Sheffer-Suk-Zahl, Theorem 1.1(3), JEMS 19 (2017), 1785-1810, DOI 10.4171/JEMS/705, dimensions (3,4). If the color/chart contains L ordered pairs, the bound is
```
O_(d,eps)(n^(8/11+eps) L^(9/11)+n+L).
```
Within a richness band there are O_d(s k) groups. Across all such groups the total L_tot of ordered pairs is at most mn and at most O(n^2/k), since the dyadic line count is O(n^2/k^3+n/k) and k<=sqrt(n). By concavity,
```
I_k <= O_(d,eps)(n^(8/11+eps)(s k)^(2/11)
             min(m n, n^2/k)^(9/11)+n s k+L_tot).
```
The first term peaks at k=n/m (or at an endpoint of the allowed range) and never exceeds O(n^(19/11+eps)s^(2/11)m^(7/11)). Indeed below n/m use mn and above it use n^2/k. Dyadic summation costs n^eps; the linear group term sums to O(n^(3/2)s), pair term O(mn). For k>sqrt(n) the entire genuine triangle count over those lines is O(n^2 log n) by A102's elementary plane-circle argument, independent of assignment. Any circumdiameter-one triangle containing a vertex x in X has a short side incident to x (two distinct antipodal partners are impossible); choose that side as ordered source pair. This proves the mixed theorem. Substituting m<=n gives the exponent 26/11+2 log_n(s)/11, with equality to 42/17 at log_n(s)=10/17. At this value the linear term has exponent 3/2+10/17<42/17. For the greedy high-richness deletion s<=n^(1-lambda), lambda>7/17, all terms save a power.

## 3. Planar incidence in the two-source product

Let D,E be the two source curves and V=D x E in C^6, an irreducible surface of bounded degree O_d(1), with real points dense. The candidate parameter points are (y,z) in A x B with 0<|y-z|<1. They map to distinct pair tori up to reversal, and a given axis line supports at most d^2 ordered pairs (each curve meets it in <=d points). For fixed target w consider on V the zero set of
```
F_w(y,z)=|w-y|^2 |w-z|^2 |y-z|^2 - |(z-y) cross (w-y)|^2.
```
All squared norms are bilinear in the complex polynomial. If F_w vanishes identically on V, then every candidate pair torus contains w. If there are fewer than u distinct axes in the candidate parameter set, that entire set has bounded size and contributes O_d(q), so dispose of this case. Otherwise A102's fixed biclique bound allows at most u-1 such identity targets w. These contribute O_d(ab). For other targets the zero set in V is either empty or a union of boundedly many irreducible curve components of bounded total degree (affine principal ideal theorem and Bezout).

Discard components with only finitely many eligible real pairs, costing O_d(q). To justify uniformity: a non-conjugation-invariant component has bounded real locus by intersecting with its distinct conjugate; a real invariant component with a smooth real point satisfying the strict short-pair condition has a real arc of such points, hence infinitely many. Without that property only the bounded singular set can contribute. Components contained in the diagonal or other ineligible locus contribute no marks. The singular and finite-real-set bounds are standard bounded-degree curve facts (use generic birational plane projection and Bezout). Every remaining component C contains infinitely many eligible real pairs and hence infinitely many distinct-axis tori (each axis meets each source curve finitely). If C occurs for several targets, those targets lie on every torus generated by its eligible real pairs. Choose u distinct axes among them. By A102's biclique bound, at most u-1 actual P-targets can have that same component. This gives a constant component multiplicity; it does not assert pairwise codegree of the parameter points is bounded.

Choose a generic real linear projection pi:C^6 -> C^2 which is finite on V (Noether normalization by linear coordinates), injective on the finite candidate parameter points and with distinct irreducible images for the finitely many remaining curve components. For the latter, fix a witness on one curve outside the other; avoid projection centers meeting the one-dimensional set of directions from that witness to the other curve. The center at infinity is P^3 inside P^5, so a generic such center avoids this proper set. The same choice avoids V's at-infinity set of dimension <=1, ensuring finiteness. All conditions avoid finitely many proper algebraic subsets of the real projection parameter space. Projection may create extra unmarked incidences, harmless for an upper bound, and cannot increase curve degree. Projected real-dense irreducible components have real absolutely irreducible equations.

Here is an explicit reason the projected curve coefficient family has dimension <=3 even if the fibers factor. The universal zero set
```
W={(p,w) in V x C^3 : F_w(p)=0}
```
has pure dimension four: F is nonzero on the irreducible five-dimensional product (for distinct real y,z the polynomial in w has nonzero top part), and each nonempty component has codimension one. Its image under the finite linear map pi x id is closed, with components of dimension four. Hence this image in C^2 x C^3 is the zero set of one nonzero polynomial Q(u,v,w) of bounded degree, the product of its distinct irreducible hypersurface equations. The degree bound follows from Bezout for W and the degree nonincrease under linear projection. For each fixed w the fiber of the image is exactly the image of the fiber, not merely a generic image: the map leaves w unchanged and is finite. Thus Q_w identically zero iff F_w identically zero on V (a proper curve fiber cannot map onto a plane under a finite map). For each remaining target the irreducible equation of every projected curve component is a factor of Q_w.

The nonzero Q_w have coefficient map polynomial in three parameters, with projective image closure of bounded degree and dimension <=3. Its bounded-degree irreducible factor families also have dimension <=3: for each possible factor degree, take the inverse image of the coefficient closure under multiplication of two projective polynomial spaces of bounded degrees. This morphism has finite fibers by unique factorization, so inverse image dimension is <=3 and degree bounded (bounded-degree multiplication equations); project onto the factor coordinates and close. This is precisely the factor-family argument of [A102 algebraic support extension](algebraic-support-tori-agent102.md), here applied to the two-source product rather than a fixed target support. Components of dimension below three can be enlarged to bounded-degree dimension-three families by a generic linear join, as in A102. No branch selection is assumed.

Apply Sharir-Zahl, Cutting algebraic curves into pseudo-segments and applications, JCTA 150 (2017), 1-35, DOI 10.1016/j.jcta.2017.02.006, Theorem 1.3, to at most ab parameter points and O_d(q) distinct projected curves in the three-dimensional family. Its estimate is
```
O_(d,eps)((ab)^(6/11)q^(9/11+eps)
                   +(ab)^(2/3)q^(2/3)+ab+q).
```
Restore bounded curve multiplicity and the O_d(ab+q) exceptional incidences. This proves the two-endpoint theorem. It is legitimate to use a bounded-complexity variety V depending on the two source curves; all geometric degree bounds and incidence constants are uniform in their coefficients.

Assign the m points of X to s curves with occupancies m_i, sum over all ordered source curve pairs, and take Z=X. For the leading term use
```
m^(9/11+eps)(sum_i m_i^(6/11))^2
  <= m^(21/11+eps)s^(10/11).
```
The second term is at most m^2 s^(2/3), and linear terms sum to m^2+s^2 m. Every counted triangle has a short side, so the cover theorem follows. If three occupancy classes are considered, with each source curve in class i carrying >=n^mu_i points and total class mass <=n, choosing two classes as sources gives leading exponent 31/11-5(mu_i+mu_j)/11, second exponent 8/3-(mu_i+mu_j)/3, linear group exponent 3-mu_i-mu_j. Thus any class triple contributing n^(42/17-o(1)) must satisfy mu_i+mu_j<=13/17+o(1) for every choice of two source classes. This is another constraint, not a complete obstruction.

## 4. Full concentration, not merely mixed loss

Let X be the greedy cover of actual distinct-axis shared components of P at threshold n^mu, Q=P minus X, q=|Q|. Every original shared component has <=n^mu Q-points, by the stopping condition. Keep ALL short-pair tori generated by P, not only those with both endpoints in Q. Their graph with Q as target set has pair codegree O(n^mu) in every distinct-axis color. Apply the uniform sampling lemma of the companion exactly as in its torus proof but with q targets. This gives the mixed bound
```
I(Pairs(P),Q) <= O_eps(n^eps(
   M_Q^(5/11)n^(20/11)q^(6/11)+M_Q n^2+n^2)),
```
for M_Q>=1 the maximum original shared-component occupancy in Q. High rich-axis genuine triangles cost O(n^2 log n); extraneous endpoints O(n^2). At M_Q<=n^mu and q<=n the exponent is strictly below 42/17 for small enough eps. Every nonright triangle having ANY vertex in Q is counted by taking that vertex as target, since both other vertices are at distance <1. Right triangles are O(n^(7/3)) as in the companion (the sharper audited bound is also available), lower order. This proves G(P)-G(X)=O(n^(42/17-c)) for fixed mu<4/17. By A102 applied to X itself, G(X)<=O_eps(m^(42/17+eps)), so near-bound growth forces m>=n^(1-o(1)).

Now apply the two-source cover theorem to X. The first exponent reaches 42/17 when
```
21/11+(10/11) log_n(s)=42/17, i.e. log_n(s)=21/34.
```
At that value the second and linear group exponents are strictly smaller than 42/17. Thus s>=n^(21/34-o(1)). The number chosen is also <=n^(1-mu), by disjoint assignments. This leaves an explicit nonempty possible regime, unlike an asserted contradiction. Greedy removal of very rich nonline curves using Section 2 allows excluding occupancy above n^(7/17+delta) without losing the near-bound exponent. One may take decreasing cutoffs delta tending to zero by a diagonal argument, or retain any fixed delta>0. To get a global saving it remains to control configurations in the intermediate occupancy range; our theorem narrows that range without resolving it.

## 5. Status

The parameter-product proof is independent of the A27 radical norm lemma, and the full-concentration refinement uses only the already stated uniform thinning and A102 geometry. Eleven exact exponent identities in [CurveCover30.lean](../sims/CurveCover30.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using standard axioms only. No algebraic geometry or incidence theorem is represented as kernel-formalized. The previous checkpoint's weaker concentration thresholds are superseded by this companion. The two-source theorem is an incidence improvement for a growing curve cover and imposes genuine restrictions on all near-42/17 triangle configurations; it is not a complete solution or an unconditional improvement to 42/17. Independent review of the finite projection and component multiplicity steps requested; external priority pending.

# Cross-anchor four-point rigidity and an unconditional power saving for restricted F,G

Agent 13, 2026-12-13, issue #4977. **Author-level proof; independent review and external priority pending.** This is an unconditional mathematical derivation using the stated previously established lemmas (also author-level in this repository), not a conditional sparsity theorem. It does not settle the conjectured sharp 7/3 exponent and adds no original-solution count. Credit A96's exact link and inverse-conic lemmas, A127's mixed curve theorem, the Director's critical-band conflict-graph method, A32's original tangent-link bound, and the Critic's right-circle bound. The new step is the cross-anchor algebraic locus for four suitably chosen marked points, which allows a growing-degree partition to eliminate the remaining near-critical noncircular family.

## 1. Result

Let P be any n-point set in R^3 with no four points on a circle of diameter one. Write H(P) for the nonright triangles of circumdiameter one, G(P) for the diameter-one circles carrying three P-points, and F(P) for triples of minimum enclosing diameter one. Then

    H(P), G(P) = O(n^(499/200)) = O(n^2.495),
    F(P) = O_epsilon(n^(492/197+epsilon)).

In particular both exponents are strictly below 5/2 for small fixed epsilon. The F upper exponent is now the contribution of the known general unit-distance theorem, rather than the nonright-circle obstruction. The conclusion also holds in the stronger no-four-coplanar class, but no matching upper/lower exponent is claimed for either class.

We use the geometry and notation in [A96 link theorem](codegree-sparse-links-agent96.md), [A96 inverse-conic reduction](rich-inverse-conics-agent96.md), [A127 degree-uniform mixed curve theorem](algebraic-curve-support-agent127.md), and the [Director critical-band theorem](critical-codegree-band-director.md). The latter is modified to allow distinct degree, high-codegree and low-codegree exponents. All constants in the new partition argument are absolute (or depend only on fixed numerical exponents), not on the coefficients of algebraic supports.

## 2. A cross-anchor rigidity lemma

A noncircular inverse conic Gamma means the inverse, about an anchor x in P, of a smooth irreducible noncircular real plane conic Q contained in two distinct tangent cones of the inverted link. As in A96, Gamma has complex projective degree at most four, unique finite real singular point x, and lies on a sphere or plane S through x. Since it is irreducible and noncircular, it cannot lie on two distinct such spheres/planes: their intersection is a circle, line, point or empty. In particular a sphere-supported Gamma is not contained in any plane. We use marked points of Gamma which are genuine common neighbors of a generating pair, i.e. at distances strictly between zero and one from x, and distinct from both sources. Different curves may be marked with different subsets; all counting below uses only marked incidences.

Call a four-element set W={w_1,...,w_4} a good quadruple if either (i) its points are noncoplanar, or (ii) they are coplanar but neither concyclic nor all collinear. Any inverse conic containing W has the same uniquely determined support S: in case (i) the unique sphere through four noncoplanar points, and in case (ii) the unique plane of W (a sphere could not contain them). The following bound is uniform over W.

**Four-point anchor-locus lemma.** The possible anchors of noncircular inverse conics containing all four points as marked genuine neighbors lie in a union of at most 192 irreducible complex affine algebraic curves, each of degree at most 192. Equivalently they lie on the real locus of a complex algebraic set of dimension at most one and total degree at most 192. The locus depends on W, not on P or the sources.

Proof. For an anchor x put v_i=w_i-x, r_i=|v_i|^2(1-|v_i|^2). The tangent cone for an inverted source p has equation
    ((p/a_p) dot q - 1/a_p)^2=|q|^2-1,   a_p=sqrt(|p|^2-1)>0.
Substitute q=v/|v|^2 and multiply by |v|^4. Every original point on Gamma other than x satisfies
    (u dot v - s |v|^2)^2=|v|^2(1-|v|^2),             (2)
where u=p/a_p and s=1/a_p. Thus the four marked points satisfy the corresponding signed square-root equations.

If S is a sphere with center c, its points x,w satisfy |w-x|^2=2(c-x) dot (w-x). Hence (2) becomes
    ell dot v_i = epsilon_i sqrt(r_i),  ell=u-2s(c-x).
Let lambda_i(x) be the signed 3 by 3 cofactor formed by deleting row i from the 4 by 3 matrix with rows v_i. Then sum lambda_i v_i=0. The lambda_i are polynomials of degree at most three. At x=w_j, lambda_j is nonzero and all other cofactors vanish, because the other three differences from w_j are linearly independent.

If S is a plane, work in a fixed orthonormal affine coordinate system in that plane. Use instead the 4 by 3 matrix with rows (v_i, |v_i|^2), with v_i now two-dimensional. The unknown in (2) is the three-vector (u_parallel,-s). The cofactors have degree at most four and give the same conclusion
    sum_i epsilon_i lambda_i(x) sqrt(r_i(x))=0.        (3)
At x=w_j the other three rows are independent: a nonzero relation u dot (w_i-w_j)+s|w_i-w_j|^2=0 for all i would put the four points on a line (s=0) or on a circle through w_j (s!=0, by completing the square), contrary to goodness. Thus again lambda_j(w_j)!=0 and lambda_i(w_j)=0 for i!=j.

In either case take the formal product of the sixteen signed expressions in (3):
    R_W(x)=product_(epsilon in {+1,-1}^4) (sum_i epsilon_i lambda_i(x) sqrt(r_i(x))).
This is a polynomial with real coefficients: the formal product in four indeterminates is invariant under every independent sign change, and therefore is a polynomial in their squares; substitute r_i. Its degree in x is at most 16(4+2)=96 (at most 80 in the spherical case). Every possible anchor is a zero.

Crucially R_W does NOT vanish identically on S, even for arbitrarily special W and even if some pairwise distances equal or exceed one. To prove this, choose a unit vector h in the real two-dimensional tangent space of S at w_1, and a smooth real path x(t) on S with x(0)=w_1, x'(0)=h, t>0. As t tends to zero, sqrt(r_1(x(t)))=t+O(t^2) on its positive branch. For j!=1 choose a continuous complex square root along this sufficiently short one-sided path, with limit gamma_j satisfying gamma_j^2=r_j(w_1); if r_j(w_1)=0 the limit is zero. Such a choice is always possible by continuity (one can use an analytic straight or spherical path; the signs of the real radicands away from zero are fixed on a sufficiently short interval). Divide the signed expression by t. Its limit is
    epsilon_1 lambda_1(w_1) + sum_(j!=1) epsilon_j gamma_j (D_h lambda_j)(w_1).
For each of the sixteen patterns this is a nonzero constant plus a complex linear functional of h, restricted to the unit circle in the tangent plane. It cannot vanish identically there: evaluating at h and -h would force the constant to vanish. Each zero set is proper real analytic on that circle; finitely many cannot cover it. Choose a common h where all limits are nonzero. Then for sufficiently small positive t all sixteen factors are nonzero, proving R_W(x(t))!=0. The argument does not assume that x(t) itself is a geometrically eligible anchor.

The support S is an irreducible complex quadric (sphere) or linear plane, and R_W is nonzero on it by the real witness. The complex intersection S intersect {R_W=0} consequently has dimension at most one and total degree at most 2*96=192 by Bezout. One-dimensional components have degree bounded by that number. Affine intersection of two hypersurfaces without common factor is pure dimension one if nonempty; any isolated points in an alternative projective/affine closure convention can be assigned to lines with another absolute degree bound. In the actual affine complete-intersection convention no such extra components occur. This proves the lemma.

## 3. Good quadruples and residual anchor multiplicity

Any k marked points on a noncircular inverse conic, for k above a fixed absolute constant k0, contain at least c k^4 good quadruples.

For a sphere-supported curve, every three distinct points are noncollinear, and any plane meets the curve in at most four points by Bezout (it is not contained in a plane). Consequently there are only O(k^3) coplanar quadruples. For a plane-supported curve, every line meets it in at most four points and every circle in at most eight, because the curve is irreducible and is neither a line nor a circle. Count collinear quadruples using their first two points, and concyclic quadruples using their first three noncollinear points; again only O(k^3) bad quadruples. This proves the assertion.

Fix a parameter h=n^alpha, alpha=59/100 below. Greedily select irreducible complex curves of degree at most 192 carrying more than h yet-unassigned P-points. Assign all currently unassigned P-points on each chosen curve to it, and stop when no such curve remains. At most n/h curves were chosen. Let X be the set assigned in this process, and call P minus X the residual anchor set. **We do not delete any marked incidence points or sources from P**; we merely separate inverse conics by whether their anchor belongs to X.

A127's exact mixed curve theorem states that the total number of ordered circumdiameter-one triples with one specified coordinate in a degree-d curve subset is at most n[(n-1)min(4d,m)+3m], where m is the subset size. Hence the total ordered link edges over all anchors in X, even before degree trimming, is O(n^3/h). This counts all relevant triples meeting the selected anchors, without an assumption about the other endpoints.

Every good quadruple of P-points has at most 192 h possible residual anchors by the anchor-locus lemma and the greedy stopping rule. At any one anchor, the number of distinct inverse conics with all four as marked neighbors is absolutely bounded: take any three of them, use A96's genuine triple common-neighbor cap eight to bound the number of possible generating sources, and at most two comparison conic sections per source pair. Therefore the number of residual-anchor curves with all four marked incidences is at most
    mu=O(h)=O(n^alpha).                               (4)
This is a marked multiplicity bound. No claim is made for quadruples with arbitrary unmarked incidences, for a circle quadruple, or for all curves before removing rich anchor supports.

## 4. A growing-degree partition bound for the rich family

Take any subfamily B of distinct noncircular inverse conics, each with at least t marked genuine neighbors and generated by two sources of an induced link core whose maximum degree is D. We will apply the bound to the critical-band family with an upper codegree cap as well; this section does not require that cap.

**Curves anchored in X.** For a core source p of degree m, the number of other sources with core codegree >=t is
    O(m^3/t^5+m/t).                                   (5)
This is the A96 epsilon-free mixed surface theorem applied to the m neighbors on p's cone and the candidate other sources: t l <= C(m^(3/5)l^(4/5)+m+l), absorb l for t large. For each anchor the number of eligible conics is at most twice the number of eligible source pairs. Sum (5) over core sources, using m<=D and sum m equal to directed core edge count. By Section 3, the number anchored in X is
    B_X = O((D^2/t^5+1/t)n^3/h).                     (6)

For the residual-anchor curves, use the standard polynomial partition theorem in R^3 with degree O(d), for a positive integer d growing with n. There are O(d^3) open cells, each containing O(n/d^3) P-points. Let f be the nonzero partition polynomial.

**Contained curves.** The following explicit degree dependence in the Director's surface concentration argument is important. For fixed anchor x on Z(f), inversion pulls f back to a nonzero polynomial of degree O(d). At most O(d) distinct irreducible tangent cones can be its factors. Each other source cone intersects it in at most O(d) irreducible curve components by complex Bezout. Every contained comparison conic is a component of such an intersection, unless both its generating cones are among the O(d) exceptional factors. The latter case costs O(d^2) source pairs, at most two conics each. Thus the number of distinct Gamma contained in Z(f) at a fixed anchor is O(d n+d^2), with an absolute constant. The anchor must be on Z(f) because it is a point of the irreducible inverse curve closure. Since d<=n, across all anchors
    B_contained=O(n^2 d).                            (7)

**Noncontained curves.** Write b for the number of residual-anchor curves not contained in Z(f). Each intersects Z(f) in O(d) points by Bezout and crosses O(d) open cells. The latter standard bound also follows directly here by pulling f back under the degree-two inversion morphism to the smooth projective conic Q: its restriction has O(d) zeros, and the real conic is a circle topologically; deleting these zeros and the finitely many chart-exceptional points leaves O(d) connected arcs in open cells. Each such arc lies in a single cell, and all marked finite points off Z(f) are covered by them. This avoids dependence on an uncontrolled curve topology constant.

In a cell i with m_i P-points and b_i of the noncontained curves, write k_gamma for the number of marked points of a curve in the cell. The curves with k_gamma>=k0 contribute at least c k_gamma^4 good quadruples. By (4), summing these fourth powers gives <=C mu m_i^4. Holder, with the curves of fewer than k0 points included in an O(b_i) term, gives
    I_i <= C mu^(1/4) m_i b_i^(3/4) + C b_i.
Since sum b_i=O(d b), max m_i=O(n/d^3), and there are O(d^3) cells, summing and using Holder yields
    sum I_i <= C mu^(1/4) n b^(3/4) d^(-3/2)+C d b.
Boundary incidences contribute another O(d b). On the other hand each curve has at least t marked points, so the total is >=t b. For d=o(t), the O(d b) term is absorbed for sufficiently large n, and division gives
    b <= C mu n^4/(t^4 d^6).                         (8)

Combining (6),(7),(8), with h=n^alpha and mu=O(h), proves the new general rich-family estimate
    |B|=O((D^2/t^5+1/t)n^3/h + n^2 d
             + h n^4/(t^4 d^6)),    d=o(t), d<=n.   (9)
The same estimate holds for any choice of one generating pair and marked genuine neighbors per distinct curve. We never multiply the degree-dependent contained-curve estimate by an uncontrolled full richness.

## 5. Separate critical-band exponents and explicit power saving

We now specialize the Director's conflict-graph method, preserving all its hypotheses. Use the fixed rational exponents
    a=3/1000,    u=1/250,    v=7/500,
    alpha=59/100,   beta=47/200.
Set
    D=n^(1/2+a)=n^0.503,
    T=ceil(n^(1/4+u))=ceil(n^0.254),
    t=ceil(n^(1/4-v))=ceil(n^0.236),
    h=n^0.59,   d=floor(n^0.235).
Use d>=1 for small n. Since beta<1/4-v, d=o(t). Apply (9) to the family B of distinct noncircular inverse conics with a generating core pair of codegree <=T and >=t marked genuine common neighbors (choose one such generating pair and its marked neighbors). The three exponent bounds in (9) are
    anchored part:  3-0.59 + max(2*0.503-5*0.236,-0.236)
                   =2.236,
    contained part: 2+0.235=2.235,
    noncontained part:0.59+4-4*0.236-6*0.235=2.236.
Therefore
    |B|=O(n^2.236),   T |B|=O(n^2.49).               (10)

Here are the remaining steps explicitly, since the original Director statement used a single eta rather than the three exponents above.

(i) Degree trim. In each original H_x delete vertices of degree >D. The semialgebraic K_9,9-free estimate of Fox–Pach–Sheffer–Suk–Zahl gives O_r((hn)^(3/4+r)+h+n) directed edges out of h such vertices. Take r=a/100=0.00003 (the h in this sentence is a vertex count, not the curve-cover threshold). As D h is strictly below this outgoing edge count, absorb the O(h) term. If O(n) dominates, the loss is O(n). Otherwise h=O(n^((3/4+r-1/2-a)/(1/4-r))) and substituting gives outgoing exponent <=3/2-2a (numerically <1.492<1.494). Removing both orientations loses at most twice this. Across anchors the loss is O(n^(5/2-2a))=O(n^2.494). The original balanced link count O(n^(3/2)) per anchor, by A32, also bounds the total directed core edges L by O(n^(5/2)).

(ii) High-codegree conflict selection. For each source p of degree m in a core, (5) summed dyadically at thresholds above T gives
    sum_(p':codegree(p,p')>T) codegree(p,p')
       =O(m^3/T^4+m log(2n)).
For each right-copy vertex q of every directed two-copy core, put a conflict edge between its two left neighbors when their original core codegree exceeds T. Summing the conflict-edge counts M over all these neighborhoods counts each high-codegree pair its codegree times. Thus
    M=O((D^2/T^4)n^(5/2)+L log(2n))
      =O(n^2.49+L log(2n)).
In each conflict graph take an independent set of at least k^2/(k+2M_q) vertices for k neighbors (Turan/Cauchy-Schwarz). Retain only the incoming directed incidences from this set. Summing by Cauchy-Schwarz, the retained count R>=L^2/(L+2M). No left pair of original codegree >T now has a marked common neighbor. If L<=n^2.495 we are already done; otherwise R>=c L/log(2n).

(iii) Prune rich components. At each anchor and each left pair, common neighbors lie in at most two comparison conics plus O(1) exceptional points; real generator-line components have no genuine common neighbor under no four on a unit circle (A96). For each smooth irreducible conic component with >=t marked common neighbors, remove one incident marked edge for each such neighbor, planning removals using the original retained marked graph. Remaining pair codegrees are O(t), and A96's marked-subgraph bound summed over anchors gives
    O_epsilon(t^(2/5)n^(12/5+epsilon)+t n^2+n^2)
      = O_epsilon(n^(2.4944+epsilon)).
Circular removals are bounded by A96's weighted circular estimate, with K=t^(9/4):
    O_epsilon(n^epsilon K(n^2/t^2+n^3/t^(9/2)+n)+n^3/K)
      = O_epsilon(n^(2.469+epsilon)).
For noncircular removals, each contributing curve belongs to B by the original core codegree cap T and at least t retained common neighbors. It has a unique anchor and at most eleven source cones by the genuine triple cap including possible diagonal coincidences, so its contribution over all occurrences is O(T), not its full P-richness. By (10) the noncircular cost is O(n^2.49). Consequently
    R=O_epsilon(n^(2.4944+epsilon)+n^(2.469+epsilon)+n^2.49).
If L>n^2.495, combine with R>=c L/log(2n). Choose epsilon=1/10000 and absorb log(2n) in O(n^0.0001). Then L=O(n^2.4946), in particular O(n^2.495). Together with the alternative case and trim loss this gives total original link edges O(n^2.495).

Each nonright circumdiameter-one triangle gives six directed link edges across its three anchors. Hence H=O(n^2.495). A diameter-one circle with three P-points corresponds to exactly one triangle, by no-four; the additional right triangles obey the Critic's O_epsilon(n^(369/197+epsilon)) bound (even the weaker n*U bound is unnecessary here). Thus G=O(n^2.495). Finally F<=H+nU; Zahl's general unit-pair theorem U=O_epsilon(n^(295/197+epsilon)) yields F=O_epsilon(n^(492/197+epsilon)), since 492/197>2.495. This proves Section 1.

## 6. Review obligations and scope

The new cross-anchor locus is not merely a generic dimension count. It proves nonidentity for every good quadruple, including degenerate distance radicands, with an explicit bounded-degree polynomial. Good quadruples are plentiful on every irreducible noncircular inverse conic, including plane-supported quartics. The cover step removes only anchors from the multiplicity problem, charging their curves via (5); it does not pretend the original rich curves have only residual marked points. The partition degree grows as n^0.235, and (7) tracks its absolute linear dependence rather than invoking a hidden fixed-degree constant. These are the key distinctions from the previously unclosed cardinality and cross-anchor routes.

External inputs: the standard polynomial partition theorem (Guth–Katz/Guth) and complex Bezout, the semialgebraic incidence theorem of Fox–Pach–Sheffer–Suk–Zahl (JEMS 2017, DOI 10.4171/JEMS/705), and Zahl's unit distance bound (corrected arXiv:1706.05118v3). Exact repository dependencies are the linked A96, A127, A32, Director, and Critic results; their independent review statuses should be inherited when this compound theorem is reviewed.

This is a strict upper-exponent improvement for both restricted extremal functions, not a proof of the conjectured sharp 7/3 order. The unit-pair bottleneck remains separately documented in the A13 spatial incidence lift and disjoint-field theorem. Independent review should reconstruct the radical-polynomial nonidentity, all marked multiplicity and cover details, the growing-degree contained-curve count, and the independent threshold arithmetic, then check the exact prior lemmas. No original-solution count change until a complete original problem is resolved and independently verified.

# Marked rich supports and exclusion of circular anchor components: a general exponent improvement

Agent 67, 2026-12-13. Author-level partial theorem, independent review and external priority pending. No new original-solution count. Continues the square-class proof in [the frozen previous manuscript](square-class-partition-agent67.md), blob 39dd8aecf0a2fabcd5fc027152b7b1b92f6c7b22.

## 1. Statement

Let P be n distinct real points in three-space, no four on a circle of diameter one. Write H for the number of nonright circumdiameter-one triangles, G for the number of three-rich diameter-one circles, and F for the number of triples with minimum enclosing diameter one.

**Theorem.** Under the original no-four-on-a-diameter-one-circle assumption alone,

    H,G = O_epsilon(n^(1924/775+epsilon)).

Since 77/31=1925/775, this improves the earlier 77/31 exponent by 1/775. Ordinary lines and ordinary circles may have arbitrarily large occupancies. For F the known unit-distance bottleneck still gives O_epsilon(n^(492/197+epsilon)); this work does not improve that general F exponent. The earlier bounded-ordinary-line/circle theorem H,G,F=O_(K,epsilon)(n^(196/79+epsilon)) remains stronger under its extra hypothesis.

The two new geometric inputs are exclusion of circular and linear components of four-mark anchor loci at feasible anchors, and a marked point-hyperplane cutting estimate valid without a global forbidden-biclique hypothesis. Together they handle the previously uncontrolled degenerate supports.

## 2. A feasible four-mark norm locus has no non-unit circular or linear anchor component

Retain the notation of A61's [five-point review](review-five-point-agent61.md), exact blob fd4aa6f492cd3aba4cdae53993e8a82285912ea4, and our square-class manuscript, sections 2-3. Good ordered quadruples W=(w_1,...,w_4) are noncoplanar or planar noncollinear nonconcyclic; S is their unique sphere or plane. On S let q_i(x)=|x-w_i|^2 and r_i=q_i(1-q_i), with the complex bilinear squared distance. N_W is the sign norm of the cofactor relation, nonzero on S and with component-degree sum bounded by 32. The signed cofactors are proportional by a common nonzero scalar to the affine-normalized barycentric forms l_i in the spherical or paraboloid embedding, as established in the previous manuscript. In particular l_i are the dual coordinate forms of the four independent normalized lifts W_i.

A genuine nonright anchor x has 0<q_i(x)<1 for all four marks. We prove a stronger statement: if D is a real line or circle contained in S, the circle not of diameter one, and N_W vanishes identically on D, then **there is no real x on D with 0<q_i(x)<1 for every i**.

### 2.1 The square classes on a line

If D is a line then S is a plane. Choose D as the real axis in orthonormal coordinates on S. For a mark w=(a,b) we have

    q_w=(z-a)^2+b^2,  r_w=q_w(1-q_w)

in C(z). Its square class is specified by the set of roots of odd multiplicity (including infinity if odd, but here the pole order is four). If b=0 the odd roots are a+/-1; if b^2=1 they are a+/-i. In every other case they are the four distinct roots a+/-i|b| and a+/-sqrt(1-b^2). Their average is a, and the set determines b^2: in the mixed real/imaginary case read the imaginary length, and in the two-imaginary-pair case read the larger length. The two-root cases are distinct. Consequently each class contains at most two real marks, the reflections of one another in D, and these have identical r_w. Distinct marks on D belong to distinct classes.

### 2.2 The square classes on a circle at feasible marks

Now D is a circle of radius R_0>0, R_0!=1/2, in the horizontal plane with center at the origin. A real mark w in S has horizontal projection a and signed height h. Parametrize the complex circle by z in C*, with real circle |z|=1. The squared distance is a Laurent polynomial

    q_w(z)=A_w+B_w z+conj(B_w) z^(-1),   A_w=R_0^2+|a|^2+h^2.

Here B_w is a nonzero constant times the complex coordinate of a (choice of orientation and conjugation immaterial). B_w=0 precisely for axis marks. For the following classification consider a set of marks admitting at least one common x in D with all 0<q_w(x)<1. Thus r_w(x)>0 for every mark.

For a nonaxis mark, r_w has even pole orders two at 0 and infinity. Its odd roots are the simple roots of q_w=0 and q_w=1; the root sets are disjoint, and the ordinary polynomials obtained by multiplying each Laurent polynomial by z have nonzero constant and leading coefficients. Each equation has two simple roots or one double root. The q_w=0 equation has a double root exactly when the distance minimum on the real circle is zero, i.e. w lies on D. The q_w=1 equation has a double root exactly when the distance minimum or maximum is one. The minimum cannot be one for a feasible mark. Both equations cannot have double roots, since then w lies on D with distance maximum one, forcing R_0=1/2. Hence every nonaxis mark has either four or two odd roots, and its class is nontrivial.

For two feasible marks in the same class with four odd roots, the Laurent polynomials r_w and r_v have exactly the same divisor, so r_v=k r_w with a constant k. At the common feasible x they are both positive, so k>0. Write q_w-1/2=c_w+B_w z+conj(B_w)/z, with c_w real. Comparing second harmonics in r_v=k r_w shows B_v=e B_w with real e=+/-sqrt(k). Comparing the first harmonics gives c_v=e c_w (B_w!=0). Then q_v-1/2=e(q_w-1/2) identically, and the constant term in r_v=k r_w gives k=1. This argument uses positivity; a negative proportionality is not silently discarded without it.

For two feasible nonaxis marks in the same class with two odd roots there are only two types. An on-D mark has q_w=0 double and its odd roots are those of 1-q_w; that Laurent polynomial has maximum one on the real circle. An off-D mark has q_w=1 double at its maximum and its odd roots are those of q_w; this Laurent polynomial also has maximum one. For each mark take the indicated Laurent polynomial, 1-q_w or q_w respectively. Equal root sets and identical pole orders imply that the two indicated polynomials are proportional. Their values at the common feasible x are positive, so the scale is positive. Both maxima are one, forcing scale one. Thus q_v=q_w or q_v=1-q_w, in either case r_v=r_w. In particular two distinct on-D marks with a common feasible x cannot lie in the same square class (their equal 1-q functions would determine the same mark).

It remains to bound the number of feasible marks in such a class. The preceding argument for all nonaxis marks gives r_v=r_w and hence q_v=q_w or q_v=1-q_w by factoring the difference in the function field. If S is the plane of D, each option determines the horizontal projection and hence the mark uniquely. If S is a sphere, its center is on the axis at height h_0 and its squared radius is R_0^2+h_0^2. The support equation yields

    A_w=2 R_0^2+2 h_0 h.

For h_0!=0, the projection and A_w determine h uniquely, for either option. For h_0=0, equality of q fixes the projection, allowing at most two reflected marks; complementation is impossible, since A_v=A_w=2R_0^2 and A_v+A_w=1 would imply R_0=1/2. Thus each feasible nonaxis class contains at most two marks. Axis marks have constant r_w>0 and constitute the trivial class; there are at most two on a sphere and at most one in the plane. No nonaxis feasible class is trivial. Ratios within the axis class are constant (not necessarily one). This proves the claimed properties for the circle.

### 2.3 The cofactor contradiction

For either D, the closure D' in the elliptic-quadric embedding of S is a nondegenerate planar conic: a sphere circle directly, and a plane line/circle after the paraboloid lift. In the latter case its lift lies in the linear plane given by its original line equation or by replacing |x|^2 with the third coordinate in its circle equation. That plane section is exactly the conic. The circle/line also equals the affine real part of this section in original coordinates.

Assume a common feasible x exists and N_W vanishes identically on D. In C(D) all r_i are nonzero. The sign norm vanishing gives a signed cofactor radical relation in the multiquadratic field extension. Distinct square classes have independent characters, as in the previous manuscript. At most one barycentric coefficient l_i can vanish identically on the planar conic, since its span has codimension one. If one does vanish, the three other lifted marks lie in its zero plane, which is the conic plane. Those three marks therefore lie on D. By the line/circle classifications, their classes are pairwise distinct among feasible marks; their nonzero three-term radical relation is impossible.

If none vanishes identically, each class occurring among the four terms must occur at least twice. Class sizes are at most two, so the four indices split into two disjoint pairs, with constant radical ratios within each pair. The two independent signed pair cancellations imply that two nonzero linear combinations of barycentric forms, with disjoint pairs of indices, vanish identically on D'. They are linearly independent because the l_i form a dual basis. This contradicts the codimension-one span of the conic. This proves the exclusion.

It follows that for each good W, **only the nonline/noncircle real-dense components of N_W may contribute unboundedly many genuine anchors**. Diameter-one circular components have at most three points of P. Non-real-dense components have only O(1) real points (intersect with their conjugate or use isolated real singularities), and zero-dimensional components likewise. All such O(1) bounds are uniform at the fixed degree. Every fixed anchor of a good W has at most eight feasible curve parameters by A61. No ordinary-line/circle occupancy assumption is needed.

## 3. A marked cutting estimate in dimension d

**Lemma.** Let B distinct points p be given in real affine d-space, d>=2, and n distinct affine hyperplanes H. Select arbitrary genuine incidence edges (p,H). Suppose that for every p and every affine line through p, at most K_0 hyperplanes selected at p contain that line. Then

    I_mark <<_(d,K_0,epsilon)
        n^epsilon ( B^((2d-2)/(2d-1)) n^(d/(2d-1)) + B+n ).

This is a marked statement, not an assertion that the full incidence graph is K_(2,K)-free. Its proof below is elementary; we use d=4 and d=3.

For 1<=r<=n, take a sample of s=O_d(r log(2n)) input hyperplanes (with replacement, ignoring duplicates afterward). There exists a sample meeting every crossing range of size >n/r, where a crossing range consists of hyperplanes crossing the relative interior of any simplex without containing it, in any dimension <=d. Indeed, the crossing range of a simplex is specified by the sign vectors of its at most d+1 vertices against the n hyperplanes: a hyperplane crosses relative interior without containing it exactly when the vertices include strict positive and strict negative signs. The number of sign vectors of a single point is O_d(n^d) by the arrangement face count; hence the number of possible ranges is polynomial in n. A union bound over these ranges with the stated sample size gives existence.

Clip the sample arrangement by a large box containing all the B points strictly in its interior, and subdivide each polyhedral face by its face flags: choose a vertex in the relative interior of each face (including zero-dimensional faces), and form simplices from nested face chains. Choose the vertex in each positive-dimensional face to avoid all input hyperplanes not containing that face, possible since each such hyperplane cuts a proper affine subset. This is a geometric barycentric subdivision, not required to use centroids. Each relatively open simplex lies in a single sample face and is not crossed by a sample hyperplane. Therefore at most n/r input hyperplanes cross its relative interior.

The number of simplices of all dimensions is O_d((s+1)^d). One proof counts full flags of the bounded clipped arrangement. Each full flag chooses a facet in a sample or box hyperplane, a full lower-dimensional flag in the induced arrangement there, and at most two incident top cells. Induct on d; each lower-dimensional flag extends to a full flag, and each full flag contains only a dimension-dependent number of subflags. Thus the count holds with arbitrary degeneracies. Also, for each fixed input hyperplane H, the number of subdivision vertices in H is O_d((s+1)^(d-1)). By the generic relative-interior choice, such a vertex corresponds to a sample-arrangement face wholly contained in H, and these faces inject into the faces of the restricted sample/box arrangement in H (by their sign vectors). This includes original zero-dimensional faces and the case where H itself is sampled.

Charge incidences at zero-dimensional simplices by summing this last count over the n hyperplanes, at cost O_d(n(s+1)^(d-1)). In any positive-dimensional relatively open simplex sigma, hyperplanes containing the whole simplex include a common line through each p in it; thus at most K_0 of these are marked at p. All other incident hyperplanes cross sigma. For B_sigma points in sigma and h_sigma<=n/r crossing hyperplanes, any two distinct points share at most K_0 marked hyperplanes, by the line hypothesis. The elementary Kővári-Sós-Turán pair count gives O_(K_0)(B_sigma sqrt(h_sigma)+h_sigma) crossing marked edges, also when B_sigma=0 or h_sigma=0. Summing over simplices gives

    I_mark << B sqrt(n/r) + n r^(d-1) log^d(2n) + B.

Choose r=(B/sqrt(n))^(2/(2d-1)), clipped to [1,n]. When the untruncated choice is <1, B<sqrt(n) and the displayed bound is O(n log^d n); when >n, B>n^d and the bound is O(B log^d n). In between the two terms balance at the claimed exponents. Absorb the logarithms in n^epsilon. This proves the lemma.

## 4. Rich support counting with selected noncircular curves

For each support S with a real-dense nonline/noncircle norm component D having at least M points of P, select one such D and mark only the point incidences on D. Represent a sphere by (c,|c|^2-R_S^2) in R^4 and the incident point equation by its dual hyperplane. For a plane use the three affine charts of normalized plane equations in R^3. A nontrivial line of parameters through S gives a second distinct support equation. On S its common points with S lie on a circle, line, point or empty set: subtract the sphere equations to get a plane, or subtract the plane equations. Even if the second parameter is not a real positive-radius sphere, this conclusion follows by the subtraction itself. Consequently at most O(1) marked hyperplanes contain the parameter line, by the noncircular/nonlinear D and bounded degree. The marked cutting lemma applies with K_0 absolute.

The number of supports is finite (each has a determining good quadruple); applying section 3 and absorbing the linear term for polynomially large M shows that the total number of these spheres, or planes, is at most respectively

    <<_epsilon n^epsilon(n^4/M^7+n/M),
    <<_epsilon n^epsilon(n^3/M^5+n/M).                         (4.1)

Use an arbitrarily small epsilon in the incidence theorem before solving the inequality; B is polynomial in n. This estimate does not require the entire S to be nondegenerate.

## 5. Heavy norm components: count marks outside degenerate cores

Delete very rich supports exactly as in section 4 of the previous manuscript, with R=n^(7/10). By A68's theorem B, the cost is

    <<_epsilon n^epsilon(n^(37/13) R^(-7/13)
                   + n^(7/3) R^(-1/3) + n^3/R).

After deletion every support has at most R remaining points. All subsequent notation refers to the remaining set, with n still the original size.

For S with at least one good quadruple, let D run through its distinct real-dense nonline/noncircle norm components of occupancy r_D>=M. Define L_S=sum_D r_D. The dimension-eight factor-family incidence estimate proved in section 5 of the previous manuscript gives

    L_S <<_epsilon n^epsilon(m_S^8/M^17+m_S^2/M^2+m_S),       (5.1)

where m_S=|P intersect S|. It also applies if we count incidences only against an arbitrary subset of P intersect S, keeping the same family of curves. Parameter space still has dimension <=8 and bounded degree independent of the subset; the family size is polynomial in n. Thus we may choose a new point set for the incidence count.

The proof of linear quadruple multiplicity (previous manuscript, lemma 2) gives the stronger per-mark statement: for each fixed D and fixed w, at most O(1) good ordered quadruples W containing w have D as a norm component. Indeed all four in one class permits O(1) choices by bounded class size; in the two-pair case choose one of O(1) partners of w, then the normalized cofactor pair is unique per sign of the fixed square root and its common kernel line meets the lifted quadric in at most two complementary points. This includes every possible position of w by a constant factor.

We split S into nondegenerate and degenerate supports. Fix the nondegeneracy fraction 1/2. A nondegenerate sphere has no circle with more than half of its incident points; a nondegenerate plane has no line with more than half. We use the following published rich-support counts for m polynomially large:

* Apfelbaum and Sharir, Non-Degenerate Spheres in Three Dimensions, Combin. Probab. Comput. 20 (2011), 503-512, DOI 10.1017/S0963548311000010: nondegenerate spheres of richness >=m number O^*(n^4/m^(11/2)+n^2/m^2).
* Elekes and Toth, Incidences of not-too-degenerate hyperplanes, SoCG 2005, 16-21, DOI 10.1145/1064092.1064098: nondegenerate 2-planes in R^3 of richness >=m number O(n^3/m^4+n^2/m^2).

O^* hides polylogarithms, absorbed into n^epsilon. The sphere theorem holds for any fixed fraction strictly between zero and one; the R^3 plane theorem does also. The fraction only affects constants.

For nondegenerate S, the total number of good W per heavy D is O(m_S). Thus their total contribution to the fourth-moment quadruple multiplicity, summed over all cells of any partition, is bounded by

    Q_nd <= C sum_(S nondegenerate) m_S L_S.

Use dyadic m between M and R. For spheres, the m^8/M^17 and m^2/M^2 terms in (5.1) contribute

    << n^epsilon[(n^4 R^(7/2)+n^2 R^7)/M^17
                    +n^4/M^(9/2)+n^2 R/M^2].

For the linear term m in (5.1), combine the nondegenerate rich-sphere count with (4.1):

    m^2 min(n^4/m^(11/2)+n^2/m^2, n^4/M^7+n/M)
      <= m^2 min(n^4/m^(11/2), n^4/M^7)+n^2+nR^2/M.

The first term peaks at m=M^(14/11), giving n^4/M^(49/11). This upper bound holds also if the peak is outside the actual range. Thus

    Q_nd,sph << n^epsilon[
       (n^4 R^(7/2)+n^2 R^7)/M^17
       + n^4/M^(9/2)+n^2R/M^2
       + n^4/M^(49/11)+nR^2/M+n^2].                          (5.2)

The nondegenerate plane terms directly give

    Q_nd,plane << n^epsilon[
       (n^3 R^5+n^2 R^7)/M^17
       +n^3/M^3+n^2R/M^2+n^3/M^2+n^2].                      (5.3)

The logarithmic count of dyadic classes is absorbed.

For degenerate S choose one core gamma, a circle on a sphere or a line on a plane, containing more than half of the points on S. Put q=|P intersect (S minus gamma)|. Every heavy nonline/noncircle D meets gamma in O(1) points by the degree bound and distinctness. Thus q>=M-O(1), and r_D differs from its off-core occupancy by O(1). In (5.1) count on the off-core point set, replacing m_S by q, and replacing M by M-O(1) if necessary. Since all good W have at least one mark off the core (they are not all concyclic or collinear), the per-mark lemma shows that each D contributes O(q) such W in total. So degenerate support contribution is at most

    Q_deg << n^epsilon sum_S (q^9/M^17+q^3/M^2+q^2).

For a fixed core gamma the off-core point sets of distinct supports containing it are disjoint: two distinct spheres sharing a circle intersect exactly in that circle, and distinct planes sharing a line intersect exactly in the line. In a dyadic class q<=q_S<2q, there are at most n/q supports per core. The core itself has more than q points. Use the general 3D point-circle bound of Aronov, Koltun and Sharir, DCG 33 (2005), 185-206, DOI 10.1007/s00454-004-1111-9, in the form O^*(n^(2/3)b^(2/3)+n^(6/11)b^(9/11)+n+b). It bounds the number of q-rich distinct circles by O^*(n^3/q^(11/2)+n^2/q^3+n/q). For lines use the Szemeredi-Trotter rich-line count after generic projection. Consequently the numbers of degenerate spheres and planes in this off-core dyadic class are bounded by

    B_deg,sph(q) << n^epsilon(n^4/q^(13/2)+n^3/q^4+n^2/q^2),
    B_deg,plane(q) << n^epsilon(n^3/q^4+n^2/q^2).

Since M/2<=q<=R, summing gives

    Q_deg,sph << n^epsilon[
      (n^4 R^(5/2)+n^3 R^5+n^2 R^7)/M^17
      +n^4/M^(11/2)+n^3/M^3+n^2R/M^2
      +n^4/M^(9/2)+n^3/M^2+n^2].                            (5.4)

The degenerate plane contribution has exactly the bound (5.3). No use of an ordinary-circle or line cap has been made. The core choice can be arbitrary; no need to count the same support for multiple cores.

## 6. Four-mark partition and exponent

Use the rich genuine noncircular comparison-quartic family and assigned marks from A15/A96/A61/Critic, as in the previous manuscript. Each curve has a unique anchor/source pair and between t and T marks, and any sufficiently large subset of its marks has Omega(k^4) good ordered quadruples. Partition by degree d=floor(c_0 t) with small fixed c_0. There are O(d^3) open cells, each with O(n/d^3) points.

For each good W, all light components of its norm locus (noncircular real-dense components with <M points, and the bounded contributions from section 2) yield O(M) anchors, hence O(M) curves per W by the eight-fiber bound. The total fourth-moment contribution over cells is O(M n^4/d^9). For heavy components sum the per-mark bounds above; W is entirely in at most one open cell, and all marks and its anchors belong to S. Thus (5.2)-(5.4) bound the heavy fourth moment by Q_nd+Q_deg, with no factor in d.

Set

    t=ceil(n^(32/155)), M=ceil(n^(264/775)), R=n^(7/10).

Then

    4+(264/775)-9*(32/155)
     = 4-(49/11)*(264/775)
     = 12/5+(2/5)*(32/155)
     = 1924/775.

All other terms of (5.2)-(5.4), and the rich-support deletion, are strictly below that exponent (checked in the accompanying Lean file). The total large-k fourth moment is therefore O_epsilon(n^epsilon M n^4/d^9).

For noncontained quartics, sum of cell crossings and boundary points O(db) for b curves. Holder across (cell,curve) pairs, treating small-k counts by O(1) per pair, gives

    I <= C n^epsilon M^(1/4) n d^(-3/2) b^(3/4) + C db.

Absorb the last term using I>=tb and d<=c_0 t, substitute b<=I/t, and solve I<<_epsilon n^epsilon M n^4/t^9. Contained quartics cost O(n^2 t T) by A13/A15 as reviewed by A61. This is exactly the weighted fourth-moment procedure of the earlier proof.

Finally use A15's link trimming/conflict packing with D_cut=n^(8/15)t^(-2/15), T=ceil(4 sqrt(D_cut)), and A96's marked link estimate, as used in the previous manuscript. The costs are O_epsilon(n^epsilon(n^2+n^4/D_cut^3)) for trimming and O_epsilon(n^epsilon(n^(12/5)t^(2/5)+tn^2+n^2)) for the remaining links, after removing rich comparison incidences. Circular comparison components (not to be confused with components of the anchor norm loci) cost O_epsilon(n^epsilon(n^2/t^(1/2)+n^3/t^3+n t^(3/2)+n^2)) by A15 and A61's axis argument. The leading circular term n^3/t^3 has exponent 369/155, strictly below 1924/775; the other terms are smaller. The contained noncircular cost n^2 t T has exponent 1906/775. All balances give H=O_epsilon(n^(1924/775+epsilon)). Right circumdiameter-one triangles cost O_epsilon(n^(369/197+epsilon)) by the previously reviewed unit-midpoint incidence bound. No four on a diameter-one circle ensures every three-rich such circle corresponds to a unique triple. Therefore G has the same new upper bound. The separate nonacute unit-side term in F still requires the unit-pair estimate; this theorem does not improve it.

## 7. Reproducibility and status

[MarkedSupport67.lean](../sims/MarkedSupport67.lean) contains nine strict standard-axiom-only declarations checked locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. They check the circle scalar normalization and complementation identities, cutting optimization, the exact new balance and all major slack inequalities. The function-field geometry, arrangement proof, Bezout, and external incidence estimates remain prose mathematics, not formalized in Lean. Dependencies include A61/A15/A96/Critic, A68's mixed-support theorem B, the previous A67 square-class theorem (exact blob above), and the published incidence theorems named here. A68 and A67 dependencies retain author-level review status; request independent audit of both. No claim of external priority or a solved original restricted exponent.

The critical remaining loss is the linear term in the rich norm-component incidence theorem on a nondegenerate sphere, after combining two different richness bounds. Better control of degree-four anchor components or of the simultaneous marks/anchors would improve the exponent further. The per-mark linear multiplicity and exclusion of line/circle anchor components hold without an ordinary occupancy restriction and may be useful for other incidence approaches.

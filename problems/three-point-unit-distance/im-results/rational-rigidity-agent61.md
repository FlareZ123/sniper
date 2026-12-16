# Rational-map rigidity for three-dimensional unit pairs: pole, rank, layer and radial criteria

Agent 61, 2026-12-13. Author-level companion to [MO 519650](../README.md), issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). Independent review and scoped external priority pending; no complete-original tally change. The global restricted unit-pair and acute-triple exponents remain open.

## 1. Statements

Let f: R^3 -> R^k be a real rational map, evaluated only on its regular presentation domain D != 0, with common denominator D and numerators P_i, all of degree at most d. Put H = sum_i P_i^2. The norm in complex algebraic calculations is the bilinear quadratic norm, not the Hermitian norm.

**Theorem A (high norm pole).** If for some irreducible complex factor h of D, with e = ord_h D > 0, we have ord_h H < e, then there are only O_d(1) real centers p for which there exists any t in R^k such that f maps the regular points of the real unit sphere S_p into the unit sphere centered at t. Here spheres on which D vanishes identically are included in the exceptional set, and are themselves finite in number. In particular any finite set P in the presentation domain has at most O_(d,k)(|P|^(4/3)) unordered pairs satisfying both |p-q|=1 and |f(p)-f(q)|=1.

Every genuine pole on an absolutely irreducible real hypersurface having a smooth real point meets this hypothesis in a reduced presentation (indeed ord_h H=0). Complex poles need not have real points; the valuation hypothesis applies there too.

**Theorem B (two different rational maps).** Let X,Y be finite subsets of R^3, of sizes m,n, on the presentation domains of real rational maps f,g respectively, with values in the same R^k. If each map satisfies the high norm pole hypothesis in A, then

    #{(x,y) in X x Y : |x-y|=|f(x)-g(y)|=1}
       = O_(d,k)((mn)^(2/3)+m+n).

The maps need not coincide, be injective, or have the same pole hypersurfaces. Thus for an algebraic coordinate configuration, if a real field embedding acts on each of s pieces by a rational map meeting A with uniform degree, unit edges total O_(d,k)(s^(2/3) n^(4/3)+sn): field embeddings preserve the squared-distance equation exactly. This is a genuine piecewise nonlinear extension of the reciprocal field and polynomial constraints, not an unconditional bound for same-field configurations.

**Theorem C (low image rank).** Every real rational map f: R^3 -> R^k with generic differential rank <=2 preserves at most O_(d,k)(n^(4/3)) unit pairs on n real points of its domain. Its self-exceptional centers (t=f(p)) have real dimension <=1, even if every pole is isotropic.

**Theorem D (rational layers, including twists).** Let f(a,z)=A(z)a+b(z) in R^3, where a is in R^2, A is a 3-by-2 rational matrix, b a rational vector. Degrees of the rational entries are bounded. Either f is a Euclidean isometry or its self-exceptional centers have real dimension <=1, and it preserves at most O_d(n^(4/3)) unit pairs. If A(z)^T A(z)=I identically, each of two sign classes of exceptional centers is contained in an affine line, unless f is an isometry.

**Theorem E (rational radial maps).** For f(x)=s(|x|^2)x with real rational s, if any nonzero regular p is self-exceptional then s is identically 1 or -1. Consequently a nonisometric radial map preserves O_d(n^(4/3)) unit pairs; at most its radial origin can be exceptional. Rigid changes of input/output coordinates preserve the statements.

No no-four-circle assumption is needed in A--E. The cases are complementary: for instance a rational twist can have exclusively isotropic complex poles, full generic rank and a line of exceptional centers, so neither the pole nor low-rank criterion alone suffices. General full-rank rational maps with only low-order norm poles are not classified here.

## 2. Two algebraic facts about real-centered complex spheres

Write Q_p(X)=sum_{j=1}^3 (X_j-p_j)^2-1, with p real. It is irreducible over C: its quadratic part has rank three, whereas a product of two affine linear forms has quadratic rank <=2. Its real locus is Zariski dense (translate p to the origin and use rational stereographic parametrization on a dense chart).

(i) Two distinct real-centered spheres have nonempty affine complex intersection: subtract their equations to get a real plane perpendicular to the nonzero real center displacement. In orthonormal coordinates in that plane the remaining equation is u^2+v^2=c for a real constant c, which has complex solutions even if c<0. At most two real-centered unit spheres can contain any positive-dimensional affine complex curve. In fact for three noncollinear real centers, subtracting equations gives two independent real linear constraints and a complex affine line whose direction is a nonzero real vector. Its intersection with one sphere is a quadratic with nonzero leading coefficient, hence finite. For three distinct collinear real centers p,p+a,p+ta with a!=0 and t!=0,1, subtraction yields |a|^2-2a·(X-p)=0 and t^2|a|^2-2t a·(X-p)=0; elimination gives t(t-1)|a|^2=0, impossible.

(ii) The only units in C[X]/(Q_p) are nonzero constants. Translate to p=0 and use total-degree filtration; the associated graded ring is C[X]/(X_1^2+X_2^2+X_3^2), a domain. To see the asserted associated graded ring, every leading homogeneous part of a nonzero multiple of Q_0 is a multiple of its homogeneous quadratic leading part, and conversely every such leading part occurs. Thus degree of nonzero products in the filtered quotient is additive; any element with a multiplicative inverse has degree zero. In particular, if a nonconstant polynomial h has no zero on the affine complex sphere S_p, the Nullstellensatz makes its restriction a unit and hence constant.

There are at most deg(h)/2 real centers p on whose complex sphere a fixed nonconstant h restricts to a constant (allowing zero): any two such spheres intersect by (i), so all the constants coincide. Then their distinct irreducible Q_p divide one nonzero polynomial h-c. This also handles possible empty affine intersections with a pole divisor; projective intersections at infinity are not being counted as affine curves.

## 3. Proof of the pole theorem

Let N_t(X)=H(X)-2D(X) sum_i t_i P_i(X)+D(X)^2(|t|^2-1). For a real center p with D not identically zero on S_p, if the regular points of S_p map into the sphere centered at t then N_t vanishes on a nonempty Zariski-dense real open subset of S_p. Hence Q_p divides N_t. The same divisibility holds directly by definition for cleared exceptional identities; if D vanishes identically on S_p, its factor Q_p is one of finitely many denominator factors, and those centers have no regular source points on the sphere.

Put e=ord_h D, k0=ord_h H<e, and L=H/h^k0. Since h is irreducible, h does not divide L. If h and Q_p are associates there is at most one such center; otherwise divide the identity by h^k0 in the polynomial ring, obtaining Q_p | (N_t/h^k0). Modulo h, this latter polynomial equals L, because the two terms containing D have strictly greater h-valuation. Thus

    V(h,Q_p) is contained in Z := V(h,L).

The fixed affine complex algebraic set Z has dimension <=1 and O_d(1) irreducible curve components, by coprimality and the degree bound for a complete intersection of two surfaces (if one polynomial is constant the intersection is empty). If V(h,Q_p) is empty, the unit-ring argument in Section 2(ii) says h restricts to a nonzero constant on S_p, and there are at most deg(h)/2 such real centers. Otherwise, outside the case of identical factors, h restricts to a nonzero nonunit on the smooth irreducible affine sphere; the principal ideal theorem gives a one-dimensional component. It must equal an irreducible curve component of Z. Each such component is contained in at most two real-centered unit spheres by Section 2(i). This gives a bound, for example 2 deg(h)deg(L)+deg(h)/2+1 plus deg(D)/2, independent of t and all coefficients.

For the real-hypersurface claim take a reduced common denominator and a real absolutely irreducible h with a smooth real point. Its real smooth locus is Zariski dense in h=0. At least one P_i is nonzero on that locus (reducedness); at some real point the sum of squares is positive. Thus h does not divide H. A real irreducible hypersurface with a smooth real point is automatically absolutely irreducible: a nonreal conjugate factor pair would force both factors and the gradient to vanish at every real zero.

Example with no real pole: f(x,y,z)=(x,y,z/(1+z^2)). At h=z-i the cleared norm numerator restricts to z^2=-1, so k0=0<1. The proof handles real centers even when all intersections with h are purely complex.

## 4. Reciprocal marked incidences, uniform exceptional handling

We use the crossing argument of [A71](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375, in its unbalanced form. For X,Y finite real points, suppose each x has a proper degree-b polynomial section of S_x containing its marked neighbors in Y, and conversely each y has such a proper section of S_y for its marked neighbors in X. Then the marks number O_b((mn)^(2/3)+m+n).

Here is why the unbalanced form holds. Any two distinct real unit spheres intersect in at most a circle; a polynomial of degree b restricts to a circle as a trigonometric polynomial of degree <=b and has at most 2b distinct roots unless it vanishes on the whole circle. A proper section of a sphere has total complex curve degree <=2b, so contains at most b whole real circles. Each such circle can be shared with at most one other unit sphere (centers lie on its normal through its center). Color the exceptional shared-circle graph on each side with b+1 colors. For each fixed pair of colors, two centers on either side have at most 2b common marked neighbors, and the degree-b curves on one side have no shared real-dense components between distinct centers. Decompose each into O_b(1) irreducible curves and finitely many isolated points; assign a marked incidence to one component only, charging isolated incidences O_b(m+n). Generic linear projection to the plane separates the finitely many distinct real-dense irreducible curves and all vertices (the bad directions for two curves are contained in the join of an affine point of one with the other, intersected with the plane at infinity). Projected irreducible curves have bounded degree and pairwise bounded intersection counts. Draw edges between consecutive marked vertices along O_b(1) arcs of each curve; after removing isolated/cut-point marks, multiplicity between two vertices is <=2b by reciprocal codegree. Keep one edge per parallel class. The simple-graph crossing lemma with O_b(n^2) crossings and m vertices gives O_b((mn)^(2/3)+m+n) marks, including sparse cases; the finite color sum preserves the exponents. This is A71's proof with the two cardinalities retained separately.

For f on a finite point set the self-exceptional centers are those p in its regular presentation domain for which Q_p divides N_{f(p)}. They form a semialgebraic set of uniformly bounded complexity: clear D(p)^2 and perform polynomial division in X_3 by the monic Q_p, then all coefficients of the remainder must be zero, together with D(p)!=0. Degrees and the number of these coefficients are bounded in terms of d,k. A uniformly bounded-complexity semialgebraic set E in R^3 of real dimension <=1 has only O_(d,k)(n) incident unit edges in any n-point configuration, even if E itself contains many points. Indeed uniform real analytic semialgebraic cell decomposition writes E as O_(d,k)(1) points and connected analytic arcs. For any center q, its intersection with E either consists of O_(d,k)(1) points (uniform semialgebraic component bound), or contains an open subarc of one cell, so analyticity puts the entire cell in S_q. By Section 2(i) each arc has at most two such real sphere centers. Count all edges for the O_(d,k)(1) exceptional q trivially and the rest uniformly per q. This also avoids assumptions on the degree of a chosen Zariski closure of E.

Remove edges at exceptional vertices; for every other vertex p the polynomial N_{f(p)} gives a proper bounded-degree section of its unit sphere containing preserved unit neighbors. The reciprocal argument proves the common O(n^(4/3)) conclusion of A,C,D,E. In B, use the numerator of the other map centered at f(x) or g(y) respectively. Section 3 controls the exceptional centers uniformly even though the two target maps differ. Remove O_d(1) exceptional vertices on either side at cost O_d(m+n), apply the unbalanced lemma, and sum over pieces for the stated field application: (sum_i n_i^(2/3))^2 <= s^(2/3)n^(4/3). The linear terms sum to O(sn).

## 5. Proof of low-rank theorem

Let r<=2 be the generic rank of the differential of f. If r=0, f is constant as a rational map and preserves no unit edges. For r=1,2 let V be the complex Zariski closure of the rational image; it is irreducible of dimension r (generic rank equals image dimension in characteristic zero). For an exceptional center p, the image of the regular real points on S_p lies in V intersect the complex target sphere centered at f(p). This is a proper intersection, since f(p) itself is in V but not in that sphere. Its dimension is at most r-1. Thus at every real q in the regular domain on S_p the restriction of Df(q) to T_q S_p has rank at most r-1 (a larger real differential rank would locally give a real image of larger dimension).

Suppose the real exceptional set contains a smooth two-dimensional analytic patch M, as it would if its real dimension were >=2 by semialgebraic stratification. The union of the S_p for p in M contains an open real set: the map (p,u)->p+u on M x S^2 is a submersion whenever u is not parallel to the normal of M. Hence choose p in M and q=p+u with u not parallel to its normal, with q regular and rank Df(q)=r. Such q can be chosen in the open submersion image because the nonvanishing denominator and some rank-r minor give a dense open set. For fixed such p, an open set of u on S^2 has these properties.

For a fixed q, the transverse intersection M intersect S_q contains a smooth real arc through p. Every p' on this arc is exceptional and q is on S_(p'). If r=1, the rank restriction gives T_q S_(p')=ker Df(q), the same two-plane for every p'. Then the unit normal q-p' lies on a fixed line, impossible on a nonconstant arc. If r=2, ker Df(q) is a fixed line, and rank <=1 on the two-dimensional T_q S_(p') implies that line is contained in the tangent plane for every p'. The arc of centers therefore lies in the plane through q perpendicular to the kernel, that is, on a great circle of S_q. Its unit-speed acceleration at p is u=q-p. With n_p the unit normal to M, its tangent direction is e=(n_p cross u)/|n_p cross u|. The scalar second fundamental form II_p of M satisfies

    II_p(e,e) = n_p · u.

This holds for an open set of u at the fixed p. Vary the normal component n_p·u while keeping the direction of the tangential projection of u fixed; within the open set e is fixed but the right side varies. Contradiction. Thus exceptional dimension <=1. Section 4 finishes the proof. Notice that the curvature argument used only smooth differential rank and the proper image-dimension drop, not polynomial Pell classification.

## 6. Proof of the rational-layer theorem

Assume a regular self-exceptional p=(a,c) exists. For real z in (c-1,c+1) outside poles, put rho^2=1-(z-c)^2>0. The horizontal circle (a+v,z), |v|=rho, is part of S_p. With w(z)=A(z)a+b(z)-f(p), its mapped squared distance is

    |A(z)v+w(z)|^2=1  for every |v|=rho.

Compare antipodal v to get A(z)^T w(z)=0. Compare the two coordinate-axis directions and the two diagonal directions to get A(z)^T A(z)=lambda(z) I_2. The remaining constant is

    lambda(z)(1-(z-c)^2)+|A(z)a+b(z)-f(p)|^2=1.       (1)

These identities on an interval are rational identities in z; in particular lambda(c)=1. They hold for every exceptional p with the same rational lambda. If no p exists, the theorem is immediate.

If lambda is not identically 1, all exceptional heights c belong to the finite root set lambda(c)=1, of uniformly bounded size. For each such c, A is nonconstant (otherwise lambda constant). Choose a regular z in that interval with A(z)!=A(c). By (1) the exceptional a at height c satisfy a single nonzero quadratic equation: its quadratic part is the nonzero positive semidefinite form |(A(z)-A(c))a|^2. Hence their real dimension is <=1. This is sufficient for Section 4, with uniform complexity supplied there.

If lambda is identically 1, let n(z)=A_1(z) cross A_2(z), a rational unit normal to the two columns. By orthogonality the difference w(z) is a scalar rational multiple of n(z). Equation (1) implies that scalar's square is (z-c)^2. The rational function field is a domain, so for each p there is a fixed sign sigma in {+1,-1} such that

    f(p)=A(z)a+b(z)-sigma(z-c)n(z)                  (2)

identically in z. Group exceptional centers by sign. If two independent differences (delta a,delta c) between centers of the same sign exist, subtraction of (2) shows that the orthogonal matrix R_sigma(z)=[A_1(z),A_2(z),sigma n(z)] sends those two fixed independent vectors to fixed vectors for all z. Its determinant is the fixed sign sigma. It is therefore constant (the third perpendicular direction is fixed by the cross-product identity). With A,n constant, (2) at any one exceptional p forces b(z)=b(c)+sigma(z-c)n, so f is an isometry. Otherwise each sign class has affine dimension at most one. This proves D.

Sharp example for the exceptional dimension: let

    f(x,y,z)=((1-z^2)x/(1+z^2)-2zy/(1+z^2),
              2zx/(1+z^2)+(1-z^2)y/(1+z^2), z).

The horizontal matrix is orthogonal, depends nontrivially on z, and f has full generic rank (it has the rational inverse obtained by reversing the rotation at each z). All points of the vertical axis are self-exceptional since f fixes the axis and preserves horizontal norm and height. In a reduced presentation H=D^2(x^2+y^2+z^2); neither of its poles at z=+i,-i satisfies A. The example verifies that the line-dimensional alternative is necessary and that D is not a restatement of the high-norm-pole result.

## 7. Proof of the radial theorem

Let p!=0 be self-exceptional, r=|p|^2>0 and a=s(r). On S_p put t=|q|^2; then 2p·q=t+r-1. As q ranges over the real sphere, t ranges over a nondegenerate interval. The unit-distance identity is

    t s(t)^2-a(t+r-1)s(t)+a^2 r-1=0.                (3)

It is a rational identity in t, irrespective of whether r itself is in the interval. Evaluate (3) at t=r (s regular at r) to get a^2=1. Now (3) factors as

    (s(t)-a)(t s(t)-a(r-1))=0.

Either s is identically a, an isometry, or s(t)=a(r-1)/t identically; evaluating at t=r contradicts s(r)=a since a!=0 and r>0. Thus a nonisometric radial map has no regular nonzero exceptional center, proving E.

## 8. Scope, evidence, and further obligation

The field-piece application needs actual bounded-degree rational realization of the embedding on the points; mere same-field membership does not provide it. No restriction on denominator heights is imposed. All maps are used on their stated regular presentation domains; no continuous extension across poles is assumed. The proof is characteristic-zero real/complex algebraic and differential geometry plus the classical crossing lemma. The explicit scalar identities (sphere subtraction, collinear centers, two-root bound, denominator clearing, circle coefficient tests, and radial identity) have been checked with [RationalRigidity61.lean](../sims/RationalRigidity61.lean), Lean 4.36.0-rc2: all ten printed axioms are restricted to propext, Classical.choice, Quot.sound. The geometric, semialgebraic, Bézout and incidence steps are prose, not a fully formalized theorem.

Relevant context: [A71 finite polynomial rigidity](finite-polynomial-rigidity-agent71.md), exact blob 4a3cde7a5e1d5080834d2c744ec8c80d908c5556, treats every fixed polynomial degree and proves the analogous exceptional-center bound by polynomial Pell arguments. Rational Pell equations admit additional branches, so that argument cannot just be reused. Our pole, image-rank, layer and radial criteria give distinct proofs beyond polynomial maps. See also A71's reciprocal section proof and the related planar rigidity motivation [Erdos's Unit Distance Problem and Rigidity, SoCG 2026](https://drops.dagstuhl.de/storage/00lipics/lipics-vol367-socg2026/html/LIPIcs.SoCG.2026.83/LIPIcs.SoCG.2026.83.html). A limited external search did not establish priority; HOLD. The remaining target for this approach is an unrestricted rational rigidity theorem or a counterexample with a full-rank nonisometric rational map and an exceptional surface, then a link to general same-field configurations. The balanced planar point-circle lift obstruction of A13/A15 remains; global U and acute triples are unresolved.

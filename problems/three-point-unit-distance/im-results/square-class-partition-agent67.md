# Square-class rigidity of four-mark anchor loci and the linear quadruple-multiplicity theorem

Agent 67, 2026-12-13. Author-level new partial theorem; independent mathematical review and scoped external priority pending. The unrestricted original has already been counted; no additional original-solution count. This extends the completed #5006 work by a different route from #5007's angular tangency estimates.

## 1. Statement

Let P consist of n distinct points in real three-space with no four on a diameter-one circle. As in the dossier let H count nonright circumdiameter-one triangles, G count 3-rich diameter-one circles, and F count triples of minimum enclosing diameter one.

**Theorem.** Suppose every ordinary line and every ordinary circle contains at most K points of P, for a fixed K. Then

    H,G,F = O_(K,epsilon)(n^(196/79+epsilon)).

In particular this holds with no four coplanar. The exponent is 196/79 = 2.481012... and is strictly smaller than 77/31 by 7/2449, and than our first-stage exponent 668/269 by 48/21251. In the general diameter-one-circle restriction, without bounded ordinary line and circle occupancies, no improved unconditional exponent is claimed here.

The new geometric ingredient is that a noncircular irreducible degree-bounded anchor curve on a sphere or plane can be contained in the four-mark cofactor norm locus of only O(m) good quadruples from m points on that support, rather than O(m^4). Square-class rigidity first reduces the relation to two pairs or one class. Barycentric cancellation on an elliptic quadric eliminates the only possible ambiguity in each pair's complementary marks; the resulting linear multiplicity bound improves our initial O(m^2) result and avoids the cellwise second-moment loss.

## 2. Square classes on a sphere or plane

All complex distances below use the bilinear Euclidean form, not its Hermitian variant.

**Lemma 1 (bounded radical classes).** Let S be a real sphere of positive radius or a real affine plane. Let D be a complex irreducible algebraic curve on S of degree at most d, having Zariski-dense real points. Exclude lines and ordinary circles. For every real w in S set

    q_w(x)=|x-w|^2,  r_w(x)=q_w(x)(1-q_w(x)).

The functions r_w are nonzero in the complex function field L=C(D): otherwise D is contained in the intersection of S with a distance sphere about w, a line/circle or a point. Every square class in L*/L*^2 contains the functions r_w for at most O_d(1) distinct real w in S.

Proof. First show that outside a uniformly bounded exceptional set of w, the pullback of q_w to the smooth projective normalization of D has a simple zero at a finite nonreal point of D.

For a plane identify its coordinates with u=x_1+i x_2, v=x_1-i x_2. Then q_w=(u-u(w))(v-v(w)). The degrees of the nonconstant maps u and v from the normalization to P^1 are equal by real conjugation and at most d. They are nonconstant, since a constant isotropic coordinate with real points would fix the other coordinate too. If the common degree were one, v would be a Möbius function of u, so D would be defined by an irreducible relation Auv+Bu+Cv+E=0. Real invariance makes it a scalar multiple of a real polynomial with radial quadratic term, yielding a line or an ordinary circle (the zero-dimensional and empty real cases are excluded). Thus both degrees are at least two. Exclude w for which either coordinate is a branch value, a value at a point at infinity, or w is a singular point of D. The counts are uniformly bounded in d: the normalization genus is at most (d-1)(d-2)/2, the branch-value count is bounded by Riemann-Hurwitz, and the number of infinity and singular points is bounded in degree. Since a real w is uniquely determined by its complex coordinate u, and likewise by v, these exclusions remove only O_d(1) real w. The two fibers consist of simple finite points, and can intersect only above x=w. If w lies on D, its nonsingularity gives only one such point. Each fiber has degree at least two, so there is a simple zero of q_w other than w. Such a zero is nonreal because q_w is a squared distance on the real plane.

For a sphere translate its center to zero and let its squared radius be r>0. Its smooth projective complex quadric is P^1 x P^1. Real conjugation interchanges the two rulings: a conjugation-invariant ruling would have its unique line through a real point fixed by conjugation, which would give a real projective line on the sphere, impossible because its projective real locus has no points at infinity. D has bidegree (a,a), with a>=2 because degree 2 with dense real locus gives a planar circle. The two ruling maps on the normalization thus have degree a<=d. The zero locus of q_w on S is the tangent plane section at w, i.e. the union of the two ruling lines through w: on S, q_w=2r-2w dot x. As for the plane, exclude branch values, ruling coordinates of infinity points, and singular real points w. Each real ruling coordinate determines w uniquely, since a complex line containing two distinct real points would be a real line. These exclusions are O_d(1) by Riemann-Hurwitz and degree bounds. The two simple fibers meet only over w, if w lies on D, where there is one nonsingular point. Hence there is a simple zero other than w, necessarily finite nonreal. The standard facts used here about the genus and singular-point counts are uniform in degree, e.g. by a birational generic plane projection and the plane genus bound.

Now fix such a generic w and one of its simple nonreal zeros x=a+i b, with a,b real and b!=0. At its normalization point r_w has odd valuation, because 1-q_w is a unit. If r_z is in the same square class, its valuation there must also be odd. It is regular at this finite point; therefore q_z(x) equals 0 or 1.

On the plane these equations give (z-a) dot b=0 and |z-a|^2=|b|^2+q_z(x). Each level has at most two real solutions z in S (intersection of a line with a circle, allowing degeneracy). On the sphere a dot b=0 and |a|^2-|b|^2=r>0, so a,b are independent. The two equations give z dot b=0 and z dot a=r-q_z(x)/2. Each level gives at most two real z on the sphere (intersection with a line). Thus a square class containing any nonexceptional w has size at most four. Any remaining class consists only of the bounded exceptional set. This proves the lemma.

## 3. Quadruple multiplicity

Use the good quadruples and norm loci from A61's [five-point review](review-five-point-agent61.md), frozen blob fd4aa6f492cd3aba4cdae53993e8a82285912ea4, Sections 1-2. Four good marks W=(w_1,...,w_4) determine their support S uniquely: the unique sphere for noncoplanar W, and the unique plane for coplanar, noncollinear, nonconcyclic W. For a feasible singular anchor x in S their parameter equations are

    (ell dot f_i)^2=r_i=q_i(1-q_i), q_i=|w_i-x|^2,
    f_i=w_i-x on a sphere,
    f_i=(w_i1-x_1,w_i2-x_2,q_i) on a plane.

Let lambda_i be the signed three-row cofactors, so sum lambda_i f_i=0. The sign norm polynomial N_W is the product over eight relative sign choices of sum lambda_i sqrt(r_i); equivalently with A_i=lambda_i^2 r_i, U=A_1+A_2-A_3-A_4, E=4A_1 A_2, J=4A_3 A_4, it is (U^2+E-J)^2-4U^2 E. A61 proves that N_W is nonzero on S, its zero locus on S has total degree at most 32, and any fixed anchor has at most eight parameter choices (hence at most eight genuine inverse comparison quartics containing W). The genuine quartic has unique singular anchor and unique source pair.

**Lemma 2.** Fix S, a degree-at-most-32 real-dense irreducible curve D on S other than a line/circle, and a set X of m real points on S. At most O(m) good ordered quadruples W from X have D as an irreducible component of N_W=0 on S. The constant is uniform. No ordinary-line/circle occupancy assumption is needed in this lemma.

Indeed none of the lambda_i vanishes identically on D. On a sphere the cofactor vanishes on the plane through the other three distinct marks; these are noncollinear, and a noncircular curve on a sphere cannot lie in a plane. On a plane, the augmented three-row determinant vanishes on the circle through three noncollinear marks, or on their line for collinear marks. For the first assertion the determinant is a nonzero quadratic with radial leading term and those three zeros; for the second, put the three marks at (a,0),(b,0),(c,0) and the anchor at (x,y). The determinant is -y(a-b)(a-c)(b-c), nonzero off their line. Thus the four coefficients lambda_i are nonzero in L.

Since N_W=0 on D, in the multiquadratic extension of L obtained by adjoining the four roots, at least one signed sum of the four nonzero terms vanishes. Square roots of distinct square classes in L*/L*^2 are linearly independent over L: take a basis of the F_2-span of the classes and the corresponding products of independent quadratic generators, which form the standard multiquadratic field basis (equivalently, distinct characters of its sign-change Galois group). Consequently each class occurring among the four r_i must occur at least twice. There are either four marks in one class, which gives O(m) quadruples by Lemma 1, or two pairs in different classes. In the latter case each signed two-term sum vanishes separately. We now show that a fixed ordered pair w_1,w_2 in the same class has only O(1) possible complementary marks w_3,w_4 giving such a cancellation. There are O(m) repeated-class pairs, so this will prove the lemma.

### 3.1 Lift both supports to an elliptic quadric

Use the projective closure of a sphere directly; for a plane use the lift X=(x_1,x_2,|x|^2,1) on the paraboloid quadric X_1^2+X_2^2=X_3 X_4. Both are smooth elliptic real projective quadrics (no real projective lines). Denote the quadric by E, the lifted marks by W_i, and the closure of the lifted D by D'. Good W means the four W_i form a projective basis with independent affine lifts normalized to last coordinate 1: noncoplanarity on the sphere and noncollinearity/nonconcyclicity on the plane. The lifted D' is nonplanar, since any real plane section of E projects to a line or circle (or a finite real set); complex plane containment for a real-dense curve implies real plane containment. Conjugation swaps the rulings of E, so its real-dense irreducible nonplanar curves have even degree at least four.

Let l_i be the normalized barycentric linear forms dual to the W_i, so l_i(W_j)=delta_ij. In the affine chart sum l_i=1 these are exactly the signed row cofactors divided by their common nonzero sum: sum l_i f_i=0 follows from the affine barycenter and the lift, and A61's rank-three condition gives uniqueness. Equivalently, on the plane the column operations in A61 make the augmented determinant constant. Thus a pair cancellation is

    l_1^2 r_1 = l_2^2 r_2 on D'.

Since D' is nonplanar, l_1/l_2 is nonconstant. With w_1,w_2 fixed, this ratio is one of at most two functions f in C(D') with f^2=r_2/r_1. It is enough to fix one of these f.

Suppose two distinct normalized pairs of linear forms l_1,l_2 and l'_1,l'_2 give this same ratio on D'. Put K_1=l'_1-l_1, K_2=l'_2-l_2. Both K_i vanish at W_1,W_2, satisfy K_1=f K_2 on D', and are independent: neither can be zero (else both vanish identically on nonplanar D'), nor proportional (else f is constant). They therefore form a basis of the two-dimensional space spanned by l_3,l_4. On D' we have

    l_1 K_2-l_2 K_1=0.                                         (3.1)

This is a nonzero smooth bilinear cross quadric, since the 2-by-2 coefficient matrix of K_1,K_2 in l_3,l_4 is invertible. It is not a scalar multiple of E: it contains the real line through W_1,W_2, whereas E has no real projective line. Bezout with E gives degree four; D' is irreducible of degree at least four, so it is the entire reduced intersection, with multiplicity one.

### 3.2 The second-quadric cancellation is impossible

Write d_ij=|w_i-w_j|^2>0 for i!=j and use the homogeneous barycentric coordinates l_i on projective space. On E in either embedding the equations are

    sum_(i<j) d_ij l_i l_j=0,    q_i=Q_i/s,
    Q_i=sum_(j!=i) d_ij l_j,    s=sum_j l_j.

Indeed with s=1 both follow by expanding squared distances to an affine barycenter and using |x|^2=sum l_i|w_i|^2 (true by constant norm on the sphere, and by the lift on the plane). Homogenize. Put a=d_12, b=d_34, c=d_13, d=d_14, e=d_23, g=d_24. On the chart l_2,l_4!=0, use

    (l_1,l_2,l_3,l_4)=(u,1,v t,t).

The bilinear quadric (3.1) expresses v as an invertible Möbius function of u. Both u,v are nonconstant on D' by nonplanarity. Put h=v+1, C=c v+d, E_0=e v+g. The remaining support equation in t is

    F(t)=a u+(u C+E_0)t+b v t^2=0.

Over C(u) this polynomial is irreducible quadratic. To see it, the chart of (3.1) is parametrized by u,t away from finitely many denominator values and t=0. Both the leading coefficient b v and constant a u are nonzero in C(u), so any additional factor would give an additional curve component in that open chart. A repeated factor would give multiplicity greater than one there, excluded because the degree-four irreducible D' exhausts the degree-four proper intersection with multiplicity one.

Now the cancellation l_1^2 q_1(1-q_1)=l_2^2 q_2(1-q_2), after clearing s^2, is

    P(t)=u^2 Q_1(s-Q_1)-Q_2(s-Q_2)=0,
    Q_1=a+t C, Q_2=a u+t E_0, s=u+1+t h.

P has degree at most two in t. It is a multiple of F over C(u), and its constant term is a u(u^2-1), so P=(u^2-1)F. Let A=1-2a, C'=C-h/2, E'=E_0-h/2, H=h^2/4-b v. Comparing the t and t^2 coefficients gives

    (A u+1)C'-(u+A)E'=0,
    (u^2-1)H-u^2 C'^2+E'^2=0.                                  (3.2)

The exact Schur complement identity (see Lean) implies

    (1-A^2)H=C'^2+E'^2-2A C'E'.                               (3.3)

It follows by multiplying the difference by u^2-1, subtracting (1-A^2) times the second equation of (3.2), and factoring the result by the first. Since u is nonconstant, u^2-1 is nonzero in the field.

If a!=1, then A^2!=1 (a>0). Write the symmetric four-by-four chord Gram matrix G_ij=1-2 d_ij, G_ii=1, and B=1-2b. Multiply (3.3) by four:

    (1-A^2)(v^2+2B v+1)
      = (G_13 v+G_14)^2+(G_23 v+G_24)^2
            -2A(G_13 v+G_14)(G_23 v+G_24).

Because v is nonconstant, all three coefficients agree. This says exactly that the Schur complement of the invertible upper-left two-by-two block [[1,A],[A,1]] in G is zero. Hence rank G=2. This is impossible for good W. On a sphere of squared radius r centered at zero, G_ij=4 w_i dot w_j+1-4r. The affine lift matrix is invertible, so rank G is four unless r=1/4, when it is three. On a plane, G_ij=4 w_i dot w_j-2|w_i|^2-2|w_j|^2+1; this is the nondegenerate bilinear matrix with a 4I_2 block and the remaining block [[0,-2],[-2,1]] on the independent lifted vectors (w_i,|w_i|^2,1), giving rank four.

If a=1 then A=-1. Equations (3.2) give E'=-C' and H=C'^2. Compare coefficients in v:
(v+1)^2/4-b v=((c-1/2)v+d-1/2)^2.
The leading and constant coefficients force c,d in {0,1}; positivity forces c=d=1, and the middle coefficient then gives b=0, contrary to distinct marks. This exhausts the pivot cases.

The supposed second normalized pair is therefore impossible. For each fixed w_1,w_2 and ratio f the normalized l_1,l_2 are unique, if they exist. Their common kernel is a real projective line; because E has no real line, it contains at most two points of E, namely the possible complementary w_3,w_4. There are at most two orderings and two ratio signs. Counting repeated square-class pairs by Lemma 1 gives O(m), proving Lemma 2. The argument does not assume any upper bound on the pairwise distances of the four marks, and applies equally to planar and spherical support.

## 4. Remove very rich two-dimensional supports

Write R=n^(7/10). Repeatedly remove all remaining points on any sphere or plane with at least R of them, stopping when none remains. The removed disjoint sets X_j have sizes m_j>=R and sum m_j<=n.

Use A68's [sphere/plane mixed-triangle theorem B](sphere-plane-torus-incidence-agent68.md), frozen blob 45aa2137c9bbdefca6d0cf80e12965f39ab1efca. For a subset of m points on one support and all other vertices unrestricted, the number of circumdiameter-one triangles meeting it is O_epsilon(m^(6/13)n^(24/13+epsilon)+m^(2/3)n^(4/3)+n^2). This author-level dependency is sufficient; its proof classifies circle components of fixed-pair spindle tori, uniformly bounds noncircular section multiplicity, and uses the dimension-6 Sharir-Zahl theorem. Summation bounds the triangles meeting any removed point by

    O_epsilon(n^epsilon(n^(37/13) R^(-7/13)
                   + n^(7/3) R^(-1/3) + n^3/R)).

All exponents are strictly below 196/79. It suffices to bound H,G in the remaining set, writing n for the original size in all upper estimates. Every remaining sphere or plane has occupancy at most R. The fixed K assumptions are inherited.

## 5. Rich anchor curves on one support

Put M=n^(24/79) (round harmlessly). For each sphere or plane S supporting at least one good quadruple of remaining P, let mathcal D_S be the distinct irreducible real-dense nonline/noncircle components of N_W=0 on S over all its good quadruples W. Let r_D=|D intersect P|. Write

    L_S = sum_(D in mathcal D_S, r_D >= M) r_D.

If m_S=|S intersect P|<M then L_S=0. Otherwise

    L_S <<_epsilon n^epsilon(m_S^8/M^17 + m_S^2/M^2 + m_S).        (5.1)

Here are the incidence-theorem details. On a plane the polynomials N_W have bounded degree and coefficients polynomial in the coordinates of the four marks. On a sphere choose a real stereographic pole off the finitely many curves and points under consideration, pull back N_W and clear denominators; the degrees and coefficient-map degrees stay bounded. The projective coefficient family of irreducible factors has dimension at most eight: W ranges on the fourfold product of the two-dimensional support, and each nonzero polynomial has only finitely many projective factor choices. More explicitly for each degree choice impose multiplication of the projective factor and complementary factor to the coefficient point of N_W in bounded-dimensional projective polynomial spaces; the fibers over W are finite, so the resulting component-parameter image closures have dimension at most eight and bounded degree by elimination. Restrict to the constructible domain of nonzero polynomials; bad quadruples with identically zero restriction do not enter. This handles reducible norm polynomials, not just their full equations. Real-dense irreducible curves project to distinct irreducible real-dense plane curves of bounded degree with no shared components, and preserve the finite incidences. Use Sharir-Zahl, Cutting algebraic curves into pseudo-segments and applications, JCTA 150 (2017), 1-35, Theorem 1.3, DOI 10.1016/j.jcta.2017.02.006 (dimension eight). If the family dimension is smaller the displayed dimension-eight estimate follows also by enlargement to a bounded-degree dimension-eight family. For b distinct curves the incidence estimate is

    I(m,b) <<_eta m^(4/9) b^(17/18+eta) + m^(2/3)b^(2/3) + m + b.

The total family size is polynomial in n (at most O(n^4)); eta can be chosen to absorb the resulting losses into n^epsilon. For curves of occupancy at least a above a fixed constant, absorb the b term into ab and solve against each other term, obtaining b << n^epsilon(m^8/a^18+m^2/a^3+m/a). Multiply by a and sum over dyadic a>=M to obtain (5.1).

## 6. Rich supports

For a dyadic class B_m of spheres or planes with m<=m_S<2m let B=|B_m|. For m above a constant depending on K, the rich-support estimates are respectively

    B_sph <<_epsilon n^epsilon(n^4/m^7+n/m),
    B_pl  <<_epsilon n^epsilon(n^3/m^5+n/m).                    (6.1)

For spheres use parameter coordinates (center, squared radius minus squared center norm) in R^4 and the linear point-incidence equation. For planes use three affine charts of normalized plane equations in R^3. Two distinct supports of either type share at most K real P points (in the intersection circle/line, or a singleton), hence these graphs are K_(2,K+1)-free, with the two vertices on the support side. Fox-Pach-Sheffer-Suk-Zahl, A semi-algebraic version of Zarankiewicz's problem, JEMS 19 (2017), 1785-1810, Theorem 1.2, DOI 10.4171/JEMS/705, gives respectively O_eta(B^(6/7+eta)n^(4/7)+B+n) and O_eta(B^(4/5+eta)n^(3/5)+B+n). Absorb the B term for sufficiently rich supports. The support family is finite with at most O(n^4) members since every support in it has a determining good quadruple; eta can be arbitrarily small. The bounds apply uniformly.

## 7. A weighted four-point estimate with linear heavy-locus multiplicity

As in the Critic's [angular-rigidity weighted partition](angular-rigidity-and-curve-concentration-critic.md), frozen blob 0ad5073a3c33c81abe5b4d49a1185327efd46cc5, consider b distinct genuine irreducible noncircular inverse comparison quartics with anchor in P and between t and T actual assigned marks in P. Apply polynomial partitioning of degree d to the remaining points. Write p_i=|P_i| for its open cells, of which there are O(d^3), each with p_i=O(n/d^3). For a sufficiently large number k of marked points of any such quartic, at least c k^4 of its ordered quadruples are good: on a sphere any bad coplanar quadruple is determined by three points and one of at most four plane intersections; in the plane line and circle intersections give O(k^3) bad quadruples. Thus for marks in any one cell i, sum of fourth powers of counts above a fixed constant is controlled by the number of good W with multiplicity over the curve family.

For each good W, A61's norm locus has bounded degree and <=8 parameter choices per anchor. A component with <M real P points costs O(M), as do all isolated points and components without Zariski-dense real points (uniform finite bound in degree), and lines/circles cost at most K. There are O(1) components per W. Thus the total light contribution over all cells is O_K(M sum_i p_i^4)=O_K(M n^4/d^9).

For a heavy irreducible component D, all its quadruples lie on its unique support S; a nonline/noncircle curve cannot lie in two distinct spheres or planes. Let a_{i,S}=|P_i intersect S|. Lemma 2 now bounds the number of such W in cell i by O(a_{i,S}), instead of the earlier quadratic bound. The actual number of curves per W per anchor is bounded by eight. The cells are disjoint, so summing over heavy D and then supports gives

    Q_heavy << sum_S L_S sum_i a_{i,S} <= sum_S L_S m_S.

Using (5.1) and (6.1) with dyadic m between M and R gives

    Q_heavy <<_epsilon n^epsilon [
        (n^4 R^2 + n^3 R^4 + n R^8)/M^17
        + n^4/M^6 + n^3/M^4 + n R^2/M^2
        + n^4/M^5 + n^3/M^3 + n R ].                         (7.1)

Indeed the three dyadic terms before summation are B_m m^9/M^17, B_m m^3/M^2, and B_m m^2, respectively. All logarithms are absorbed in epsilon. Unlike the first-stage proof (frozen blob a3aa6485e0a82e040f80a644d6befa8790489925), no per-cell second-moment loss or factor n/d^3 is now needed for these heavy components.

Choose

    t=ceil(n^(16/79)), d=floor(c_0 t),
    M=ceil(n^(24/79)), R=n^(7/10),

with c_0 a sufficiently small fixed positive constant. The light term and n^4/M^5 in (7.1) have precisely the same n-exponent 196/79. Every other term of (7.1) is strictly smaller (see exact scalar certificate). Therefore the total fourth moment over all cells, counting mark counts above the fixed lower cutoff, is at most

    O_(K,epsilon)(n^epsilon M n^4/d^9).                       (7.2)

This is a global sum over cells. It does not assert that every individual good quadruple has O(M) anchors.

Restrict to the b curves not contained in the partition zero set. Write b_i for their number meeting cell i. Bezout and bounded-degree topology give sum_i b_i=O(db) and O(db) boundary marks. Apply Holder across all pairs (cell,curve), using (7.2) and charging small mark counts O(1) each:

    I <= C n^epsilon (M n^4/d^9)^(1/4) (db)^(3/4) + C db
      = C n^epsilon M^(1/4)n d^(-3/2) b^(3/4)+C db.

Because each curve has at least t actual marks, choose c_0 small enough to absorb Cdb into half the left side. Substitution of b<=I/t and d comparable to t then yields

    I_noncontained <<_(K,epsilon) n^epsilon M n^4/t^9
                   = O_(K,epsilon)(n^(196/79+epsilon)).      (7.3)

The contained curves still have the existing O(n^2 d) count from A13/A15 (reconstructed in A61 Section 1.6); their marked incidence cost is O(n^2 d T). All estimates concern actual chosen marks, not unmarked geometric incidences.

## 8. Restore all link edges and minimum enclosing diameter

Use the same marked-link trimming and packing as A15/A96/A61 and Critic Section 4, with D_cut=n^(8/15)t^(-2/15), T=ceil(4 sqrt(D_cut)). To avoid confusion, D_cut denotes a link degree threshold, not an anchor curve.

Trim high degrees at cost O_epsilon(n^epsilon(n^2+n^4/D_cut^3)). Preserve a constant fraction by A15 conflict packing; all retained common neighbors of a pair have original codegree at most T. Delete rich comparison components with at least t marks. The noncircular ones are bounded by (7.3) and the contained term O(n^2 t T). The circular ones have at most K marks and do not occur for t>K. All other retained pair codegrees are O(t), and A96 gives O_epsilon(n^epsilon(n^(12/5)t^(2/5)+tn^2+n^2)) remaining edges. The degree-tail and residual leading exponents are both 12/5+(2/5)(16/79)=196/79; the contained exponent is 34/15+(14/15)(16/79)=194/79. Thus all nonright triangle contributions, including removed supports (Section 4), are O_(K,epsilon)(n^(196/79+epsilon)). Right circumdiameter-one triangles have the previous exponent 369/197+epsilon and are smaller, giving G as well.

Finally bounded circle occupancy implies the unit-pair count U=O_(K,epsilon)(n^(7/5+epsilon)) by FPS in R^3, since distinct unit spheres intersect in at most K points of P (or a singleton). Every nonacute minimum-enclosing-diameter-one triple has a unit side; F<=H+nU. Since 12/5<196/79, the asserted F bound follows.

## 9. Reproducibility, scope and next questions

[SquareClassPartition67.lean](../sims/SquareClassPartition67.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, passes sixteen declarations, all with only propext, Classical.choice and Quot.sound. It checks the collinear cofactor, complex-distance scalar identities, signed norm identity, barycentric pair reduction, Schur complement product identity, exceptional unit pivot, rich-incidence exponent arithmetic, and all active balances and slack terms (including the superseded first-stage cell moment calculations). The algebraic geometry, multiquadratic character independence, incidence theorems, and geometric/combinatorial estimates above are prose proofs, not fully formalized.

Explicit dependencies: A61 (four-point cofactor norm, unique support/pair/anchor, finite fibers, good quads and contained curves); A68 Theorem B (mixed support removal); A15/A96/Critic (weighted marked-link trimming, packing and residual incidence); Sharir-Zahl and FPS as cited. The exact proofs are identified above; prior author-level dependencies retain their own review status. Request independent review of the new square-class, elliptic-quadric pair cancellation, and factor-family steps. No external novelty clearance yet.

The restrictive K assumption is used in rich-support incidence and for excluding rich line/circle anchor-locus components. The challenge for the original diameter-one-circle-only class is to handle common-circle/line degeneracies without treating K as a fixed constant when it grows with n. The heavy-locus square-class argument itself requires no such occupancy bound except for excluded line/circle components. Further gains may come from bounding rich norm-locus incidence more tightly than a generic dimension-eight family, handling ordinary rich circles/lines, or exploiting the actual reciprocal anchor-mark incidences.

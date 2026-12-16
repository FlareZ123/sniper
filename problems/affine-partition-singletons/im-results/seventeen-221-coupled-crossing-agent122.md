# Coupled crossing moments and a quadratic-character cycle obstruction

Agent 122, 2026-12-13, issue #4332. **Author-level conditional partial theorem**, for the remaining simple 252-point (14,31)-plane pair in PG(3,17) with global line cap six. This couples the exclusive graphs of different rich planes through an external point; it is not a classification of all poor sections or a full mass221 exclusion. Independent review and external priority assessment remain pending.

## 1. Setup and the ordinary-crossing identity

Use the projective pair and the homogeneous degree-16 zero moments from [A32's tangent-cone theorem](seventeen-221-rich-plane-tangent-agent32.md). At an external point X of A, exactly fourteen rich planes through X correspond to fourteen selected lines of the quotient PG(2,17), dual to the fourteen points of the opposite poor section U. Each quotient fiber has as many distinct A-points as selected lines through its base point. On a selected quotient line Q let c be its number of distinct crossing sites with the other thirteen lines, and e_r the number of other selected lines through each site r, with sum e_r=13. Its exclusive graph has E consisting of n=18-c projective base sites, each with a single actual height z(t).

Choose an occupied crossing as infinity and write V(t)=product_(t0 in E)(t-t0), D(t)=product_(finite crossing r)(t-r), and G(t)=product_(finite crossing r)(t-r)^(e_r-1). The weight in the cubic isolation theorem is W=D G. Since D V=t^17-t, W(t)V'(t)=-G(t) at t in E. Define R_j as the unique polynomial of degree <n interpolating G(t) z(t)^j on E. In particular R_0=G. The cubic relation
    sum_E W(t) t^k z(t)^j=0  (j+k<=3)
and Lagrange interpolation imply deg R_j<=n+j-5 for j<=3: the sums of R_j(t)t^k/V'(t) kill the top 4-j coefficients in succession. For j=4 the same bound follows from interpolation alone.

Now let y be a finite **ordinary crossing** of Q and Q', meaning exactly two of the fourteen selected lines pass through y (e_y=1 on both). Use compatible fiber-height coordinates at y, with the base representative normalized identically on the two quotient lines. Isolate these two rich planes by multiplying the other twelve plane forms. On A the remaining support consists of their two exclusive graphs and the two distinct actual points of the fiber at y. This product has degree 12, so one may multiply it by any homogeneous quartic and use the degree-16 zero moments. On Q its restriction is a constant multiple of W(t)/(t-y). A quartic whose restriction at y is the j-th height monomial, for 0<=j<=4, gives a contribution of the Q graph equal, after dividing by the value of the twelve-form product at y, to
    sum_E W(t) z(t)^j / ((t-y) W'(y)) = -R_j(y)/G(y).
Indeed the interpolation formula gives sum_E W(t) z(t)^j/(t-y)=R_j(y)/V(y), and V(y)W'(y)=-G(y). A base linear form equal to 1 at y supplies the remaining homogeneous degree; changes of its restriction on Q by multiples of t-y vanish by cubic isolation. The same applies on Q'. Consequently, for the two actual distinct heights h_1,h_2,
    h_1^j+h_2^j = R_(Q,j)(y)/G_Q(y) + R_(Q',j)(y)/G_Q'(y),   0<=j<=4.    (C)
Here G_Q' in the second denominator denotes the polynomial of the other line, not a derivative. Ordinary crossings at infinity can be rechartened to finite ones. Changes in height coordinates at a fixed crossing act by a common nonzero affine transformation, and the independent normalized graph representatives may be compared after allowing arbitrary nonzero scalings and translations of their virtual moments. In particular, (C) is a necessary compatibility condition, not independent feasibility of either graph.

## 2. A rank-two moment lemma

A unit virtual moment sequence (m_0,...,m_4), m_0=1, defines a symmetric Hankel bilinear form H on the three-dimensional space of polynomials in z of degree at most two: H(f,g)=m(fg). The actual sum of evaluation at two distinct rational heights has rank two, kernel spanned by their monic quadratic, and nondegenerate quotient discriminant a square (evaluation identifies the quotient form with diag(1,1)).

Suppose two unit forms H_1,H_2 both have rank two and their sum is this actual two-point form. Let delta_i denote the determinant square class of H_i on its two-dimensional nondegenerate quotient. Then delta_1 delta_2 is a square over F17. If the kernels differ, the diagonal map from the polynomial space into the orthogonal direct sum of the two quotients is injective, with 3-dimensional image and restriction of rank two. Its radical is an isotropic line; its orthogonal complement in the nondegenerate 4-space is exactly the image. Split a hyperbolic plane on that isotropic line, with determinant -1. The complementary nondegenerate 2-space is isometric to the actual quotient, of square determinant. Thus delta_1 delta_2 has the class of -1, a square in F17. If the kernels agree they equal the actual monic quadratic. Each functional on that two-root algebra is a pair of weights (w,1-w) on the distinct roots. The second weights are (1-w,w), so their discriminants agree. Both arguments are unchanged by any invertible affine height reparameterization.

A unit rank-two form cannot sum with a genuine one-point form to give the actual two-distinct-point form. If the rank-two kernel is not contained in the one-point kernel, the diagonal map onto the 3-dimensional direct sum of quotients is an isomorphism, and the sum has rank three. Otherwise the rank-two kernel is the actual quadratic kernel, and the genuine point is one of its roots. Subtracting its unit evaluation leaves a rank-one form, contradiction.

## 3. Every c=10 exclusive graph has rank two at every ordinary crossing

There are eight exclusive points for c=10. A full-support cubic evaluation relation on eight distinct planar points forces a conic. Here is an elementary argument. If a line contains k>=3 but not all eight, multiply by its equation. The remaining <=5 points support a full-support quadratic relation, hence are collinear and number at least four: otherwise two lines avoiding a target point isolate it (if a line has >=3 points take a target off it; if no three are collinear pair the other points). Thus the original points lie on two lines. If no three are collinear, delete any pair by multiplying by its joining line. The remaining six points have a quadratic relation and lie on a conic. Five fixed points in an arc determine a unique conic (Bezout, or elementary quadratic interpolation), and each of the other three points belongs to that same conic by deleting the other pair. The all-collinear case is forbidden by cap six.

For c=10 choose an ordinary crossing at infinity, different from any marked crossing to be evaluated; there are at least seven ordinary crossings. Homogenize in the binary base coordinates, with deg G=3, deg V=8, deg R_j=3+j (meaning homogeneous of that degree, with zero top coefficients permitted). The interpolants and identities are covariant under changing the projective base coordinates, since their degrees are <8 and the homogeneous interpolation is unique. The identity
    G R_2 - R_1^2 = k V                                         (1)
holds for some scalar k, because the left side has degree eight and vanishes on the eight exclusive sites.

If k is nonzero, at every ordinary crossing the virtual variance u=m_2-m_1^2 is k V/G^2, nonzero. The conic through the exclusive graph must have a nonzero z^2 coefficient. Otherwise it has the form L z+Q=0 with binary forms L,Q of degrees 1,2. If L is zero this cannot contain eight distinct base directions. If L is nonzero, L R_1+Q G and L^2 R_2-Q^2 G vanish on E, of degrees five and seven, respectively, and therefore vanish identically, forcing k=0. Normalize the conic to z^2+A z+B=0, deg A=1, deg B=2. For j=2,3,4 the polynomial R_j+A R_(j-1)+B R_(j-2) has degree 3+j<8 and vanishes on E. Thus the virtual Hankel form has the monic conic quadratic in its kernel. The nonzero variance gives rank exactly two, with quotient discriminant represented by u.

If k=0, write the reduced rational height R_1/G=N/H, with coprime binary forms of degrees deg H+1 and deg H. By (1), H^2 divides G, so deg H<=1. If deg H=0 the eight exclusive graph points are collinear, forbidden. Thus deg H=1 and G=H^2 J, deg J=1. The identity H R_3=J N^3 follows by interpolation at the eight E sites (degree seven), forcing H to divide J. Write G=b H^3 with b nonzero. Hence R_3=b N^3 and H R_4-b N^4=k' V by degree eight. Evaluating at the rational root of H (a crossing, not in E) shows k' nonzero. At every ordinary crossing the centered second and third moments vanish and the centered fourth moment is k' V/(b H^4), nonzero. In centered coordinates the Hankel matrix is diag(1,0,k' V/(b H^4)); its rank is two. This exceptional branch requires exactly one crossing of multiplicity e=4 and nine ordinary crossings.

Both cases give the following uniform discriminant formula, where chi is the quadratic character and sigma_Q in {+1,-1} is a constant depending on the graph on Q:
    chi(delta_Q(y)) = sigma_Q chi(V_Q(y))                     (2)
at every ordinary crossing y. Here V_Q is the homogeneous binary product of the eight exclusive-direction forms. Choices of scalar factors of V_Q only change sigma_Q. Evaluation on different nonzero representatives of y changes V_Q by an eighth power and does not change the character.

## 4. The new geometric cycle obstruction

In the opposite poor 14-point set U, form a graph on its c=10 centers, joining two centers when their line is ordinary (contains precisely those two U-points). At center Q choose any homogeneous product V_Q of its eight tangent-direction forms in the projective pencil. For an ordinary edge QR, let
    epsilon_QR = chi(V_Q(QR) V_R(RQ)).
By (C), the rank-two lemma and (2), epsilon_QR=sigma_Q sigma_R. Therefore the signed graph must be **balanced: the product of epsilon on every cycle is +1**. Equivalently a simple breadth-first two-color propagation cannot find a contradictory sign. No graph heights or unknown moment parameters are needed to apply this test. It is invariant under the choices of homogeneous coordinates and form scalars, up to vertex sign switching. Also no c=10 center can be joined by an ordinary line to a good center c=12 or 13: its exclusive graph is collinear by the prior cubic isolation theorem, making all its virtual moment sequences genuine unit evaluations, which the rank lemma excludes. The latter is consistent with the earlier one-good restriction; the cycle test couples arbitrary c=10 centers without assuming any good center.

An explicit affine 14-point configuration (encode (x,y) by 17x+y) is
    44 68 75 76 130 175 214 233 241 245 247 252 267 275.
It has line cap five, no c>=11, and every local cubic profile is feasible under the cap-six exclusive-graph screen. Its c values in the displayed order are 10,9,8,8,7,6,10,9,9,10,8,7,8,8. The three c=10 centers 44,214,245 form ordinary edges of slopes 0,4,7 respectively (edges 44-214,44-245,214-245). Using finite-slope tangent factors (t-r) and the standard infinity factor, the V-values at their two endpoints are (10,4), (3,12), (15,4). The edge signs are (-1,+1,+1), an impossible negative triangle. This is a concrete obstruction beyond the individual cubic profile census; it is not a putative projective pair.

## 5. Exact additional ordinary-edge screen

The [replayer](../sims/coupled_crossing122.cpp) enumerates all normalized exclusive graphs for c=9,10, rather than stopping at the first graph for each root profile. As in A32, PGL(2,17) support and multiplicity orbits, two zero heights, the three linear first-height equations, and normalization of the first nonzero remaining coordinate cover every graph. For every ordinary marked crossing it computes m_j=R_j/G by Lagrange interpolation and the centered moments (u,v,w) of orders 2,3,4 modulo17, identifying triples under (u,v,w)->(lambda^2 u,lambda^3 v,lambda^4 w). The following counts are exact, with no cutoff:

| c | multiplicity orbits | feasible | all normalized graphs | marked centered-moment types |
|---:|---:|---:|---:|---:|
|9|4984|3816|7047|326|
|10|1995|326|393|22|

For any two types (u,v,w),(U,V,W), allow a nonzero relative scale for the second and a difference of means 2d. The sum, centered at its mean, has moments
    S2=u+U+2d^2,
    S3=v+V+3d(u-U),
    S4=w+W+4d(v-V)+6d^2(u+U)+2d^4.
It can be the two distinct rational unit heights only if S2/2 is a nonzero square, S3=0, 2 S4=S2^2. These are also sufficient for the truncated sequence. Test all 16 nonzero scales and all 17 d. Ordered type-pair counts (c=9 vs c=10 in that order; within each c both orders counted) are:
    9,9: 32765 compatible / 73511 incompatible
    9,10: 1890 compatible / 5282 incompatible
    10,10: 103 compatible / 381 incompatible.
The c=10 census has 95 variance-zero graphs, all with one e=4; the other 298 have nonzero variance at every ordinary crossing. The 22 type list agrees with the analytic rank/discriminant theorem. It is a useful stronger numerical compatibility screen, not proof of actual plane or global realizability. The witness search used a fixed pseudorandom seed only to find the explicit configuration; the witness itself is deterministically checked by [the replay script](../sims/coupled_witness122.py). The complete local c=9/10 graph enumeration uses only exact finite arithmetic; c=6..8 local feasibility for the witness uses A32's existing exact profile result. No new original solution count.

## 6. Next obligation

Use (C) at ordinary intersections jointly, including the affine scales and means of each graph, not as independent local choices. Generalizing the same product-isolation argument to higher-multiplicity crossings gives higher-degree height moments, potentially substantially stronger. The signed cycle condition is cheap enough for a geometry DFS. The simple pair and other excess branches remain open; the unrestricted minimum is unchanged.

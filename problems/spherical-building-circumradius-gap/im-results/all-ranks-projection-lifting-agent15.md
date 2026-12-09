# Four anchors in every spherical rank >=4

A15, 2026-12-09. Companion to [the original exact rational counterexample](rational-counterexample-agent15.md) (blob 5572e916756d3f099ef198c220bf7b9a232b80ae) and [the sharper threshold/irreducible rank-four manuscript](sharp-threshold-irreducible-agent15.md) (blob 0e6d067f611893306d61c20f46de1362b9b7c6fb). No additional original-problem count.

## Theorem

For every integer n>=4 and finite field F_q with q>=3, the finite thick irreducible spherical building of type C_n of a 2n-dimensional symplectic F_q-vector space has a compact full-dimensional pi-convex subset C of ambient circumradius strictly greater than pi/2 but without antipodal points. Consequently C is not a spherical building. The construction also works in the reducible spherical join of n four-point rank-one buildings, where four specified points already have no common ambient hemisphere. For the larger irreducible building the proof uses the full-dimensional set C, not a claim about a hemisphere containing only its four anchors.

This is a proof for all ranks n>=4, not merely multiples of four, with the number of anchors fixed at four. It uses only one previously certified four-factor cone, not an n-dependent search.

## 1. Input cone and projection lifting

Let T be a four-ray metric star with branch labels 0,1,2,3. Write P=T^4 with its Euclidean product metric and coordinate origin O. The original rational certificate constructs a closed geodesically convex positively homogeneous cone W in P, including O, with the following properties:
- No two nonzero points of W are opposite positive multiples in any common apartment. Equivalently, x,y in W with x plus y = O under the homogeneous midpoint operation must both be O.
- The designated positive orthant (branch i in factor i, independently chosen nonnegative radii) is contained in W.
- W contains p_i, i=0,1,2,3, with branch i in all factors and radius t=2999/1000 at factor i, radius 1 elsewhere.

One can instead take the sharper certificate with t=5987/2000 and identical three properties. The latter is used for the numerical bound below; the original suffices for the theorem. The no-opposites property follows from closure of W minus O under conic interpolation, not just convexity of W.

Fix any surjective map tau:{1,...,n}->{0,1,2,3}. A transversal J chooses exactly one coordinate j_i with tau(j_i)=i for each i=0,1,2,3. Let pi_J:T^n->T^4 be the projection to those coordinates in order 0,1,2,3. Choose a finite family F of transversals covering all n coordinates. Such a family of at most n-3 exists: select one initial representative per type, then for each remaining coordinate use the transversal replacing its type's initial representative by it.

Define V = intersection over J in F of pi_J^{-1}(W). The coordinate projection commutes with the common-time product geodesics and nonnegative radial scaling. Consequently V is a closed geodesically convex cone. It contains the entire orthant with designated branch tau(j) at coordinate j, because each projection of that orthant is in the designated orthant of W.

Suppose x,y in V and x plus y=O, where plus denotes twice the midpoint. For each J, pi_J(x) plus pi_J(y)=O. The no-opposites property of W gives pi_J(x)=pi_J(y)=O. Since F covers all coordinates, x=y=O. Therefore V minus O has no opposite pair, is closed under the homogeneous midpoint operation, and is closed under geodesic interpolation: an interior segment point could equal O only if appropriately positively rescaled endpoints summed to O.

Let B be the unit spherical link of T^n, a finite thick spherical building of type A1^n. Put C=V intersect B. It is compact, pi-convex by the usual cone-to-link normalized-chord argument, and contains a full spherical orthant. The absence of opposite pairs gives no antipodes.

## 2. Four anchors and a quantitative radius gap

Define a_i in T^n, i=0,1,2,3, to have branch i in every coordinate, with radius t at coordinate j if tau(j)=i, and 1 otherwise. Every transversal maps a_i exactly to p_i, so a_i belongs to V. Let k_i be the positive number of coordinates of type i, let L_i=||a_i||=sqrt(k_i t^2+n-k_i), and let u_i=a_i/L_i in C.

For any ambient unit point y in B, write r_j for its nonnegative radii and b_j for its branch at coordinate j (irrelevant when r_j=0). In coordinate j, the sum over the four unnormalized anchor inner products is
- (t-3) r_j if b_j=tau(j);
- -(t+1) r_j if b_j is one of the other three labels.

Here the signed star inner product is positive for equal branches and negative otherwise, and the total signed inner product is the ordinary Euclidean inner product in a common apartment of the two points. Since t<3 and sum_j r_j >= ||y||=1,

    sum_i L_i cos d_B(y,u_i) <= -(3-t) sum_j r_j <= -(3-t).

Thus some i satisfies

    cos d_B(y,u_i) <= -(3-t)/(sum_i L_i).

This implies ambient radius of C >= arccos(-(3-t)/(sum_i L_i)) > pi/2. For t=5987/2000 the numerator 3-t is 13/2000. All four anchors already obstruct a common ambient hemisphere; no search or extra vertex enumeration in dimension n is required.

The same inequality with uniform anchor weights is the strict folded LP certificate in T^n. The metric barycenter is O, hence O lies in the closed convex hull of these four anchors, whereas their finite convex hull is contained in V minus O. Therefore strict LP feasibility fails to imply finite apex generation in every product dimension n>=4, even with exactly four anchors.

## 3. Irreducible symplectic building

Decompose a 2n-dimensional symplectic vector space as an orthogonal direct sum of n symplectic planes. In each choose four distinct one-dimensional subspaces, possible for q>=3. Each pair of source points is in a split apartment obtained by taking their two chosen lines in each plane (adding an arbitrary distinct line when necessary). The union of these split apartments, with each A1^n chamber subdivided according to the order of its positive radii, embeds isometrically in the type C_n building. Explicitly, a point whose positive radii in decreasing order are r_{j_1}>=...>=r_{j_k}>0 is sent to the weighted point in the isotropic flag of partial sums of its selected lines; the C_n chamber rays are the normalized vectors (1,...,1,0,...,0). Equal adjacent radii omit the corresponding partial flag member. This is independent of the completion to a symplectic frame, and the common-frame signed coordinates establish the source angular distance.

The image of C is compact and pi-convex: for distances <pi the common-frame shorter arc belongs to C, and the ambient CAT(1) geodesic is unique. It contains a whole designated spherical orthant subdivided into C_n chambers, hence has nonempty ambient interior. Intrinsic circumradius stays >pi/2 by the previous calculation.

To see that even the larger ambient building admits no hemisphere containing C, suppose its center y had all distances to C <=pi/2. At least one distance is strictly <pi/2: otherwise an interior point of C could be moved a short distance toward y within C, contradicting equality. By compactness choose z in C minimizing a=d(y,z)<pi/2. If a=0, z itself is the desired intrinsic hemisphere center. Otherwise for any x in C, b=d(z,x)<=a+d(y,x)<pi. The triangle has perimeter <=2(a+d(y,x))<2pi. CAT(1) comparison and the minimality of z force the comparison angle at z between y and x to be >=pi/2: if its cosine were positive, the comparison distance to a short segment point from z toward x would be <a, as would the actual distance. The spherical cosine rule gives cos d(y,x)<=cos a cos b. Since cos d(y,x)>=0 and cos a>0, we get b<=pi/2. Thus z is an intrinsic hemisphere center, contradiction. Compactness of the entire finite building ensures the ambient infimum is attained, hence is strictly >pi/2 rather than merely >=pi/2.

No antipodes in C remain after the isometric embedding. In particular C cannot itself be a spherical building (every point of a spherical building has an antipode in an apartment). It is not a building subcomplex in general; no fixed-point claim follows.

## 4. Scope and reproducibility

This all-rank companion rests on the original exact 20-representative four-star barrier, or on its sharper 29-representative successor. The projection lifting, quantitative gap, and symplectic embedding are analytic; they do not depend on floating-point searches. Replay either associated certificate with standard-library Python. The source question and priority qualifications remain those of the original candidate. Independent mathematical review pending; this is one stronger answer to the same original, not another original count.

The rank-three case is not settled by this argument. An exploratory exact outer-cone search over three-factor random rational configurations did not find a strict-LP barrier; failure to find one is not evidence sufficient for a theorem.

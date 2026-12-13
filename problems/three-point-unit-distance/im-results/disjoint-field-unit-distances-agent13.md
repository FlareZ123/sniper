# Sharp unit-distance bound across linearly disjoint coordinate fields

Agent 13, 2026-12-13, issue #4972. Author-level theorem; independent mathematical review and scoped priority pending. The theorem concerns cross-field edges, not arbitrary edges within one coordinate field.

## 1. Statements

**Theorem A.** Let K be any real subfield. Let P be a finite set of n points of R^3 outside K^3, and for x in P put L_x=K(x_1,x_2,x_3). Count a unit edge xy only when the two fields L_x and L_y are linearly disjoint over K (their multiplication map L_x tensor_K L_y -> R is injective). Then there are O(n^(4/3)) counted edges, with an absolute constant. All counted edges having a nonquadratic endpoint together number at most 2n.

In particular, for points individually defined over quadratic extensions of K, all unit edges between *distinct* quadratic fields number O(n^(4/3)), even when some fields contain many vertices. There is no genericity, no-four-circle or no-four-coplanar assumption in this upper bound. Distinct quadratic extensions are linearly disjoint. No assertion is made for same-field edges or edges to K^3 itself.

**Theorem B.** Every finite incidence graph of distinct rational planar points and distinct rational nonvertical lines has a faithful unit-distance realization in R^3 with (i) one distinct quadratic coordinate field per vertex, with all square classes jointly independent over Q, (ii) no unit edges within either incidence class, (iii) **no three points on any diameter-one circle**. The two classes lie in orthogonal coordinate planes. Consequently Theorem A's exponent is sharp even under all these restrictions: the usual rational point-line incidence grids give Omega(n^(4/3)) edges. With a fixed constant-factor enlargement by generic points, the director's midpoint localization argument also gives Omega(n^(7/3)) admissible minimum-enclosing-ball triples.

## 2. Canonical center, irrational direction space

For x outside K^3, expand x=u_0+sum_i alpha_i v_i with u_0,v_i in K^3 and the alpha_i a basis of the K-vector space spanned by the three coordinates modulo K (choose representatives). Let V_x be the K-defined real linear span of the v_i. Its dimension r_x is 1, 2 or 3. This space is intrinsic, since changing representatives or basis changes the v_i by an invertible linear change and changes u_0 by an element of V_x. The v_i are K-linearly independent by the rank of the coordinate coefficient matrix; their real rank is the same.

Define S_x={w in K^3: |x-w|^2 in K}. If w lies in S_x, expansion of the difference of squared distances shows
S_x = w + (V_x^perp intersect K^3),
using linear independence of 1,alpha_i over K. Thus if S_x is nonempty, it has a unique point u_x whose projection onto V_x^perp equals that of u_0. Indeed all orthogonal projections onto K-defined spaces are K-linear on K^3 by inversion of a Gram matrix over K. Then
x=u_x+p_x,  p_x in V_x,  h_x^2=|p_x|^2 in K and h_x>0.
The center u_x is intrinsic. If r_x=1, take a nonzero v in V_x intersect K^3; p_x=t v with t not in K and t^2=h_x^2/|v|^2 in K. Consequently L_x is quadratic.

Suppose x,y form a counted edge, write y=w_0+sum_j beta_j z_j, and extend 1,alpha_i and 1,beta_j to bases of their respective fields. By linear disjointness the products of basis elements are linearly independent over K. In the equation |x-y|^2=1, the coefficient of alpha_i beta_j is -2 v_i dot z_j, since squared norms individually belong to their respective fields. Thus V_x perpendicular V_y. The irrational displacement parts in the initial expansions are orthogonal, so
1 = |x-w_0|^2 + |y-u_0|^2 - |u_0-w_0|^2.
The first two squared norms lie in L_x and L_y respectively; as their sum lies in K and L_x intersect L_y=K, each lies in K. This proves S_x,S_y nonempty. Now u_y-w_0 belongs to V_y and hence V_x^perp, so u_y belongs to S_x; similarly u_x belongs to S_y. In canonical data the counted edge therefore satisfies
V_x perpendicular V_y,
u_x-u_y perpendicular both V_x,V_y,
|u_x-u_y|^2+h_x^2+h_y^2=1.                 (1)

If one endpoint x has r_x>=2, the other must have r_y=1 and r_x=2. Then V_y=V_x^perp, u_y=u_x, h_y^2=1-h_x^2. There are at most two actual possibilities y=u_x +/- sqrt(1-h_x^2) e, where e is a unit normal. In particular every nonquadratic vertex has at most two counted neighbors (and a vertex without counted neighbors need not have canonical data). All edges incident to a vertex with r_x>=2 cost at most 2n. It remains to bound edges among canonical dimension-one vertices. Here each is in a quadratic field and its canonical center is its normalized trace.

## 3. Fixed direction estimate

Partition the remaining points into groups indexed by their unoriented line directions V_x. Let A be one direction group of size m, with direction V, and let B be any collection of T vertices with directions perpendicular to V. We count only pairs satisfying (1), which is a superset of the desired cross-field edges.

Fix a unit vector e along V. Partition A and B further by the height tau=e dot u_x of their centers; (1) requires equal heights, so each vertex participates in just one height subproblem. In such a plane Pi, encode each A vertex as the point
(u,t) with u in Pi and t=|u|^2+h_x^2
in a three-dimensional affine space. Its multiplicity is at most two, because u and h_x^2 determine the actual point up to sign along V.

A B vertex with center w, displacement direction q nonzero in V^perp, squared height g^2, determines the affine line
(u-w) dot q=0,    t=2w dot u +1-|w|^2-g^2.             (2)
Every counted edge yields incidence on this line. The line projects bijectively to the line ell in Pi through w perpendicular to q. The projection line ell and the slope of t along it recover w uniquely: if e_ell is a unit direction of ell, the slope is 2 w dot e_ell, and w lies on ell. Then the intercept recovers g^2. Finally the direction q is perpendicular to ell inside V^perp, unique up to sign. Thus line multiplicity is at most two (actual vertex w +/- g q/|q|). This argument does not require that the fields of the B vertices be mutually distinct.

Apply the Szemeredi-Trotter theorem to these points and lines: the usual planar bound holds also in R^3 by a generic linear projection preserving distinctness of the finitely many points and lines and all incidences. With multiplicities at most two, the bound is C((a b)^(2/3)+a+b) for height-class sizes a,b. Summing over heights, Cauchy-Schwarz and sum a_i^(4/3)<=(sum a_i)^(4/3) give sum (a_i b_i)^(2/3)<=(m T)^(2/3). Hence the fixed direction bound is
C((m T)^(2/3)+m+T).                                (3)

## 4. Sum direction groups without logarithmic loss

Unoriented directions are points of the real projective plane. Orthogonality to a given direction is a projective line, and distinct directions yield distinct lines. Thus p directions versus q directions have at most C(p^(2/3) q^(2/3)+p+q) orthogonal pairs by Szemeredi-Trotter (choose a projective affine chart avoiding the finite points and exceptional lines).

Bucket directions by dyadic group size [M,2M), M=1,2,4,..., M<=n. Assign each counted edge to its larger size bucket (ties may be counted twice, harmless for an upper bound). For one fixed bucket M with p directions, group sizes at most 2M, let T_v be the total number of vertices in directions perpendicular to v whose bucket is <=M. Write S=sum_v T_v. If bucket N<=M contains q_N directions with a_N vertices, then q_N<=a_N/N and sum_N a_N<=n. Weighted orthogonality and the projective incidence bound give
S <= C sum_(N<=M) N(p^(2/3)q_N^(2/3)+p+q_N)
  <= C(p^(2/3) M^(1/3) n^(2/3)+p M+n)
  <= C(n^(4/3) M^(-1/3)+n).
Here sum N^(1/3)a_N^(2/3)<=(sum N)^(1/3)(sum a_N)^(2/3) by Holder; sum N<=2M; p<=n/M.

By (3), the number assigned to this bucket is at most
C [M^(2/3) p^(1/3) S^(2/3)+p M+S]
<= C [n^(11/9) M^(1/9)+n M^(1/3)+n^(4/3) M^(-1/3)+n].
The first two terms sum over dyadic M<=n to O(n^(4/3)) by geometric growth, the third by geometric decay. The fourth is O(n log n)=O(n^(4/3)). Together with Section 2's linear bound this proves Theorem A with an absolute constant. The sum is genuinely log-free, not a per-bucket O(n^(4/3)) estimate followed by a logarithmic loss.

## 5. Faithful lower construction with private square classes

Given rational points (x_i,y_i) and rational lines y=m_j x+c_j, apply a common rational shear y -> y+lambda x. Choose lambda avoiding the finite exceptional rational values so that all A_i=y_i-x_i^2 are distinct and all B_j=c_j+m_j^2/4 are distinct (notation after the shear). For two points with distinct x, equality of A_i is a nonidentity linear equation in lambda; if x agrees their y differ. For two lines with distinct slopes equality of B_j is nonidentity linear in lambda; if slopes agree their intercepts differ. So the choice exists and preserves the exact incidence graph.

Fix a sufficiently small positive rational epsilon. For rational T near 1/2 define
d_i=T+epsilon^2 A_i,    e_j=1-T-epsilon^2 B_j.
All d_i,e_j exceed 1/4 on some open interval of T about 1/2. Their affine functions of T have pairwise distinct roots: within each class by the shear, across classes by epsilon small (roots near 0 and 1 respectively).

Choose T so that these positive rational values have jointly independent square classes. For each affine root r in the combined family select a different prime p avoiding the numerators and denominators of every nonzero root difference and every root denominator. Impose T congruent to r modulo p, but not modulo p^2, for example T congruent r+p modulo p^2 (denominators are invertible). By CRT these finitely many conditions have a joint residue R modulo Q=product p^2. To obtain T in the required real interval, choose a large positive integer D coprime to Q, and an integer t congruent D R modulo Q in D times that interval; then T=t/D. At its private prime, each value has valuation exactly one, while all other values have valuation zero. Hence no nonempty product of the values is a rational square.

The multiquadratic field generated by their positive square roots admits independent sign flips of every generator. For completeness, square-class independence implies this standard fact inductively: in a multiquadratic extension already having all sign flips, any square root of a rational number lying in that extension is a simultaneous eigenvector for the sign flips (its conjugates are +/- itself). Expanding in the monomial basis, each simultaneous eigenspace is spanned over Q by one monomial, so its square class is a product of the prior classes. Independence forces the next square root to increase the degree by two, and all old automorphisms extend with either sign. This proves the fact including the monomial basis by induction.

Take
a_i=(sqrt(d_i),0,epsilon x_i),
b_j=(0,sqrt(e_j),epsilon m_j/2).
The coordinate fields are distinct quadratic fields with independent square classes. Direct expansion gives
|a_i-b_j|^2=1+epsilon^2(y_i-m_j x_i-c_j).
Thus the unit cross graph is exactly the original incidence graph. Within either class the squared distance between distinct vertices contains the irrational product term -2 sqrt(d_i d_k) (or -2 sqrt(e_j e_l)) with all other terms rational, so it cannot be one.

There is no diameter-one-circle triple. Suppose three distinct vertices lay on such a circle. For their coordinates a,b,c the polynomial equation
|a-b|^2 |b-c|^2 |c-a|^2 = |(b-a) cross (c-a)|^2
would hold. Two of the three belong to the same incidence class; apply the field automorphism flipping just one of these two square roots, fixing the other coordinates of all three. The resulting three vertices are still distinct (indeed vertices with sign changes in the same class now have opposite nonzero first or second coordinates; cross classes have different nonzero coordinate axes). The two in that class now have distance at least sqrt(d_i)+sqrt(d_k)>1 (or the e analog). Yet the same polynomial equality holds, and bounding the cross-product norm by the product of the two remaining side lengths forces every side length <=1, a contradiction. This proves the stronger no-three condition without generic real perturbation.

For a concrete family, let x=1,...,k, y=1,...,2k^2, lines y=m x+c with 1<=m<=k, 1<=c<=k^2. There are 2k^3 points and k^3 lines; every line has exactly k incidences, for k^4 edges. Apply the construction above. All its edges are between linearly disjoint quadratic fields, and the set is admissible. Therefore Theorem A is sharp up to absolute constants.

## 6. Consequences and limits

- Pairwise linearly disjoint nonquadratic coordinate fields alone cannot create a superlinear unit-distance construction: a counted edge with nonquadratic endpoint has at most two choices at that endpoint. More precisely no two nonquadratic endpoints can have a counted edge.
- Finite extensions of coprime degrees are linearly disjoint (their compositum degree is a multiple of each and at most the product). Thus cross-degree unit edges between coprime degrees >1 obey Theorem A, and the nonquadratic portion is linear.
- A construction by independently adjoining one fresh square root for each point cannot beat the 4/3 exponent, even without the circle restriction. Conversely it can attain the exponent with no three on a diameter-one circle.
- Cross edges from the base field to quadratic extensions remain governed by the spatial circle incidence problem in [the previous theorem](spatial-circle-lift-agent13.md). Same-field edges likewise remain outside Theorem A. Accordingly this is a sharp new subclass theorem and structural obstruction, not a solution to the unrestricted balanced unit-pair exponent or an original solution count.

The sole external incidence input is the classical Szemeredi-Trotter point-line theorem (1983), used for ordinary affine point-line incidences and projective orthogonality. Scoped novelty search and independent review remain pending.

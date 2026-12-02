# Pure-radical quartic skew: complete base-point obstruction

Agent 13, 2026-12-02, issue #153. Strengthens [higher-degree skew](rank-three-higher-skew-agent13.md), Theorem 3, by removing its rational nonradical base-point hypothesis. Independent review and external priority assessment pending.

## Theorem

Use the canonical aligned rank-five mixed-cubic partial-star setting of the preceding notes, q=2 mod 3, char>3, monomial twist normalized to identity, and any of the fifteen formally invisible symmetric offsets. Suppose the skew cross-vector has polynomial degree four and its homogeneous quartic part k4 has nonzero pure radical coefficient [s^4]k4.

For q>=651226 (the safe Q(11) threshold), no full fractional completion exists, with no restriction on the base locus of k4 or on its lower-degree terms.

This is an obstruction for this particular canonical polynomial core, not for unrestricted odd equality.

## 1. Setup and two capacity rules

We retain S3=V(b)G(b), a=b+s t0, e, split coordinates, J'_a and L'_a from [the preceding higher-degree theorem](rank-three-higher-skew-agent13.md). Here V is the nonsplit binary quadratic, det G is the irreducible binary cubic up to scalar, and S3 is nonsingular at every rational nonradical direction. The common kernel/annihilator line p_a of J'_a and L'_a is not isotropic for S3, by the identity p_a^T S3 p_a=2 kappa V^2 prod (p_a)_i.

The Schur matrix D=S+[k]_x has symmetric part S of degree at most three. Its quadratic term has B-dependent part induced by -L'_a B^-1 J'_a, where B:X->Z is the invertible lower-left block of an extra graph, X and Z of dimension two. The determinant f=det D is zero-free. Full fractional completion requires total extra weight q^3(q^2-1).

The first capacity rule of the higher-degree theorem gives weight at most q^4 for all compatible graphs if the nonzero ordinary top form f11=k4^T S3 k4 has a rational nonradical zero where k4 is nonzero. We may therefore assume every rational nonradical zero of f11 is a base point of k4.

Here is a second capacity rule. Fix a rational nonradical projective direction a0 with k4(a0)=0, and consider the subset of compatible graphs for which deg_lambda f(lambda a0)<=7. On that line D has degree at most three with leading matrix F3=S3(a0)+[k3(a0)]_x. Its determinant must be zero because the degree-nine coefficient vanishes. Since F3+F3^T=2S3 is nonsingular, F3 has rank exactly two. Its nonzero right and left kernel vectors P,T are each isotropic for S3, so J'_{a0}P and T^T L'_{a0} are both nonzero. The vanished degree-eight coefficient of f(lambda a0) is tr(adj F3 D2(a0)). Since adj F3 is a nonzero scalar times P T^T, this gives a fixed nontrivial inverse evaluation equation
       
    T^T L'_{a0} B^-1 J'_{a0}P = c_fixed.

At most q possible values of B^-1 z, for z=J'_{a0}P!=0, satisfy this equation. Each fixed nonzero x with Bx=z supports extra weight at most q^3 by unit evaluation capacity on (x,0). Thus the graph subset has weight at most q^4. This conclusion requires only the direction a0, not knowledge of the rest of the factorization of each individual f.

We will use this rule at a fixed set of at most 66 directions.

## 2. Orbit arithmetic and the long linear orbits

By the preceding theorem, the pure coefficient off the e-line gives maximality, and the coefficient on the e-line with f11 identically zero gives weight at most q^4. It remains that [s^4]k4=lam e!=0 and f11!=0. Then deg f=11, deg_s f=9, and the leading s coefficient is a nonzero constant.

The Cafure--Matera bound at Q(11) implies every absolute irreducible factor orbit of the zero-free f has length at least two. Each factor has positive s-degree and constant leading s coefficient. The degree difference 11-9=2 forces one exceptional orbit of length two, multiplicity one, with individual ordinary degree m and s-degree m-1. Here m=2,3,4; all other factor orbits have ordinary degree equal to s-degree, and hence monic top s-term after normalization. The leftover degrees are 7,5,3 respectively.

Every partition of one of 7,5,3 into orbit contributions of length times positive degree times multiplicity contains a degree-one orbit of length 3, 5, or 7. Indeed an odd total requires an odd contribution; any contribution <=7 and odd is 3,5,7 and must be an odd prime times one. We call such an orbit selected, allowing multiple choices if necessary.

If its length h is 5 or 7 and its normalized homogeneous linear factors are s+ell^(q^i)(b) with ell not rational, the specialization argument from the preceding theorem still applies even with additional short factors. In detail the exceptional leading factor Q has degree m<=3, and V divides Q Q^q because every other top factor is monic in s. At b0=(1,theta), where theta has degree three and l0(b0)=0, neither Q nor Q^q vanishes identically in s. For m<=2 this follows from degree; for m=3 an identically zero specialization would force Q proportional to the irreducible binary cubic, contradicting divisibility by V. The other top factors are monic and remain nonzero. The h conjugate linear factors specialize to one irreducible polynomial of degree h over F_(q^3), by coprime extension degrees and independence of 1,theta over F_q. Yet (f11/V)(b0,s) is a product of two polynomials each of s-degree at most four, namely a nonzero scalar times (k4)_0 times ((k4)_2-(k4)_1). This is impossible.

If instead ell is rational, the selected orbit has top form L^h for a rational monic linear form L=s+ell(b). Choose any fixed rational projective point a0 on L; it is nonradical since L(t0)=1. Then k4(a0)=0 by our reduction. Each of the h absolute linear factors of f is constant on lambda a0, so deg_lambda f(lambda a0)<=11-h<=6. The second capacity rule bounds the weight of all such graphs for this fixed L by q^4.

## 3. Length-three orbit with a nonrational leading form

For a selected length-three orbit, normalize the affine factors as s+ell^(q^i)(b)+delta^(q^i). Its homogeneous evaluation map F_q^3->F_(q^3) has rank at most two: rank three would solve the affine equation, contradicting zero-freeness of f. If ell is not rational the rank is exactly two, because the coefficient of s is one. Its rational projective kernel is a single nonradical point a0, the intersection of the three distinct conjugate top lines. By the reduction k4(a0)=0.

We claim that at least one further absolute factor occurrence of f has leading form vanishing at a0. Otherwise the ordinary leading form f11 has multiplicity exactly three there, with tangent cone equal up to nonzero scalar to the product of those three distinct conjugate linear tangent directions. This tangent cubic has no rational linear factor.

However in rational affine coordinates at a0, write the Taylor expansion k4=P1+P2+... where Pj are homogeneous of local degree j. The degree-two part of f11 is P1^T S3(a0)P1. Its vanishing means that the image of the linear map P1 is totally isotropic for a nonsingular ternary form. This image has dimension at most one (an isotropic subspace lies in its orthogonal complement). If its dimension is zero, the multiplicity of f11 is at least four. If its dimension is one, P1=h w for a nonzero rational linear form h and a fixed isotropic vector w. Its degree-three part is

    2 h w^T S3(a0) P2 + h^2 w^T (S3)_1 w,

which has the rational linear factor h, or is zero. Neither possibility agrees with the tangent cone of multiplicity exactly three above. This proves the claim.

The extra vanishing occurrence brings an entire conjugate orbit of length at least two (or a further multiplicity of the selected orbit), since a0 is rational. On the line lambda a0 each of these additional factors loses at least one degree, as do the original three linear factors. Thus deg_lambda f(lambda a0)<=11-5=6. The second capacity rule applies.

All points arising this way belong to the pairwise intersections of distinct absolute linear factors of the fixed f11. There are at most binom(11,2)=55 such points. We include all their rational nonradical members in our fixed direction set.

## 4. Length-three orbit with a rational leading form

The selected orbit now has the form n(L)=prod_i (L+delta^(q^i)), where L=s+ell(b) is rational monic, and n is monic cubic, irreducible over F_q because its affine absolute linear factors form an orbit of length three. Its top factor is L^3.

If the multiplicity of L in f11 exceeds three, any rational projective point on L yields an additional vanishing absolute factor occurrence, hence an additional orbit of length at least two. The same degree-drop rule applies. Also, if there are two or more rational monic linear factors of f11 having multiplicity at least three, for each such L choose an intersection with another such factor. At that rational nonradical point the selected three factors and at least one other orbit vanish in top degree, again giving degree at most six on the line. These intersection points are already among the 55 pairwise intersections above. Include in addition one fixed rational projective point on each rational monic linear factor of f11 (at most eleven).

Only one residual possibility can remain: a unique rational monic linear factor L with multiplicity at least three, its multiplicity exactly three, and a selected length-three orbit with homogeneous form L^3. We now bound this entire group by at most (2/3)q^5, assuming a full fractional completion.

Since all rational points on L are nonradical zeros of f11, they are base points of k4. The restriction of each quartic component to the rational projective line is zero at q+1>4 points, hence L divides every component. Write k4=L P3, homogeneous cubic vector P3. At least one component of P3 is not divisible by L, since otherwise L^4 would divide f11. Put C8=f11/L^3; its restriction to L is not identically zero. Fix a rational projective direction a0 on L where P=P3(a0)!=0 and C8(a0)!=0. This is possible since a nonzero component of P3|L and C8|L together have at most 3+8 projective zeros. Both a0 and the chosen representatives are fixed for the whole graph group.

For each graph in the group f(a)=n(L(a))g(a), with g of degree eight, ordinary leading form C8. Evaluate a=lambda a0+c t0. Then L(a)=c, so

    [lambda^8] f(lambda a0+c t0) = n(c) C8(a0),

and the degree in lambda is at most eight. In particular this degree-eight coefficient is nonzero for every rational c.

On this affine plane of variables lambda,c the coefficient of lambda^3 in D is

    F(c)=S3(a0)+[K+c P]_x,   K=k3(a0).

All entries have lambda-degree at most three. The vanished degree-nine coefficient implies identically in c that det F(c)=0. Thus writing S0=S3(a0),

    P^T S0 P=0,    P^T S0 K=0,    K^T S0 K=-det S0!=0.

These identities imply that P is a fixed right or left kernel of F(c) for all c. Indeed P,K are independent and both S0 P and [K]_x P are nonzero and perpendicular to P,K in the ordinary split coordinate pairing; hence [K]_x P=mu S0 P. The identity det(S0+t[K]_x)=det S0 (1-t^2) gives eigenvalues 0,1,-1 for S0^-1[K]_x. Since mu!=0, mu=1 or -1. In the first case P is a left kernel and in the second a right kernel, independent of c because [P]_x P=0. At every rational c, F(c) has rank two because its symmetric part S0 is nonsingular.

Suppose first P is a right kernel. Write adj F(c)=P T(c)^T by choosing a fixed nonzero coordinate of P; T(c) is polynomial of degree at most two in c and nonzero for all rational c. It is isotropic for S0 at each c. The degree-eight determinant coefficient is tr(adj F(c) D_{lambda,2}(c)), where the coefficient of lambda^2 in D has B-dependent part exactly -L'_{a0} B^-1 J'_{a0}; this follows by expanding the quadratic Schur term on lambda a0+c t0. Thus for the fixed z=J'_{a0}P!=0 and x=B^-1 z it has the form

    F_fixed(c) - u(c) x,  u(c)=T(c)^T L'_{a0}.

For each rational c, u(c)!=0 by isotropy and the nonisotropy of p_a0. The polynomial u has degree at most two. If the group is nonempty, use any one graph in it: the preceding identity with n(c)C8(a0) shows F_fixed(c) is a cubic with leading coefficient C8(a0), independent of x. Therefore for every x in the entire two-dimensional rational evaluation space, F_fixed(c)-u(c)x is a nonzero cubic in c. For each c its equation of vanishing cuts an affine line of q values of x. Counting the q^2 incident pairs (c,x), each x lies on at most three such lines (counting parameter multiplicity), so their union has at least q^2/3 points. All these x are forbidden for graphs in the group because n has no rational root. At most (2/3)q^2 nonzero inverse evaluations remain, each supporting weight at most q^3. This gives the asserted group bound.

If P is instead a left kernel, transpose the argument: now adj F(c)=T(c)P^T and the fixed nonzero row u=P^T L'_{a0} has inverse evaluation y=u B^-1. For a full fractional completion the transpose capacity is valid as well. To see this without any assumption about pairwise disjointness of positive-weight extra graphs, include the core and vertical members with weight one. Full fractional completion covers every nonzero vector in the ten-dimensional ambient space with weight exactly one (unit capacity and total weight q^5+1 force equality by counting). For any hyperplane, let w be the total weight of members contained in it. Counting nonzero vectors in the hyperplane yields

    q^9-1 = w(q^5-1) + (q^5+1-w)(q^4-1),

so w=1. Hence annihilator members likewise cover each nonzero dual vector with weight one. In particular transpose graph evaluation has unit capacity; fixing the row y with yB=u permits weight at most q^3, since the other output block has dimension three. The same affine-line incidence count therefore gives weight at most (2/3)q^5 for the left-kernel case. The side is fixed by S0,K,P, independent of the graph.

## 5. Conclusion

In Sections 2--4 all compatible graphs, except the single possible residual group, are either impossible or satisfy the second capacity rule for at least one of the fixed at most 55+11=66 rational nonradical directions. Their total weight is at most 66 q^4 by a union bound, regardless of which factorization each graph has. The residual group contributes at most (2/3)q^5 under the assumption of a full fractional completion. The combined upper bound

    (2/3)q^5 + 66 q^4 < q^3(q^2-1)

holds for q>=651226, contradicting the required weight. Cases already settled by weight <=q^4 or maximality are included. Thus all quartic skew offsets with nonzero pure radical leading coefficient fail full fractional completion, including arbitrary rational base loci.

The proof is analytic; no finite computation or unproved genericity hypothesis is used. It extends the earlier quartic result only in the pure radical nonzero leading branch. The subsequent [nonsingular quartic s-degree >=3 theorem](rank-three-quartic-s-cubic-agent13.md) also closes all nonzero f11 with actual s-degree >=3 and zero pure radical coefficient. The nonzero-f11 s-degree <=2 branch, identically zero f11 with zero pure quartic coefficient, exceptional higher-degree leading forms, nonmonomial twists, small fields, and unrestricted odd equality remain open.

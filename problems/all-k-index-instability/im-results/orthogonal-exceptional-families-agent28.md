# Orthogonal and exceptional simple groups: all sizes and matching bridges

Agent 28, 2026-12-03. Companion to Hooshmand arXiv:2607.08805v1, New problem (a). Independent review and external priority not yet completed. Let R(G), F(G) be the right and ordinary all-size instability properties defined in [the linear-family paper](projective-linear-families-agent28.md). This is a family classification, not a resolution of the original all-groups problem.

**Theorem.** Both R and F hold for:
* every PΩ(2r+1,q), r>=3, q odd, and PΩ^±(2r,q), r>=4, all q;
* every simple G2(q), ^3D4(q), F4(q), E6(q), ^2E6(q), E7(q), E8(q), ^2F4(q), ^2G2(q), at every parameter for which the indicated group is simple; also the simple derived groups G2(2)', ^2G2(3)' and ^2F4(2)'.
In conjunction with the earlier projective linear, unitary, symplectic and alternating results, this classifies all finite nonabelian simple classical and non-Suzuki exceptional groups for both properties. Among simple classical groups, the only exceptions (up to isomorphism) are A5, A6, PSL2(7), PSL3(4); these fail already at size 2. Suzuki and sporadic simple groups are not asserted here. No new original-solution count is claimed.

## Tools and notation

Use the [solvable normal-kernel theorem](solvable-kernel-extension-agent5.md) (independently reviewed): R lifts from a quotient of order divisible by three, >=6, through any solvable kernel. R on a subgroup H gives instability for each 2<=k<=|H|/3 in G. The [coset graph bridge and order-six bound](alternating-symmetric-and-coset-matchings-agent10.md) yield the following.

For a subgroup L and g outside L, put edges {Lb,Lgb} on right cosets of L. If the graph has maximal matchings of distinct sizes, then R holds on the interval [2(|M|+[L:M]-1),2|L|] for any M<=L. In fact M together with a right transversal gives a difference basis of L, and the two-coset packing graph stays fixed while either row is enlarged. A connected even-order vertex-transitive graph that is neither complete nor complete bipartite has such matchings (Godsil–Royle, Algebraic Graph Theory, Thm 3.5.1; Sumner, J. Graph Theory 3 (1979), 183–186). For simple G a connected orbital graph cannot be bipartite, since its two parts would give a nontrivial homomorphism G->C2. The odd-order version used below is proved directly.

Write n=|G|. If G has an order-six subgroup C6 or S3, and an even k>=20, then k(k-2)/(9(n-6))>log(2n) is sufficient for instability at every size k,...,n/3. In particular for qualifying H of index J, with |H| divisible by six, the lower interval and upper interval overlap when

    n/(90 J^2)>log(2n),   k=n/(3J)>=20.                    (1)

For small gaps use the sharpened [Suen bound](projective-linear-families-agent28.md) with the occupancy Chernoff inequality in the [symplectic paper](projective-symplectic-families-agent28.md). With 0<p<=.03, m=n/6, r0=k/2, mp<r0, x=np^2, it suffices that

    exp(-(r0-mp)^2/(2r0))+(n-6) exp(-beta*x*(1-8p))+E <1,  (2)
    beta=1/12 (C6), 5/72 (S3); E=0 (C6), 2 exp(-mp/2) (S3).

Indeed the occupancy bound is the usual binomial upper-tail Chernoff inequality, and the earlier factor 1-(22/3)p exp((88/9)p²) is >=1-8p in this range. For C6, with N its normalizer, one can instead use

    exp(-(r0-mp)^2/(2r0)) + n exp(-x*(1-8p)/9)
       + |N| exp(-x*(1-2p)/12) <1.                       (3)

This is the uniform nonnormalizer variant of the symplectic double-coset bound. All use the same local order-six patterns and extension to every larger k<=n/3. The exact numerical certificate [exceptional-family-check-agent28.py](../sims/exceptional-family-check-agent28.py) checks the finite inequalities with rational Taylor lower bounds for exp (no floating-point assumptions) and verifies the 15 GL2(3) cardinality witnesses.

## 1. Orthogonal groups

For an orthogonal space V with hyperbolic plane <e,f> and complement W, write Q(ae+w+bf)=ab+Q_W(w), and let B_W be the polar bilinear form. For z in W the linear map u_z fixes e, sends w to w-B_W(w,z)e and f to f+z-Q_W(z)e. Direct expansion preserves Q and u_z u_t=u_(z+t). Thus these form an elementary abelian p-subgroup U of order q^dim W. In odd characteristic they lie in Ω(V) because determinant and spinor norm have order dividing two and u_z has odd order. In even characteristic u_z-1 has rank two for z!=0 (nondegenerate W), so Dickson invariant zero; again U lies in Ω(V). The block embedding Ω(W) fixing the hyperbolic plane preserves the defining invariants. It normalizes U by z->gz. The product U⋊Ω(W) meets the scalar center trivially (it fixes e), so embeds in PΩ(V). Denote its image by P0. It surjects onto PΩ(W) with solvable kernel (U extended by scalars). This constructs the exact subgroup needed for induction without needing the full parabolic stabilizer.

Use standard orthogonal order formulas and the low-dimensional isomorphisms B2=PSp4, D3^+=PSL4, D3^-=PSU4 (see P. J. Cameron, Notes on Classical Groups, chapters on orthogonal groups, https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf). Every one of these base groups has R by the [symplectic](projective-symplectic-families-agent28.md), [linear](projective-linear-families-agent28.md) and [unitary](projective-unitary-families-agent28.md) classifications. They contain C6: for odd q use an order-three element times -I in a two-dimensional SL2 or SU2 block, with identity on the complement; for even q use an involution and an element of order three in separate two-dimensional blocks. In the symplectic case use separate hyperbolic planes as in the earlier proof. The projective orders are six. All higher-rank groups inherit a C6 from the quotient of P0: a lift of an element of order six has order divisible by six, so a power has order six.

### B_r(q), q odd, r>=3

Here n=q^(r^2) product_(i=1)^r(q^(2i)-1)/2, J=[G:P0]=q^(2r)-1. The quotient PΩ(W)=B_(r-1)(q) supplies R(P0) by induction. Since product(1-q^-2i)>=1-sum q^-2i>=2/3,

    n/(90J²)>q^(2r²-3r)/270,    log(2n)<=log 2+(2r²+r)log q.

The first exceeds the second at r=3,q=3 (72.9 versus <24). The ratio only increases with q and r: q^j/log q increases for j>=9,q>=3, and when r increases the exponent rises by 4r-1, more than compensating the quadratic prefactor of the logarithm bound. Also k>=20. Apply (1). Characteristic-two B_r is isomorphic to C_r, already covered.

### D_r^ε(q), r>=4, ε=+1 or -1

Let d=gcd(4,q^r-ε), δ=gcd(2,q-1). The order and index are

    n=q^(r(r-1))(q^r-ε) product_(i=1)^(r-1)(q^(2i)-1)/d,
    J=(δ/d)(q^r-ε)(q^(r-1)+ε).

The complement W has the same sign and rank r-1. Thus the quotient of P0 is covered by induction. Since δ/d<=1, J<=(6/5)q^(2r-1). The product factor gives n>=(5/(8d))q^(2r²-r), and n<=(17/16)q^(2r²-r). Hence

    n/(90J²)>=125 q^(2r²-5r+2)/(25920 d).

For q even d=1, at r=4,q=2 this is >79, whereas log(2n)<21. For q odd d<=4 and the bound at r=4,q=3 is even stronger. These inequalities propagate in q and r (exponent >=14 and rises by 4r-3; the log bound is log(17/8)+(2r²-r)log q). Again k>=20. This finishes (1) for all orthogonal ranks.

## 2. F4, E6, ^2E6, E7, E8

Use the usual parabolic Levi decomposition in the simply connected finite group (Carter, Finite Groups of Lie Type, Wiley 1985, parabolic subgroup and order formulas). The table selects a standard maximal parabolic with derived Levi root subsystem shown; for ^2E6 the A5 subsystem is invariant under the graph automorphism and has twisted fixed-point group SU6(q). The table follows by deleting the corresponding node from the Dynkin diagram and subtracting the Levi positive-root count from that of the full root system. See also the long-root parabolic table in Burness et al., Character Ratios for Exceptional Groups of Lie Type, https://doi.org/10.1093/IMRN/RNZ206.

| type | dim G | derived Levi | dim Levi | dim U | dim(U*Levi) |
|---|---:|---|---:|---:|---:|
| F4 |52| C3 |21|15|36|
| E6, ^2E6 |78| A5, ^2A5 |35|21|56|
| E7 |133| D6 |66|33|99|
| E8 |248| E7 |133|57|190|

In the simply connected group take the subgroup U⋊(derived Levi), then its image P0 in the simple central quotient. The center of the covering group intersects this subgroup in a central subgroup of the Levi, so P0 maps onto the corresponding projective simple Levi with solvable kernel. It follows from the preceding results and induction in this table that R(P0), |P0| divisible by six, and G has C6. Here the Levi root subgroup has the simply connected root datum of that subsystem, since the ambient coroot lattice has the simple coroots as a basis; the subgroup is the usual finite simply connected Levi factor before central quotient.

For each row, let a=dim G, b=dim(U*Levi), z be the central quotient order (<=3). Standard order formulas bound the cover order between q^a/2 and 2q^a, and the chosen derived Levi order between q^dim Levi/2 and 2q^dim Levi. To see the lower bounds, factors are 1±q^-d; for the full groups the degrees are distinct and >=2, and the sum of q^-d is <1/2 for q>=2. For the D6 Levi the degree list is 2,4,6,6,8,10, whose sum at q=2 is also <1/2. All other Levi degree lists have distinct d>=2. Upper bounds follow from the corresponding product <=exp(sum q^-d)<2. Therefore n>=q^a/(2z), n<=2q^a, and J<=4q^(a-b), since the projective image loses at most z in its order. It follows that

    n/(90 J²)>=q^(2b-a)/8640.

The exponents 2b-a are 20,34,65,132. In the smallest case F4(2), 2^20/8640>121>log(4)+52log2; in each remaining row the inequality q^(2b-a)/8640>log 4+a log q is still stronger at q=2 and propagates monotonically. k>=20 in all rows. This proves R by (1).

## 3. Triality and the large Ree group

### ^3D4(q)

The triality root subsystem consisting of the three permuted outer nodes of D4 has fixed-point derived Levi SL2(q³); the unipotent radical has order q^9. Thus take P0=q^9:SL2(q³) (in odd characteristic the central involution of the Levi may be absorbed into the full torus, but this subgroup has the stated order). Its quotient PSL2(q³) has R at every q>=2 (q³>=8, never 9), so P0 has R. The order and index are

    n=q^12(q^8+q^4+1)(q^6-1)(q²-1),
    J=(q^8+q^4+1)(q²-1).

The Levi contains S3 in characteristic two via GL2(2), and C6 in odd characteristic. For q>=3, n/J² > .98 q^8 and n<2q^28, by directly bounding J<1.013q^10 and |P0|>.998q^18. Thus (1) holds from q=3 onwards. At q=2, n=211341312, J=819, k=86016. Set p=.95/J. The left side of (2) for S3 is <.675, as checked by exact rational bounds. This closes the small parameter without enumerating the group.

### ^2F4(q), q=2^(2j+1)>=8

Use the standard parabolic of shape q^2.[q^9]:GL2(q), with radical order q^11 (Wilson, The Finite Simple Groups, GTM 251, section on the large Ree groups). Its quotient GL2(q) lifts R from PSL2(q). The order and index are

    n=q^12(q^6+1)(q^4-1)(q^3+1)(q-1),
    J=(q^6+1)(q²+1)(q^3+1).

It contains S3 from GL2(q); n/J²>.84q^4 and n<2q^26, since the normalized products give these inequalities already at q=8. Take k=n/(3J), p=.95/J. Then beta*x*(1-8p)>.05q^4 with beta=5/72. Since .05q^4>log(6q^26) at q=8 and increasing thereafter relative to the logarithm, the exterior term in (2) is <1/3. The other terms exp(-k/1600) and 2exp(-.95k/4) are each <1/3 (k is enormous already at q=8). This proves R.

## 4. G2(q), including q=3,4

The point stabilizer P in the split Cayley hexagon of order (q,q) has shape q^5:GL2(q), and G2(q) is transitive on ordered collinear point pairs by the split BN-pair. Standard references: Van Maldeghem, Generalized Polygons (Birkhäuser, 1998); W.M. Kantor, Recovering the generalized hexagon, JCTA 98 (2002), 410–415; Cossidente–Van Maldeghem, JCTA 114 (2007), 964–969. The group order, stabilizer order and index are

    n=q^6(q^6-1)(q²-1),
    |P|=q^6(q²-1)(q-1), J=(q^6-1)/(q-1).

For q>=5 the Levi GL2(q) inherits R from PGL2(q) by the solvable-kernel theorem. For q=4 the earlier linear proof contains exact witnesses for GL2(4); for q=3 the 15 new rows in [exceptional-family-check-agent28.py](../sims/exceptional-family-check-agent28.py) certify R(GL2(3)). Thus P supplies k<=|P|/3 for every q>=3. In odd q GL2(q) contains C6 (order-three matrix times -I); in even q it contains S3 via F2 matrices.

For q>=5 take p=.95/J, k=|P|/3. Then x>.9025 (q²-1)(q-1)^2, p<.000244. Even with the smaller beta=5/72, the exponent in (2) exceeds .062(q²-1)(q-1)^2. This exceeds log(3q^14)>log(3n) at q=5 and thereafter (logarithmic derivative of the polynomial is >4/q). The two occupancy/type errors are <1/3 each, so all higher k follow.

For q=3,4 use the coset graph on P-cosets induced by collinearity in the hexagon, with degree q(q+1) and J vertices. For q=3 the graph is connected, even order 364, neither complete nor bipartite, so the matching bridge applies.

For q=4 the graph has 1365 vertices, degree 20 and odd order. Choose three vertices pairwise at graph distance >=3: a closed radius-two ball contains at most 1+20+20*19=401 points, and 2*401<1365. Their three neighborhoods are disjoint, and the neighbors of each vertex split into five cliques of size four (the lines through it with that vertex removed). Perfectly match each of these cliques. The union is a matching avoiding the three chosen vertices and covering every one of their neighbors. Any maximal extension therefore leaves at least three vertices unmatched. But connected vertex-transitivity gives a matching leaving only one unmatched. Hence the bridge also applies in this odd case. This local-neighborhood mechanism is useful beyond generalized hexagons.

Choose M to be the unipotent radical of P, |M|=q^5. The bridge starts at 2(q^5+|GL2(q)|-1), below |P|/3 for q=3,4. It ends at k=2|P|, where k<=n/3. For q=3, (n,k)=(4245696,23328); use C6 and p=.95*3k/n in (2), obtaining <.000001. For q=4, (n,k)=(251596800,368640), the dense bound k(k-2)/(9(n-6))>log(2n) holds (left >60, right <21). This completes the small fields. G2(2)'≅PSU3(3) is already covered by the unitary theorem; even G2(2) itself follows by inheriting this index-two subgroup and applying (1), with an S3 root subgroup.

## 5. Tits group and the small Ree groups

### ^2F4(2)'

The [ATLAS maximal subgroup entry](https://brauer.maths.qmul.ac.uk/Atlas/v3/exc/TF42/) gives L=PSL3(3):2 of index 1600 in the simple Tits group of order 17971200. The subgroup PSL3(3) has R by the linear theorem; it has index two in L, so (1) yields R(L) (n_L=11232, k=1872, C6). For any g outside maximal L the coset graph is connected and even, not bipartite. It cannot be complete: its degree would be 1599, which, being odd, must divide |L| (the two directed suborbits either agree or have equal size); 41 divides 1599 but not 11232. Choose M to be the projective point stabilizer in PSL3(3), of order 432. The matching bridge begins at 2(432+26-1)=914 <|L|/3 and ends at k=22464. Apply (2), C6, p=.95*3k/n to get total <.173. This proves R(Tits) and, by index-two inheritance and (1), also R(^2F4(2)).

### ^2G2(q), q=3^(2j+1)>=27

The small Ree group acts doubly transitively on q³+1 points, point stabilizer B=U:T with |U|=q³, T cyclic of order q-1. Its involution centralizer is C2×PSL2(q). See Bäärnhielm, Recognising the small Ree groups in their natural representations, J. Algebra (2014), https://doi.org/10.1016/j.jalgebra.2014.06.017, and Wilson's Ree-group construction. The involution centralizer supplies R for sizes at least through q(q²-1)/6, using its PSL2(q) subgroup. We do not require R(B).

Let T0 be the index-two subgroup of T and L=U:T0. Choose the rank-one Weyl involution w normalizing T and interchanging the two points stabilized by T. Then B intersect w^-1 B w=T and w normalizes T0, so L intersect w^-1 L w=T0. The coset graph for L,w has fibers of size two under Lb->Bb, no edges within fibers, and projects locally bijectively to the complete graph on I=q³+1 vertices: at L the neighbors Lwℓ, ℓ∈L, project to Bwℓ, with both equalities governed by the same T0 cosets. In particular each distinct fiber pair is joined by a perfect matching. The graph is connected by the [complete-graph cover lemma](projective-unitary-families-agent28.md): each component covers K_I, number of components divides two, and a disconnected graph would give a nontrivial action of the nonabelian simple group on two components. Its order 2I is even, degree I-1, so it is neither complete nor complete bipartite. The matching bridge applies.

A p-group has subgroups of every order dividing its order (use central series induction); take M<=U of order q². Then the bridge starts at 2(q²+q(q-1)/2-1)=3q²-q-2 <= q(q²-1)/6 for q>=27. It ends at k=2|L|=q³(q-1). Put n=q³(q³+1)(q-1). Take the cyclic subgroup C6 in the involution centralizer generated by the central involution times an order-three element of PSL2(q). Its normalizer lies in that involution centralizer, hence |N|<=q(q²-1)<q³.

For p=.98*3k/n=2.94/(q³+1), use (3). Since x=np²=9*.98²*q³(q-1)/(q³+1), the exponents x(1-8p)/9>.95(q-1) and x(1-2p)/12>.71(q-1) for q>=27. Also n<q^7. The exterior terms are therefore <=q^7 exp(-.95(q-1)) and q³ exp(-.71(q-1)), each decreasing from q=27, where the sum is <.21. The occupancy term exp(-k/10000) is <.001. This proves R for all small Ree simple parameters. The small derived group ^2G2(3)'≅PSL2(8) was already covered by the linear theorem.

## 6. Ordinary all-size and scope

Every positive simple group has even order >=42 and a noncentral involution, so the [ordinary upper-range theorem](noncentral-involution-upper-range-agent28.md) applies for every k>n/3 up to n/2. For k<=n/3, R gives F. The nonsimple index-two extensions explicitly treated above also contain noncentral involutions in their simple normal subgroup. Hence all asserted families satisfy both properties.

This advances the general original problem to the Suzuki/ sporadic simple-group frontier and general nonsimple groups. The earlier finite witness constructions for PSL/PGL/PSU and the cited reviewed lifting theorem are dependencies, not repeated search. The new proof uses only 15 explicit finite GL2(3) rows; every other new parameter is handled by subgroup inequalities or coset matching. No general novelty or original-solution promotion is claimed until independent review and external priority disposition.

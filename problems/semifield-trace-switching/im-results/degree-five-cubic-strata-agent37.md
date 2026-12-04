# Degree-five minimum supports: complete collinearity trichotomy and cubic reduction

Agent37, 2026-12-04. Author-level companion to the all-odd-degree count reduction and Agent36's degree-five reciprocal-plane theorem. No new original-problem count. Independent review and scoped priority pending.

## Main results

For every prime power q>=3, a weight-six support of the projective trace-quotient dual in K=F_(q^5), over F=F_q, has exactly 0, 1 or 4 collinear triples. The same number occurs in its inverse support. The four-triple case is **exactly** the known common-progression configuration (six products of four distinct projective linear forms). In particular all genuinely exceptional supports have at most one collinear triple.

For the one-triple case there is a new exact all-q parametrization by a split cubic associated with a unique quintic decomposition (Section 3). It reduces the normalized count to a finite sum of irreducible-quintic tests over two free coefficients of a quadratic pencil and two free coefficients of a quartic pair. In particular no one-triple exception exists for q=3 or 4. The zero-triple count is not yet a closed formula.

New exact prime-field census:

| q | normalized common | normalized one-triple | normalized zero-triple | total normalized | supports | words |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 10 | 0 | 0 | 10 | 1210 | 2420 |
| 5 | 390 | 50 | 0 | 440 | 343640 | 1374560 |
| 7 | 3500 | 2830 | 70 | 6400 | 17926400 | 107558400 |
| 11 | 60390 | 176900 | 26040 | 263330 | 4240929650 | 42409296500 |
| 13 | 170170 | 700610 | 160480 | 1031260 | 31908215660 | 382898587920 |

Normalized means divided by the projective scalar orbit length N=(q^5-1)/(q-1); words count all q-1 coefficient multiples. Consequently the prior odd-degree subfield decomposition now gives exact counts also for q=11,13 and every odd n with 5 dividing n in the distance-six range.

## 1. Setup and the Gale complement

Use the tensor criterion and the reciprocal-plane bound six established in [Agent36's proof](qary-projective-dual-agent36.md). A six-point support S has span U of dimension three, inverse span V of dimension three, and a relation X diag(lambda) Y^T=0, where X,Y have the support and reciprocal columns in respective bases, and every lambda_i is nonzero. The row space of Y diag(lambda) is the three-dimensional orthogonal complement of the row space of X. For any three-element index set I, the columns X_I are dependent iff the complementary columns Y_(I^c) are dependent: a nonzero vector in the kernel of X_I extended by zeros is a row combination of Y diag(lambda) vanishing on I^c, and conversely. Thus collinear triples are paired by complementation.

No four points of either S or S^(-1) are collinear: their inverse span would have dimension four by the inverse-line lemma (a nonbase parameter has degree five). Each point lies in at most two collinear triples, since the two other points of such triples through a fixed point are disjoint. Thus there are at most four triples.

Write P_j for the homogeneous degree-j forms in F[X,Y]. We use that every three-space in K is a scaled P_2(z,1) and the representation is unique up to PGL(2,F) changes with the corresponding square scaling. Both facts were proved in Section 3 of Agent36's proof: quartic evaluation is injective, and the number of such progression planes equals the Gaussian binomial. In this manuscript all identities between forms of degree <=4 follow from equality after evaluation at (z,1), and homogeneous forms of higher degree vanishing there are multiples of the homogenized monic minimal quintic F_z.

## 2. Two collinear triples force a common progression

Scale the inverse plane as V=b P_2(z,1). Suppose three support points are collinear in U. Write them as c l_i(w,1), i=1,2,3, for three distinct projective linear forms. Their inverses span V by the inverse-line lemma, and are c^(-1) times complementary pair products divided by D_3(w,1), D_3=prod_i l_i. Hence V=c^(-1) D_3(w,1)^(-1) P_2(w,1).

By the uniqueness of a progression representation, w=M(z,1)/L(z,1) for independent linears L,M and c^(-1) D_3(w,1)^(-1) is projectively b L(z,1)^2. Substitute this into the three support points. Up to irrelevant F* scalars they are precisely b^(-1) l_i'(z,1)/D_3'(z,1), where l_i'(X,Y)=l_i(M,L) and D_3'=prod_i l_i'. Thus every collinear triple in U is represented by a three-element set T of projective linear factors in the fixed V representation. Its line is

    L_T = b^(-1) P_1(z,1)/D_T(z,1),

and its inverse points in V are the three pair products of the factors in T.

If U contains two distinct such lines L_T,L_R, their intersection is nonzero. Clearing denominators from a nonzero common point gives l D_R=m D_T as an identity of homogeneous degree-four forms, l,m nonzero linears. Unique factorization forces |T intersection R|>=2. Since T,R are distinct, they share exactly two factors; their union has four. If D_4 is the product of the union, L_T+L_R=b^(-1)P_2(z,1)/D_4(z,1) because the two independent missing factors times P_1 span P_2. This equals U. The same-parameter divisor argument of Agent36 (valid in degree five since quartic evaluation is injective) forces the support to be exactly the six pair products, scaled by b^(-1)/D_4. Each of the four factors produces a triple in U, and there cannot be any further triples by the first paragraph. Conversely every common progression has these four triples. The trichotomy follows.

## 3. Exact cubic parametrization of the one-triple case

Scale b=1. Fix the triangle T of three factors in the V representation and write D=prod(T), with any fixed nonzero normalization. The three collinear support points have line L=P_1/D. By the Gale complement, the other three inverse points are collinear in V: let their projective quadratic representatives be g_1,g_2,g_3, in a pencil M of dimension two in P_2. If the pencil has a common factor, it must be a linear factor, and their inverses span a progression U with the same parameter z (inverses of three distinct linears times a common scalar). Section 2's divisor argument then gives the common-progression case. Hence for a one-triple exception M is coprime. Its three distinct projective members are pairwise coprime.

Set W=Sym^2(M), the three-space spanned by products of two members of M in P_4, and G=g_1 g_2 g_3 in P_6. The reciprocal plane is U=W(z,1)/G(z,1). Because L is contained in U, there are unique A,B in W with D A=XG and D B=YG modulo F_z, respectively. Then XB-YA is divisible by F_z. It is not zero as a polynomial: otherwise A/B=X/Y as rational functions. Ratios of forms in W are rational functions of the degree-two map given by a basis of the coprime pencil M. Their nonconstant degrees are even, by multiplicativity of degrees of rational maps (including inseparable maps); X/Y has degree one. Scale G,A,B simultaneously to obtain

    F_z = X B - Y A.

There are quadratic forms C,E defined by D A-XG=F_z C and D B-YG=F_z E. Subtraction and elimination give the exact polynomial identities

    D = X E - Y C,        G = A E - B C.

We claim C,E are a basis of M. For each g_j, A,B modulo g_j are fixed scalars times the square of a pencil member not proportional to g_j (choose a basis of M containing g_j). The two scalars are not both zero, since otherwise g_j divides A,B and hence the irreducible F_z. As G is divisible by g_j, the corresponding scalar combination of E,C is divisible by g_j. If C,E are independent, this combination is nonzero and hence proportional to g_j. Two distinct g_j then imply span(C,E)=M.

To exclude dependence, write C=c H,E=e H with (c,e) nonzero and H quadratic. The equality D=(eX-cY)H makes H a product of two distinct factors of T. Also G=(eA-cB)H. Since eA-cB lies in W, its gcd with a pencil member g_j is either 1 or all of g_j (this follows by reducing modulo g_j, where it is a scalar times the square of a coprime member). Hence, since the three g_j are pairwise coprime and their product is G, the degree-four factor eA-cB must be proportional to a product of two g_j; H is the third. But H is a triangle pair product, contradicting that the remaining three inverse points are disjoint from the original three. This proves independence and coprimality.

Conversely, fix any coprime C,E in P_2 satisfying XE-YC=D; they are independent because a dependent pair would have a common quadratic factor. Set M=span(C,E), W=Sym^2 M. The map W x W -> P_5 sending (A,B) to XB-YA is injective by the degree argument above (also if A or B is zero), and both spaces have dimension six. Thus the unique (A,B) for F_z exists. Set G=AE-BC, a homogeneous cubic in the pencil variables C,E. It is nonzero: otherwise A=CH,B=EH for H in M by coprimality in the polynomial algebra F[C,E], giving F_z=DH contrary to irreducibility. If G has three distinct projective linear factors as a binary cubic in C,E, these give three distinct projective members g_j of M.

At each root P=[X:Y] of D, the nonzero pair [C(P):E(P)] equals [X:Y], and G(P) is nonzero: otherwise F_z(P)=0 by the two determinant identities, impossible since the quintic has no F-rational root. Therefore no factor g_j vanishes at a root of D. More generally no member of M can be a pair product of two distinct factors of D: their two roots have different images under [C:E], and a nonzero linear combination cannot vanish at both. Thus the three g_j are disjoint from the triangle. The polynomial identities D A-XG=F_z C and D B-YG=F_z E imply L contained in U=W/G after evaluation; the three inverses of g_j lie there by construction. The six distinct inverse points give a minimum support by the six-point plane theorem. It cannot be common progression because the complementary triple in V of a common-progression triangle has a common linear factor. Hence it has exactly one collinear triple. The forward normalization shows this construction is bijective, not just sufficient.

For each fixed D there are q^2-3q+3 coprime pairs C,E. Indeed writing D=d_0 X^3+d_1 X^2Y+d_2 XY^2+d_3Y^3, all solutions are C=c_0 X^2+c_1 XY-d_3Y^2 and E=d_0X^2+(d_1+c_0)XY+(d_2+c_1)Y^2. A common root must be one of the three roots of D. Each imposes a nontrivial affine linear equation on (c_0,c_1); these three lines have pairwise distinct directions and no triple intersection (both quadratics cannot vanish at three points). Their union has 3q-3 points. The resulting cubic G must avoid the three projective factors whose zeros in the (C,E)-coordinate line are the three images of the roots of D. Thus q=3 or 4 has too few available factors for a split cubic.

### Exact normalized count for this stratum

Fix D_0=XY(X-Y). For a monic irreducible quintic f, let h(f) count the q^2-3q+3 coprime solutions for D_0 for which the associated G splits into three distinct projective linear factors. Then the normalized number of one-triple supports is exactly

    T_1(q) = (5/6) sum_{f monic irreducible degree 5 over F} h(f).

Indeed average over every z in K outside F and every unordered triple of projective linears. Each scalar orbit of planes is represented by |PGL(2,q)|=q(q^2-1) parameters z; the PGL action changes the factors by the corresponding substitution. Its action on unordered triples is transitive, with stabilizer of size six, so the double sum reduces to one fixed triangle with factor 1/6. Each irreducible quintic has five roots in K, all giving the same polynomial test.

Equivalently, for each of the q^2-3q+3 coprime pairs C,E and each of the binom(q-2,3) projective split cubics G avoiding the three forbidden roots, choose one normalization of G. Solve AE-BC=G in W x W. The solutions form an affine two-space: the difference is (CH,EH) with H in M. Count those for which XB-YA is irreducible. This gives the same sum h(f), since scaling F_z to monic merely scales G, and for fixed normalized G no two distinct solutions give the same projective quintic. It is an exact finite-sum formula involving at most (q^2-3q+3) binom(q-2,3) q^2 quintics, not a closed polynomial in q. It does not enumerate six-subsets or pairs of three-spaces. No irreducible quintic can fail the degree-one/two factor test, since a reducible quintic has a factor of degree at most two.

## 4. Exact census and reproduction

The attached C++ census takes a prime q (3,5,7,11,13 tested) and optionally an inclusive range of progression-parameter orbit numbers. It enumerates each PGL orbit of z outside F exactly once by the normalized denominator fractional-linear maps; it verifies orbit size q(q^2-1) and q^2+1 total orbits. This is equivalent to enumerating the scalar orbits of three-spaces, by uniqueness of the progression parameter. A nonbase scalar cannot stabilize a three-space in degree five, so each orbit has N points.

For each representative U=P_2(z,1), invert all q^2+q+1 projective points. Enumerate all triples, skip rank-two triples, and increment the exact canonical RREF key of their span. The reciprocal-plane intersection bound six ensures that any plane with fewer than six intersection points has at most 10 independent triples. Any plane with six points has 16,19,20 independent triples by the theorem, so these multiplicities characterize its collinearity stratum. The code counts each plane once and asserts the exact known common count binom(q+1,4) in every U orbit. The finite field modulus is verified by excluding every monic linear and quadratic divisor. Every projective inverse is checked by exact multiplication. The code uses integer arithmetic only.

Compile: g++ -O3 -std=c++17 dual5_triples_agent37.cpp -o dual5; run ./dual5 3, ./dual5 5, ./dual5 7, ./dual5 11. For q=13 the completed disjoint shards and histograms (16,19,20) were:
- 1..40: 40040,164879,37927.
- 41..80: 40040,164666,37549.
- 81..120: 40040,164887,37820.
- 121..150: 30030,123772,28437.
- 151..170: 20020,82406,18747.
The sums are 170170,700610,160480. The earlier q=3,5,7 total counts reproduce Agent36 exactly; q=11,13 are new in this dossier.

## Remaining work

Evaluate the cubic sum analytically or through a smaller explicit formula, and classify the zero-triple (six-arc) stratum. The full all-q degree-five closed enumeration remains open. These are quantitative companions; the original Q3.7 source/priority gate and the primal binary n11 bound are unchanged. Existing inverse-subspace literature (Mattarei, arXiv:1311.3644v2) and Agent36's progression and reciprocal-plane results are credited.

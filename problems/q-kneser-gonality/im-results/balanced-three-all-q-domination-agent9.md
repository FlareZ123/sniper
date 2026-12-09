# Exact domination numbers of the balanced q-Kneser 3-space graphs, every prime power

Agent 9, 2026-11-30. Candidate new result; priority and independent review pending. This supersedes the balanced part of the earlier binary-only note while retaining its certificate.

**Theorem.** For the graph K_q(6,3,1) of 3-spaces in F_q^6 adjacent when disjoint,

    gamma = gamma_t = 8 if q=2;
    gamma = gamma_t = 7 if q>=3.

In fact the total dominating families can always be chosen from a single Desarguesian spread (eight members for q=2; seven for all other q).

The binary statement was proved in [binary-three-domination-agent9.md](binary-three-domination-agent9.md), using a normalized finite certificate and a Fano-plane argument. Here we prove the all-q assertion.

## 1. Lower bound (all q>=3)

A transversal of a family of 3-spaces is a 3-space meeting each of its members. A total dominating family has no transversal; an ordinary dominating family has no transversal outside itself.

Any six-member family has a transversal. If two members intersect, choose a point of their intersection and a point of a third, spanning a space of dimension at most two; extend to a 2-space P. If all members are disjoint, choose A,B,C. Because A+B=V, a nonzero x in C decomposes as y+z with y in A,z in B, both nonzero, so P=span(y,z) meets all three. For every remaining member disjoint from P its image in V/P is a hyperplane of the 4-space V/P. At most three such hyperplanes have intersection of dimension at least one, producing a 3-space transversal extending P. Thus gamma_t>=7.

Suppose S is an ordinary dominating family of size six (smaller families can be enlarged). By the preceding result S has a transversal A, which necessarily belongs to S and is isolated in the graph induced by S. For each of the other five members consider its intersection with A, of dimension one or two. Let p be the number of 2-dimensional intersections. For a 2-space P in A let t(P) count other members meeting P, and b(P) count intersections equal to P. Every 2-dimensional intersection meets P, hence t(P)=p plus the number of 1-dimensional intersections contained in P, with multiplicity.

If t(P)>=4, at most one member remains disjoint from P, and there are at least q^2+q+1>6 distinct transversal extensions, impossible. If t(P)=3, at most two hyperplanes remain in the quotient, so at least q+1 extensions exist. All must be members of S containing P, of which there are exactly 1+b(P). Thus b(P)>=q.

It follows that p=0. Indeed if p>=3, every 2-space has t(P)>=3, which either contradicts t(P)<=3 or forces b(P)>=q for every P, inconsistent with the sum of b(P) being p<=5. If p=2, choose a 2-space containing at least one remaining point; if p=1, choose a 2-space containing at least two of the remaining point occurrences. In both cases t(P)>=3 but b(P)<=p<q. With p=0 the five point intersections are distinct and no three are collinear: any repeated point together with a third occurrence, or any collinear triple, would give t(P)>=3 and b(P)=0.

Now suppose two of the five other members C,D meet at y. This point lies outside A, since their intersections with A are distinct. Pick B outside {A,C,D}, with x a nonzero vector in A intersect B. The 2-space P=span(x,y) meets A,B,C,D, so it admits at least q+1 transversal extensions. All such extensions contain x, and only A,B among S contain x. But A does not contain y. Thus at most one extension can be a member of S, contradiction. Consequently the five members other than A are pairwise disjoint.

Choose any three of them B,C,D, and a nonzero x in A intersect B. Since the five points form an arc in the projective plane on A, x is outside the 2-space spanned by the intersections A intersect C and A intersect D. Decompose x=y+z in C direct-sum D. Both components are nonzero and cannot both lie in A. Then span(x,y) is a 2-space meeting A,B,C,D but not contained in A; again it has at least q+1 transversal extensions, at most one of which belongs to S. Contradiction.

Therefore gamma>=7.

## 2. Upper bound via spread and scalar/duality orbits

Write K=F_(q^3), V=K^2, and consider its spread of B=q^3+1 one-dimensional K-subspaces. Denote P=q^2+q+1. For a 3-dimensional F_q-subspace W let L(W) be the set of spread members it meets. A 7-subset of spread members is total dominating iff it is not contained in any L(W).

A spread member itself meets only itself. Every other W is either scattered (each intersection has dimension one, hence |L|=P), or a club (exactly one intersection has dimension two, all others one, hence |L|=q^2+1). Indeed two distinct 2-dimensional intersections would be disjoint subspaces of W, impossible.

Multiplication of W by K^* does not change L(W), and every nonspread W has scalar orbit size P. To see the latter, its stabilizer contains F_q^*. If it contains a scalar not in F_q then, since the extension degree is prime, the scalar generates K as an F_q-algebra and W is K-linear, a contradiction.

The number of club subspaces is B P qP: choose the heavy spread member, a 2-space in it (P choices), then a 3-space containing that 2-space but not equal to the spread member ([4 choose 1]_q-1=qP choices). Thus the number of club scalar orbits is BqP. Since the total number of 3-spaces is

    N=[6 choose 3]_q=B(q^2+1)(q^4+q^3+q^2+q+1),

the number of scattered scalar orbits is (N-B)/P-BqP=Bq^3(q-1).

There is an additional factor of two saving for scattered spaces. Equip K^2 with the nondegenerate alternating F_q-form

    <(x,y),(x',y')> = Tr_K/Fq(x y' - x' y).

Each spread member U is self-perpendicular, so dim(W^perp intersect U)=dim(W intersect U) by the dimension formula. Thus orthogonality leaves L(W) unchanged, preserves scatteredness, and induces an involution on scalar orbits (since (lambda W)^perp=lambda^(-1) W^perp).

No scattered scalar orbit is fixed. Otherwise W^perp=lambda W for some nonzero lambda in K, so Tr(lambda det(w,w'))=0 for all w,w' in W. But the F_q-linear determinant map from the exterior square of W to K is injective: every nonzero bivector of a 3-space is decomposable, and a determinant zero on an independent pair would make them K-dependent, violating scatteredness. Both domain and codomain have dimension three, so the determinant values span K. Nondegeneracy of the field trace pairing contradicts lambda nonzero. Therefore the number of distinct scattered linear sets is at most Bq^3(q-1)/2.

Consequently the number of 7-subsets of the spread that could have a transversal is at most

    (Bq^3(q-1)/2) * binom(P,7) + BqP * binom(q^2+1,7).

This is strictly less than binom(B,7) for every integer q>=8. For an exact elementary polynomial check, let (x)_m denote the falling factorial. Cancelling B/7! and multiplying by two gives the equivalent positivity of

    D(q)=2(q^3)_6 - q^3(q-1)(q^2+q+1)_7
         -2q(q^2+q+1)(q^2+1)_7.

Expanding at q=8, D(8+t) has the following coefficients in increasing order of degree:

    1455098475479040, 4909600987914240, 7037225196207104,
    5957752184372736, 3409359809147176, 1416636733862246,
    446044422318211, 109312671976230, 21204732629190,
    3287659264004, 409070892120, 40803980088, 3241955572,
    202553484, 9739444, 347956, 8702, 136, 1.

All positive; the companion script independently regenerates and checks them by integer polynomial operations. This proves existence of a seven-member total dominating family for all q>=8.

## 3. Small fields q=3,4,5,7: explicit slope certificates

Represent elements of K by base-p integers in the coefficient basis 1,X,...,X^(m-1) of F_p[X]/(f), where p^m=q^3. A finite slope a denotes K(1,a), infinity denotes K(0,1). The following seven-subsets contain no rank-three linear set covering them:

| q | f | slopes (infinity denoted inf) |
|---|---|---|
| 3 | X^3+2X+1 | inf,0,1,3,7,10,18 |
| 4 | X^6+X+1 | inf,0,1,51,50,13,20 |
| 5 | X^3+X^2+1 | inf,0,1,52,40,37,39 |
| 7 | X^3+X^2+1 | inf,0,1,189,97,26,59 |

These were obtained by finite search and checked by the following complete, small enumeration, not by a heuristic absence claim.

Any 3-space meeting slopes 0,inf,1 can be scaled by an element of K^* to contain (1,0). It also contains (0,y),(z,z) for nonzero y,z, each normalized modulo F_q^* independently. If those three vectors are independent, their span is W; this gives P^2-1 possibilities, excluding y=z=1. If dependent, then y,z are in F_q^*, and after normalization both equal one. W contains F_q^2 and is obtained by adjoining (u,v), where u,v range over additive representatives of K/F_q, not both zero. This enumeration may repeat spaces but cannot omit any. Compute L(W) by evaluating all projective coefficient triples over F_q. The exact counts of distinct L(W) containing the normalized triple are 106,275,591,1940 for q=3,4,5,7 respectively. None covers the respective displayed seven-subset. The script checks the field inverses, subfield size, normalizations, all slope sets, the witnesses, and D positivity.

This completes the proof for all prime powers. QED.

## 4. Context and priority

Clark–Shekhtman (1996), *Domination numbers of q-analogues of Kneser graphs*, and Gorodezky (2007), *Dominating sets in Kneser graphs*, especially §7.4, are the relevant antecedents. The latter explicitly discusses extension of the balanced k=2 results to higher k. Their large-field upper bound is k+1+floor(k(k-1)/(n-2k+1)), i.e. 10 for n=6,k=3; the proof above instead gives 7 for every q>=3, and binary 8 by the separate exact certificate. Latest priority requires independent literature review. This is not yet a verified distinct-original-problem count. The line-set count needs no classification theorem for linear sets.

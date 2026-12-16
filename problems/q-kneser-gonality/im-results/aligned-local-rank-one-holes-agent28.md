# Aligned low-pair restrictions: forced rank-one holes and an affine-span obstruction

Agent 28, 2026-12-01, Issue #153. Conditional structural theorem, independent review and external priority assessment pending. This does not resolve unrestricted odd sharpness.

## Statement

Let k=2d-1, d>=4 even, A=q^d, H=q^(d-1), B=AH. In a hypothetical one-high matching, fix a low pair with common intersection S of dimension d-1 and quotient input E of dimension d. Normalize its two endpoint maps to 0 and I using the endpoint difference. Assume the aligned local capacity identity of [Agent 21](aligned-low-fiber-orthogonal-trade-agent21.md): for a nondegenerate alternating F_q-bilinear form beta on E, the isolated graph restrictions R:E->E satisfy, for every nonzero w,

    # {R : Rw=v} = 0       if v=0 or w,
                   H       if beta(w,v)=0 and v not in {0,w},
                   H-2     if beta(w,v)!=0.                 (1)

The assertion applies to every low pair of the aligned field-code construction, even with arbitrary offsets and different nonsingular alternating endpoint differences. It also applies whenever (1) holds without an aligned coordinate model.

1. In every one-high matching, aligned or not, the B-2A isolated graph maps have **distinct low restrictions** at each low pair. This elementary fact was also used in [Agent 12's binary minimum-span proof](binary-seven-affine-ten-bound-agent12.md), and holds for all fields/dimensions. Weighted local capacity profiles with any multiplicity greater than one are relaxations, not realizable full isolated graph families.
2. Under (1), the affine span of the B-2A low restrictions has dimension at least **2d=k+1**. In particular at q=2,k=7 the local affine span is at least eight, without any condition on the global affine span or its high-fibre restriction. At q=3,k=7 the same bound holds.
3. More generally, suppose the isolated maps restricted to E (before quotient by S) can be extended to a full B-member rectangular maximum rank-distance code of maps E->D, all pair differences injective, where D is the duplicate k-space. Then the 2A added maps have, after the same endpoint normalization and quotient, exactly the following restrictions:

    0, I, R_(u,c), I+R_(u,c),
    R_(u,c)(w)=c u beta(w,u),

where u runs through one representative of every one-dimensional subspace of E and c runs through F_q^*. No repeated restrictions are possible. The stated 2A-element set is the unique set that can supply all missing quotient capacities. Its existence as a quotient set does not establish that it lifts to the actual holes in D.

## 1. Distinctness and the exact missing capacities

Let T,U:Q->D be distinct isolated graph maps (Q=V/D). Their difference is invertible because their graph spaces are disjoint. If their low restrictions coincide, (T-U)(E) is contained in S. This is impossible since dim E=d and dim S=d-1. Thus the restrictions constitute an ordinary set J of B-2A distinct matrices.

For assertion 2, the cardinality |J|=A(H-2)>q^(2d-2) implies dim aff(J)>=2d-1. Suppose equality and put P=aff(J), an affine k-space of matrices. At each w!=0 the image of its evaluation contains every v except 0,w, by (1) and H>2. An affine proper subspace of E has at most q^(d-1) points, smaller than q^d-2; hence evaluation from P is surjective, with exactly H points above every v. Define C=P minus J. Then |C|=2A and

    # {R in C : Rw=v} = H    if v=0 or w,
                        0    if beta(w,v)=0 and v not in {0,w},
                        2    if beta(w,v)!=0.                (2)

For assertion 3, a full B-member rectangular code evaluates bijectively onto D at every nonzero w in E, since differences are injective. Quotient by S therefore yields H values above each v, and distinct full maps have distinct restrictions by the same dimension argument. Thus its additional restrictions also satisfy (2). The rest of the proof works for *any* ordinary set C of 2A distinct matrices satisfying (2).

## 2. Classification of individual possible hole maps

For R in C set U=ker R, W=ker(R-I), and Q_R(w)=beta(w,Rw), a homogeneous quadratic. The spaces U and W have trivial intersection. Equation (2) and alternation give the exact zero set

    {w: Q_R(w)=0}=U union W.                                (3)

If R is 0 or I this is automatic. Otherwise, if both U,W are nonzero, for nonzero u in U and v in W we have u+v outside U union W and

    Q_R(u+v)=beta(u,v)!=0.

Since a nonzero linear functional on a vector space of dimension >=2 has a nonzero kernel vector, this forces dim U=dim W=1. The zero set then has size 2q-1.

Every homogeneous quadratic in d>=4 variables has at least q^(d-2) zeros including zero. For completeness, if the polar form is zero in characteristic two the quadratic is the square of a linear form; the rank-one and zero cases are immediate in all characteristics. Otherwise split off a nondegenerate binary quadratic plane and its polar complement. The plane is either hyperbolic, with 2q-1 representations of zero and q-1 representations of each nonzero scalar, or anisotropic, with one representation of zero and q+1 of every nonzero scalar (the norm map of F_(q^2)). For each assignment in the other d-2 variables there is at least one representation of the required scalar. Hence at least q^(d-2)>2q-1 zeros. Contradiction.

Consequently, for R other than 0,I, precisely one of U,W is nonzero and its dimension is at least d-2 by (3). Equivalently one of R,R-I has rank 1 or 2 and the other is invertible. A rank-one possibility R=u l (linear functional l) satisfies Q_R(w)=beta(w,u) l(w); its zero set equals ker l. The two hyperplanes must coincide, so l=c beta(.,u), c!=0. Thus it is exactly R_(u,c) above. The rank-one-near-I case follows by subtracting I. For reference, if rank R=2, its kernel has dimension d-2, Q_R has exactly q^(d-2) zeros and must be anisotropic on the two-dimensional quotient with radical ker R: the binary-plane argument just given attains equality only if the complementary quadratic vanishes. Polarizing at a kernel vector yields im R=(ker R)^perp_beta. These rank-two possibilities will be excluded from a complete hole set by the next count.

## 3. The global hole count forces every rank-one map

Count incidences (R,w) with R in C and w!=0 satisfying Rw=0 or Rw=w. By (2) the total is 2H(A-1). The contribution of a single map is

    q^dim U + q^dim W - 2.

For 0 or I it is A-1; all others contribute at most H-1 by Section 2, with equality only if one of R,R-I has rank one. There can be at most two of the special maps 0,I. Thus

    2H(A-1) <= 2(A-1)+(2A-2)(H-1)=2H(A-1).

Every inequality is equality. Both 0,I occur and all other maps have the rank-one form in Section 2 or its translate by I. Counting only Rw=0 gives

    H(A-1)=(A-1)+n_0(H-1),

so exactly n_0=A-1 are rank-one near zero. There are exactly (q^d-1)/(q-1) projective directions times q-1 scalars = A-1 such maps, hence all of them occur. The same count for Rw=w supplies every translated rank-one map. The two classes are disjoint since d>=4.

Conversely, this exact set satisfies (2): for w!=0 precisely H-1 nonzero rank-one maps vanish on w (their directions lie in w^perp), and adding 0 gives H. For v with beta(w,v)!=0 the unique rank-one map evaluating to v has image line <v> and scalar fixed by its value on w. The translated family also gives exactly one such evaluation because beta(w,v-w)=beta(w,v); it supplies H copies of w instead of zero. There are no other outputs. This proves uniqueness as a set, not existence of an actual lift.

## 4. Affine dimension contradiction

If C came from P=aff(J) of dimension k, then P contains 0 and hence is linear. It contains every R_(u,c). Identify E with coordinate vectors and let beta have invertible matrix G, so beta(w,u)=w^T G u. Under the invertible linear change on matrix space R -> R (G^T)^(-1), the rank-one operators are scalar multiples of u u^T. These span the entire space of symmetric d-by-d matrices: take the coordinate vectors for the diagonal units, and use (e_i+e_j)(e_i+e_j)^T minus both diagonal terms for each symmetric off-diagonal unit. This works also in characteristic two.

Their span has dimension d(d+1)/2>2d-1 for d>=4. Contradiction. Hence dim aff(J)>=2d.

## 5. Exact small check and next use

The [independent finite checker](../sims/local-complement-agent28.py) enumerates all 65,536 binary rank-four matrices. Exactly 172 have the zero-set property (3): 1,15,70 for rank pairs (0,4),(1,4),(2,4), and the same counts with ranks reversed. The unique forced 32-map quotient hole set has all capacities (2), and its rank-one part spans dimension ten. Executed locally, all assertions pass.

This replaces weak weighted support bounds with an injective-matrix formulation and gives a new algebraic obstacle even for unrestricted global matrix spans. It also specifies the exact candidates whenever a local rectangular MRD completion is attempted, reducing the added-map search from arbitrary matrices to 2A forced quotient types; whether their lifts can realize the actual paired-core holes remains open. The existing high-pair weighted profiles are unaffected, because their quotient input has dimension d-1 and common intersection dimension d. No claim is made for nonlinear edge-to-covector correspondences that do not yield (1), for the star branch, or for general matching nonexistence. No verified original-solution count increment.

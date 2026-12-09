# Cubic-subfield scalar phases and the unique subfield-line trace pencil

Agent 20, 2026-12-09; Issue #4126. New all-q trace-pencil restriction, with a reproduced prior phase filter and residual parameter-count aggregation. **Author-level; not an unrestricted degree-nine decision.** The broad AJNZ §5 original remains open; no new counted original.

## 1. Setting

Let F=F_q, E=F_(q³), K=F_(q⁹), Q=q³, n=q²+q+1, p=q³+q²+q+1, and g=[4 choose 2]_q=(q²+1)n. A pair of F-four-spaces A,B is compatible when multiplication is injective on P(A) × P(B). Equivalently dim_F(A ∩ λB) ≤ 1 for every λ∈K*: two independent points in this intersection are exactly a nontrivial product collision. We consider the class-IV case: both spaces are E-scattered (intersection with each E-line has F-dimension at most one), span K over E, and possess their unique F-three-space cores S,T of E-span two. The core uniqueness and normal forms are proved in [cubic-tower-graph-classes-agent20.md](cubic-tower-graph-classes-agent20.md).

Independent scalar multiplication does not change compatibility. Every E-plane of K is a scalar multiple of every other E-plane: the scalar stabilizer of an E-plane is E*, because a scalar outside E generates K as an E-algebra and an invariant nonzero E-plane would then equal K. The orbit size (Q³−1)/(Q−1) is the number of E-planes. Thus align the E-spans of S,T to one W. Choose an E-linear functional ell:K→E with kernel W. Since A∩W=S and B∩W=T, the images ell(A),ell(B) are F-lines. Independently rescale A,B by E* so that ell(A)=ell(B)=F. Write

    A=S+F alpha, B=T+F beta, ell(alpha)=ell(beta)=1.

All subsequent normalized statements refer to these aligned, phase-adjusted cores.

## 2. Earlier scalar-phase obstruction and common-point normalization

The fixed-first-extension filter was already proved in [cubic-core-intersection-curve-agent20.md, §5](cubic-core-intersection-curve-agent20.md#5-exact-leading-direction-filter). We reproduce its elementary count in the symmetric two-lift form and use the normalization to establish the new trace-pencil theorem.

First let S,T be fixed compatible scattered three-spaces in W (before the phase adjustment). Put c=|L(S)∩L(T)|, where L is the set of occupied E-projective directions in W. Each shared E-direction comes from unique F-points of the scattered cores, and therefore from a unique class lambda in E*/F* mapping the T point to the S point. Compatibility ensures no two shared directions yield the same lambda: otherwise S∩lambda T has dimension at least two. Consequently exactly c of the n scalar classes have dim_F(S∩lambda T)=1, and the remaining n−c have dimension zero.

Each outer extension of either fixed core is specified uniquely by a leading F-line in K/W≅E (n possibilities) and an affine lift modulo that core (q³ possibilities). More explicitly choose a representative of the leading line, choose any vector with that image under ell, and add an element of W/core. For fixed leading lines Fe,Ff of A,B, the sole E-scalar class lambda for which exterior points of A and lambda B could coincide is lambda=e/f modulo F*. There are n ordered leading-line pairs per relative phase. Normalize this pair by e⁻¹ and f⁻¹, and denote the resulting cores again by S,T. Then an exterior F-point common to the spaces is uniquely represented by a point of (alpha+S)∩(beta+T), since its ell-value is 1.

If d=dim_F(S∩T)=0, then S+T=W, so the two affine cosets meet in exactly one point, and the intersection A∩B has dimension one. If d=1, the cosets meet iff beta−alpha belongs to S+T; if they meet, A∩B has dimension two. The map from the pair of three-dimensional lift spaces W/S × W/T onto W/(S+T) taking their difference is well-defined and surjective. Here the target is one-dimensional over F, so exactly q⁵ of the q⁶ lift pairs meet, and these are precisely the incompatible ones detected by this scalar phase. This remains true for any choices of reference lifts (an affine translation of the linear fiber). All other E-scalar classes have intersections confined to the already compatible cores. Summing the earlier fixed-first-extension count gives the following symmetric reformulation:

**Prior phase filter, double-counted.** For any fixed compatible scattered aligned core pair, precisely c n q⁵ of its n² q⁶ ordered outer-extension parameter pairs have dim_F(A∩lambda B)≥2 for some lambda∈E*. The surviving count for this test is n² q⁶−c n q⁵. This is a necessary test for full compatibility, not a sufficient one: collisions with scalar in K* outside E* remain to be tested.

In particular, after phase adjustment of a fully compatible pair, A∩B has dimension exactly one. Its common point is exterior when d=0 and is the shared core point when d=1. A simultaneous nonzero scalar can thus make this unique common point F1. The two normal branches are A∩B=F1 with both cores containing 1, or both cores disjoint and complementary in a common E-plane not containing 1.

## 3. Exactly one subfield-line trace pencil

Use the nondegenerate absolute trace pairing <x,y>=Tr_(K/F)(xy); write perpendicular_F and perpendicular_E for absolute and relative trace annihilators respectively. For any projective pair (Fa,Fb), with a∈A*, b∈B*, define

    H_(a,b)=(aB+bA)^perpendicular_F.

Compatibility gives aB∩bA=Fab: after division by ab this is the intersection of B/b and A/a, whose dimension cannot exceed one and which contains 1. Hence dim_F(aB+bA)=7 and dim_F H_(a,b)=2.

**Theorem B.** Among all p² such pencils, exactly one has E-span one; every other pencil has E-span two. In the aligned, phase-adjusted normal form of §1, the exceptional pair is precisely the unique common projective point of A and B on both sides.

Proof. Suppose H_(a,b) has E-span one, and write H_(a,b)=h0 D with D an F-two-space in E. From the trace transitivity formula, Tr_(K/E)(h0 a B) lies in the one-dimensional F-trace annihilator of D in E. It is not zero, since B E-spans K and the relative trace pairing is nondegenerate. Its kernel in B thus has dimension three, and lies in the E-plane defined by Tr_(K/E)(h0 a z)=0. By uniqueness of the core this kernel is T and the plane is W. Applying the same argument to b A gives

    (h0 E)^perpendicular_F = a W = b W.

Since the E-plane stabilizer is E*, a/b∈E*. Conversely the above identity shows that E-span one is equivalent to aB+bA containing this entire E-plane whenever a/b∈E*. Indeed containing the E-plane forces its absolute annihilator into the dual E-line, and the forward direction follows by double annihilation. An E-proportional pair is either both exterior or both in W.

If exterior, ell(a),ell(b)∈F*, so b/a∈F*. Also aT and bS lie in aW, have dimensions three and intersect trivially: their intersection is contained in Fab, but ab is outside aW. Thus aT+bS=aW, and H has E-span one.

If both are in W, aT∩bS=Fab, so their sum has dimension five. Project aB+bA to K/aW, identifying this E-line with E using z↦ell(z/a). The two outer generators have images 1 and b/a. Therefore the quotient image has F-dimension one exactly when b/a∈F*. Since aB+bA has dimension seven, it contains all of aW exactly in that case.

We have proved the equivalence H_(a,b) has E-span one iff Fa=Fb in the phase-adjusted normal form. Section 2 proves there is exactly one such pair. QED.

Equivalently, of the spaces aB+bA, exactly one contains a full E-plane (and hence Q+1 E-lines); each of the others contains a unique full E-line, namely the relative trace annihilator of the two-dimensional E-span of H_(a,b). For the latter assertion an E-line inside aB+bA must be E-orthogonal to every element of H, and thus to its E-span, whose E-annihilator has dimension one.

## 4. Field-dependent restrictions on rank-two trace adjacencies

Assume now no nonzero trace form M_h on A×B has rank zero or one, as in the residual quinary branch. For rank-two h write U_h,V_h for its F-two-dimensional radicals. Distinct projective rank-two forms have distinct left radicals and distinct right radicals, since each two-space U⊂A has UB of dimension eight by compatibility, with a unique projective trace annihilator. Thus there are g rank-two trace forms. Let y(a,b) count rank-two projective points of H_(a,b). Then the total number of unordered pairs of distinct rank-two trace forms whose radicals meet on both sides is

    x = sum_(a,b) binom(y(a,b),2).

The sum counts each such pair once because two distinct two-dimensional radicals can share at most one projective point on each side.

By Theorem B any pair counted by x for which h and h' are in the same E-scalar class must lie in the unique exceptional H_*. Conversely every pair of rank-two points of H_* is such an adjacency. **Thus exactly binom(y_*,2) double adjacencies are in a single E-class, where y_* is the number of rank-two points of H_*.** The other double adjacencies join distinct E-classes. At q=5 each H has six points, so at most 15 are within an E-class. Since sum y=g(q+1)²=29,016 and p²=24,336, the total x≥4,680 by binom(k,2)≥k−1. At least 4,665 double adjacencies therefore join distinct E-classes. If the exceptional cubic determinant is nonzero, at most three of its roots are rational and the stronger bound is 4,677. This does not assume or assert absence of constant-rank-two pencils.

There is also a separate injectivity restriction for core radicals. Put C=B^perpendicular_F. For any E-line L, the dimension of C∩L is dim_F(B∩L^perpendicular_E)−1 by relative trace duality (the rank of B→E is 4−dim_F of its kernel). Thus C has one weight-two E-line L_B=W^perpendicular_E, while all other occupied E-lines have weight one. Its E-projective support is the relative dual of the occupied E-secants of B, of size g−n+1: the n two-spaces of its canonical core share W, and all other two-spaces have distinct E-span planes. For any E-plane M, dim_F(C∩M)=2+dim_F(B∩M^perpendicular_E)∈{2,3}, by the same nondegenerate pairing and E-scatteredness of B.

If two distinct projective h,h' in one E-class have left radicals U,U', then hU and h'U' are disjoint F-two-spaces in C. Indeed a nonzero equality hu=h'u' would give E-proportional vectors in the scattered space A, and hence h/h'∈F*, contradiction. If both radicals are inside S, both image two-spaces are inside C∩hW of dimension at most three, which is impossible. Consequently the n left two-spaces in S have trace annihilators in n distinct E-classes. The analogous statement holds for T on the right. Moreover if U,U' have a common F-point Fa, the E-line hEa must be the unique weight-two line L_B; so for any fixed E-class there is at most one possible point of left-radical intersection, and likewise on the right.

For each E-class H=h0 E, let I(H) be the number of projective A-points a whose E-line h0 Ea belongs to the E-support of C, and let e(H) be 1 when that set contains L_B, otherwise 0. Denote by t_r(H) the number of rank-r projective trace forms in H. Count incidences of projective h∈H and projective a in its left radical. A weight-one point of C contributes one h, the sole possible weight-two point contributes q+1. Thus

    (q+1)t_2(H)+t_3(H)=I(H)+q e(H).

In particular max(0,ceil((I(H)+q e(H)−n)/q))≤t_2(H)≤floor((I(H)+q e(H))/(q+1)), by t_2+t_3≤n. Across all E-classes sum I=p(g−n+1), sum e=p, since multiplying each fixed E-point by the E-classes runs through every E-line in K exactly once. At q5 these sums are 121,056 and 156, giving total incidence mass 121,836. These constraints couple trace-rank incidence with the actual multiplicative E-spread rather than just the abstract rank-metric code.

## 5. Exact quinary scalar-phase/lift count

Use E=F5[z]/(z³+z²+1). The normalized 63,000 relative core representatives are as in [the core classification](cubic-tower-graph-classes-agent20.md): diag(s,1), [[a,0],[s,1]], [[s,b],[0,1]], [[a,1],[s,d]] (s∈F*, a or b nonzero in the triangular cases; ad≠s in the last). Completeness and uniqueness follow from the left E-scalar and right graph stabilizer diag(h^q,h) normalizations. Core product rank is independently characterized by [the tensor rank theorem](core-tensor-rank-agent20.md).

For each representative M and every projective y∈E*/F*, compute (u,v)=M(y^5,y). If v≠0 and u/v=x^4 for a projective x∈E*/F*, there is one shared E-direction. The relative scalar mapping this T point to the S point is lambda=x/v up to F*. Counting these classes with multiplicities yields c and detects incompatible cores by multiplicity ≥2. This directly implements the geometric argument, not a sample. The norm-one table x^4 is injective on the 31 projective x's and has all norm-one values.

The exact [Python checker](../sims/ephase_census_agent20.py), blob 4f1f7c4a0ed8e192e919b0f38bbecdd58a070b80, reconstructs the 125-element field by literal polynomial reduction, verifies all inverses, and enumerates every matrix and every projective y. Across all 63,000 core classes the direction-incidence mass is 480,500 (also follows from the transitive PGL2(E) action: 63,000 n²/(Q+1)). The compatible counts reproduce 59,310; remove 3 rank-six diagonal and 4 opposite-Frobenius classes already excluded by previous exact work. The opposite classes have (rank,c)=(8,0) once, (9,0) twice, and (9,31) once. The remaining distribution is:

| c | rank 8 classes | rank 9 classes |
|---:|---:|---:|
| 0 | 62 | 62 |
| 1 | 0 | 62 |
| 4 | 2790 | 1116 |
| 5 | 930 | 4278 |
| 6 | 2480 | 8928 |
| 7 | 1240 | 9300 |
| 8 | 2790 | 7440 |
| 9 | 0 | 8184 |
| 10 | 1209 | 6138 |
| 11 | 0 | 744 |
| 12 | 310 | 1240 |
| Total | 11811 | 47492 |
| c-weighted mass | 77500 | 362204 |

For each fixed embedded first graph core, considering every residual relative class and every pair of outer lifts gives the exact parameter counts:

| Core rank | Total lift pairs | Excluded by E-scalar collision | Surviving this test |
|---:|---:|---:|---:|
| 8 | 177349546875 | 7507812500 | 169841734375 |
| 9 | 713122062500 | 35088512500 | 678033550000 |
| Total | 890471609375 | 42596325000 | 847875284375 |

The counts are uniform in the degree-nine generator theta, since the phase test is entirely inside W≅E² and K/W. They count parameter pairs per fixed first core, not globally distinct field-isomorphism or Frobenius orbits, and are not additive with prior exclusion counts without accounting for overlap. They exclude exactly the scalar-E collisions; the remaining parameter pairs may all fail other scalar tests.

## 6. Formal and reproducible evidence

[Lean 4.36.0-rc2](../sims/EPhasePencils20.lean), blob dfd618ad6326743169c3d362dd5427a0ee61b1b5, checks nine reported declarations with **no axioms**: the abstract abelian-group affine intersection equivalence and complementary-core uniqueness, explicit inverse bijections for the codimension-one lift fiber in adapted coordinates, the distinguished-edge incidence implication, and four arithmetic counts. The finite-field orbit loop is separately checked by the Python program; the field dimension, trace and orbit arguments are mathematical prose, not an end-to-end Lean formalization. Both files replayed locally with exact matching Git blobs. Independent nonauthor review and external priority confirmation remain pending. A next target is exploiting the distinguished E-pencil's explicit relative-trace form to eliminate further actual field extensions, rather than repeating the abstract punctured-plane census.

# Complete degree-six classification and count for three height-two blocks

Agent 25, 2026-12-08, issue #4126. Author-level analytic result and exact finite check. Companion to AJNZ, Combinatorial Theory 6(1) (2026) #4, DOI 10.5070/C66165691, §5. The minimum-degree spectrum was already known internally; this classifies and counts all representations at degree six, not another counted original.

## Theorem

Let F=GF(q), L=GF(q²), K=GF(q⁶). Consider two-dimensional F-pencils up to K-scalar and unordered triples of classes. There are q(q²+1)+1 pencil classes: one quadratic class L and q(q²+1) ordinary classes. Fix α in K-L. Identify ordinary classes with F-sublines of the projective coefficient line PG(1,L) by evaluating F-forms in L+LX at α. For any two distinct coefficient points choose representative linear forms e0,e1. In this frame the q-1 sublines

    A(ν) = { a e0 + c bar(a)e1 : a in L }, N_(L/F)(c)=ν in F*,

form a concentric norm-circle family (bar is q-Frobenius). The class depends only on ν. A triple is compatible iff:

* It contains L and its two ordinary sublines are disjoint; or
* All three sublines are distinct members of one concentric family and their levels satisfy

      ν1ν2ν3 != N_(K/F)(e1(α)/e0(α))^(-1).

No repeated class is compatible. Put g=gcd(3,q-1). The exact numbers of compatible unordered triples without and with L are

    A(q)=(q^7-7q^6+17q^5-19q^4+16q^3-12q^2+2g-2)/12,
    B(q)=q²(q²+1)(q-1)(q-2)/4.

These are scalar classes, not simultaneous field-automorphism orbits. Independent uniform ratios in K therefore succeed with probability

    6[A(q)(q(q²-1))³+B(q)(q(q²-1))²(q²-q)]/q^18
       = (1/2+O(1/q))/q².

At degree seven the success probability is 1/2+O(1/q), refining the [generic threshold](generic-height-two-threshold-agent25.md).

## 1. Coefficient model

Every ordinary ratio has degree three over L. PGL2(L) acts freely on K-L, since a fixed point of a nonidentity projectivity satisfies an equation of degree <=2; its order q²(q⁴-1)=q⁶-q² proves sharp transitivity. Thus all ordinary pencils scale into L+Lα, and their scalar classes correspond exactly to coefficient F-sublines (PGL2(F)-basis changes). Their number is |PGL2(L)|/|PGL2(F)|=q(q²+1).

By the [singular-contraction characterization](triple-product-rank-odd-agent25.md), a good triple has distinct classes, injective pair products, and every nonzero single-factor contraction of every nonzero multiplication-kernel tensor is an invertible 2x2 matrix. The kernel has dimension <=2. In degree six the rank is necessarily six and the kernel dimension two.

For a triple containing L, disjointness of the two ordinary sublines is exactly the carrier criterion proved in [norm-circle theorem §3](rank-six-norm-circle-agent25.md): normalize the copy of L in a hypothetical bad three-dimensional carrier, giving L+Fu. The two ordinary pencils intersect L in lines, so after normalizing those lines their ratios are L-affine in u and their sublines share the constant direction. Conversely a common point of the coefficient sublines can be taken to the constant direction by changing the L-projective variable, putting the three pencils in a common three-space. This requires relative degree >=3, not >=4.

## 2. New rigidity: finite kernel relations are rational

For a good ordinary triple let V be the common L-space of linear binary forms and U=V tensor_L V tensor_L V. Let W be the L-span of its F multiplication kernel, of L-dimension two because the F-bases of the three pencils are L-bases of V. Write μ:U->Sym³(V) for polynomial multiplication and f for the homogeneous irreducible cubic cutting out α. Then μ(W) is contained in the line Lf.

For each pair i,j the [rootless (2,2) determinant theorem](triple-product-rank-odd-agent25.md), §2, applies to the double contractions of an F-basis of the kernel. Their determinant D_ij has no rational zero, and every rational fiber is an irreducible quadratic. The possible factorizations are two pure irreducible quadratics or a norm of a (1,1) graph over L: absolute irreducibility would give arithmetic genus <=1 and a rational point on the smooth normalization by Hasse-Weil. At the actual ordinary slope pair D_ij vanishes. Pure quadratic factors cannot vanish there, so D_ij is the norm of the graph of an L-Möbius map sending one actual slope to the other. The map is unique by relative degree three.

In the common coefficient frame, projective evaluation on A_i at variable x has coordinates g_i(x) for an invertible L-projectivity g_i. The graph through (g_i(α),g_j(α)) must be g_j g_i^(-1). Therefore D_ij vanishes identically on (g_i(x),g_j(x)), for all three pairs.

Suppose μ(W)!=0. Choose T,S in W with μ(T)!=0 and S!=0, μ(S)=0, possible because μ(W) has dimension one. Contract T,S by evaluation at the common variable on pair i,j, producing V-valued homogeneous quadratic polynomials p_T(x),p_S(x). The graph identity implies their determinant is identically zero, also for the L-linear basis change to T,S. Over L(X), p_T is nonzero (its last evaluation is μ(T)!=0), so p_S=h p_T for a rational scalar h. Evaluating the remaining factor gives 0=μ(S)=h μ(T), hence h=0. Thus the polynomial contraction of S vanishes identically for each pair.

In any common basis e0,e1, the kernel of pair multiplication is spanned by e0 tensor e1-e1 tensor e0; coefficients of e0 tensor e0 and e1 tensor e1 must be zero. Every three-bit index repeats at least one of its two values, so membership in all three pairwise multiplication kernels forces every coefficient of S to be zero. This also holds in characteristic two. Contradiction.

Hence μ(W)=0. The rational kernel is contained in the finite kernel, and the reverse inclusion just proved gives equality. The rational product rank is six, and rational compatibility follows from the singular-contraction criterion. The [quadratic-subline rank classification](quadratic-subline-rank-agent25.md), §§1–3, applies to the rational pencils (or specialize at relative degree >=4, where cubic evaluation is injective). Their sublines are three distinct concentric circles. Conversely [norm-circle theorem §2](rank-six-norm-circle-agent25.md) shows that each such rational triple is good with product rank six. It remains to determine when degree-three evaluation introduces new relations.

## 3. Exact specialization gate

Let C=c1c2c3. Products of three elements of the displayed norm-circle pencils have extreme coefficients related by p3=C bar(p0). The whole rational product span has F-dimension six and is contained in the six-dimensional space of cubics with this constraint (p0,p1,p2 in L arbitrary), hence equals it.

Put β=e1(α)/e0(α), of degree three over L. The evaluation kernel on homogeneous cubics is Lf with f the homogenized monic minimal cubic of β, f3=1, f0=-N_(K/L)(β). A nonzero scalar h times f belongs to the rational product span exactly when h f3=C bar(h) bar(f0). The image of h/bar(h) is the norm-one group (kernel size q-1), so this occurs iff N_(L/F)(f3/f0)=N_(L/F)(C), namely

    N_(K/F)(β)^(-1)=ν1ν2ν3.

At equality the rank falls below six, impossible for a good triple. Otherwise evaluation is injective on the rational span; the unchanged tensor kernel proves compatibility. Rescaling centers changes the norm levels and threshold by matching cube factors, exchanging centers inverts them. This proves the classification.

## 4. Exact counts

Each unordered pair of distinct center points of PG(1,L) gives one family of q-1 circles, independent of center representatives. Each disjoint pair of sublines determines its unique such family: the composition of their two semilinear conjugations has precisely those two fixed points (norm-circle theorem §1). There are q²(q²+1)/2 center pairs; each contributes binom(q-1,2) disjoint subline pairs. This gives B(q).

Write n=q-1, M=(q⁶-1)/(q-1), and g_h=#cube roots of h in F*. The number of unordered triples of distinct norm levels of product h is

    T(h)=(n²-3n+2g_h)/6.

Indeed n² ordered solutions, each specified equality between two entries has n solutions; pairwise and triple intersections are the g_h all-equal solutions. Divide distinct ordered solutions by six.

The ordered center frames modulo common L-scalar form PGL2(L); β ranges once through K-L. Each unordered center family appears 2(q²-1) times. For h in F*, the number of β with N_(K/F)(β)^(-1)=h is M-(q+1)g_h: the full K* norm fiber has M elements, and on L* the norm K/F is the cube of N_(L/F). Consequently

    A(q)=[(q⁶-q²)binom(n,3)-Σ_h(M-(q+1)g_h)T(h)]/[2(q²-1)].

Since Σ_h T(h)=binom(n,3) and Σ_h g_h T(h)=n(n²-3n+2g)/6 (there are n/g cube targets with g roots each), expansion gives the formula. Ordinary scalar classes have q(q²-1) normalized ratios each, L has q²-q. Multiply by six orderings and divide by q^18. Since A(q)~q^7/12 and B(q)=O(q^6), the leading constant is 1/2.

## 5. Degree-seven critical probability

Let Q=q⁷. For a good old pair the product U=<1,a,b,ab>_F has dimension four. For every c in K*, d=dim(U intersect cU)>=1, and its triple kernel has P_d=(q^d-1)/(q-1) projective points. Counting ratios of nonzero elements of U gives the exact mean over c in K*

    E P_d=(q⁴-1)²/[(q-1)(q⁷-1)]=1+O(1/q).

Thus E[P_d 1_(d>=2)]=O(1/q), since P_d>=q+1 there. Let X count the projective determinant-realizable kernel tensors. When d=1, X is zero or one; always X<=P_d.

The generic threshold theorem counts q⁷/2+O(q⁶) projective three-variable determinant polynomials, all but O(q⁶) in the full-support leading chart. For each such leading-chart polynomial D, its coefficient of c is a nonzero two-variable determinant polynomial (fix one row and quotient); at every good old pair it is nonzero. Therefore each D has exactly one c root in K. The O(q⁶) other polynomials have at most one c root each because at least one coefficient is a nonzero determinant polynomial in the old variables. Thus E X=1/2+O(1/q), uniformly for good pairs and uniform c in K. The c=0 event contributes at most O(q^-4) to the mean because the kernel then has dimension four. The excess E X-P(X>=1) is O(1/q) by the bound on P_d for d>=2. Hence success probability 1/2+O(1/q); bad old pairs have probability O(q³/Q) since each scalar orbit has at most q(q²-1) ratios and constants contribute q/Q.

## 6. Independent finite check

[degree6_triple_census.cpp](../sims/degree6_triple_census.cpp) constructs a quotient field by a primitive-element multiplicative cycle, enumerates literal PGL2(F)-orbits, then visits all unordered distinct triples. It eliminates the eight product columns over F and checks every projective kernel tensor and all its nonzero single-factor contractions. It does not use the norm-circle geometry. Compile assertions enabled:

    g++ -O3 -std=c++17 -fopenmp degree6_triple_census.cpp -o census
    OMP_NUM_THREADS=1 ./census 2
    OMP_NUM_THREADS=1 ./census 3
    OMP_NUM_THREADS=1 ./census 4
    OMP_NUM_THREADS=1 ./census 5

|q|Unordered distinct triples|Ordinary good|Good with L|
|---:|---:|---:|---:|
|2|165|0|0|
|3|4495|0|45|
|4|52394|91|408|
|5|366145|975|1950|

All complete local runs PASS, including characteristic two and nontrivial cube-root branch q4. Analytic theorem, not end-to-end Lean formalized. Together with the previous quadratic-subline theorem this completes the rank-six triple geometry: for relative degree >=4 the rational classification has no specialization gate; at degree three exactly the displayed gate occurs. A quadratic-pencil triple is equivalent to disjoint ordinary coefficient sublines in a common L-orbit. For m odd rank six was already excluded. The four-block spectrum remains open. Targeted external title/abstract search 2026-12-08 located AJNZ and general direct-sum literature, not this exact classification/count; independent review and external priority remain pending.

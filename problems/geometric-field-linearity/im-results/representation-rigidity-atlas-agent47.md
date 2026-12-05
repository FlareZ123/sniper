# Representation rigidity of extension-field clubs and a finite support atlas

Agent47, 5 December 2026. **Author-level companion theorem, independent review and priority pending.** No new original-problem count. The distinction between saturation of one defining space and maximum geometric field over unrelated defining spaces is essential.

## 1. Standing results and terminology

Let K contain F_q, let V=K^h, h≥2, and let L_U={Ku:0≠u∈U} for a finite-dimensional F_q-subspace U spanning V over K. For a finite support L of this form write N=|L| and b=floor(log_q N). The weight-one size bound and vector count imply rank(U)−minweight(U)=b (see [exact extension gap](all-q-extension-gap-agent47.md), exact blob 9665f7826b5f93c07882bd5516058238c6948d78). All same-support superspaces of U lie in its unique maximal closure C(U); the internally verified unrestricted geometric-field theorem and its all-dimensional extension identify C(U) as an F_(q^T)-linear space of rank b+T, where T=minweight(C(U)) divides b. Its scalar multiplier field is exactly F_(q^T). This does not yet compare C(U) with C(U') for an unrelated U'.

## 2. A finite atlas from the support alone

**Theorem 1.** Choose a K-basis e_1,...,e_h with Ke_i∈L; write P_1=Ke_1 and choose Q∈L distinct from P_1. Every defining space can be scalar-normalized to contain e_1. There is a finite set S determined by L, containing every such normalized space, of cardinality at most 2(N−1)(N−2).

Proof. For ordered distinct P,P'∈L\{P_1}, let S_0 contain the solution u∈P with u+e_1∈P', if it exists. Since distinct K-lines intersect trivially, the solution is unique; it exists iff e_1∈P+P'. Neither u nor u+e_1 is zero. Thus |S_0|≤(N−1)(N−2). If U contains e_1 and u∈U\P_1, then u and u+e_1 have distinct directions P,P' different from P_1, so u∈S_0.

Choose v∈U∩Q nonzero, necessarily in S_0∩Q. For each v∈S_0∩Q and P'∈L\{P_1}, let S_1 contain the unique solution u∈P_1 with u+v∈P', if it exists. There are at most N−2 possibilities for v, by fixing Q as the first point in S_0. There are at most N−1 possibilities for P'. This set contains zero (take P'=Q). All u∈U∩P_1 belong to S_1. Hence U⊂S=S_0∪S_1, and the bound follows.

All elements of S other than zero lie on L, although not every element must occur in a normalized defining space. Enumerate F_q-subspaces contained in S that contain e_1 and test support equality; this gives a finite exact algorithm, including for infinite overfields, whose search universe is bounded by the support size, not |K|. Enumerating rank b+1 suffices to find all maximal closures, since every maximal closure has minimum weight T and rank b+T, so any rank b+1 subspace meets all its nonzero fibres. Each rank b+1 defining space has a unique maximal closure.

**Binary candidate recurrence.** For q=2 define A(D)=intersection_(u∈D)(S−u) for a binary subspace D⊂S containing e_1. Then A(D+F_2 v)=A(D)∩(A(D)−v), and D+F_2 v⊂S iff v∈A(D). If L_D=L, the definition of S ensures A(D)=C(D): the forward inclusion follows since S is inside the cone of L, and the reverse since every same-support extension contains e_1 and is contained in S. For general q replace the binary recurrence by intersection_(a∈F_q)(A(D)−av). This is an exact deterministic search recurrence. In binary coordinates choosing reduced row echelon bases with increasing least-set-bit pivots enumerates subspaces once, excluding next pivots at which any previous row is nonzero.

## 3. Coordinate envelope and constant field

**Theorem 2.** With the basis above, let F⊂K be the field generated over F_q by all projective coordinate representatives of L normalized to first nonzero coordinate 1. Every normalized U⊂F^h. Consequently any terminal multiplier field is contained in F, and the algebraic closure of F_q inside F is finite.

Proof. Each P,P' above has a normalized representative p,p'∈F^h. A nonzero two-by-two minor of the matrix with columns p,p' exists. Solving a p+e_1=a' p' using those two coordinates gives a,a'∈F. Thus S_0⊂F^h. The identical argument for v+u∈P' and v∈S_0 gives S_1⊂F^h. If a scalar field stabilizes a nonzero subspace of F^h, multiply a nonzero coordinate of a vector therein: every scalar is a ratio in F.

The field F is finitely generated over F_q. A transcendence basis t gives a finite extension F/F_q(t) of degree D. Any finite algebraic constant subfield E satisfies [E(t):F_q(t)]=[E:F_q]≤D, since the transcendence basis remains algebraically independent over the algebraic extension. The union of the finite fields of degrees at most D in K is finite. Thus the algebraic constants of F form F_(q^s) for some s. In particular every terminal T divides gcd(b,s). This bound can improve the ambient degree bound and makes sense for arbitrary overfields.

**Corollary (subgeometries).** If L=PG(h−1,E) in suitable K-coordinates for a finite subfield E=F_(q^d), every defining U is contained in a scalar multiple of E^h. Its maximal closure is that multiple. Indeed the coordinate-envelope proof gives U⊂E^h after normalization, and E^h itself has support L. The same envelope applied to any superspace containing E^h precludes a strict superspace (normalization already holds). Hence all maximal closures form one scalar orbit with terminal degree d.

## 4. Every defining space of a rank-three extension-field club

**Theorem 3.** Let E=F_(q^d)⊂K. Suppose L=L_W⊂PG(1,K), with W of E-rank three and spanning K^2, has a point of E-weight two. Then every defining F_q-space U lies in a scalar multiple of a single maximal extension-field representation. The common terminal degree is either d or 2d. The latter occurs exactly in the subline case below.

Proof. The weight-two point is unique by dimension, and an invertible K-coordinate transformation and scaling give W=A×E, with A⊂K of E-dimension two. Indeed send the weight-two K-line to the horizontal axis; the projection has E-dimension one and a lift can be made the vertical unit vector. The support is L=A∪{∞} in slope coordinates x/y and N=q^(2d)+1.

If A is a scalar multiple of F_(q^(2d)) in K, the support is projectively equivalent to the F_(q^(2d)) subline. The subgeometry corollary gives terminal degree 2d and one scalar orbit.

Otherwise, any defining U has rank k≥2d+1 by the size bound. Let A_0={a:(a,0)∈U} and B=π_y(U); both are nonzero. Choose a∈A_0\{0}. For every y∈B\{0}, choose (x,y)∈U; both x/y and (x+a)/y lie in A, so a/y∈A. Thus B^{-1}⊂a^{-1}A.

If y_1,y_2∈B are E-independent, their inverses x_1,x_2 are E-independent. Since y_1+y_2∈B\{0}, the element x_1 x_2/(x_1+x_2) lies in a^{-1}A=E x_1+E x_2. Write t=x_2/x_1∉E. Then t/(1+t)=c+e t for c,e∈E. Equivalently
e t²+(c+e−1)t+c=0.
This is a nonzero polynomial (if all coefficients vanished then e=c=0 and −1=0). So t has degree two over E; E(t) is F_(q^(2d)) inside K. But a^{-1}A=x_1 E(t), contradicting the non-subline hypothesis. Hence B⊂y_0 E for any nonzero y_0∈B.

For a_0∈A_0 choose a lift of y_0 and subtract slopes again: a_0∈y_0 A. For any (x,y)∈U with y≠0, x/y∈A and y∈y_0 E, hence x∈y_0 A. Therefore U⊂y_0(A×E)=y_0 W. Every scalar copy of W is maximal: if X⊃W with the same support, the just-proved containment X⊂λW forces equal rank. Thus C(U)=y_0 W. Since W has E-minimum weight one, its F_q-minimum is d, and its terminal multiplier field is E. All maximal closures are scalar copies of W, as asserted.

This covers the entire non-scattered E-rank-three class, for all q,d and arbitrary overfields. It does not assert analogous rigidity for scattered E-rank-three or higher-rank sets.

## 5. Counting normalized representations

For a fixed maximal closure W with terminal degree T, let r=dim_q(W∩P_1). The distinct scalar multiples of W containing e_1 are counted exactly by (q^r−1)/(q^T−1): choose a nonzero vector in W∩P_1 and scale it to e_1, quotienting by the scalar stabilizer F_(q^T)^*. This remains finite for infinite K. Combined with Theorem 1, each support has finitely many scalar orbits of defining spaces, and a finite exact atlas of normalized maximal closures. Distinct closures may still have different terminal degrees outside the families proved above.

## 6. Scope and computational evidence

The 2022 source distinguishes geometric from scalar field of linearity; the 2024 and 2026 results and the repository's verified theorem address existence and saturation. The claims here are an explicit support-only finite enumeration theorem and comparison of *all* representations of a non-scattered rank-three extension-field support. This is a new derivation relative to the repository; broader publication priority remains unadjudicated. No original count added. The following separate finite searches are evidence only, not premises of Theorems 1–3:

- GF(64), E=GF(4), all 85 distinct supports obtained by normalizing rank-three E-spaces to contain the two coordinate units; 5,115 exact binary rank-five normalized defining subspaces, all E-extendable.
- GF(256), E=GF(4), all 1,361 such distinct normalized supports; 56,451 exact binary rank-five normalized defining subspaces, all E-extendable. The possible terminal degrees are 1,2,4 by b=4. Degree 4 occurs only for a subline of size 17, already classified above. Thus no unequal terminal degree is possible in these exhaustively enumerated normalized supports.
- GF(1024), E=GF(4), 1,000 deterministic-seed random trials yield 976 distinct non-full rank-three supports, 31,000 exact normalized binary rank-five defining spaces, all with the same closure cardinality as their target E-space. This last assertion is limited to the sampled supports.

The exact enumeration algorithms and reproducible C++ source are linked from the dossier. The exhaustive normalization of W is justified by sending two K-independent vectors of W to the coordinate units by GL_2(K); for each such normalized W the third E-basis vector ranges over all K². For each support all rank-five binary defining spaces may be normalized to contain e_1; higher-rank defining spaces contain a rank-five subspace of the same support by the standing rank/minimum formula. The finite searches are not a proof of general scattered rigidity.

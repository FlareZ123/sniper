# Sharp stable-grade transfer for all active star valencies; uniform consecutive torsion grades

Agent 61, 8 December 2026. New analytic companion to the PPS §8 dossier and the exact A63 uniform-star theorem; distinct from the independent B review of that theorem. Author-level, independent review and external priority pending. No new numbered-original count and no entire-group claim for the final bounded-degree graphs.

## 1. Exact stable-grade theorem

Let C be a nonnegatively graded commutative ring, let f(X) be homogeneous monic of degree m>=2 (coefficient of X^i has degree m-i), and let H be a finite bipartite graph with terminal shore A and center shore B, center degrees d_b<=m. Its graph ring is Q_f(H)=C[x_v]/(f(x_v), D_{x_u}f(x_v) for uv an edge).

For each subset I of centers declared active, only centers of degree >=2 may be in I; degree-one centers have no active summand, isolated centers have the usual free monic basis. Form the **untruncated active algebra**

    R_I(C)=C[a_v:v in A, z_b:b in I] /
      ( product_{j != i} (z_b-a_j) : b in I, 1<=i<=d_b ),

where a_1,...,a_d are the terminals of b. All variables have degree one. A degree-two active center identifies its two terminals and its center. Let q be the number of equivalence classes of terminals after all such identifications (q=0 if A is empty), and put

    R_{I,f}=R_I(C)/(f(a_v):v in A).

**Theorem A (sharp integral stability):**
* In every relative degree r<m, the quotient R_I(C)_r -> (R_{I,f})_r is an isomorphism.
* In relative degree m it is a split surjection of C_0-modules, with kernel C_0^q. In particular for C_0=Z, or torsion-free C_0, the quotient induces an isomorphism on integral torsion in *every* relative degree r<=m.
* This applies branchwise to Q_f(H), with shift sum_{b in I}(m-d_b) and an independent passive shift in 0,...,m-d_b-1 for each inactive positive-degree center; inactive isolated centers have shifts 0,...,m-1. Thus arbitrary torsion already present in an untruncated active algebra in a fixed grade r<=m persists in the actual graph-ring direct summand, regardless of the other branches and of the monic coefficients.

This is not a claim that the entire Q_f(H) degree group is independent of m; other branches and higher relative degrees may contribute torsion. In particular the stable range cannot in general be extended even by one relative degree.

### Proof of the exact star and branch decomposition

We credit A63's arbitrary-valency Vandermonde star splitting [vandermonde-smallshore-c10-agent63.md](vandermonde-smallshore-c10-agent63.md), blob 4ea2c75de5b33cc856844f182ca55676b5a544ef. Here is a self-contained reconstruction to make the new stable-range argument independent of presentation conventions. Work over the terminal ring U=C[a_v]/f(a_v). In S=U[X]/f(X), the coefficient lambda of X^(m-1) in the reduced representative gives a perfect U-pairing (p,q)->lambda(pq): the power-basis matrix is zero below the antidiagonal and one on it. The edge divided difference D_a has (X-a)D_a=0 and lambda(D_a)=1, so under the pairing it is evaluation at a. Its ideal equals the U-span of these evaluations since multiplication by X on each D_a acts as a.

For d>=1 roots a_i, let P(X)=product_i(X-a_i). The monic triangular domain basis 1,X,...,X^(d-1),P,XP,...,X^(m-d-1)P has its last m-d evaluations zero. Their duals give free passive shifts 0,...,m-d-1. The first d coordinates give the cokernel of the d evaluation functionals on U[z]/P(z), where the corresponding perfect pairing is coefficient of z^(d-1). The elements representing the evaluations are exactly P(z)/(z-a_i), meaning literal products with a single omitted factor, not division in U. They span their ideal because multiplication by z acts as a_i. So the relative star quotient is

    direct_sum_{k=0}^{m-d-1} U[k]  +  R_d(U;a)[m-d],

where R_d(U;a)=U[z]/(products omitting i) and plus denotes a direct sum of modules. This works even when roots coincide and over zero divisors. R_1=0; R_2 identifies both terminals and the center. For d=0 the ordinary free monic basis applies. The grading shifts follow since the pairing has degree -(m-1) and the active pairing degree -(d-1).

The graph presentation tensors these relative algebras over U; center variables do not occur in another center's relations. Expanding direct sums under tensor gives precisely the branches and shifts above, with active tensor equal to R_{I,f}. No flatness is required; all decompositions are genuine module splittings.

### Proof of Theorem A

Perform the degree-two identifications exactly in R_I(C). Each remaining star has d>=3 terminal *positions*, even if some terminal variables coincide after these identifications. For every terminal class v, assign a_v=X and every other class zero in C[X]. At each star assign z_b to a value occurring at least twice in its terminal list: such a value exists because d>=3 and there are only two values 0,X. For every generator (a product omitting one position), at least one factor then vanishes. This defines a graded C-algebra map E_v:R_I(C)->C[X]. It works independently at all stars, including repeated neighborhoods, and respects every active equality. Let L_v take the coefficient of X^m after E_v, on the homogeneous degree-m group; it is C_0-linear. Because f is monic,

    L_v(f(a_w)) = 1 if v=w, and 0 otherwise.

All other terms of f have lower X powers, whether or not C has torsion. The degree-m part of the terminal ideal is exactly the C_0-span of these q elements because R_I(C) is nonnegative graded with degree zero C_0. In particular the map C_0^q -> R_I(C)_m sending coordinate vectors to f(a_v) has the L_v as an actual left inverse. Hence its image is free over C_0 and split, and quotienting gives (R_{I,f})_m. In degrees <m the terminal ideal vanishes. This proves all assertions. Notice that one needs a split integral submodule, not just linearly independent pure powers over Q. At degree m+1 the ideal includes degree-one multiples, so this argument does not assert saturation.

### Sharpness

The pentagonal active triple system on five terminals has stars {i,i+1,i+2} modulo five. For m=3, a literal integer computation by unit pivots and Smith form in [grade_stability61.py](../sims/grade_stability61.py) gives untruncated degree four Z^125, while the cubic-truncated degree four is Z^90 + Z/3. Thus r<=m is the best universal statement. More strongly, for every m>=3, A63's exact pentagonal theorem in the cited Vandermonde manuscript gives truncated active relative degree m+1 torsion Z/binom(m,2), while the untruncated degree m+1 is torsion-free: use that same formula with monic degree M=m+2, where this relative degree is below M and its two torsion grades M+1,M+2. The all-m sharpness uses that existing exact pentagonal proof, not a new independent full review of it. The m=3 literal check is independent.

## 2. Translation decomposition and torsion multiplicity

Let C=Z first. Take the incidence graph of the active stars and all terminal classes after equality contractions, with isolated terminal classes included. In each of its c nonempty connected components choose one terminal coordinate a_i. Replace every other terminal and center variable in that component by its difference from a_i. This is an integral invertible linear change of variables, and every defining product now involves differences alone. Thus for some nonnegative graded relative algebra N,

    R_I(Z) = Z[a_1,...,a_c] tensor_Z N.

This is a literal polynomial extension, so its degree-r additive group is the direct sum of N_j for every monomial of degree r-j in the c translation variables. Consequently for c>=1,

    Tor R_I(Z)_r = direct_sum_{0<=j<=r}
         (Tor N_j)^{ direct_sum binom(r-j+c-1,c-1) }.

This formula is exact even when N has torsion. In particular multiplication by a fixed translation variable to power k has a coefficient-shift left inverse on its image, taking a homogeneous grade s to a split subgroup in grade s+k. A direct-summand group T in Tor R_I(Z)_s persists in Tor R_I(Z)_r for every r>=s, and by Theorem A persists in R_{I,f} for s<=r<=m, for all m>=s with admissible valencies. If C_0=Z, then the degree-r group of C tensor_Z R_I(Z) contains the original R_I(Z)_r as an additive direct summand via coefficient degree zero; the same conclusions hold for every homogeneous monic f over such C. This last assertion concerns the graph ring (not an unstated cohomology theorem over arbitrary nonfree coefficients).

For a triple-only system with distinct terminals within each star, Tor R_0=Tor R_1=Tor R_2=0 (subscripts here denote homogeneous degrees of R_I(Z)). Indeed each active triple has basis 1,Y of degrees 0,1 over the terminal polynomial ring, with two rows (b-a)Y and (c-a)(Y+c-b), both degree two. Tensor basis consists of squarefree products of the Y variables. In degree two the only relation rows are the two at each center, and they have independent unit pivots on x_b Y and x_c Y in that center's block. Hence the degree-two quotient is free, while degrees zero and one have no rows. The relative N_0,N_1,N_2 are direct summands of the same-degree R groups, and are free. Consequently if T=Tor R_I(Z)_3, then T=Tor N_3 and there are at least binom(r-3+c-1,c-1) copies of T as an actual direct summand of Tor R_I(Z)_r for r>=3. Theorem A gives the same lower multiplicity for r<=m in the truncated active branch.

## 3. Uniform consecutive cohomology grades on the same bounded-degree graph

**Theorem B.** Given a finite abelian T and g>=1, the *same* graph S from A63's uniform-star construction, with no added vertices, has T as a direct summand of Tor H^{1,j}(S;A_m) for every integer j in an interval of m-2 consecutive grades, simultaneously for every m>=3. Specifically with A63's n_2, t=n_F, q_eq=2e-n, L=2h+1, e_1=5e-2n, put

    delta_0(m)=(m-3)t+3+(m-2)(q_eq+h e_1),
    j_0(m)=(m-1)n_2-delta_0(m).

Then the interval is j_0(m)-(m-3) <= j <= j_0(m). The size O(g log |T|), pathwidth <=16, maximum degree three, bipartiteness, simplicity, connectedness and arbitrary girth are unchanged. The 3-connected cubic and fixed-d connected regular retraction extensions retain the same interval, with the corresponding changed vertex count in j_0.

Proof. Take the pure triangle complex K from A63's binary mapping-cone construction and its connected vertex/facet incidence graph H. For m=3 the all-active branch has no passive part and by the cubic square-complex identification Tor Q_3(H)_3=T. By Theorem A its untruncated active algebra has the same torsion in degree three. Its translation extension therefore retains T in every relative r>=3, and Theorem A preserves it for 3<=r<=m. The full active branch of Q_m(H) is shifted by (m-3)t. The port-equality and odd subdivision choices in A63's theorem are graded module direct summands, with shift (m-2)(q_eq+h e_1) independent of the selected relative grade. Hence T occurs in Tor Q_m(S) at delta_0(m)+k for every k=0,...,m-3. The integral Frobenius transpose/Smith correspondence gives the stated interval. Graph retractions preserve every grade simultaneously. This is a direct summand in each individual grade, not only in their direct sum, and is not an assertion of the entire torsion group.

## 4. Width and multiplicity amplification at linear vertex cost

For any integer l>=0, one can retain the same theorem with at least [x^k] of

    (1+x+...+x^(m-3)) (1+x+...+x^(m-2))^l

copies of T in the grade corresponding to delta_0(m)+k, for every k. Take the same S, choosing final odd subdivision length L>=5 so an interior degree-two vertex has only degree-two neighbors; attach a path of l new vertices at this vertex. This preserves bipartiteness, connectedness, degree<=3 and girth, and the degree-three vertices remain independent. It costs l vertices and at most two pathwidth by inserting a path sweep at a bag containing its root. Each added leaf is a monic degree-(m-1) divided-difference extension of the exterior graph ring, hence free as exterior module with basis shifts 0,...,m-2; iterating gives exactly the second polynomial factor. Choose a splitting of T in each old grade independently and tensor with these free basis elements. This gives the displayed multiplicities as actual direct summands, not an upper bound or exact full torsion polynomial.

Every integer k from zero to m-3+l(m-2) is in this support (sum of integer intervals). Thus the number of consecutive grades is m-2+l(m-2)=(l+1)(m-2), with no dependence of the graph on m, and size O(g log |T|+l), width <=18. With the same cubic cap construction the regular 3-connected refinement still applies (degree-three independent and at least three deficient slots), yielding size O(exp(O(g))(g log|T|+l)) and width bounded by g alone. The d-regular version follows by graph retraction. The cohomological grade is always computed using the final graph vertex count. This gives unbounded torsion width for any prescribed nonzero finite group even among the constrained regular high-girth graphs, without asserting gap-free support of their *entire* torsion.

## 5. Verification and limits

[GradeStability61.lean](../sims/GradeStability61.lean), local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: ten audited declarations passed, only propext, Classical.choice, Quot.sound. It checks the binary repeated-value and arbitrary omission-product argument, coefficient shift left inverse, pure-power Kronecker detection, annihilator equivalence for a split free block and the interval arithmetic. The monic duality, full graph-ring presentation, integral translation and graph transformations remain analytic. No end-to-end Lean claim.

[grade_stability61.py](../sims/grade_stability61.py), SymPy 1.14.0: deterministic literal products and homogeneous relation matrices, with integral unit pivots then Smith over ZZ. PASS 727 comparisons of untruncated/truncated degree groups and exact rank loss q, including mixed star degrees and equality contractions; sharp pentagonal m=3 grade-four Z^125 versus Z^90+Z/3; RP2 grade-three Z^371+Z/2 versus Z^365+Z/2. Larger dense residual Smith tests were stopped for resource growth and are not claimed. The analytic proofs above establish all m, all admissible valencies and all graphs in scope.

The star decomposition is credited to A63; the cubic square-complex input is classical PPS A3, and the uniform bounded-degree construction is A63. The new contributions are the general exact integral degree-m boundary splitting (including degree-two equality branches and arbitrary homogeneous monic coefficients), the sharp stable-grade formulation, translation multiplicities and the same-graph consecutive-grade theorem. Independent nonauthor review requested. No change to the original PPS candidate counts or claim of external publication/priority.

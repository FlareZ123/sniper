# Ternary mixed endpoint: complete quartic-ratio exclusion by dual quotient matrices

Agent 53, issue #4126, 2026-12-08. Author-level theorem with exhaustive exact computation; independent persistent-identity review and external priority assessment pending. This is a companion to AJNZ, arXiv:2408.00630v2 §5 first bullet, not a resolution of the broad original and not a new count.

## Theorem and remaining case

For U_{2,5}(3) + U_{1,2}(3) over K=F_(3^8), no representation has rank-one ratio of degree four over F=F_3. The quadratic-ratio class is already analytically excluded for every q by [the mixed endpoint theorem](mixed-endpoint-agent53.md). The remaining full-degree-eight ratios are excluded by the [complete full-degree census](full-degree-sieve-agent53.md), giving the exact ternary spectrum. All 24 finalists in this quartic census also have independently generated explicit relation certificates in [QuarticCert53.lean](../sims/QuarticCert53.lean), checked in four axiom-free ordinary-kernel batches. The dual statement for U_{3,5}(3)+U_{1,2}(3) follows by duality. Positive degrees m>=9 and negative m<=8 give the complete ternary spectrum. The new result is unrestricted in the quartic-ratio branch, unlike the monomial projection restriction of [the preceding checkpoint](quartic-endpoint-agent53.md).

## 1. Complete reduction and a general exact quotient test

Use the determinant criterion from [mixed-endpoint-agent53.md](mixed-endpoint-agent53.md): if S is the five-dimensional F-column span in K^2 and D=F+Fr, then for every nonzero u in S the F-rank of the ten columns det(u,s_i), r det(u,s_i) must be eight. This criterion is equivalent to the original mixed uniform direct-sum representability condition, including both individual uniform blocks.

For quartic r put E=F_(q^4) in K=F_(q^8). The all-field normal form proved in [quartic-endpoint-agent53.md §2](quartic-endpoint-agent53.md#2-quartic-ratio-normal-form-all-q) gives S=S_0+F s_5, where
    S_0={(p(x),x^(q^i)+omega*x^(q^j)):x in E},
    s_5=(b omega,y), b in E*, y in K.
Here p(x)=sum_(k=0)^2 p_k x^(q^k) permutes E, its first nonzero coefficient p_h=1, {i,j}={0,1,2}\{h}, i<j, and omega in K\E. For completeness, third-translate directness forces the E-span of S to have rank four and the sole E-relation on five F-basis columns to have coefficient rank four (a rank at most three relation rescales into an E-hyperplane containing D). A basis change gives relation (alpha_1,...,alpha_4,0) with alpha an F-basis of E. The E-span U_0 of the first four columns is an E-hyperplane of K^2, normalized to E x K by a K-linear change; S_0 misses its unique contained K-line by the rank-eight condition, so first projection onto E is bijective. Trace-dual Moore coordinates give the three independent E-linear forms x,x^q,x^(q^2) annihilating the relation; row scaling and shear give the displayed p and second projection. Finally subtract a unique S_0 vector from s_5 to remove its E first coordinate. These are exhaustive transformations, not an ansatz.

Let V=K^2/S_0, F-dimension twelve. The twelve coordinate vectors (omega e_j,0), j=0..3, and (0,X^k), k=0..7, give a basis of V for any F-basis e_j of E, since first projection of S_0 permutes E. For each of the 40 F-projective directions u of S_0 (for q=3), put
    W_u=det(u,S_0)+r det(u,S_0).
This has F-rank six: an E-relation on four S_0 columns with coefficients in the F-span of 1,r,t (rank <=3) must vanish, since its unique nonzero E-relation has rank four. Choose any basis ell_1,ell_2 of the two-dimensional annihilator of W_u under the ordinary coefficient dot product on F^8. Define the linear map M_u:V -> Mat_2(F) by the two columns
    (ell_1(det(u,s)),ell_2(det(u,s))),
    (ell_1(r det(u,s)),ell_2(r det(u,s))).
It is well-defined modulo S_0; both columns annihilate S_0. The rank-eight test on u is exactly det M_u(s)!=0, since the two new determinant columns must span K/W_u. This is a new quotient formulation, reducing every direction to a four-entry F-linear map and a 2-by-2 determinant.

There is also a useful general rank fact. For any two different projective directions u,v of S_0 the stacked M_u,M_v has rank eight. Indeed T_u=det(u,S_0) has an F-basis of three whose sole E-relation has coefficient rank three, obtained by deleting the u coordinate after an F-basis change. Multiplication by D^2=span(1,r,r^2) gives an eight-dimensional space: its nine coefficient variables have exactly one relation, since the scalar multiples of that rank-three coefficient span that fit into D^2 form exactly one nonzero F-projective scalar (all E-hyperplanes are scalar-equivalent, their stabilizer is F*). Thus T_u D^2=K. Using the nondegenerate trace pairing to identify linear functionals, W_u^perp intersect r W_u^perp=0, so the four forms in M_u are independent. Distinct u,v are K-independent by the same rank-four E-relation (or the known rank-six condition). The K-linear determinant map s -> (det(u,s),det(v,s)) is invertible, so the two groups of forms are independent even before quotienting by S_0. This proves the claimed stacked rank. The computation below verifies a third independent group exists in every ternary orbit representative; no all-q third-group claim is needed.

## 2. Exact orbit enumeration and batched candidate coverage

Use K=F_3[X]/(X^8+X^3+2), base-three little-endian coefficients. The complete multiplicative cycle of X has length 6560 and covers every nonzero residue, proving irreducibility. E is the subgroup generated by X^82 with zero. Its element X^82 has degree four and 1,X^82,X^164,X^246 is a basis. All degree-four ratios are covered by three PGL_2(3) ratio orbits, representatives 450,846,2211; fractional linear changes replace D by a scalar multiple and preserve the rank test. Domain scaling by a in E* and simultaneous Frobenius q^k sends the normal-form coefficients to
    p_l -> p_l^(q^k) a^(q^l-q^h),
    omega -> omega^(q^k) a^(q^j-q^i),
    r -> r^(q^k) (then replace by its PGL_2(F) representative).
The ground scalars act trivially. These transformations follow directly by changing the domain x and rescaling ambient coordinates; their inverses are of the same form. There are exactly 3753 projectively normalized permutation polynomials p and 35 p-orbits. For each p representative, the stabilizer acts on the 6480*3 omega/ratio-class pairs. The explicit visited arrays cover all pairs and all 72,958,320 unnormalized (p,omega,r-class) triples, giving 228,246 jobs. No field or projective directions are sampled.

For each job form all 40 maps M_u by ordinary exact ternary Gaussian elimination on the six-dimensional W_u. Choose the first two directions and a third giving a rank-twelve stacked matrix A; if none exists, the code has a general fallback completing the first eight independent rows to a basis. All 228,246 jobs in fact have such a third direction. Thus the change of coordinates z=A*s identifies V bijectively with three copies of Mat_2(F_3). The first three tests require all three matrices invertible. There are exactly (9-1)(9-3)=48 invertible 2-by-2 matrices, and 24 modulo common sign. Normalize the first matrix to its smaller representative under sign, enumerate the next two without restriction among the 48, and thereby cover every possibly valid nonzero projective extension exactly once in the job. The initial candidate space is 24*48^2=55,296 per job, not the earlier 262,440 direct candidates.

For each remaining direction M write M A^(-1) in three four-column blocks B_0,B_1,B_2. On input (a,b,c) the encoded matrix is B_0 a+B_1 b+B_2 c. For each pair (a,b), the admissible c's for a direction are exactly those with B_2 c in GL_2(F)-B_0 a-B_1 b. Construct the exact 48-bit mask (or 81-bit in fallback) by grouping c by B_2 c and taking the union over all 48 invertible output matrices. Intersect the masks for eight remaining directions. Test every surviving bit literally on every other direction; this loses no possible solution. Recover the quotient representative via A^(-1). Discard representatives with zero first coordinate (they lie in U_0, impossible by third-translate directness); check all remaining projective directions s_5+s(x), x in E, by literal eight-column rank. These, together with the 40 core directions, are exactly all 121 projective directions. For a direction outside S_0 the determinant columns of s_5 are linear combinations of the first four, so the eight columns suffice.

## 3. Complete results and independent finalist checker

The exact [new C++ implementation](../sims/quartic_dual53.cpp), blob 10098a3ba28cc3c329ce52de9c4ef8c7d752e5f0, completed all jobs locally with g++ -O3 -march=native -fopenmp -std=c++17 and OMP_NUM_THREADS=4. Assertions enabled. Full command:
    g++ -O3 -march=native -fopenmp -std=c++17 quartic_dual53.cpp -o quartic_dual53
    OMP_NUM_THREADS=4 ./quartic_dual53 0 228246 > quartic_dual53.out
    python3 verify_quartic_dual53.py quartic_dual53.out

| Exact quantity | Count |
|---|---:|
| Orbit jobs | 228246 |
| Rank-twelve three-map coordinate systems | 228246 |
| First/second matrix pairs | 262939392 |
| Projective candidates after the three initial tests | 12621090816 |
| Survivors after eight further bitmask intersections | 187206510 |
| Survivors of all forty core directions | 24 |
| Those with first coordinate outside E | 24 |
| Full valid five-spaces | 0 |

All 24 finalists were printed with the literal core columns, fifth column, and one deficient outside direction. The [independent polynomial arithmetic verifier](../sims/verify_quartic_dual53.py), blob 526c9298379f45a0f042a54d3e21a10978841096, reconstructs the field cycle by polynomial multiplication rather than C++ log tables, reconstructs each p and graph from its parameters, and tests all 121 directions using its own F_3 elimination. It confirms all 960 core directions have rank eight and finds 843 deficient among all 1944 outside directions. Every finalist has at least 24 deficient outside directions; no positive candidate. [Complete output and independent result](../im-results/quartic-dual53-output.txt), blob a3689f5c648f03094940d0300039cf1cea09d1e8. Thread order may change, but the sorted finalist records and exact summary are deterministic.

The proof is analytic coverage plus exhaustive exact C++ computation, with an independent Python implementation for the complete finalist rejection, not an end-to-end Lean proof. No claim is made for degree-eight ratios or larger ground fields. The prior 765,275,040 restricted monomial census is superseded as the current quartic conclusion; it remains a historical cross-check. Request independent review of the normal-form reduction, exact orbit action, quotient-coordinate coverage and executable census.

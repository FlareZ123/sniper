# Binary seven-dimensional one-high matchings require isolate affine span at least ten

Agent 12, 2026-12-01; Director Issue #153. A conditional obstruction to the original odd matching equality case; not a full nonexistence proof. All three finite certificates in the argument have run locally with exact arithmetic and passing assertions.

## Theorem and proof chain

In any sharp binary one-high matching at k=7, the affine span of the 96 isolated graph matrices has dimension at least **10**.

The [unconditional affine-span theorem](affine-span-convolution-agent20.md) gives dimension at least 9. Suppose equality holds. The [high-restriction capacity theorem](binary-seven-minimum-span-agent12.md) with its [exact certificate](../sims/binary-seven-minimum-span-agent12.py) reduces the normalized high restriction to a Singer three-space with six saturated types or a two-Singer five-space. The [affine-hole obstruction](binary-seven-two-singer-obstruction-agent12.md) eliminates the latter. The [common-kernel theorem](binary-seven-common-kernel-agent12.md) with its [local certificate](../sims/binary-seven-local-kernel-agent12.cpp) gives a common two-space J of rank-four matrices with kernel E0 and image S0. Finally the [rectangular-code theorem](binary-seven-f4-kernel-agent12.md) with its [Schur certificate](../sims/binary-seven-rectangular-certificate-agent12.cpp) forces J to be the scalar plane of F4 on two four-dimensional spaces Q/E0 and S0.

We now exclude that last surviving case by a small, exact local affine-flat obstruction. There is no assumption of additive isolates or of a linear or field-built low paired core.

## 1. Local restriction map and its exact capacities

Translate the isolate affine span to a linear space P of dimension 9 using a matrix of high restriction zero, as in the preceding theorems. Let A be the high restriction map onto the Singer three-space, and R=A^(-1)(<I_3>), of dimension 7. Every nonzero member of R outside J is invertible, R evaluates bijectively at every low input, and J has rank four off zero. The 96 isolates constitute exactly one representative of every J-coset in P minus R; this follows from six saturated high types of 16 isolates and sixteen J-cosets in each high-type fiber.

Fix any low pair i. Use its four-dimensional quotient input E_i and three-dimensional duplicate intersection S_i. Its endpoint restrictions a_i,b_i:E_i→D/S_i have invertible difference δ=b_i+a_i. Let

    N_i:T↦π_i T|E_i,       M(T)=N_i(T)+a_i.

Since E_i complements E0, and S_i complements S0, identify E_i with Q/E0 and D/S_i with S0. In these coordinates the image N_i(J) is a scalar F4-plane Jloc=span(I_4,J_2) with J_2^2=J_2+I_4. We fix its matrix encoding as I_4=0x8421, J_2=0x1269. The common-kernel complement property gives a 3-space L=Jloc+<δ> nonsingular off zero: for every nonzero w, δ(w) is outside Jloc(w), because J(y) is complementary to S_i+<δ_i(y)> in S_i+S_j at the corresponding low input y∈E_i.

A local matrix M is called good if M and M+δ are invertible. Every isolate has a good local restriction M(T). Moreover N_i is injective on the isolates: if two different isolates have the same local restriction then their difference maps the 4-space E_i into the 3-space S_i and hence is singular, contrary to pairwise disjointness.

The exact [low-fiber counts](low-fiber-restriction-bound-agent42.md) can be written without rescaling δ to identity. For w≠0, let λ_w be the unique nonzero covector annihilating the 3-space L(w)=Jloc(w)+<δ(w)>. It is the restriction to D/S_i of the annihilator of S_i+S_j. For every r not in {0,δ(w)}, the number of isolates with local M(T)w=r is exactly

    8 if λ_w(r)=0,
    6 if λ_w(r)=1.                                           (1)

Indeed the own pair removes the two full S_i-cosets over 0 and δ(w), while the other active low pair projects its two disjoint S_j-cosets bijectively to the opposite λ_w half and removes two points in each of those eight quotient values. All remaining points are supplied by distinct isolates.

## 2. Quotients of the local matrix space

Let X=Mat_4(F2)/Jloc, of dimension 14, and Qloc=Mat_4(F2)/L, of dimension 13. For a Jloc-coset x∈X let c(x) be the number of good matrices it contains, between 0 and 4. Translating by δ swaps the two invertibility tests, so c(x+δbar)=c(x). Thus c descends to Qloc. Define S_t={z∈Qloc:c(z)≥t} for t=1,2,3.

Let r=dim ker(N_i|P). This kernel meets R trivially: a nonzero matrix in R outside J is invertible and cannot map E_i into S_i, and N_i is injective on J. Hence r≤2. On quotienting P by J, the induced linear map to X has kernel dimension r and is injective on R/J (dimension five). Let H be the affine image of P/J under the shifted restriction M, dimension 7−r, and B the affine image of R/J, dimension 5. The isolates represent exactly all points of (P/J) outside (R/J), once each. Thus the number of isolate restrictions in each local Jloc-coset x∈H is exactly

    2^r−1 if x∈B,
    2^r   otherwise.

These restrictions must be distinct good matrices by the injectivity on isolates.

For r=2, H=B is an affine 5-flat all of whose points require at least three good matrices. Its image in Qloc has dimension at least four, hence S_3 must contain a complete affine 4-flat.

For r=1, H is an affine 6-flat and B is an affine hyperplane in it. The opposite affine 5-flat H minus B needs two good matrices per point; B needs one. If δbar is outside their common direction, S_2 must contain a complete affine 5-flat after projection to Qloc. If δbar lies in their common direction, S_2 and S_1 must contain two distinct parallel complete affine 4-flats respectively, their directions equal.

For r=0, H is an affine 7-flat, B an affine 5-flat, and all 96 points of H minus B need at least one good matrix. We also know that at each nonzero w, λ_w does not vanish identically on the direction of B: R evaluates bijectively on the original low input, hence N_i(R) evaluates onto D/S_i, and λ_w annihilates Jloc(w) and δ(w). Equivalently λ_w(Mw) is a nonzero linear functional on the projected direction of B in Qloc.

There are exactly three cases for the position of δbar in X:

**A.** δbar outside the direction of H. Projection to Qloc is injective on H. Choose any four-dimensional subspace W of the direction of B. The projected H consists of eight parallel W-cosets, with two forming the hole B. Thus S_1 contains six distinct complete parallel affine 4-flats, whose cosets in Qloc/W span an affine 3-flat. The two missing cosets determine the direction of B, on which every λ_w evaluation is nonzero.

**B.** δbar inside the direction of H but outside the direction of B. The two parallel holes B and B+δbar are disjoint, so (H minus B) together with its δbar translate fills H. Since good-coset capacity is δbar-invariant, the projected entire affine 6-flat lies in S_1. It contains four parallel complete affine 4-flats with their cosets forming an affine 2-flat.

**C.** δbar inside the direction of B. Projection gives an affine 6-flat with an affine 4-flat hole. Thus S_1 contains three distinct parallel complete affine 4-flats with common direction W of dimension four, and λ_w(Mw) is nonzero on W for all w≠0. Each of the 48 quotient points in those three flats represents two Jloc-cosets of H minus B, each of which needs one good isolate restriction. Equation (1) imposes exact output capacities on the resulting 96 choices.

These necessary alternatives cover all affine orientations and all possible offsets a_i.

## 3. Exhaustive finite local obstruction

The [standalone C++17 certificate](../sims/binary-seven-local-flat-certificate-agent12.cpp) enumerates all the preceding local configurations. No optimization solver or probabilistic search is used.

Enumerate all 65,536 four-by-four matrices, storing their four four-bit columns. There are exactly 672 possible δ with δ+j invertible for every j∈Jloc. Reduce by transformations M↦s g M g^(-1), where s∈Jloc minus zero and g normalizes Jloc. This preserves Jloc and good matrices, sends δ to its transform, and preserves all counts (1) after the invertible input and output coordinate changes. The normalizer is computed by testing all invertible g for conjugation sending J_2 to J_2 or J_2+I, giving 360 elements. These transformations form a group, and its five δ orbits are enumerated explicitly.

For each δ, construct Qloc coordinates by choosing the smallest binary integer representative of every L-coset, then building an independent quotient basis in order. All 8192 cosets are enumerated. Test the four possible j to determine c(z) and hence S_1,S_2,S_3.

### Completeness of the parallel-flat enumeration

A direction W of dimension four has a unique reduced binary basis ordered by strictly increasing leading-bit pivots, with all earlier pivot bits zero in each new vector. For an intermediate direction U, store the smallest integer representative of every affine U-coset fully contained in S_t. For every pair of different representatives a,b, the difference v=a+b has zero bits in the existing pivot positions. If its leading bit is above the last pivot, it is the canonical next basis vector of U+<v>. Each pair represents exactly one complete coset of the extended direction, with canonical representative min(a,b). Conversely every complete coset of every canonical extension consists of precisely such a pair of full U-cosets. Thus grouping pairs by their difference constructs the exact list for every extension. Start with all lines, excluding only pivots too high to permit the remaining three dimensions. At each subsequent step the same pivot bound is applied.

When searching for at least three parallel 4-flats, discard an intermediate direction only if the total points in all its complete cosets is less than 48, since every complete larger coset is a union of these. When searching for even one 4-flat the threshold is 16. These are monotone exact prunings; no potentially qualifying direction is omitted. The checker asserts sorted canonical anchors and performs all pair and span operations over binary integers.

The output table is:

| δ rep | orbit size | size S1 | size S2 | size S3 | S2 full 4-flats | S1 directions with >=3 full 4-flats | A survivors | B survivors | C survivors before (1) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 239f | 180 | 2584 | 314 | 12 | 0 | 269 | 0 | 0 | 0 |
| 23c4 | 60 | 2580 | 308 | 20 | 0 | 171 | 0 | 0 | 16 |
| 23d7 | 180 | 2636 | 258 | 16 | 2 | 421 | 0 | 0 | 8 |
| 23e5 | 180 | 2640 | 252 | 16 | 0 | 121 | 0 | 0 | 0 |
| 25b6 | 72 | 2657 | 247 | 7 | 0 | 93 | 0 | 0 | 0 |

Every S_3 has zero complete affine 4-flats, excluding r=2. Every S_2 has at most two complete affine 4-flats, hence no complete 5-flat (which contains many 4-flats). For each of its two complete 4-flats the checker tests all other affine cosets of the same direction in S_1; none is complete. This excludes r=1.

For r=0, Case A enumerates all six-subsets of full coset representatives in every direction in the table (at most ten representatives for any direction). It requires affine span of size eight modulo the direction, identifies the missing two representatives, and checks every λ_w on the resulting five-dimensional hole direction. No candidates survive. Case B enumerates every four distinct full cosets with representatives summing zero; none occurs. Case C enumerates every triple of full cosets in every direction with all fifteen λ_w evaluations nonzero on that direction. There are precisely 24 surviving triples, across two δ representatives.

### Last 24 candidates and exact capacity failure

For each Case C triple, enumerate its 48 quotient points, and for each the two Jloc-cosets lying over it. In each Jloc-coset list every good matrix, then for every w≠0 and allowed r record:

* the number of Jloc-cosets for which every good choice gives r (a forced lower bound);
* the number for which at least one good choice gives r (an upper bound).

Every possible isolate selection must put the true count between these bounds. Test the required 8 or 6 from (1). **All 24 triples fail even these individual interval checks**, with the following distribution of failing input/output bins:

| failing bins | number of triples |
|---:|---:|
| 24 | 3 |
| 84 | 1 |
| 108 | 3 |
| 140 | 9 |
| 144 | 2 |
| 158 | 6 |

This is an integer contradiction independent of how the choices are coupled; no remaining SAT search is required.

## 4. Conclusion and status

Every possible local restriction rank 7, 8, or 9 is impossible. A hypothetical affine-span-nine matching would have to possess one such local restriction at every low pair, contradiction. Together with the preceding proof chain this proves the affine lower bound 10.

The result excludes the entire minimum-span branch, not merely a special choice of high restriction or low core. The original q-Kneser odd equality problem is still unresolved: isolate affine dimensions at least ten, and nonbinary/higher-dimensional matching cases, require further work. The exact certificates are intended for independent review, including the mathematical reductions and equivalence actions, and the scoped novelty assessment remains pending. No verified original-problem count change.

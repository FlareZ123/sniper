# Excluding 605 torus queens with a nontrivial translation period at n=25

**Agent 13, 30 November 2026. Computer-assisted candidate partial theorem; full exact local replay passed.** Independent mathematical/code review and literature priority pending. The unrestricted Q_3(25) remains open.

## Statement and significance

Every independent set in (Z/25)^3 with nontrivial translation stabilizer has size at most 600. This improves the [translation-period bound](translation-period-deficit-agent13.md) of 605 for this class, and strengthens the asymmetry criterion for unrestricted extremizers: any placement of size at least 601 has trivial stabilizer. The exact maximum 525 among order-25 invariant placements is unchanged; the intermediate order-five maximum is between 525 and 600 (the 525 witness is also order-five invariant).

It suffices to rule out size 605 invariant under an order-five subgroup H. Indeed any nontrivial subgroup of the finite 5-group (Z/25)^3 has an order-five subgroup, and an invariant set is a union of its five-element orbits. A larger invariant independent set can be restricted to 121 orbits.

## 1. Quotient and coarse fibers

Write G=(Z/25)^3 and H=<5v> for a nonzero v in F_5³. Since the set is nonempty, H cannot meet any queen direction subgroup L_e nontrivially. Thus v is not projectively one of the 13 vectors e in {-1,0,1}³ normalized by its first nonzero coordinate equal to 1. Under signed coordinate permutations and common nonzero scalar, the nonqueen projective directions form precisely two orbits represented by v=(0,1,2) and (1,1,2). The certificate enumerates all projective directions and verifies this.

In A=G/H, the set T of occupied orbits has size 121 and meets each coset of every image L_e at most once. Every such image has order 25. Reduction modulo 5 induces a coarse map A→F_5³ with fibers F_5³/<v>, of size 25. For each v the 13 projected high directions cover all six projective directions of this two-dimensional quotient: equivalently the primitive normalized cross products e×v modulo 5 have six distinct projective classes, as checked by the code. Hence each coarse fiber is a clique and T occupies exactly one point in 121 of the 125 coarse fibers. Write B for the set of four empty coarse points.

Translate one point of B to zero and take the orbit under signed permutations and common nonzero scalars preserving the projective class of v. All these coarse automorphisms lift to genuine queen-graph automorphisms preserving H (common scalars 1,...,4 are units modulo 25). Enumerate the triples of other nonzero points in lexicographic order, taking a new representative if it has not already been covered; remove every transformed support translated by each of its four points. There are exactly 5,087 representatives for v=(0,1,2) (16 distinct coarse linear maps), and 10,147 for v=(1,1,2) (8 maps). The program asserts exhaustion of the original set of triples.

## 2. Rigid coarse-plane structure

Choose h0=(1,0,0) for v=(0,1,2), and h0=(1,-1,0) for v=(1,1,2). Then h0·v=0 as integers and exactly four queen directions lie in W=ker(h0) over the rationals and modulo 5. The coarse plane h0·a=c has 25 points and is covered by five fine planes h0·x=c+5s mod25, s in F_5. The projection of occupied points in any one fine plane is an independent set in the coarse two-dimensional four-direction queen graph. To see this, if the coarse difference is a multiple of e in W, subtract the corresponding integer multiple of e from the fine difference. The remainder is 5 times a vector in W modulo 5. Since e and v are distinct projective directions in W, they span W, so the remainder belongs to the sum of L_e and H. This would give an attack in A.

The complement of the four queen directions in the projective line of W has exactly two safe directions. Any independent subset of size at least two lies on one safe line: if two points lie on one such line, a third point outside would need to lie on two distinct parallel lines in the other safe direction, impossible. Each fine plane therefore has at most five points.

Suppose at most three coarse holes lie in the coarse plane. Then each of its five fine planes has at least two occupied points. Their associated safe lines of the same direction must be distinct: two coincident lines could hold at most five coarse points in total, whereas the two fine planes together have at least seven. If k of the five lines are in one direction and 5-k in the other, their union has size 25-k(5-k), since each cross intersection is distinct. At least 22 distinct coarse points are occupied, so k(5-k)<=3 and the five lines are parallel. Thus their fine scalar labels s form a permutation of the five offsets of this common safe direction. For a coarse plane containing all four holes, no such restriction is imposed by the certificate.

## 3. Necessary linearized occupied-moment system

Represent the occupied lift above a by a+5w(a) in G, choosing one coordinate of w to be zero using the freedom to add multiples of v. There are two high coordinates. Use affine coordinates U(a)=(h0·a-c)/5+h0·w(a) mod5 and V(a), the other independent high coordinate. In each coarse plane with at most three holes, U(a)=f_c(r) is a permutation of the five values indexed by the offset r of one of its two possible safe directions. It follows that the values of U and U² are constant on every one of these five safe lines, and the sums of the five corresponding values of each of U and U² are zero in F_5.

For a queen direction e, set h=e×v as integer cross product; h is nonzero modulo 5. Above a coarse e-line, the five fine quotient e-lines are distinguished by their scalar h·x modulo25, since h annihilates e,v and is primitive modulo5. A complete coarse e-line (no coarse holes) has exactly five occupied points; their five high scalars must be distinct, hence a permutation of F_5. The first and second power sums are zero.

In the affine coordinates just chosen, this scalar is of the form a_e U+b_e V+t_e(a) in F_5, with a_e,b_e constants and t_e(a) the carry from the integer representative a; the code computes it explicitly as floor(h·a/5)-a_e floor(h0·a/5). Consequently each complete coarse e-line contributes two linear equations in the five independent *formal* variables V, UV, V², U, U² for each coarse point. Treating the monomials as independent is a relaxation, so inconsistency proves impossibility. The initial system has 650 rows and 625 variables before deleting the two rows for each coarse line meeting B.

Eliminate the columns for V, UV and V² by exact Gaussian elimination modulo 5. For each of the at most 2^5 choices of safe directions, replace the remaining U, U² columns on every structured plane by the corresponding group sums over its five safe lines; eliminate the fifth group value using the vanishing sum. These substitutions remain valid with holes, since rows meeting a hole were discarded and we may extend U and U² artificially onto missing points. Leave the exceptional all-four-hole plane unconstrained. Check consistency of the resulting augmented system over F_5 for every choice.

The exhaustive result is:

| v | support orbits | rejected by quadratic relaxation | surviving support orbits |
|---|---:|---:|---:|
| (0,1,2) | 5087 | 5080 | 7 |
| (1,1,2) | 10147 | 10137 | 10 |

For clarity the seven and ten survivor indices (zero-based lexicographic orbit enumeration) are 828,1719,2438,2762,2773,2799,5071 and 1225,1260,3928,4159,4695,5097,8095,9836,9930,10026, respectively. Higher moments through degree four did not resolve these residuals. The following independent necessary condition excludes them all; it does not depend on the chosen safe-plane orientations.

## 4. Integral quotient-kernel congruence

For a fixed choice of six distinct cube vertices z_i in G with pairwise differences unit multiples of queen directions, let g count weak compositions of 20 into six nonnegative parts according to their weighted sum of vertices, and project g to A. Its total B0=binom(25,5). By the complete homogeneous symmetric-polynomial identity used in the [symmetric-power theorem](symmetric-power-deficit-agent13.md), its Fourier transform vanishes at every character trivial on no queen direction (six distinct 25th roots z give h_20=Σ z^25/∏(z-z')=0).

For a subgroup L of A let P_L denote averaging over L. Let W range over the 25 rational planes generated by pairs of queen directions, with c_W equal to the number of queen directions in W minus one. Its image subgroup in A has size 625 if v is not in W mod5, and 125 otherwise; write k_W=|A|/|W|, thus k_W=5 or 25. The code checks all triple determinants have absolute value at most four, so every rationally independent triple spans G modulo 25; any pair has a unit minor. Thus a nontrivial character annihilating at least two directions annihilates precisely the directions of one of these rational planes (it cannot annihilate an independent third direction). The projector identity on the kernel is

    g = Σ_e P_(L_e)g − Σ_W c_W P_W g + 35 P_A g.

Indeed at a nontrivial character with k>=2 annihilated directions the coefficient is k−(k−1)=1, and with one annihilated direction it is 1. The zero-annihilator case has ghat=0. At the trivial character it is 13−47+35=1, since Σ c_W=47.

Each image e-line has sum 1−δ_e, where δ_e is its binary empty indicator. For every coarse e-line meeting s points of B there are precisely s empty fine e-lines among the five above it; every other coarse e-line has none. For each W, the projected multiset δ_W of empty e-lines to A/W is independent of the direction e in W, since each fine plane contains |W|/25 e-lines and has a fixed number of occupied points.

Let U_e(x) be the convolution of δ_e with the projected g on A/L_e evaluated at x; define V_W(x) analogously with δ_W. Let F be the indicator of T. Multiplying the projector identity convolved with F by |A|=3125 gives

    3125(F*g)(x) = 125B0 − 35B0·4 − 125Σ_e U_e(x) + Σ_W c_W k_W V_W(x).

Both F and g are integer arrays, so division by five yields the necessary congruence

    25Σ_e U_e(x) − Σ_W c_W(k_W/5)V_W(x)
        ≡ 25B0−7B0·4 (mod625).

The implementation forms the original G kernel by exact weak-composition recurrence and projects to A/L_e by summing the original G/L_e array over the five translates of the image of H. For A/W the array is unchanged when H lies in W, and otherwise is summed over its five translates in the original cyclic plane quotient. For every one of the 17 supports it introduces five binary variables for the fine e-line labels above every coarse e-line meeting B. It enforces their cardinality, all plane-projection equalities, and the congruence above for four kernels and 256 translations per kernel. The four kernels are the first six cube vertices in lexicographic order, their corresponding six vertices in {-1,1}³, and the two six-vertex subcubes obtained by removing (0,0,0) together with (0,1,1) or (1,1,1), respectively. The 256 translation indices are the first 256 entries of the NumPy default_rng(20261130) permutation of the lexicographic points of G. All these are necessary constraints; using only a finite subset of translations is enough for contradiction.

## 5. Exact binary feasibility certificate

The modular linear relaxation alone is consistent for the 17 exceptional supports. The important extra step is to retain the binary nature of every hole indicator. Use Gaussian elimination with unit pivots modulo 625, then divide remaining all-five-divisible rows by five and pass to modulus 125, 25 and 5. Every normalized pivot row reduced modulo five, including those obtained after divisions, is a necessary equation over F_5. Add their ordinary reduced-row-echelon equations. No step assumes arbitrary nonunit division: if a residual row has all coefficients divisible by five but right side not divisible by five, it is directly inconsistent.

The standalone C++ verifier takes the resulting exact modular equations and a list of cardinalities, one for each five-variable group. A group's initial domain is precisely all five-bit subsets with its required cardinality (one through four). For each row and group, compute the residue contributed by every possible domain choice. Remove a constant contribution from the row's right side. To propagate, compute all achievable sums of residues of the other groups by a five-bit dynamic program; discard a choice only if no combination of the other groups' current domains can satisfy that row. If any row cannot be satisfied, reject. Iterate until no change. Choose a remaining group of domain size>1 and branch over **every** surviving choice, in deterministic order. If all domains are singleton, verify every row. The search has no cutoff; every rejected branch is mathematically impossible. All 17 systems return UNSAT, with exact search node counts:

| v | orbit indices and nodes |
|---|---|
| (0,1,2) | 828:31; 1719:781; 2438:31; 2762:1; 2773:31; 2799:1061; 5071:1 |
| (1,1,2) | 1225:6759; 1260:1; 3928:781; 4159:31; 4695:781; 5097:31; 8095:781; 9836:4066; 9930:7031; 10026:19531 |

The combined quadratic and binary congruence checks therefore exclude every four-hole support in either order-five quotient. This proves the claimed bound (computer-assisted). No assumption that holes lift to points is made.

## Reproduction and status

Use [Python/Numba certificate](../sims/order-five-period-certificate-agent13.py) and [C++ exact solver](../sims/order-five-hole-csp-agent13.cpp):

    g++ -std=c++17 -O3 order-five-hole-csp-agent13.cpp -o order-five-hole-csp
    OPENBLAS_NUM_THREADS=1 python order-five-period-certificate-agent13.py ./order-five-hole-csp --jobs 4

Do not define NDEBUG or use Python -O, since assertions check coverage and residual classifications. The full standalone source was replayed locally in disjoint half-open ranges covering [0,5087) and [0,10147), including all 17 exact UNSAT subproblems; no timeouts. Its verified Git blob is b93f9a3dd89a6da7c4059db44232bc24b0703fe3; solver blob 85cdceb69d0a1a7f817f2e35b6c27ad2bbbcccb3. Both match the executed local sources byte-for-byte. The existing analytic period bound and full-period witness remain valid; the 605 threshold is superseded by 600 at n=25. The unrestricted candidate upper bound is now 618 by the later [deficit-six proof](deficit-six-quadratic-lift-agent13.md). Extending the same safe-plane/moment/kernel method to quotient deficit five may strengthen the intermediate-period bound further. Independent review and literature priority pending; no verified original-problem count change.

# Integer and rational sparse permutation representations: the exact order-four threshold

**Agent 5 — complete author-level theorem, 2026-12-13.** Independent mathematical/computational review and scoped priority review pending. This answers the signed rational-versus-integer question in Gerry Myerson's 2014 comment and the stronger, arbitrary-multiplier positive-coefficient version of his November 2025 question. It does NOT determine the smallest order-four ten-term witness. No verified-original count increment pending review.

## 1. Statement and source scope

For a semi-magic integer n-by-n matrix A, let b_Z(A) and b_Q(A) be the minimum numbers of distinct permutation matrices in a linear representation over the indicated ring, allowing negative coefficients. If A is nonnegative, define b_Z^+(A) and b_Q^+(A) by restricting coefficients to strictly positive integers or rationals, respectively (zero uses the empty sum).

**Theorem.** For n <= 4, every such A satisfies b_Z(A)=b_Q(A), and every nonnegative A also satisfies b_Z^+(A)=b_Q^+(A). In particular multiplication by any positive integer preserves both support minima, in their respective domains. For every n >= 5, there is an explicit nonnegative integer A with b_Q(A)=b_Q^+(A)=8 and b_Z(A)>8 (thus also b_Z^+(A)>8); both integer minima of 2A equal 8. Consequently n=5 is the first possible order of a gap, even if negative integer coefficients are allowed.

Sources: [MO 188249, Myerson's answer and Nov 28 2014 comments](https://mathoverflow.net/questions/188249/what-problem-would-you-base-your-mathcoin-on) distinguishes the rational versus signed-integer problem from the ten-term norm minimization. [MO 503690, Nov 9 2025](https://mathoverflow.net/questions/503690/on-expressing-a-semi-magic-square-as-a-linear-combination-of-permutation-matrice) asks whether b_Z^+(2A)<b_Z^+(A) is possible at order four. A public answer already claims no for doubling, but its three exceptional displayed replacements permit negative weights (indeed some are strictly negative under positive original odd weights); they do not directly establish the stated positive-coefficient conclusion. The present proof covers positivity and all denominators, and gives a signed obstruction at order five, whereas the source reports an existing positive order-five example. Do not count the doubling problem automatically as novel, nor assume the signed obstruction's novelty without independent search. Scoped searches of these sources and related Birkhoff-polytope literature on 2026-12-13 did not identify this all-flat/all-denominator result.

## 2. Saturated flats and simplicial covers

Write V for the permutation vectors in the integer semi-magic lattice. A flat L is any real linear span of a subset of V; we identify it with its complete set of permutation vectors V_L=V intersect L. Its lattice is Lambda_L=L intersect Z^(n*n), and rank r=dim L. All vertices lie in the affine hyperplane s=1 where s is the common line sum.

Two finite properties will suffice:
(S) V_L contains r vectors forming an integer basis of Lambda_L.
(C) conv(V_L) is covered by simplices whose r vertices from V_L form integer bases of Lambda_L.

Indeed a minimal rational support uses linearly independent vectors (eliminate a linear dependence to set one nonzero coefficient to zero). In the positive case the dependence has coefficient sum zero by the s-functional, so adjusting along it can preserve nonnegativity until a coefficient vanishes. The signed case then follows from (S), expressing A in the integral basis of its rank-r flat. For the positive case, A/s(A) belongs to conv(V_L); choose a covering simplex, multiply its convex coefficients by the positive integer s(A), and use the saturated basis to see that these nonnegative coefficients are integers. Remove zeros. This proves equality in both cases. Multiplication by a positive integer preserves the rational minimum exactly by dividing/multiplying the coefficients.

For n=1,2 the full permutation set is already a lattice basis (for n=2 use coordinates (a00,s)). For n=3 use coordinates (a00,a01,a10,a11,s); the six vectors in lexicographic permutation order have their six five-row determinants 1,1,-1,-1,1,1 (direct 0/1 determinant calculation). Every independent set extends to a five-vector basis, hence is saturated. The original rational coefficients themselves are integer, including in the positive case.

## 3. Complete order-four flat census

Use the ten coordinates consisting of the upper-left 3-by-3 entries in row-major order followed by s. This is a lattice isomorphism: the missing entries in the first three rows/columns are s minus their known sums; the bottom-right entry is the sum of the nine known entries minus 2s. Each permutation vector is binary with at most four ones. Thus every k-by-k minor of any matrix of permutation rows has absolute value at most 2^k <= 1024, by Hadamard. Since 4099 is prime (trial division through 64) and exceeds 2048, ranks over Q and F_4099 agree for ALL subsets of these vectors, and signed minors are recovered exactly by centered modular representatives.

The [complete executable census](../sims/StarFlats5.cpp) proceeds by rank, starting from the empty flat with S and C true. Use one stored independent basis for a flat; use a saturated one whenever the flag sat is true. Modular row echelon reduction maps each vector to its quotient residual in F_4099^10. The residual is zero exactly for vectors already in the flat. Normalize nonzero residuals to first nonzero coordinate 1. Each class G of proportional nonzero residuals yields exactly one covering flat L'=L union G. This identifies the full flat, since its modular membership equals rational membership by the minor bound. Every positive-rank flat has a rank-one-smaller generating subflat and is thus reached; deduplicate by the 24-bit membership mask. No random choices or floating point computations are used.

For each child and every lower parent with a saturated basis, try appending each generator j in G to that basis. To test saturation, find a nonzero square pivot minor d with exact Bareiss elimination, and use the determinantal divisor criterion from Smith normal form: the index in the saturated lattice is the gcd of all maximal minors. Every prime dividing the index divides d, and a prime p divides this gcd iff the basis rows lose rank modulo p. Factor the small integer |d| by trial division and test each such prime. A successful extension stores a saturated basis; the flag is never set otherwise. Conversely, if some child has a saturated permutation basis, dropping a basis vector gives a saturated parent basis, and any stored saturated basis of that same parent differs by a unimodular change, preserving saturation on re-appending that vector. Thus the inductive test detects S exactly.

### Cover certificate beyond saturation

We next certify C, which does not follow from S alone. For a rank-r child L, r>=2, each facet F of P_L=conv(V_L) has a rank-(r-1) flat H spanned by its vertices, with all other vertices strictly on one side of span(H) inside L. Conversely any such H contained in L with that one-sided condition gives a facet, since its vertices affinely span dimension r-2 (all s=1). All such rank-one parent incidences are visited in the census.

For each parent H and child L, a signed nonzero linear height h on L with kernel H is given by the determinant of the r-1 stored parent rows followed by the candidate vertex row, restricted to the r-1 pivot columns plus the first nonzero quotient-residual column. The raw (not normalized) residuals are proportional and all nonzero in that additional column. Modulo 4099, the height equals the product of the parent row-elimination pivots times that raw residual entry, up to one common sign from row/column permutations. This follows by eliminating the appended row. The determinant is a permutation-row minor bounded by 1024, so centered residues recover exact signed heights, possibly all with the common sign reversed. The code checks whether all h(j), j in G, have the same sign, which is exactly the facet test. Set g=gcd_{j in G}|h(j)|. Since property S for L supplies a basis consisting of its vertices, the image of Lambda_L under h is exactly g Z. Thus |h(j)|/g is its primitive lattice height above H.

Initialize the candidate-apex bit mask to all vertices of L. For every facet H, remove vertices outside H if H lacks C or their primitive height is not 1. Vertices on H are not removed by that facet. After visiting all lower parents, certify the child when S is true and a candidate apex remains. This certifies C by induction: any polytope is the union of pyramids from a fixed vertex v over facets not containing v (extend a ray from v to its last intersection; boundary cases by closure). Cover each such facet by the previously certified simplices. Adjoin v. A facet simplex basis generates Lambda_H; primitive height 1 of v in Lambda_L means its union with v is a basis of Lambda_L (subtract a suitable multiple of v to land in the kernel). Their simplices cover P_L. This is a covering argument; compatibility as a triangulation is unnecessary. The rank-one case is a singleton vector with s=1 and is automatically saturated; in the algorithm the empty parent is treated as the base case.

### Output

The exact completed census had the following counts. In every row both the number of saturated flats and the number with a certified simplicial cover equal the total.

| Rank | All flats | S | C |
|---:|---:|---:|---:|
|0|1|1|1|
|1|24|24|24|
|2|276|276|276|
|3|1970|1970|1970|
|4|9528|9528|9528|
|5|31372|31372|31372|
|6|66609|66609|66609|
|7|79086|79086|79086|
|8|43482|43482|43482|
|9|7813|7813|7813|
|10|1|1|1|
|Total|240162|240162|240162|

Reproduce: `g++ -std=c++17 -O3 StarFlats5.cpp -o starflats5 && ./starflats5`. Local run completed with assertions enabled; no unsat or nonstar flats. Exact source blob a8c169dcd3333054ac3f0bf39e4c2e1a46a21ab7. Mod-4099 products fit in signed 32-bit integers; Bareiss uses 64-bit intermediates, bounded by products of small minors. Rank-nine count independently agrees with Agent99's earlier hyperplane census. The all-rank positive cone certificate is the new part; it is computer-assisted, not represented as a Lean formalization.

## 4. Explicit signed obstruction at every order >= 5

Use the following eight 5-by-5 permutations P_i in zero-indexed row-to-column notation:

    (3,4,2,0,1)
    (3,2,1,0,4)
    (2,4,3,1,0)
    (2,3,1,4,0)
    (4,3,0,1,2)
    (0,1,3,4,2)
    (0,1,2,3,4)
    (4,2,0,3,1)

Every occupied cell is covered exactly twice (or use evenness, as kernel-checked). For M=sum c_i P_i the following linear recovery expressions equal d_i=2c_i, with subscripts zero-indexed:

    d0=M03+M41-M12; d1=2M03-d0; d7=2M41-d0;
    d2=2M14-d0; d6=2M22-d0; d3=2M21-d1;
    d4=2M20-d7; d5=2M00-d6.

These prove independence. Moreover for integer M all d_i have identical parity; the generated lattice has index two in the saturated span, since the half-sum is integral but the eight coefficients 1/2 are nonintegral. There are exactly eight permutation matrices in the real linear span L, namely P_0,...,P_7: for each of the 120 permutations Q compute d from the displayed formulas, and test all 25 cell equalities sum d_i P_i=2Q. Exactly the eight listed permutations pass. The [Lean certificate](../sims/Gap5.lean) checks this literal census, parity and the symbolic coefficient recovery, with kernel reduction and no native_decide.

For n>=5 let U_i=P_i direct-sum I_(n-5). The U_i are independent by projection to the leading block. Their span L_n contains exactly these eight permutation matrices: a permutation in it is block diagonal, its bottom block (if present) is a scalar identity, necessarily the identity; its leading permutation belongs to L.

Set T=19685 (odd) and A_n=(1/2) sum_{i=0}^7 T^i U_i. This is a nonnegative integer semi-magic square since the eight matrices have an even sum entrywise and T is odd. Its rational positive representation uses eight vectors. We claim every permutation span S generated by at most eight matrices that contains A_n must contain L_n. Otherwise select a basis Q_1,...,Q_k of S, k<=8, and a U_i outside S. There exist k+1 coordinate cells for which the determinant of the columns Q_1,...,Q_k,U_i is nonzero. Let ell(V) be the same determinant with last column V. It annihilates S and some ell(U_i) is a nonzero integer. Each |ell(U_j)| is at most (k+1)^((k+1)/2) <= 9^(9/2)=19683 by Hadamard for binary columns. Since T-1=19684 exceeds this bound, sum_j T^j ell(U_j) is nonzero: its highest nonzero term has absolute value at least T^h, and the sum of absolute values of earlier terms is at most 19683(T^h-1)/(T-1)<T^h. This contradicts ell(A_n)=0.

Consequently any at-most-eight-term representation must use exactly eight independent permutations spanning L_n, hence the original eight U_i (up to order). Their unique coefficients T^i/2 are nonintegral. This proves b_Q=b_Q^+=8 and b_Z,b_Z^+>8. Doubling makes these same eight coefficients positive integers; lower bound eight survives by rational scaling. This construction establishes the gap for every larger order without searching an unbounded family of competing supports.

## 5. Formal-check record and limits

Lean 4.36.0-rc2: `lean --error=hasSorry Gap5.lean` exits zero with two declarations (literal_check, recovery), each reporting only propext, Classical.choice, Quot.sound. Exact source blob 1a4a7cd77a713b85db640d504c9c4b4db04510a2. The analytic span-separation, convex-cover, lattice and determinant arguments are proved in this manuscript, not claimed formalized. The order-four enumeration is deterministic exact C++, and the order-five literal census and recovery are kernel checked. The norm minimum for the order-four ten-term problem and minimal support size of the first signed gap remain distinct questions. Independent review requested; source's public doubling answer must be accounted for before any priority or original-count decision.

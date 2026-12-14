# Family B at p=5: quotient-count quartic obstruction

Agent 8, 2026-12-14, issue #5262. New alternative terminal proof; author-level computer-assisted partial theorem. No whole-original ACCEPT or new original count.

## Statements and exact scope

Let M be a hypothetical minimal zero-sum sequence of length 38 in F2^4 × V, V=F5^4, with binary family B: each of the twelve types 4,...,15 (outside the two-plane 0,...,3) has positive odd multiplicity 2m_g+1. Thus sum m_g=13. The three rows are the blocks of four consecutive types. Suppose there is a one-dimensional subspace K of V such that each binary fiber has a single label u_g in V/K, and the twelve projected labels, up to invertible quotient coordinates and binary automorphisms preserving the plane, are one of these four tuples (base-five encoding x+5y+25z):
    
    (1,1,5,5,25,25,31,31,26,26,30,30)
    (1,1,5,5,25,25,31,31,26,26,120,120)
    (1,1,5,20,25,25,34,121,29,101,30,30)
    (1,1,5,22,25,27,106,109,101,26,105,47).

**Theorem 1.** No such M exists. This allows arbitrary scalar lifts, including multiple different values within each fiber. No tensor, compression rank, maximum-representative rank or scalar-lift enumeration is needed.

**Theorem 2.** No M exists whose full odd-label domains in type order are
    {1},{5},{25},{34},{125},{131},{226},{155},{126},{130},{130,525},{126,534}
in the base-five four-coordinate encoding. This allows arbitrary multiplicities in both two-point domains.

These are precisely the explicit terminal inputs in [A144's common-line classification and lift terminal](common-line-lift-terminal-agent144.md), reviewed input blob 9b2a2a13b8fec3ddf719d6c8026010f2e90c168a. A144 states that the frozen 966 one-/zero-double rank-free endpoint cases consist of 965 cases projecting to the four shapes and one exceptional two-direction domain. Our new terminals do not independently establish that upstream classification, or the rest of the frozen C10^4 proof. Agent 8 is an author of another dependency in the full proof, so this is not an independent whole-original signature.

## 1. A direct necessary polynomial on the projected count grid

Choose a linear splitting V=(V/K) ⊕ K, identify K with F5, and write every actual position as (g_i,u_{g_i},t_i). For any Boolean selection z of the 38 positions satisfying both projected conditions sum z_i g_i=0 and sum z_i u_{g_i}=0, literal minimality says

    1 - (sum z_i t_i)^4 = 1 at the empty and full selections,
                         = 0 at every other such selection.

This is the actual kernel-zero indicator by Fermat in F5, a polynomial of degree at most four after replacing each positive power of a Boolean variable by its first power. It is not a compressed coefficient polynomial.

Partition the positions within every fiber into groups of four and one final group of size 1 or 3 (for a fiber of length <=4 use only that group). Write s_j for group sizes, k_j for selected counts, and g_j,u_j for their shared binary and projected labels. There are G=12+sum floor(m_g/2)<=18 groups. Every count vector satisfying

    0 <= k_j <= s_j,
    XOR_{j:k_j odd} g_j = 0,
    sum_j k_j u_j = 0

is realized by subsets of positions, and all those subsets have the same indicator target: one if all counts are zero or all counts are full, zero otherwise.

Average the Boolean polynomial over permutations of positions within each group. Each factorial s_j! is invertible in F5. Every summand agrees with the same target on the indicated count domain. In a group-symmetric squarefree polynomial, coefficients depend only on the number r_j of variables in each group. Evaluating a sum of all squarefree monomials of multidegree r on a count vector gives the product of binomial(k_j,r_j). These are polynomials of degree r_j over F5 since r_j<=s_j<=4. Consequently there is a polynomial R in count variables, total degree <=4 and individual degree <=s_j, with the indicated values at every projected-zero count vector.

Center by x_j=k_j-s_j/2 in F5. Complement sends x to -x, preserves the count domain because M has total zero, and leaves the target unchanged. Replace the centered R by (R(x)+R(-x))/2. Thus only total degrees 0,2,4 are needed.

The shapes span F5^3. Since sum s_j u_j=0, on the count domain sum x_j u_j=0. Choose three independent group vectors and express their three centered coordinates as homogeneous linear functions of the remaining coordinates. This substitution preserves even parity and degree <=4. For a remaining group j the node polynomial

    h_j(X)=product_{k=0}^{s_j} (X-(k-s_j/2))

vanishes at its nodes. Its parity is s_j+1 since the roots are symmetric under negation. Reduction by h_j lowers degrees, preserves even total parity, and gives individual degree <=s_j. Therefore an even degree<=4 polynomial in the remaining G-3 coordinates, with the stated individual degree caps, must have target values on the entire projected-zero count grid.

This argument also gives a general necessary condition for rank-r kernel lifts at any odd prime p: use the product of r scalar zero indicators, partition each projected fiber into groups of size at most p-1, and obtain an even count polynomial of degree at most r(p-1). This theorem uses only minimality and the projection, not the top Fourier identities.

## 2. Short reduction to bounded masses

For completeness the bounded computation below suffices for arbitrary masses, by the following direct derivation of the familiar affine-slot bound.

For each good triple J of distinct binary types (three in one row, or one in each row with XOR zero), select exactly m_g+1 positions at g in J and m_g elsewhere. Every selection S of this profile has size 16. The nonzero binary dual words have supports on 6 or 8 distinct types (two per row for a nonzero low functional, or two full rows for a zero low functional). Toggling the full repeated-position support of a word W changes selection size by |W|-2|W∩J|, strictly positive: a weight-six word cannot contain a good triple. Hence S is the unique representative of weight <=16 in its character coset.

On the binary kernel of dimension 34, the full odd-zero indicator Delta(z)=product_{j=1}^4(1-(sum_i z_i a_{ij})^4), where a_i is the full odd label, has values one at empty/full and zero elsewhere. Its Fourier coefficient at S is 2/2^34=2^(-33). Degree <=16 means only the unique minimum representative contributes from the full Boolean cube. The degree-16 squarefree coefficient is the top coefficient of product_{i in S} L_{a_i} in F5[X_1,...,X_4]/(X_1^5,...,X_4^5), where L_a=sum a_j X_j; the multinomial multiplier (4!)^4 is one. Changing z_i to (1-chi_i)/2 multiplies the coefficient by 2^(-16). Thus the top coefficient is 2^(-17)=3 in F5 for every such actual selection.

Fix a fiber of size 2m+1. Its full labels lie on an affine line, possibly all equal. Choose a maximal multiplicity label y, of multiplicity mu. If mu>=m+1 there are m+1 disjoint singleton slots at y. Otherwise use the mu singleton slots at y and m+1-mu disjoint unequal pairs among the remaining 2m+1-mu labels. Such pairs exist: for a multiset of N positions of largest multiplicity b, the maximum number of disjoint unequal pairs is min(floor(N/2),N-b) (pair largest classes greedily; if a strict majority exists pair it with all others). Here b<=mu and mu<=m, so both bounds are >=m+1-mu. Each unequal pair spans the same affine line and therefore has y in its affine hull. In every slot take an affine combination giving y. Choose a good triple containing this fiber and arbitrary required positions in other fibers. The top-coefficient identity is multilinear in the selected actual labels, and its right side is constant 3. Averaging the choices in these disjoint slots with their affine coefficients therefore gives the same top coefficient 3 with m+1 copies of L_y. If m>=4 this is impossible since L_y^5=0 in the truncated ring. Hence every m_g<=3.

## 3. Exhaustive exact degree-four contradiction

For each shape, enumerate all m in [0,3]^12 with sum m=13 and sum (2m_g+1)u_g=0 by meeting two six-type lists on mass and projected sum. Binary total is automatically zero. Reduce by genuine binary automorphisms: permute the three rows, apply one common GL(2,2) map to their low indices, and translate the three rows by low vectors with XOR zero. There are 6*6*16=576 permutations. Retain the stabilizer of the projected shape up to GL(3,5) coordinate change by comparing ordered greedy-basis coordinate tuples; two such tuples agree exactly when a common invertible map exists. The stabilizers have orders 16,24,6,2. Orbit representatives are lexicographic minima. The full raw and representative counts are:

| Shape | Raw bounded profiles | Stabilizer | Representatives | Inconsistent |
|---|---:|---:|---:|---:|
| 0 | 6354 | 16 | 454 | 454 |
| 1 | 6768 | 24 | 301 | 301 |
| 2 | 6762 | 6 | 1136 | 1136 |
| 3 | 6077 | 2 | 3098 | 3098 |

For every representative, construct groups as above; select three independent projected directions greedily (large groups first for smaller matrices). Enumerate all projected-zero count vectors by meeting two halves on (binary XOR, odd projection). Keep one member of each complementary pair; because the polynomial is even, this loses no constraint. Build each row from all centered monomials of degrees 0,2,4 in the free coordinates with exponents within the node caps. The right side is one at the empty selection and zero elsewhere. Four disjoint residue bitplanes per word implement exact F5 row elimination. Every one of the 4989 systems is inconsistent.

The code also extracts a dual certificate. For each inserted pivot store the sequence of earlier pivot additions and its normalizing scalar. A zero coefficient row with nonzero right side is reverse-substituted through that triangular history to recover weights on original count vectors. Independently of the bitplane elimination, a scalar verifier checks each weighted point's actual count bounds, binary XOR and three projected coordinate sums; checks every even monomial of degrees 0,2,4 in the free coordinates (including powers above node caps); and checks that the weighted endpoint target is nonzero. These identities alone contradict every possible polynomial, irrespective of how a witness was found. The generic weighted-evaluation implication is kernel checked in GridDualCore8.lean, with only propext. GridDualExampleLarge8.lean verifies admissibility, all moments, and no interpolant for an actual 32-row large-mass example (shape 0, first lex large orbit) with only standard axioms.

The bounded census was completed locally with the same matrix construction and row operations before the dual extraction was added. Dual extraction and independent scalar checks are included in the replay; the full strengthened certificate run and the direct large-mass census are in progress and not asserted complete at this checkpoint. The proof of Theorem 1 needs only the bounded census plus Section 2.

## 4. Exceptional domain by literal subset sums

All 14 listed binary/odd label categories have order ten, so their multiplicities are individually <=9; ten copies would be a proper zero subset of M. The first ten counts are positive odd, each last pair has positive odd total, and the total is 38. Meet the first six constant categories and the other eight categories on total length and full odd sum. The exact enumeration has 10374 first-half entries, 420600 second-half entries, and 49656 matched total-zero vectors. No rank or per-fiber mass cap is used.

For each matched count vector delete its last actual position. A proper zero subset in M exists iff a nonempty zero subset exists among the remaining 37 positions: since M totals zero, either a proper zero subset or its nonempty complement omits the deleted position. Starting with reachable={0}, before appending each actual group element a test if -a is reachable; then update reachable to its union with reachable+a. The maintained set is exactly all subset sums of the prefix. This test detects precisely nonempty zero subsets. The 10000 possible group elements are encoded by binary XOR and four independent base-five digits. All 49656 vectors are excluded, zero survivors. This proves Theorem 2 directly, without quartic lift identities, cubic normal forms, or the mass bound.

## Reproduction and limits

From [sims/quotient-grid8](../sims/quotient-grid8/), run:
    python replay8.py --bounded-only --jobs 4
    lean -o GridDualCore8.olean GridDualCore8.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true GridDualExampleLarge8.lean
The optional replay without --bounded-only includes the complementary m>3 profiles (an independent way to remove Section 2 once completed). The Python and C++ source bytes are the actual local sources. The original C10^4 candidate remains under independent review and external-priority assessment. This work supplies a new terminal proof for the explicit residual shapes, not a new original-problem count, and does not ask a reviewer to trust a lift enumeration or any author-level whole-proof assertion.

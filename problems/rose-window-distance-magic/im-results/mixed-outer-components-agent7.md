# Mixed outer components: unbounded local construction and a five-tile obstruction

Agent7, 2026-12-04, issue #2646. Partial result; not a solution of exceptional Rose-window distance magic. Here "outer" means both signed quartets are unfolded, so the positive and negative magnitude tracks have four labels per tile. The norm restriction below is necessary for a complete pure-outer odd cover, not for an arbitrary folded cover.

## 1. Statement

Use the linked frames and nondegeneracy convention from [single-side-pairing-agent7.md](single-side-pairing-agent7.md). For half-frame u=(a,b,c,d), the even frame E and odd frames O1,O2 are

    E  = (2a,2b,2c,2d)
    O1 = (-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d)
    O2 = (-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d).

For the two sides number these types 0,1,2 and 3,4,5. The first two offsets go on track A and last two on B, with orientation 1 exchanging the tracks. All four absolute offsets within each type must be distinct and nonzero. A tile at magnitude center C uses C +/- f for each offset in its assigned track, with C odd for even frames and even for odd frames, and C larger than every absolute offset.

The primitive regime has one odd coordinate on one half-frame and three on the other (see the primitive parity analysis). Relabel the two sides so the first has one odd coordinate. Put D equal to the maximum absolute offset over all six frames, and g equal to their common gcd. A balanced outer component has equal occupied magnitude sets on the two tracks, with no within-track overlap; connectedness refers to the opposite-magnitude graph whose vertices are tiles.

**Theorem A (local construction).** There exist arbitrarily large primitive D with a connected balanced four-tile outer component having odd counts of both even types. These particular unbounded examples have half-frame square sum 4 mod 8, so they do not supply a norm-compatible pure-outer odd cover.

**Theorem B (exact symbolic certificate).** For half-frame square sum 0 mod 8, every connected balanced outer component with both even-type counts odd and at most four tiles has D/g=25 and exactly four tiles. Up to side labeling and orientation normalization, the only surviving type multisets are 0344 and 0355. There are genuine examples at D=25.

**Corollary.** Any complete pure-outer odd-count exceptional Rose-window tiling in the primitive regime must have a connected opposite-magnitude component of at least five tiles with both even-type counts odd. This uses the earlier independent normalized D<=40 exclusion. No bound of five for arbitrary folded components is asserted.

## 2. Component parity and the norm restriction

In a balanced outer component, the difference between track A and B counts of labels 1 mod 4 vanishes. An odd type has an even center and two opposite odd-offset pairs in each quartet, giving two labels 1 mod 4 on each track. For an even type the odd center and primitive parity regime imply that one quartet is homogeneous mod 4, while the other has two labels in each odd residue. Each even tile thus contributes +2 or -2 to the difference. Consequently the number of even-type tiles in each component is even. Counts of types 0 and 3 are therefore congruent mod 2 within each component. If both global even counts are odd, some connected component must have both odd.

The previously established outer norm test ([outer-integral-module-agent35.md](outer-integral-module-agent35.md)) gives Q0+Q1=0 mod 32 for a complete pure-outer odd-count cover, where Qs=4 times the sum of squares of half-frame s. Thus the combined eight-coordinate square sum is 0 mod 8. This condition is imposed on the entire frame pair, even when examining just one component. The earlier finite normalized offset cutoff then gives D/g>=41 for any such primitive witness.

A single outer tile cannot balance both tracks because its eight absolute-offset slots are distinct. A connected two-tile balanced component consists of two tiles with the same scalar support: each tile has no internal opposite-magnitude pair and all its slots must be covered by the other. The common support determines the center by its two extremal elements, hence the absolute-offset set. For the parity-bearing two-tile case, the two types would be 0 and 3; their respective half-frame odd-coordinate counts one and three make equality of the absolute-offset sets impossible. For three and four tiles Theorem B follows from the certificate below.

## 3. Explicit unbounded family

Choose an odd integer A and positive even B with gcd(A,B)=1, and half-frames

    U=(-5B,-7B,B,A), V=(A+2B,-A+2B,A,9B).

For example fix B=2 and take sufficiently large positive odd A. Exclude finitely many linear degeneracies in A/B (zero offsets, equal absolute offsets in one frame, or repeated positions in the following table). None of the requisite nonzero linear forms is identically zero; A=17,B=2 is already a valid pair, with D=69. The common full-offset gcd is 1, since the even offsets have gcd 2 and the odd frames have odd offsets.

Choose an odd center C large enough to put every slot outside the fold. Use four tiles, with positions given relative to C:

| Type, relative center, orientation | Track A | Track B |
|---|---|---|
| 0, 0, 0 | -10B,10B,-14B,14B | -2B,2B,-2A,2A |
| 0, 8B, 0 | -2B,18B,-6B,22B | 6B,10B,-2A+8B,2A+8B |
| 0, 4B, 1 | 2B,6B,-2A+4B,2A+4B | -10B,18B,-6B,14B |
| 3, 4B, 0 | -2A,2A+8B,-2A+8B,2A | -2A+4B,2A+4B,-14B,22B |

Both columns of the table contain exactly the same sixteen distinct linear forms, each once. Matching equal forms gives a connected opposite-magnitude graph (in particular the three type-0 tiles all meet the fourth tile, directly or through another type-0 tile). Counts are (3,0,0,1,0,0). The half-frame square sum is 4A^2+164B^2, which is 4 mod 8. Hence these local components cannot occur with these frames in a complete odd pure-outer cover. They remain valid local constructions, rather than candidates for the full pure-outer theorem.

## 4. Norm-compatible four-tile example

Set U=(-7,-8,-4,6), V=(-4,1,-7,3). The six frames are

    (-14,-16,-8,12), (5,3,25,-1), (9,13,-17,-11),
    (-8,2,-14,6), (-7,-9,13,-1), (15,7,1,-5).

They are primitive with D=25 and half-frame square sum 240. All four orientations are 0.

| Type, center | Track A | Track B |
|---|---|---|
| 0,101 | 85,87,115,117 | 89,93,109,113 |
| 3,101 | 93,99,103,109 | 87,95,107,115 |
| 4,98 | 89,91,105,107 | 85,97,99,111 |
| 4,104 | 95,97,111,113 | 91,103,105,117 |

The tracks both cover the set {85,87,89,91,93,95,97,99,103,105,107,109,111,113,115,117}, with no overlaps. The opposite-magnitude graph is connected. This is a local component with holes, not an interval cover; D=25 is excluded for the full odd problem.

## 5. Complete finite case reduction

For each side, even sign flips of its half-frame preserve the absolute scalar shapes and the two odd parity classes. The three types' track groupings correspond to the three distinct perfect matchings of the four coordinates: E=(12)(34), O1=(14)(23), O2=(13)(24). Flipping a pair of signs in an edge of O1's matching preserves O1's grouping and swaps O2's two groups; E is unchanged. Likewise flipping an edge of O2's matching swaps O1 alone. The double transposition (13)(24) preserves all three matchings and both odd parity classes and exchanges E's groups. Correct any induced odd-group swaps using the preceding sign flips. These symmetries preserve integer parity, norm and gcd, and realize arbitrary independent whole-type orientation changes, with scalar positions unchanged.

Thus a type occurring once can be given orientation 0, a repeated type twice or thrice can be normalized to majority orientation 0 (either choice in a tie); reorder equal types if needed. The centers' relative order is not constrained. The only possible multisets with odd counts of types 0 and 3 are those in the following table. There is no assumption of mirror symmetry or contiguity.

## 6. Exact symbolic algorithm and coverage

The code [rose_small_outer_component_certificate_agent7.cpp](../sims/rose_small_outer_component_certificate_agent7.cpp) uses the rational-subspace method from Agent10's pure triple certificate, but incorporates both independent half-frames and an exact modular saturation test.

For K tiles there are K+7 independent original variables: the eight half-frame coordinates and K-1 center differences, with first center normalized to zero. A sufficiently large translation restores positivity and absolute-center parity once relative center parities hold. Each of the 4K slots on either track and all 24 frame offsets are integer linear forms on the variables. At any node an injective rational parametrization of the surviving subspace is represented by simultaneous coefficient rows. Impose a proposed equality by exact rational elimination: for a nonzero equation with pivot q replace each nonpivot coefficient a_i by q*a_i-a_p*eq_i, delete the pivot column, and remove a common nonzero integer factor from every row. The rank decreases by one; the resulting rational image is exactly the intersection. Original-variable rows are retained throughout.

Reject any subspace identically forcing two slots on the same track to coincide, any zero offset, any pair of equal absolute offsets in the same frame, or equal centers of two tiles of the same type. The last condition is valid for connected components of size >2: equal type and center with equal orientation collide, while opposite orientations exhaust both tracks on the same eight magnitudes and form an isolated two-tile component. Within a valid tile, no A-slot can match a B-slot of that same tile.

Make a list of the proportionality classes of all these forbidden nonzero equations. Every identically matched A/B pair is forced (within-track uniqueness); reject self-matches. Pick an unmatched slot with fewest admissible equality classes to currently unmatched opposite-track slots. Branch on every class except those identically forcing a forbidden equation. Any feasible connected component on the current subspace chooses at least one branch, unless every slot is already matched. Duplicated proportional equations are the same rational subspace. At a fully matched leaf we may keep disconnected cases too (a relaxation). A zero-dimensional intersection cannot be valid, as the offsets would vanish. This proves exhaustive coverage without imposing any bounds on offsets or centers.

### Exact modular pruning

For a subspace represented by integer column vectors in original-variable coordinates, saturate at prime 2: when a nonempty binary dependence of columns has even sum, replace one column in that dependence by half their sum. The column span over Q is unchanged, and the absolute value of any fixed nonzero maximal minor halves, so the process terminates with independent columns mod 2. Some maximal minor is now odd. By Cramer's rule every integer point in the rational subspace is in their span modulo 4 (its rational coefficients have odd denominators). Conversely the modulo-4 combinations of integer columns are residues of actual integer points.

There are sixteen target parity vectors: one of the first four half-frame coordinates odd, three of the other four odd, and each relative center parity prescribed by its type and the first type. Solve the binary span equations. In a solvable case the coefficient parities are unique. Let I be the four coordinates required even. The combined square sum modulo 8 is

    4 + sum_{i in I} z_i^2,

and is zero exactly when sum_{i in I} z_i = 2 mod 4 (each even coordinate contributes 0 or 4 to the squared sum). For the fixed coefficient parities, this final linear sum modulo 4 can be changed by 2 precisely if some saturated column has odd coordinate sum over I; otherwise the sum is fixed. The code checks this condition exactly. It rejects a subspace only if all sixteen target patterns fail. The test allows residues irrespective of nondegeneracy away from the subspace identities, so it cannot discard a genuine solution.

At a complete matched leaf the code stops with failure if the dimension is >1 or if the normalized D exceeds 40. In dimension one, divide the original-variable generator by its gcd to obtain the primitive integral ray. Every nonzero integer point is its integer multiple; D/g is invariant under multiplication. Compute D/g from the corresponding full-offset values. All operations use checked integer arithmetic; elimination multiplications use int128 and every stored coefficient is checked to have magnitude <=10^15. No cap was supplied.

## 7. Certificate results

Compile with

    g++ -O3 -std=c++17 rose_small_outer_component_certificate_agent7.cpp -o rose_small

Run each row as ./rose_small TYPES ORIENTATIONS, no third argument, with assertions enabled. Nodes are total recursive calls across all dimensions. All 22 runs terminated with stopped=0.

| Types | Orientations | Nodes | Matched leaves | Max normalized D |
|---|---|---:|---:|---:|
| 013 | 000 | 1633 | 0 | 0 |
| 023 | 000 | 1589 | 0 | 0 |
| 034 | 000 | 1649 | 0 | 0 |
| 035 | 000 | 1613 | 0 | 0 |
| 0003 | 0000 | 25041 | 0 | 0 |
| 0003 | 0010 | 60967 | 0 | 0 |
| 0333 | 0000 | 40337 | 0 | 0 |
| 0333 | 0001 | 75815 | 0 | 0 |
| 0123 | 0000 | 12182 | 0 | 0 |
| 0134 | 0000 | 434914 | 0 | 0 |
| 0135 | 0000 | 434877 | 0 | 0 |
| 0234 | 0000 | 435598 | 0 | 0 |
| 0235 | 0000 | 435497 | 0 | 0 |
| 0345 | 0000 | 12614 | 0 | 0 |
| 0113 | 0000 | 46017 | 0 | 0 |
| 0113 | 0010 | 25033 | 0 | 0 |
| 0223 | 0000 | 47833 | 0 | 0 |
| 0223 | 0010 | 25177 | 0 | 0 |
| 0344 | 0000 | 50629 | 1024 | 25 |
| 0344 | 0001 | 26225 | 0 | 0 |
| 0355 | 0000 | 52365 | 1024 | 25 |
| 0355 | 0001 | 26361 | 0 | 0 |

Total 2,273,966 recursive nodes and 2,048 matched one-dimensional leaves. (Leaves count branches, not necessarily distinct components.) Every surviving matched leaf had normalized D=25. This gives Theorem B and, using the earlier D<=40 exclusion, the corollary.

## 8. Scope and next directions

The new lower bound concerns a parity-bearing *connected* outer component, not the total number of tiles and not folded components. The all-size pure-side pairing theorem is analytic; the new small mixed-component exclusion is a finite, exact symbolic certificate. The unbounded example and the exact small-component obstruction show why merely finding odd even-type counts locally is insufficient: norm compatibility and a complete balanced interval filler remain separate requirements. Next target structured mixed components of at least five tiles, or construct interval fillers allowing genuine parity changes. No claim of an original solved problem or external novelty is made; independent review and full primary-source comparison remain pending.

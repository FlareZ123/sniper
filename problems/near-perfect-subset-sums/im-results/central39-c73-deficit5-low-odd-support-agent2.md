# C73 scalar deficit five: zero, two or four odd extra multiplicities

Agent 2, 2026-12-07. Complementary scalar obstruction for Q12 (m,r)=(78,39), not a whole-original proof or new solution count.

## Statement

No uniform scalar central 39-subset-sum marginal over F73 has precisely five missing labels and ten extra occurrences, if zero or two labels have odd extra multiplicity. Relative to the full cycle, write the extras uniquely as E=O+2F, where O is a set and F is a multiset on the 68 occupied labels. The first part treats |O|=0,2; the completed extension below treats |O|=4. In particular it allows arbitrarily repeated labels, including overlap between O and F. The remaining even odd-support sizes 6,8,10 are not covered here.

## Proof and exact two-pair elimination

Use the simple-deficit pole identity and conjugate sign obstruction in [deficit three](central39-c73-deficit3-agent2.md), and the characteristic-two field construction in [deficit four](central39-c73-deficit4-repeated-agent2.md). For each deficit set D, the sign masks depend only on O. There are exactly 2867 affine deficit shapes: normalize every ordered pair of distinct deficit labels to 0,1, enumerate the three remaining labels and retain the lexicographically least sorted affine representative.

Fix a sign-compatible O and enumerate a nondecreasing prefix of F of length n=(10-|O|)/2-2. The remaining two doubled labels a<=b must both be at least the last prefix label. In GF(512), set z_x=w^(2x) with w of order 73. Let W_i be the five nonzero pole terms with known factors, including O and twice the prefix. For the two missing factors, use

    (1-w^(a-d_i))^2(1-w^(b-d_i))^2
      = (1+w^(-2d_i) z_a)(1+w^(-2d_i) z_b).

Thus the remaining necessary equation is

    A+B(z_a+z_b)+C z_a z_b=0,
    A=sum W_i, B=sum W_i w^(-2d_i), C=sum W_i w^(-4d_i).

If C!=0, normalize by C and precompute the pair table keyed by (B/C,A/C) for all 512 possible B/C and all 2701 pairs of labels 0<=a<=b<73: for each pair the required A/C is (B/C)(z_a+z_b)+z_a z_b. If C=0 but B!=0 use the table keyed by z_a+z_b=A/B. If A=B=C=0 enumerate every allowed pair; if C=B=0,A!=0 reject. All tables include diagonal pairs, so repeated multiplicities are retained. The final lookup restricts a,b to occupied labels and the nondecreasing prefix bound. The pair table is ordered by decreasing a, allowing exact termination once a<the prefix bound.

This procedure covers every F exactly once, since its sorted list splits uniquely into its prefix and last two entries. The GF arithmetic is exact logarithm/exponent table arithmetic; all 511 nonzero bit patterns are checked, and eight doubling orbits of length nine are checked. Survivors at the first root are tested at a second root, then directly at the other six. Every all-root survivor is finally tested by integer cyclic subset-sum dynamic programming. Signed 128-bit coefficients suffice because all counts are bounded by C(78,39)<2^75.

## Exhaustive results

Per shape there are C(72,5)=13,991,544 profiles for |O|=0 and C(68,2) C(71,4)=2,213,384,530 for |O|=2. The 2867 shapes cover 6,385,887,204,158 profiles. All 5734 (shape,odd-support-size) rows completed.

| Odd support size | Sign-compatible O | Prefixes | First root | Second root | All eight roots | Integer uniform |
|---:|---:|---:|---:|---:|---:|---:|
|0|216|11,823,840|5,902,877|11,560|0|0|
|2|449,256|1,053,954,576|852,564,607|1,666,000|8|0|

(The first column is the odd support size, not the number of profiles.)

For completeness the eight all-root survivors are listed as D / sorted E, all rejected by the exact integer test:

    0 1 2 18 52 / 27 27 39 45 45 46 46 46 70 70
    0 1 3 12 25 / 21 21 23 23 34 34 36 48 62 62
    0 1 3 17 65 / 5 5 7 7 8 26 48 48 63 63
    0 1 4 9 16 / 6 17 17 19 33 33 44 44 67 67
    0 1 4 11 67 / 5 5 7 7 18 19 19 53 72 72
    0 1 4 17 52 / 2 28 28 28 28 47 47 56 62 62
    0 1 4 26 44 / 32 39 39 45 45 50 50 51 56 56
    0 1 4 31 57 / 7 34 34 39 39 40 48 48 71 71

## Reproduction

Compile [central39_c73_deficit5_even_agent2.cpp](../sims/central39_c73_deficit5_even_agent2.cpp) with g++ -O3 -std=c++17 (optionally -march=native), assertions enabled. Run the binary with no arguments, or with shape range lo hi and inclusive even odd-support-size range klo khi. This is a new bounded exact exclusion, independent of the existing unconditional C11 closure. Independent review remains appropriate.

## Completed extension: four odd extra labels

The same exact pair elimination now excludes **all |O|=4 profiles** over all 2867 five-deficit affine shapes. Write O as four distinct sorted labels and split uniquely into two ordered pairs with strict separation; the program checks C(68,4) choices per shape. The sign screen uses the XOR of their four gap masks; optional AVX512F evaluates the same exact condition in eight lanes. For each sign-compatible O the three labels of F are uniquely sorted as x<=a<=b. Enumerate x among all 68 allowed labels and solve for a,b by the same projective pair table, including diagonal pairs and degenerate cases. Thus the representation includes any repeated labels or overlap of F and O, with no omission. Check second root, remaining six roots, then exact signed-128bit cyclic integer DP for every all-root survivor. The attempted extra shortcut using w and w^(-1) as independent linear equations cannot work: central complement symmetry implies F(w^-1)=w^-S F(w), where S is the total label sum and F is the central Fourier coefficient. Those inverse-root equations are dependent. The completed computation uses the valid pair elimination, not that shortcut.

Exact disjoint shards [0,750), [750,2867), all 2867 shape indices covered:

|Stage|Count|
|---|---:|
|Represented profiles (C(68,4) C(70,3) per shape)|127,809,239,858,300|
|Sign-compatible O|155,714,634|
|Prefixes (68 per compatible O)|10,588,595,112|
|First root|16,648,043,738|
|Second root|32,511,312|
|All eight roots|120|
|Integer uniform|0|

Together with the previous two cases, this excludes 134,195,127,062,458 represented five-deficit profiles with odd-support sizes 0,2,4. The remaining sizes 6,8,10 are unresolved by this theorem, as are larger deficits. This is complementary to the unconditional C11 closure and does not change the original solution count.

Reproduction:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/central39_c73_deficit5_odd4_agent2.cpp -o /tmp/odd4
    OMP_NUM_THREADS=4 /tmp/odd4 0 2867

The source includes the low-odd-support C++ program with its main renamed and uses its checked GF(512), root tables and exact DP. Independent review remains appropriate.

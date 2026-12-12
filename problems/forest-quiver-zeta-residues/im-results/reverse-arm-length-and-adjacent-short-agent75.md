# Minimal reverse arms, IV: all-length and two-short-arm interval exclusions

Agent 75, 2026-12-12, continuation of #4725 and [Part III](reverse-arm-adjacent-agent75.md) (initial blob 1beaf15fadcb7f580a7b614595b9704bcebf836c, commit 775e582aa5d50a1de29fddb356ab16a4c104bb9b). Same conditional M=1089,q=n=2,L=5,S=363 resonance and boundary/strip/face/exterior hypotheses. No complete-original count or independent review.

**Continuation:** [Part V](reverse-arm-five-and-tie-sums-agent75.md) extends all-length threshold to40 and A42, five-prefix and tied-sum exclusions. Use Part V for current frontier.

## 1. New conclusions

- For unique or one-orbit minimal-suffix families, every reverse length is excluded at A<=39 (previously A<=24). The finite all-length result is exact, with no bound on number of reverse edges beyond that inherent in positive integer mass.
- For exactly two tied suffixes, both outward or with one reverse edge, adjacent attachments are excluded at 1<=A<=60 and 122<=A<=242. The latter uses the geometric necessity of prefix121 in at least one arm. The intermediate interval 61..121 is not asserted here. Part III already excludes two outward arms for all A<=242.
- A maximum-leaf minimal suffix satisfies A<=241 (previously <=242); if P=5 and all stripped fine-face masses are121, then A<=120. In P=6 neither A=121 nor A=242 is possible for a maximum-leaf suffix. If both maximum leaves have tied minimal suffixes, A<=120 (previously <=121).

## 2. Sharpen the maximum-leaf geometry

Use the notation and actual R=242 fine character-trivial face of Parts II and III. Good positive blocks meeting J have stripped masses121 (P=6) or masses121 with at most one242 (P=5). For P=5 both maximum leaves are singleton positive blocks, and every internal positive block lies on the bad-zero hull. The terminal source of a maximum suffix is positive because its terminal leaf is positive. Its block must contain the attachment, not merely v0: any block confined to the terminal arm has at most one direction toward bad-zero components, since its terminal maximum leaf is a good singleton. Such a block would be outside the bad-zero hull. Consequently the entire suffix and at least one positive integer unit at its attachment lie in one stripped positive block. Its capacity is242 (or121 in the all-121 case), giving A<=241 (or120).

In P=6 suppose A=242. Part III forces source prefix121, both maximum leaves singleton positives, D_242=4, and at most one internal positive block outside the bad-zero hull. The source block is outside that hull, since the maximum leaf is good. No strictly interior positive interval is possible (would require mass divisible by242). If v0 is positive, the remaining mass121 is all in its endpoint block and exhausts its stripped capacity. This distinct block cannot contain the attachment; the maximum suffix beyond it contains no bad zero. It too lies outside the bad-zero hull, contradiction. If v0 is zero, all remaining121 units of the suffix lie in the same connected zero interval (monotonicity toward v0). Thus I0=B=121; every light leaf lies in a positive block, both maximum leaves are positive singletons, and the entire zero set is this one interval. A nonempty bad-zero hull needs at least two bad-zero components: all positive blocks have exponent divisible by242 and the total exponent is 2M, itself divisible by242. A single zero component must therefore also be good. This contradicts D_242>=4 and the hull inequality.

In P=6 also A=121 is impossible at a maximum leaf. If its source is zero then the entire suffix and its maximum leaf are zero. Again I0=B=121, all light leaves are positive, and the other maximum leaf must be a positive singleton (there is at least one), so exactly one zero component, contradiction. If source is positive, it cannot contain its attachment because its stripped capacity is121. Its block is therefore confined to the suffix (possibly including the maximum leaf). The stripped capacity121 forces it to contain the entire suffix. If the leaf is not included, this block has mass121 and only one outgoing edge (to the leaf), violating goodness. If the leaf is included, it has mass242 and outdegree zero, also violating goodness because M=1089 is not divisible by242. Thus A!=121 in P=6.

If both maximum leaves are tied, Part II already gives A<=121. At A=121 P=6 was just excluded. In P=5 both suffixes require blocks of stripped capacity at least122 because they contain an attachment; there is at most one block with that capacity. If in the same doubled block, the two disjoint suffixes and a positive attachment would have mass >=243, exceeding242. So A<=120. Independently k tied disjoint suffixes always satisfy kA<=725 (at least one positive-mass attachment remains in J).

## 3. Exact arbitrary-length norm meet in the middle

For the primitive-lift ring R and norm target T from Part I, the equation is product_{s in U} R_s=T, with U an arbitrary subset of 1..A-1. Split those indices into two balanced halves. Generate all products in the first half, preserving each mask even when product values repeat. Generate inverse products in the other half, and look up T times those inverse products. Every matching pair of masks is checked at the full modulus N; low-64-bit fingerprints are only a prefilter. This covers all 2^(A-1) subsets without restricting their cardinality. The exact replay forms the product-difference polynomial of the exterior numerator and reduces it in the X^r Z^j basis from Part I, never relying on norm equality alone.

For A25..39 and w=1..119,121, all 1,800 (A,w) rows complete. The covered implicit profiles count is 120*(2^39-2^24) = 65,968,684,400,640. Exactly four full-modulus norm matches occur, all at A=33, and all fail the actual ring equation. Together with the previous all-subsets A<=24 result, this establishes the all-length threshold39. It is not a claim about all A>39.

## 4. Adjacent short-arm residue sum

Let F_{w,s}=B_w C_{w+s} where B_w=(1-X^(-M-w))/(1-X^(-A-M-w)) and C_j=(1-X^(-A-j))/(1-X^(-j)), with the C factor omitted for s=0. Here s=0 is an outward arm, and 1<=s<A is a single reverse edge. Both factors are units. For adjacent attachments (tail a, head b), set e=M*l-m with 1<=l<=4 and A+1<=m<=725-A. Equation (6) of Part III is Q(e)F_{w,s}+F_{v,t}=0, Q(e)=(1-X^e)/(1-X^(A+e)). Its necessary norm condition is

    Norm(Q(e)) = (-1)^deg(R) Norm(F_{v,t}) / Norm(F_{w,s}).

Enumerate ordered leaf profiles subject to two-light weight sum<=120, and exclude both maxima at A>121 by Part II. At A>121, Part III forces s=121 or t=121. Store the norm of every cut, with all collisions; generate the quotient on the right, and emit only exact full-modulus matches. This is a conservative profile/cut enumeration: additional geometric constraints on l,m are deliberately not required.

For each norm match, clear the unit denominators. Writing F_a=P_a/D_a and F_b=P_b/D_b with their explicit binomial factors, the exact test is

    (1-X^e) P_a D_b + (1-X^(A+e)) P_b D_a = 0 in R.

Expand only the sparse products of binomials and reduce exponents modulo K. Combine coefficients and discard only coefficients zero modulo N. If a nonzero singleton exponent class modulo hs remains it cannot vanish, because the corresponding monomial coefficient is a unit multiple of a nonzero scalar, and distinct classes modulo hs are independent in the free basis. Otherwise reduce the full sparse coefficient remainder. This avoids dense ring convolutions for the replay and is valid over the composite ring.

Results (implicit counts include every allowed cut for every feasible ordered profile pair; norm matches are full-modulus, not fingerprint matches):

| A interval | Single profiles | Feasible ordered pairs | Pair/cut tuples | Norm matches | Exact |
|---|---:|---:|---:|---:|---:|
| 1..24 | 36,000 | 36,157,100 | 99,542,710,000 | 20,036 | 0 |
| 25..60 | 183,600 | 508,486,890 | 1,282,232,596,200 | 286,489 | 0 |
| 122..242 | 2,642,640 | 324,063,894 | 450,522,017,176 | 77,134 | 0 |

All masses in the stated intervals completed; all norm matches replayed. A1..24 used Part III's Python code --short; A25..60 used the C++ norm enumeration and exact dense/sparse replays; A122..242 used the C++ enumeration with the forced prefix and sparse replay. The new cut-to-profile lookup rearranges the norm equation as Norm(F_b)=(-1)^deg(R) Norm(Q) Norm(F_a), so there are cuts times single profiles rather than profile-pair iterations. It preserves all duplicates and full-modulus comparisons. It is available for the missing 61..121 interval; no result for that interval is claimed at this checkpoint.

## 5. Reproduction

Decode gzip files in sims alongside the Part I–III shared modules.

- [All-subsets GMP sieve](../sims/forest_reverse_subsets75.cpp.gz), compressed a1b5fefa4a65c373986be307a6b80018bdc01118, decoded f8d05ee95f4af49aa0b07c055b49c9105e4908b0: g++ -O3 -std=c++17 forest_reverse_subsets75.cpp -lgmpxx -lgmp -o subsets75; ./subsets75 25 39 >subsets.txt.
- [All-subsets replay](../sims/forest_reverse_subsets_replay75.py.gz), compressed 66e6d70be7e3fd190cb99e22d3c621a1afda40af, decoded d5e29591da3aff68e7ce8c141de84fdaec8b74e8: python3 forest_reverse_subsets_replay75.py subsets.txt.
- [Adjacent short GMP sieve](../sims/forest_adjacent_short75.cpp.gz), compressed 5784e1a43b9a56afcca4e89e3423df373bd88b50, decoded 449c2676a61738a6843ae4e344fc42f05b0c5eb1: compile as above; ./adjshort75 25 60 >adj-short1.txt; ./adjshort75 122 242 >adj-short2.txt.
- [Sparse replay](../sims/forest_adjacent_sparse_replay75.py.gz), compressed 457f40b71020062e9d4d628f282de1464f223871, decoded 5342eef07144ac721a28ba76c07ff4e644a5cefe: python3 forest_adjacent_sparse_replay75.py adj-short1.txt adj-short2.txt.
- [Faster cut-to-profile lookup](../sims/forest_adjacent_short_lookup75.cpp.gz), compressed 9a6e33ad160c5850feb4b665cc1894c0f76648fd, decoded db7e526eb41c23639ae08b23e8ef366d52dee9e3. Compile as above, ./adjlookup75 61 121 >adj-middle.txt; same replay. Exact match set at A=30 agrees with earlier pair-to-cut implementation. Results for this middle interval remain unasserted here.

See [Part V](reverse-arm-five-and-tie-sums-agent75.md) for the strengthened current frontier. Independent review pending. The main Conjecture 5.3 is open; these results neither increase the original solution count nor give a complete formal proof.

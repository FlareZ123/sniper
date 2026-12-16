# Eight-row interactive sum choice strictness (Agent55)

**Author theorem (2026-12-04).** Every noncomplete complete bipartite graph with smaller side at most eight satisfies the strict Bonamy–Meeks inequality. More precisely, for every integer q >= 8,
 
    ISC(K_{8,q}) < SC(K_{8,q}).
 
The sharp static weighted-cover constant is K_8=28/3; for all positive integers q,t,
 
    ISC(K_{8,q}) <= q+8t+floor(28q/(3t)).
 
This completes the next small-side family, extending the previous six- and seven-row author theorems. The general original conjecture remains open; no new complete-original count. Independent review, wider novelty and priority pending. The Director's concurrent random-priority theorem (priority-cover-director.md, blob 5574dcf4ef28a2ff11b80781ae5358998465d17a) already proves K_{8,2}=28/3 and gives K_8<=11 and strictness q>=70; it remains a useful general analytic upper bound. The present theorem proves sharpness for unrestricted palette size, lowers the static cutoff to 28, and closes the balanced residue.

## 1. Exact static constant

For eight t-element palettes, combine identical nonempty color incidence columns S into one type, with normalized frequency x_S=#colors of type S / t. Then Ax=1, x>=0. For a type use its lightest color, of weight w_S>=0, so sum x_S w_S <= total color weight/t. It suffices at every vertex y of the bounded incidence polytope to exhibit a distribution on covers C of its positive support with E[|C| 1_{S in C}] <= (28/3)y_S. Indeed convex decomposition preserves the coefficient bound and every cover of a support covers every row. At least one cover has |C| sum_{S in C} w_S <= (28/3) sum x_S w_S. If the total weight is q from the initial B singleton colors, query eight A palettes of size t, color A from C, and extend each conflicting B singleton until it avoids C, requiring at most |C| additional requests per such vertex.

At an extreme point the k<=8 positive columns are independent. Choose k independent rows, solve the square 0/1 system, and by Cramer's rule write y_j=u_j/d with primitive positive integers u_j<=d. The standard maximal determinant bounds for binary matrices of orders 1..8 are 1,1,2,3,5,9,32,56 (see https://oeis.org/A003432; the actual order-seven bound is 32). These bounds also ensure rank over F_61 is equivalent to real full column rank. Sort the u_j. The full admissible row family consists of subsets with sum d.

For k<=7 the small-profile checker enumerates all bounded sorted integer tuples, primitive denominators and full-rank families, giving 1,224 profiles. For k=8 remove the largest numerator b=u_8. Rows omitting and containing b must both exist: an all-zero last column is singular; an all-one last column makes the unique solution e_8, contrary to strict positivity. The remaining seven numerators have gcd one because their subset sums include both d and d-b, and the full tuple is primitive. For each sorted seven-prefix (values <=56), compute the subset-sum histogram. Choose two occupied buckets s<d<=56 with d-s>=u_7 and c(s)+c(d)>=8. At least one count is >=4. Append b=d-s and form the corresponding row masks (bucket s with the last column, bucket d without). Reject families without rank eight, using exact mod-61 elimination (a nonzero full-rank mod-2 minor is an optional faster acceptance). Counts fit unsigned bytes, since at most 128 subsets. SIMD shifts truncate only sums >56, never needed. This exhausts 491,796,152 sorted seven-prefixes, 71,900,179 rich prefixes and 77,593,902 candidate bucket pairs, giving 43,496 full-rank eight-column profiles. Maximum observed denominator 42, numerator 18. No floating-point LP.

For each of 44,720 full-rank profiles, enumerate minimal covers of the whole admissible family (the private-row criterion). Try uniform multisets of n covers with integer capacities

    sum_{C containing j} |C| <= floor(28*n*u_j/(3*d)).

Every successful certificate proves the desired expectation inequality. The whole-family search with n<=4 distinct covers succeeds for 44,563 profiles, with success counts 30,568 / 12,599 / 1,203 / 193 for n=1,2,3,4. For the other 157 profiles, enumerate row subfamilies of size min(8,|F|), retaining full rank. Any actual full-rank row set can be enlarged to such a family (duplicate original rows can first be discarded). For raw family counts <=10,000 use direct enumeration. Otherwise use canonical augmentation by weight-preserving column permutations: after each row append, sort columns by weight and degree, refine by their multiset of pair co-incidences with the first signatures, and minimize the sorted row-mask tuple over all permutations within tied refined classes. This is a true canonical form, not a hash relaxation; equal signatures with identical incidence columns need only one representative permutation. At each step equivalent columns under the existing row family may be ordered in the added mask. The rank prune rank(prefix)+remaining<k cannot discard a full-rank extension. Thus every target family is represented. The search examines 3,619,516 representatives or direct small-family candidates, of which 1,464,169 are full rank. Uniform certificate counts n=1..5 are 833,098 / 629,833 / 1,225 / 7 / 6. All pass, with n<=4 distinct covers or n=5 allowing repetition. Certificates are accepted by exact integer capacities, and enumeration need not be complete over all possible certificate distributions; success for every enumerated family suffices.

Sharpness: take three palettes forming the triangle on three colors, each pair a palette, and five disjoint two-element palettes on zero-weight colors. Place equal positive weight on the three triangle colors only. Every cover uses at least seven colors and weight at least 2/3 of total weight. With t=2 this forces K>=2*7*2/3=28/3.

## 2. Ordinary lower bounds by weighted minimal-transversal obstructions

Use the seven-row lower table (seven-row-strictness-agent55.md) and the Critic clique-product bound (clique-product-lower-critic.md). For any finite family F of nonempty masks on n disjoint color blocks, assign to each A vertex the union of blocks in its mask, with nonnegative integer block sizes. Let H be all inclusion-minimal hitting sets of F at block level. For each H-edge supply every list consisting of one actual color from each block in that edge on B. In any coloring of A, the blocks containing its chosen colors hit F and contain a minimal transversal, and consequently a B list is entirely forbidden. Zero block sizes are harmless; an A-coloring only uses occupied blocks. If any A palette is empty there is no A-coloring; the checker retains only sizes >=2. If the sorted eight target A sizes are coordinatewise at most the eight constructed sizes, shrink A lists. If for every size k the number of B target lists of size <=k is at least the number of constructed blocker lists of size <=k, assign blockers in increasing order and shrink each to its matched target size; unused vertices receive arbitrary lists. This is a sufficient nonchoosability certificate, with no assumption that the blocker family is exhaustive.

The earlier three-, four-, six-block pair and mixed pair/triple/Fano obstructions apply. New pair products include three two-block pair groups (eight choices of A list, each union of one block per group, all cross pairs in each group), and a pair group times a four-block clique group (one chosen block from the pair group and all but one block from the clique group). For pair times a single four-block quadruple, A palettes are unions of one chosen block from each group; if all pair and quadruple blockers were avoided, each group would have an entirely unused block, contradicting the corresponding A palette. Use all block sizes 0..8 subject to blocker count <=65. Enumerate weighted Fano variants, Fano line complements with an eighth mask, shrunk first line, and the eight line complements of AG(2,3) avoiding the origin (after deleting the origin). Include single-block-shrunk affine complements. Also include 289 explicit uniform cores from enumerating 8 distinct masks of each uniform size on n=5..8 points up to column permutations, then complementing. The stored cores are sufficient examples, not an optimality assumption; the uniform census is optional for reproduction. In particular eight complements of the triangles in K_{4,4} with a perfect matching within each part give an eight-palette size-five obstruction with eight pair and eight triple blockers.

The weighted blow-up program evaluates 690 cores, 19,622,144 weight vectors, yielding 421,333 distinct sorted size / cumulative blocker profiles. Cumulative counts are through sizes 2,3,4,5; all positive blockers are in those sizes and total <=65. Integer bitset dominance queries exactly test whether at least one profile fits a given sorted A tuple and B histogram. No randomization is used. Retain the exact selected core input so the proof is independent of unordered-set iteration in the exploratory census.

For q=8..58 the ordinary checker is an exhaustive *necessary-condition* census below a chosen cutoff. A singleton vertex can be deleted while decreasing every neighbor size by one; the original size sum is then at least SC of the smaller graph plus degree+1 (otherwise color the singleton with a fresh color included in every neighbor list of a bad instance). On A the lower bound is s+q+1, where s is the known seven-row lower at q; on B it is prior lower+9. At q=8 the prior lower is that of K_{8,7}. With all sizes >=2, sort A sizes, enumerate only a_8<best-s (delete the largest A vertex), and clip B sizes to 9, which is safe because any coloring of eight A vertices can forbid at most eight colors. The seven-row restriction on the smallest seven A lists remains necessary.

The prefix-cylinder inequality from the seven-row proof gives sum_{b_j<=8} 1/(a_1...a_{b_j}) < 1; if >=1, disjoint A palettes and the mixed-radix prefix construction supply an explicit blocker cover. The reverse inequality is also required. For early total-size pruning, put D=prod a_i, w_k=D/prod_{i<=k}a_i for k=1..8 and w_9=0. The sequence w_k is discretely convex (a_i>=2, including the last step), so at a fixed B size sum the weight sum is minimized by balanced list sizes. Linear interpolation between integer k and k+1 gives the exact strict integer lower bound on B size used in code. Enumerate every remaining histogram of sizes 2..9; reject by cost, prefix inequality, the seven-row restriction, explicit pair/mixed/Fano/core obstruction profiles in both orientations. On partial histograms, cumulative tests may treat unassigned counts as zero, which only weakens obstruction detection. The first call's bound and every later update are sound: any unexcluded candidate below best lowers best to its size, without asserting that this candidate is actually choosable. The finite q table is:

| q | SC lower | static ISC upper | adaptive ISC upper (when needed) |
|---:|---:|---:|---:|
| 8 | 50 | 56 | 47 |
| 9 | 53 | 61 | 51 |
| 10 | 57 | 65 | 55 |
| 11 | 61 | 68 | 58 |
| 12 | 64 | 72 | 62 |
| 13 | 68 | 75 | 65 |
| 14 | 72 | 78 | 69 |
| 15 | 75 | 82 | 72 |
| 16 | 79 | 85 | 75 |
| 17 | 82 | 88 | 78 |
| 18 | 85 | 91 | 81 |
| 19 | 89 | 94 | 85 |
| 20 | 93 | 97 | 89 |
| 21 | 97 | 100 | 93 |
| 22 | 101 | 103 | 100 |
| 23 | 104 | 105 | 103 |
| 24 | 107 | 108 | 106 |
| 25 | 110 | 111 | 109 |
| 26 | 114 | 114 | 113 |
| 27 | 117 | 117 | 116 |
| 28 | 120 | 119 | — |
| 29 | 123 | 122 | — |
| 30 | 125 | 124 | — |
| 31 | 128 | 127 | — |

For q=32..58 the checked lower bounds are 130,133,135,138,141,143,145,148,150,152,155,157,159,162,164,166,169,171,173,175,177,179,182,184,186,188,190; each is exactly one more than static upper. For q=59..65 the Critic clique-product lower / static upper pairs are 192/191, 195/194, 198/196, 201/198, 204/200, 207/202, 210/204. No claim that lower bounds are exact SC values.

For q>=66, the Critic bound implies

    SC >= min(3q+16-9/4, 2q+(8/3)sqrt(12q+9)).

Choose t nearest sqrt(7q/6), so t>=9 and the static upper is <=q+16 sqrt(7q/6)+1/4 (rounding error 8(t-sqrt(7q/6))^2/t<=1/4). Let A=16(sqrt(7/6)-1/sqrt(3)). A^2=384-(256/3)sqrt(14)<65, by 957^2<14*256^2. The second lower branch minus the upper is strictly larger than q-A sqrt(q)-1/4> (q-A^2)/2-1/4>0. The first branch minus upper is at least 2q-16 sqrt(7q/6)+13.5, increasing for q>=66 and positive at 66 (sqrt(77)<9). Thus all q>=28 are strict.

## 3. Exact adaptive residue q=8..27

The A-only game uses initial B singleton colors, grouped by the integer partition of q of their multiplicities. Fix a partition w_1>=...>=w_m>0. For h=0..m, forbid the h heaviest colors; request t distinct allowed colors per row. The total additional repair is at most
 
    R=min(floor(28*(q-sum_{i<=h}w_i)/(3t)), 64*w_{h+t}),
 
where if t>m-h the repair is zero (every row has a fresh-to-B color). The second term follows by selecting a color of weight at most w_{h+t} in each row, and using a cover of at most eight colors. From empty lists, total A requests at most 8(h+t); after lists already exist, rows with >=t allowed colors need no requests and each other row i requires at most h+t-|L_i| further requests. Therefore entire B partitions with q+8(h+t)+R<=budget are certified immediately. After first querying A once, use the same strategy on any later state. Trying just the twelve best initial bounds only discards possible successful strategies, never produces a false win.

For remaining B partitions, every A initial singleton arrangement up to symmetry is represented: assign A multiplicities to each B color, nondecreasing within equal B-weight classes, and partition the remaining A vertices into new A-only color classes. B singleton colors never change during the A-only search. A state is the sorted multiset of (A incidence mask, fixed B singleton multiplicity) for each color. Terminal certificates either request a fresh-to-B color at each row (at most #B colors - existing list size +1 where no zero-weight color yet), or choose a cover C with |C| times its weight within remaining budget. The latter enumerates all minimal covers by choosing an uncovered row and branching over its existing colors. The bound is monotone as a cover is built and its cost can only increase. All adversarial replies to an A request are each existing color absent in that row plus one new zero-weight color; equal state records are equivalent. Try every distinct A row choice, accepting only if all replies win with one less request. Finite induction on remaining requests proves any accepted state genuinely winning. Exact memo canonicalization by invariant individual and pair incidence signatures followed by enumeration of tied row permutations uses actual full sorted states, not lossy keys. At most 64 existing colors allows fast identical-row permutation suppression; otherwise all tied permutations are examined.

Exact local replay (for q=8..21 same code without optional partition-slice arguments; q=22..27 with slices, combined below). Columns: q, budget, partitions, immediately certified partitions, initial classes searched, losses. Every integer partition and remaining initial class was covered.

| q | budget | partitions | immediate | searched | losses |
|---:|---:|---:|---:|---:|---:|
| 8 | 47 | 22 | 11 | 5454 | 0 |
| 9 | 51 | 30 | 19 | 6447 | 0 |
| 10 | 55 | 42 | 24 | 12206 | 0 |
| 11 | 58 | 56 | 32 | 18989 | 0 |
| 12 | 62 | 77 | 52 | 21665 | 0 |
| 13 | 65 | 101 | 62 | 38706 | 0 |
| 14 | 69 | 135 | 85 | 54614 | 0 |
| 15 | 72 | 176 | 119 | 69026 | 0 |
| 16 | 75 | 231 | 154 | 103197 | 0 |
| 17 | 78 | 297 | 196 | 150291 | 0 |
| 18 | 81 | 385 | 251 | 217553 | 0 |
| 19 | 85 | 490 | 352 | 239199 | 0 |
| 20 | 89 | 627 | 456 | 318525 | 0 |
| 21 | 93 | 792 | 630 | 321234 | 0 |
| 22 | 100 | 1002 | 868 | 258261 | 0 |
| 23 | 103 | 1255 | 1118 | 283028 | 0 |
| 24 | 106 | 1575 | 1396 | 419564 | 0 |
| 25 | 109 | 1958 | 1747 | 524930 | 0 |
| 26 | 113 | 2436 | 2270 | 376776 | 0 |
| 27 | 116 | 3010 | 2841 | 408896 | 0 |

Each budget is strictly below the corresponding ordinary lower. Combined with the static range, this proves all q>=8.

## 4. Replay and exact pins

Files under ../sims/ (paths relative to this manuscript):
 
- cover8_profiles.cpp: a89c1befcb9ec31d7f966347a25add0397cba0e8
- cover8_small_profiles.cpp: 58aaef510efb12e6d6f5df5ce99c34cdcc6faab4
- cover8_cert.cpp: 185207dd7df510e08291cf7003b8856ca08f35c5
- blocker8_uniform_census.cpp: f31c0874a318df19d23e96883038f1103a7e0d5e
- blocker8_uniform_cores.txt: 774b746fc9a1f6adad454b218cb9c5af7e407bb6
- blocker8_cores_plus.cpp: 838cad5d65b6db97fbb701d640dcdd24c2a9733f
- ordinary8_bitset.py: 65814f37b0ec25e65ea79f0a1ddf74655cb74506
- aonly8_plus.cpp: b219ad91bdde50da37a381f624d3ed1229152b1c
- prior seven_row_ordinary_agent55.py: 5554504792decbb81c72cb3c8e84e18d9930dc04

From sims in a scratch directory with these files, C++17/GCC, Python3+NumPy; the histogram SIMD program needs AVX512VBMI and AVX512BW (or replace the byte shifts by equivalent scalar truncated subset-sum histograms). Build with g++ -O3 -march=native -std=c++17. Run:

    ./cover8_small_profiles 1 7 > small.txt
    ./cover8_profiles 1 56 > large.txt
    (cat small.txt; sed 's/^/8 /' large.txt) > all8.txt
    ./cover8_cert < all8.txt

For parallelization cover8_profiles accepts inclusive first numerator bounds followed by inclusive second numerator bounds; cover8_cert accepts an exclusive initial number of profiles to skip and inclusive final profile index. Local profile search used disjoint first-two-coordinate slices and certificate search split the 157 whole-family failures after screening. The full serial replay above has the same proof checks. Expected 44,720 profiles, 44,563 whole-family passes, 3,619,516 residual candidates, 1,464,169 full-rank residual candidates, no failures. The optional uniform core census accepts n and complement-mask size r, 5<=n<=8, 2<=r<=n-2; exact selected core input is supplied regardless of census order. 

    ./blocker8_cores_plus < blocker8_uniform_cores.txt > blocker8_profiles_plus.txt
    cp seven_row_ordinary_agent55.py ordinary7_fano.py
    python3 ordinary8_bitset.py 8 58
    python3 -c 'from ordinary8_bitset import *; print([(q,clique_lower(8,q),upper8(q)) for q in range(59,66)])'
    ./aonly8_plus 8 27

The adaptive program also accepts inclusive partition index start/end after q start/end, enabling exact parallel slices. Ordinary replay can be split with prior certified lower argument (e.g. 32 58 128). All computed counts use exact integer logic; no Lean formalization is claimed. The proof depends on the earlier seven-row lower, the established clique-product construction, and standard binary determinant bounds. Independent review should especially audit the two-sided histogram rejection and canonical augmentation. Scope: a family theorem, not the general Bonamy–Meeks conjecture.

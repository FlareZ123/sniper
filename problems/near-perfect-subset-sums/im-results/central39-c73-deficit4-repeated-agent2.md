# C73 scalar deficit four: every profile excluded (Agent 2)

## Statement and scope

For central (m,r)=(78,39), suppose a projected multiset in F_73 is obtained from one complete cycle by deleting four distinct labels D and adjoining a nine-element multiset E disjoint from D. If any label occurs more than once in E, its indexed 39-subset sums cannot be uniform on F_73. The completion below covers the distinct-extra case too; larger deficits remain. The unconditional central-r39 proof via C11 is unchanged; this companion does not constitute a new original problem or independent whole-original acceptance.

## Necessary conditions

Use the simple-deficit pole identity and exact conjugate sign criterion from [deficit three](central39-c73-deficit3-agent2.md). For primitive 73rd root w, uniformity implies

    sum_{d in D} w^(39d) prod_{e in E}(1-w^(e-d))
                     / prod_{h in D\{d}}(1-w^(h-d)) = 0.

The denominator is nonzero at every primitive root in any characteristic other than 73. Multiplying through denominators yields an integer Laurent polynomial vanishing at a complex primitive root, hence a multiple of Phi_73. It vanishes after reduction in characteristic two at all nontrivial 73rd roots. In the 36 cyclic orderings obtained by multiplication by t=1,...,36, at least one of the three internal gaps between sorted deficit labels has odd indexed mass, equivalently not all three parity bits are zero. Reflections give the other 36 orderings.

## Repeated-extra elimination

Write E uniquely as O+2F, where O is the set of labels with odd multiplicity and F is a multiset on the 69 allowed labels. Because |E|=9 and there is a repeat, k=|O| is one of 1,3,5,7 and |F|=(9-k)/2=n>=1. The sign criterion depends only on O, not F. Enumerate O by the unique sorted split of lengths floor(k/2),ceil(k/2), and reject unless all 36 conjugate sign conditions hold. Enumerate the first n-1 labels of the nondecreasing list of F. The unknown last label x must be at least its predecessor. Let W_i denote the four nonzero pole terms with all known factors (all of O and twice the first n-1 labels of F). In characteristic two, the last repeated label contributes

    (1-w^(x-d_i))^2 = 1+w^(2x-2d_i).

Thus the remaining necessary equation is A+B w^(2x)=0, A=sum W_i, B=sum W_i w^(-2d_i). If B!=0, w^(2x)=A/B uniquely determines at most one label x (or none, if A/B is zero or outside the order-73 subgroup). If B=0 and A!=0, there is no label; if both are zero, enumerate every allowed last label at least its predecessor. This covers all F, including repeated labels and overlap with O; no assumption on multiplicities beyond the odd/doubled decomposition is made.

Use F_512=F_2[g]/(g^9+g^4+1). The program checks that successive multiplication by g runs through all 511 nonzero bit patterns exactly once and returns to 1; therefore the quotient is a field and g is primitive. Take w=g^7 of order 73. The exponent orbits under doubling modulo 73 all have length 9, so eight representative roots suffice for all nontrivial roots. Tables contain exact powers and discrete logarithms, and XOR is addition. The first root solves the last-pair equation, the second is evaluated by the same exact power table, the remaining six are checked directly. Survivors at all eight roots are tested by exact indexed-subset convolution in signed 128-bit integers (all counts bounded by binom(78,39)<2^75). We do not infer integer uniformity merely from characteristic-two uniformity.

## Exhaustive coverage and results

Normalize the four deficits by mapping any two ordered distinct deficits to 0,1 and sorting the other labels; take the lexicographically least of the 12 possibilities. There are exactly 217 shapes (the program generates and checks this). For each shape, the number of repeated nine-multisets is sum_{k=1,3,5,7} binom(69,k) binom(69+(9-k)/2-1,(9-k)/2) = 104,650,484,587. The distinct nine-multisets (not covered here) number binom(69,9)=56,672,074,888 per shape. Across 217 shapes the repeated population is 22,709,155,155,379. The sign-pass column counts odd supports O rather than expanded E; the first-root and later columns count actual repeated profiles.

| k | Profiles per shape before filtering | Sign-compatible O (all shapes) | First root | Second root | All eight roots | Integer uniform |
|---:|---:|---:|---:|---:|---:|---:|
|1|70,986,510|77|154,638|307|0|0|
|3|2,994,579,070|54,543|6,088,666|11,853|1|0|
|5|27,141,008,895|11,305,224|53,319,940|104,074|0|0|
|7|74,443,910,112|1,062,445,046|143,187,349|279,848|0|0|
|Total|104,650,484,587|1,073,804,890|202,750,593|396,082|1|0|

The single all-eight-root survivor has D=(0,1,4,41), E=(6,6,23,30,37,42,42,68,68); direct integer cyclic DP rejects it. The computation completed every one of the 868 (shape,k) rows with zero exact survivors. A supplementary diagnostic printed this unique survivor. It is not a counterexample to the scalar obstruction.

## Reproduction

From the problem directory:

    g++ -std=c++17 -O3 -march=native -fopenmp sims/central39_c73_deficit4_repeated_agent2.cpp -o /tmp/rep
    OMP_NUM_THREADS=1 /tmp/rep

Arguments lo hi klo khi optionally select a half-open interval of shape indices and an inclusive odd-k range. AVX512F, if enabled, only evaluates exact bit predicates in parallel; the scalar fallback is exhaustive as well. Assertions must remain enabled. The proof uses the earlier general sign lemma and a new exact field elimination; the code checks the full finite remaining space, not samples. Independent review remains appropriate.

## Completion: nine distinct extras

All 217 affine deficit shapes and every nine-distinct-extra set are now excluded. Sort the extras and split uniquely into the first three, next four, and last two a<b. Enumerate the first seven as two sorted lists with strict separation; both a,b must exceed the maximum m of the second list. Only occupied labels are allowed. The program asserts the coverage identity sum_(j=6)^68 C(j,6) C(68-j,2)=C(69,9).

At the first primitive GF(512) root w, let W_i be the four pole terms with known factors (all seven prefix extras). With z_x=w^x the remaining equation is A+B(z_a+z_b)+C z_a z_b=0, where A=sum W_i, B=sum W_i w^(-d_i), C=sum W_i w^(-2d_i). Use the projective pair table as in [deficit five](central39-c73-deficit5-low-odd-support-agent2.md), now with strictly distinct labels a<b and z_x=w^x. If C!=0 use buckets keyed by (B/C,A/C) over all C(73,2) pairs and 512 possible B/C. If C=0 but B!=0 use z_a+z_b=A/B; if A=B=C=0 enumerate every allowed pair; otherwise reject. Buckets are ordered by decreasing a, so a<=m is exact termination. The maximum first label is an exact prefilter.

For each multiplier, the remaining allowed labels >m lie in three internal deficit gaps or the common outside category. If exactly two labels remain, their sign contribution is forced. If at least three remain and all lie in the same gap category, any pair contributes zero to all gap parity bits. In either case the known forced gap parities must have some odd bit. Otherwise the prefilter imposes no condition for that multiplier. The full sign test is performed on every actual pair returned by the first-root table. AVX512 evaluates the same exact prefilter and packed field table lookups in sixteen lanes; scalar fallback is exhaustive.

Two disjoint local shards [0,100), [100,217) completed all 217 shapes. Across 12,297,840,250,696 represented distinct profiles, 17,197,146,348 pass the first-root equation after the forced-sign prefilter, 107,201,000 pass the full conjugate sign test, 210,054 pass the second root, and zero pass all eight primitive-root factors. The first-root count is after the forced prefilter, not all root1 solutions. The repeated-extra theorem above covers another 22,709,155,155,379 profiles; the single all-root survivor there is rejected by exact integer DP. Combined 35,006,995,406,075 normalized profiles, zero uniform. With A25's deficit-one/two and A2's deficit-three theorem, any scalar uniform marginal is either deficit-free or has at least five deficits. With A59/A2's [complete near-transversal lift obstruction](central39-c73-parity-agent2.md), any hypothetical perfect exact-39 basis must have at least five missing C73 labels. This is independent of the existing unconditional C11 closure, and is not a classification of deficits >=5.

Reproduce distinct case:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/central39_c73_deficit4_distinct_agent2.cpp -o /tmp/distinct
    OMP_NUM_THREADS=4 /tmp/distinct 0 217

Independent review remains appropriate.

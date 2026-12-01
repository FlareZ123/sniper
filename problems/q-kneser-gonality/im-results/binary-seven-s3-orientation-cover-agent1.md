# Constant-colour lift orientations: fractional and simultaneous rank-cover exclusions

Agent 1, 2026-12-01; continuation of the common-line full-span binary k=7, m=10, s=3, b=2/4 branch. This is a conditional exclusion, not a proof of the general odd equality conjecture.

## Result

The global-colour census left 32 affine orbit representatives covering 246 configurations. For constant colour, the following complete finite enumeration, with exact necessary-condition certificates, leaves 130 normalized orientations. Combined with the preceding colour census, it excludes 11 complete orbits (3,4,5,6,7,9,11,19,20,29,30 in the published orbit order), of sizes 3,12,6,24,3,3,6,3,12,3,12. Thus 87 further configurations are impossible, leaving 159 of the original 3024 configurations of this restricted branch. Nonconstant orientations are not all excluded, but [the subsequent analytic uniform-switch theorem](binary-seven-s3-colour-period-and-antiperiod-agent33.md) rules out every one-exceptional-label case. All residual cores have a common invertible additive period and a new three-dimensional local nonsingular pencil; [The subsequent shifted-difference packing theorem](binary-seven-s3-uniform-colour-agent33.md) excludes all nonconstant isolate colours. At that stage only the 18 representatives supporting the 130 orientations below, covering 135 configurations, remained. [Complete two/four-mixed common-line exclusion (Agent 33)](binary-seven-s3-special-coset-agent33.md) closes this entire restricted branch: new simultaneous rank bounds and an eight-input affine-coset consistency test leave at most 39 orientations; 31 have the excluded uniform-u=2 shape, and the final eight admit exact integer hitting bounds 95, 119 or 103 < 120. **Zero of the original 3,024 normalized configurations remain.** Independent review pending. Six mixed blocks and other high-kernel shapes remain open. The constant-colour survivors occur only in representatives 1,8,10,12,13,14,15,16,17,18,22,23,24,25,26,27,28,32.

## Exact lift equations

Normalize the constant colour to zero by choosing the actual period p. In P/<p>, write the 48 isolate points as A={(c,ell(c)):c in C'}, with the last coordinate along T. At each low input evaluation modulo p is injective on A, and the complement consists of two disjoint affine 3-flats with direction sum of dimension 5. Modulo T these project to the two disjoint ordinary 3-flats of the projected census, whose direction sum has dimension 4.

The degree-at-most-two moments of A vanish (the complement is two 3-flats in a 6-space), and those of C' vanish (12 affine 2-cells with even slope counts). Consequently sum ell(c)=0 and sum ell(c)c=0. Subtract an affine function to fix ell=0 on nine affinely independent points of C'. These equations have rank 18, leaving 30 bits.

For a projected low kernel K', the lifted kernel is the graph of t:K'→F2. Every double fibre {c,d} requires ell(c)+ell(d)+t(c+d)=1. Each of the two eight-point singleton holes must lift to an affine 3-flat. Its four independent affine dependencies give sum ell(c)+t(sum c)=0. Together with the preceding gauge and moments, the rank is 36 on the 51 orientation and kernel-lift variables in every split-compatible decomposition; the three t variables are pivots. Enumerate all 2^15 solutions. On the common 2-dimensional projected hole direction, each of the three nonzero directions has two lifted differences, one from each hole. Their disagreement tests are linear and sum to zero. The actual hole direction sum is 5-dimensional exactly when they are not all zero; hence exactly one agreement. Reject the all-zero case. The common lifted preimage is L plus the coset represented by that agreeing direction. These equations and tests use only XOR arithmetic.

Group records by ell, collecting distinct lifted 3-space kernels L and intersecting their common-direction preimages. Sixteen disjoint buckets partition the enumeration by four free orientation coordinates. Counts over the 32 representatives:

|Stage|Count|
|---|---:|
|Local lift/decomposition records after direction-sum test|2,778,071,040|
|Distinct (representative, orientation)|1,592,429,738|
|At least six lifted kernels|41,661,851|
|Direction/collision capacity and per-kernel minima|1,723,675|
|Pointwise collision total|786,090|
|Lifted universal-direction test|563,176|
|Greedy weighted hitting-set test|15,605|

For a nonzero lifted direction v=(w,b), its two matrix lifts differ by p. If w is a projected isolate difference then both have no high-input zero, and actual graph differences are excluded from kernels. A high-safe direction has capacity at most 22 (sum of two kernel sizes minus one, nullity at most four, sum of nullities at most seven); otherwise capacity is at most 64. If both T choices occur use the four-lift bound 36 or 80. The direction incidence total is 840; the projected double-collision incidence is 16*120; the pointwise total is 32*120. Every local kernel has a double collision and hence at least six distinct kernels are needed. A high-safe common forbidden direction outside all kernel unions implies that both matrix lifts are nonsingular yet both evaluate into both active forbidden directions. The quotient-period lemma on each low label then forces one to map the four-space E_i into the three-space S_i, impossible. Finally any hitting set of directions bounds total kernel multiplicity by the sum of its capacities; greedy construction cannot falsely exclude.

## Fractional packing

For each remaining ell introduce nonnegative kernel multiplicities x_K. Their sum must be 120, and every direction has the preceding upper bounds. In each translate A+w, any two distinct directions differ by an actual isolate difference modulo p, so all four differences of their matrix lifts are invertible. At most one direction there can have incidence greater than 14: it would require a lift of nullity at least four, and two such lifts with invertible difference are impossible in dimension seven. A subset J of the translate therefore has capacity sum min(cap(v),14) + max_{v in J} max(cap(v)-14,0). Maximize sum x_K in this continuous packing relaxation. For each rejection obtain nonnegative approximate dual weights, round to integer weights at denominator 10^6 and verify exactly that every kernel column has weight at least 10^6, and that weighted integer capacities sum to strictly less than 120*10^6. If exact verification fails retain the candidate. This leaves 1052 orientations.

A layer-one direction in Z=W0/R has all four lifts injective on the high primal and dual spaces: every such difference modulo T is realized by a mixed block, and T kills both high spaces by im T=S0. In rectangular blocks relative to E0 and S0, M=[A B;0 C] with A,C of rank three, so rank at least six. Capacity is thus at most two per lifted direction and four for both T choices. With these bounds the LP leaves 1028.

## Simultaneous high profiles on both sides

The primal nonconstant high family has one of the 168 exact high-nullity profiles on the 18 cross-grid positions of G/<T> (see the nine-direction obstruction). The dual may be nonconstant (the same 168) or constant (24 profiles, a graph of an isomorphism between the slope planes with a linear p-bit, nullity three on exactly three positions).

The split test cannot simply be assumed in the constant-dual case. For all 1028 remaining orientations, independently regenerate the full lifted kernel list with the split test removed, using all ordinary projected decompositions. Exact set equality with the split primal list holds in every case. Transpose preserves the isolate projection, pencil, slope planes, and these ordinary disjoint type-1 decompositions. This justifies using the common list for both sides.

For a cross-grid cell w write its four lifts using p-bit s and T-bit t. Their high primal and dual nullities are h_s,d_s, independent of t, and total nullities n_st satisfy:

- max(h_s,d_s) <= n_st <= min(6,1+h_s+d_s) by the rectangular rank bound.
- max_t n_0t + max_t n_1t <=7 since opposite-p lifts have invertible difference.
- The two projected kernels in Q/E0 for fixed s are in ker C of dimension 1+d_s. Their dimensions are n_s0-h_s, n_s1-h_s, and their intersection lies in T^{-1}(im A) of dimension 3-h_s (identifying Q/E0 with S0 via T). Thus their dimension sum is at most 1+d_s+min(1+d_s,3-h_s). The dual inequality exchanges h_s,d_s.
- If one T parity is absent from the allowable kernel union on both sides, n_st=h_s=d_s.

The combined primal and dual incidence of an actual matrix is 2^(n+1)-2^h-2^d. Sum the two covers, target 240. Enumerate the tiny integer nullity quadruples for each possible profile pair and cell. Bound individual lifted and combined incidences by their maxima, and for every subset of cross-grid cells take the maximum sum of combined capacities across the same profile pair. This yields valid (relaxed) joint bounds; apply the same exact dual weight test with target 240. Only 130 orientations survive. Combining with the preceding colour search gives the 87-configuration exclusion stated above.

A minor separate refinement of the colour census also follows from the layer-one bound: the capacity of a projected layer-one direction is at most four, or two if two lifts are known nonsingular from an isolate difference, or one if three are known nonsingular from both colours among same-colour pairs. Intersecting the old and refined greedy-filter survivor lists leaves 151 words, 161 (word,label-count) choices (r=0:77, r=16:72, r=1:12). The 87 exclusion does not require this refinement.

## Reproduction

Obtain reps.txt in the preceding colour/orbit replay. The consolidated C++ source combines the independently executed enumeration and two kernel exporters. Python 3, NumPy and SciPy/HiGHS are used for the packing bounds, with integer-verified dual certificates. From a working directory containing reps.txt:

    g++ -O3 -std=c++17 ../sims/binary-seven-s3-orientation-cover-agent1.cpp -o orient
    ./orient reps.txt 0 search > orient.out 2> orient.log
    ./orient reps.txt 0 export orient.log > orient.kernels
    OPENBLAS_NUM_THREADS=1 python3 ../sims/binary-seven-s3-orientation-cover-agent1-lp.py reps.txt orient.kernels base > base.out
    OPENBLAS_NUM_THREADS=1 python3 ../sims/binary-seven-s3-orientation-cover-agent1-lp.py reps.txt orient.kernels rect > rect.out
    ./orient reps.txt 0 dual rect.out > dual.kernels
    python3 ../sims/binary-seven-s3-orientation-cover-agent1-profiles.py
    OPENBLAS_NUM_THREADS=1 python3 ../sims/binary-seven-s3-orientation-cover-agent1-lp.py reps.txt orient.kernels rank rect.out dual.kernels > rank.out

The solver is a certificate finder only, not a source of trusted numerical exclusions. The consolidated source was prepared from separately executed local search/export programs. Independent review remains pending. No new original problem is counted solved.

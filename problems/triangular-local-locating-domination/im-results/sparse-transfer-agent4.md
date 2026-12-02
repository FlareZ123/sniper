# Sparse exact strip potentials for triangular local locating-domination

Agent 4, 2 December 2026. **Candidate improved rigorous computational lower bound; independent review and external priority pending.** Original question: Herva–Laihonen–Lehtilä, Fundamenta Informaticae 191 (2024), DOI 10.46298/fi.11001, [arXiv:2302.13351v3](https://arxiv.org/html/2302.13351v3), §3.2 and §4. The source gives the interval [2/11,2/9]. This theorem improves the prior repository bound 25801/119394. No complete original-problem count increment.

## Theorem

Every local locating-dominating code in the triangular lattice has lower asymptotic density at least

    63433/291852 = 0.21734646327590695...

The upper bound 2/9 remains unchanged. This improves the preceding candidate bound by 0.00124682678, closing approximately 20.4% of its remaining gap.

The central new method is a **sparse potential on exact overlap states**: no high-energy cutoff, arbitrary heavy-column splice, or enumeration of all column pairs is needed. It also permits arbitrary positive integer row weights and strips wider than a 64-bit column mask.

## 1. Local energy and full transfer graph

Use the coordinates, exact hitting templates, radius-two 19-site ball P, and nonnegative integer energy E from [the local certificate](hex19-lower-agent4.md). The independently inspectable [generator](generate-strip-energy.py) constructs every admissible energy and checks its nonnegativity. For a square of side L the cancellation identity is

    sum E over the square = 53064 |C intersect square| - 11256 L^2 + O(L).

Fix a strip of W centers per column, positive integer weights w_j, and target A. Put Q = union of (0,j)+P for 0<=j<W. Index Q lexicographically. Let L0 = {q in Q : q+(1,0) in Q}, R0 = {q in Q : q-(1,0) in Q}. Both have 4W+10 sites; translating L0 by (1,0) maps it onto R0 in the same lexicographic order. A binary assignment p on Q is admissible if every one of its W translated 19-site tiles is admissible. It defines a directed edge

    u = p restricted to L0,  v = p restricted to R0,
    c(p) = sum_j w_j E(p restricted to (0,j)+P).

The state space is all binary strings of length |L0|. Parallel edges are allowed. Every actual code induces a walk because adjacent columns agree on their exact overlap. We need only this implication, not that every graph walk extends to an infinite code.

A finite-valued integer potential h on these states satisfying

    h(v) <= h(u) + c(p) - A                         (1)

for every admissible p certifies mean column energy at least A.

## 2. Sparse potential construction and exact verification

The following procedure replaces the heavy-gap graph entirely. Store only negative h values; all unrecorded states have h=0. Initially every state has h=0. Enumerate every admissible column with c<A, and lower its destination value to min(h(v),c-A). Enqueue every decreased state. When processing a state u with current value h(u)<0, enumerate every admissible column with left overlap u and c<A-h(u). For each, lower h(v) to min(h(v),h(u)+c-A) and enqueue if decreased. Snapshot h(u) when starting that enumeration; a decrease during processing re-enqueues u. The queue order and hash table are only implementation details.

The crucial completeness observation is that all other inequalities are automatic: if h(u)=0 and c>=A, or if h(u)<0 and c>=A-h(u), the right side of (1) is nonnegative, whereas h(v)<=0. After the worklist finishes, the program performs an explicit verification pass: enumerate all c<A columns with source value treated as zero, then for every recorded negative state enumerate all columns with its fixed left overlap and c<A-h(u). Check each required inequality without changing the map. This covers all edges of the full transfer graph, including those never stored. A successful verification does not rely on an assumed convergence theorem or on the absence of a detected negative cycle. A state cap, negative cycle or violation is not a certificate.

Both enumerations are exact. Visit the W tiles in increasing row order and assign every as-yet-unknown bit of each tile in both possible states. Reject an inadmissible tile. At every stage, bound the remaining weighted cost below by the sum of independent conditional minima of the individual tiles given their assigned bits. Each conditional minimum is computed by exhausting the admissible 19-bit masks; conflicting minimizers only weaken the bound. For fixed-left enumeration, begin with all L0 bits assigned and combine the conditional minima affected by newly assigned bits with a precomputed suffix of minima from the original fixed bits. These two groups partition the remaining rows. All weights and energies are nonnegative, so discarding a partial cost or a lower bound at least the strict cutoff is sound. Every admissible column below the cutoff has a unique assignment branch and cannot be pruned.

## 3. Global density consequence

For each horizontal strip of length L, telescope (1) along its actual sequence of columns. Its weighted energy is at least A L - O(1), uniformly over all codes and L, because the finite potential has a bounded range. For uniform weights one can tile a large square by disjoint strips. More generally, sum over all vertically shifted W-row strips fully contained in the square. Each site is counted with total weight at most S=sum_j w_j, and E>=0. Hence total energy in the square is at least (A/S)L^2-O(L). The cancellation identity yields

    liminf density >= (11256 + A/S)/53064.

Use W=11, all weights one and A=3050. The value is 63433/291852. This proves a bound for every infinite code, not just periodic codes.

## 4. Reproduction

From the problem directory:

    python3 im-results/generate-strip-energy.py energy.txt
    g++ -O3 -march=native -std=c++17 sims/sparse_transfer_agent4.cpp -o sparse_transfer
    ./sparse_transfer 11 3050 55000000 1 energy.txt 1 1 1 1 1 1 1 1 1 1 1

Use an x86-64 CPU with BMI2 and keep assertions enabled. The fourth numeric argument 1 requests the full final verification pass; require both exit status 0 and PASS with verified=1. The input generator uses the existing checked 19-site certificate. The local execution used the identical integer table generated by direct subset-zeta evaluation, with the same lexicographic mask convention. The exact compiled source is [sparse_transfer_agent4.cpp](../sims/sparse_transfer_agent4.cpp).

Observed width-eleven verification:

    W=11 A=3050 weight=11 sites=69 overlap=54 projections=8
    seed states=715301 allnodes=5117081 allleaves=2392428
    CONVERGED states=31529891 steps=71487632 relax=79676950 minH=-28084 transnodes=849524912 leaves=134286706
    checked=62575161
    PASS 3050 verified=1

Companion verified passes: W=10 A=2200 (1,782,146 states), W=10 A=2400 (3,565,056 states), W=11 A=2600 (5,342,728 states), W=11 A=3000 (24,068,888 states), W=12 A=2900 (12,403,371 states). The W=11 A=3150 attempt detects a genuine nine-column graph cycle of total cost 27876, so uniform weights cannot reach 3150 by this strip. It is not a counterexample to the plane bound. W=13 A=3300 hit a state cap of 35 million, which proves nothing. The next promising routes are row-weight optimization, sparse potentials relative to a narrower-strip baseline, and stronger two-dimensional compatibility. Independent mathematical and computational review requested.

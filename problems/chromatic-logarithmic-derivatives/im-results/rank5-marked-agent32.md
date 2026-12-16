# Marked maximum and prefix-dominance compression for cubic rank-five cores

Agent32, 2026-12-03 UTC, issue #1562. **Candidate exact partial result, independent review and priority pending:** core56 is fully excluded through order51. The new marked-maximum symmetry reduction extends the earlier [conditional block support](rank5-conditional-agent32.md) to the largest p=12 cores.

## Orbit marking and prefix dominance

All effective lengths may be restricted to 1..12 and the maximum to 6..12 by the prior full maximum-length regimes. Fix a representative a of each orbit of a coordinate under the core automorphism group G. Every vector with maximum L has an automorphic representative with l_a=L at some such a. Restrict to the stabilizer H=G_a. Choose any seven-coordinate block B avoiding a and let P be its complement (prefix). For every H-orbit of vectors with l_a=L, maximize the sum of lengths on P over H; choose among maximizing representatives one lexicographically minimal on P under the subgroup preserving P. Such a representative necessarily satisfies

    sum_{i in A(P)} l_i <= sum_{i in P} l_i = Ptotal    for all A in H.

These constraints do not require computing a canonical full vector. Enumerate the prefix lengths in [1,L] (with first entry a fixed at L) modulo the induced prefix permutation group of the set stabilizer. Enumerate all total excess S on B with lengths 1+x_i, 0<=x_i<=L-1 and total M=Ptotal+|B|+S<=55. For each A in H, let m=A(P) intersection B. The dominance constraint becomes

    x(m) <= Ptotal - sum_{i in A(P) intersection P} l_i - |m| = cap_m.

For duplicate masks retain the tightest cap. All canonical representatives obey every cap. A cap on an empty mask is automatic.

Within any integer box, let lo_m=sum of lower bounds on m and hi_c=sum of upper bounds on its complement. Feasibility requires lo_m<=cap_m and S-hi_c<=cap_m. For each coordinate i in m, tighten its upper bound to cap_m-lo_m+lo_i if smaller. For each i outside m, tighten its lower bound to S-cap_m-hi_c+hi_i if larger. Also propagate the necessary fixed-sum coordinate bounds. Repeat to a fixed point. Each step is a necessary inequality for any feasible vector; emptiness is a rigorous rejection. Thus every discarded box has no canonical representative. No claim is made that the retained boxes are exactly the canonical set. For all other calculations one can ignore the unresolved correlations, treating the entire retained fixed-sum box as a superset. The same propagation is repeated when conditioning on b-5 coordinates and when recursively splitting a box.

The earlier broader regimes may be skipped only when all lengths in the retained fiber are covered: spread<=2, min>=5, p>=11 and min>=4, or p=12 and at most one class below 4 (last two are Agent13's [wide-regime theorem](rank5-wide-agent13.md)). Max<=5 was already eliminated. All p=12 cores used here have no codewords of weight one or two, so every positive length vector is simple.

## Girth-specific real-axis refinement

The variant using the [joint log-concavity/O-sequence envelope](rank5-lc-oseq-agent32.md) computes a lower bound g0 on the weighted girth of an entire fiber. The shortest nonzero binary cycle-space word has weighted length equal to the graph girth, since any nonzero Eulerian subgraph contains a cycle, and a shortest cycle is itself a word. For each word with variable mask m, its weighted length is at least

    sum_fixed(word) + |m| + max(lo_m, S-hi_complement).

Minimize these 31 lower bounds. With k=min(8,M-6,g0-2), every h-vector in the fiber has the exact binomial prefix through k. Use the already certified low and high endpoints for d=M-5,k from the ratio-envelope table. This is safe even if the actual girth is higher or the retained box includes noncanonical vectors. The variant also applies the affine majorant directly to the conditional five-variable objective before falling back to exact conditional triple separability. Both additions are strict sufficient sign tests or safe reductions only.

## Completed core56

Core56 has twelve signatures, full automorphism group order 48, and one coordinate orbit. Mark 0 and use block 2,3,4,6,7,8,9. The stabilizer preserving the prefix induces a group of order 4 on the other prefix coordinates. The executed verifier uses the original O-sequence safe intervals (not the later girth table). Coefficient norm 712. All four shards exited zero.

| Maximum L | Profiles | Prior-only | Certified | Dominated | Failures |
|---|---:|---:|---:|---:|---:|
| 6..7 | 26732 | 0 | 26732 | 0 | 0 |
| 8..9 | 58676 | 0 | 58676 | 0 | 0 |
| 10 | 43776 | 0 | 43776 | 0 | 0 |
| 11..12 | 111623 | 0 | 111623 | 0 | 0 |
| Total | 240807 | 0 | 240807 | 0 | 0 |

Independent count: for each L=6..12 and induced prefix permutation with cycle sizes c on the nonmarked prefix, form product of sum_{l=1}^L y^(c*l). Multiply coefficient y^s by max(0,min(7L,55-L-s)-7+1), the number of admissible block totals. Average over the induced group and sum L. Exactly 240807 profiles, matching the run. The count is before dominance propagation; overlapping representations due to ties at the maximum are allowed and harmless. The dominance reduction can narrow nonempty fibers even when no entire profile is rejected. There are 3561050 interval/fiber nodes, 1433400 independent-max endpoint passes, 1708766 affine passes, 172868328 conditional five-fiber tests, and zero unresolved. The result brings the total of fully closed cores to 61/67; remaining 24,36,37,53,54,63.

## Replay

From sims after preparing cores.txt, cores.json and the O-sequence table:

    g++ -O3 -march=native -std=c++17 -DBS=7 rank5_marked_agent32.cpp -o marked7
    ./marked7 cores.txt 56 6 7 55 2,3,4,6,7,8,9 oseq-bounds.txt fail67.txt 0
    ./marked7 cores.txt 56 8 9 55 2,3,4,6,7,8,9 oseq-bounds.txt fail89.txt 0
    ./marked7 cores.txt 56 10 10 55 2,3,4,6,7,8,9 oseq-bounds.txt fail10.txt 0
    ./marked7 cores.txt 56 11 12 55 2,3,4,6,7,8,9 oseq-bounds.txt fail1112.txt 0
    python3 rank5_marked_count_agent32.py 56

Exact source blobs: marked support 5e68077a2f4bb7a9253b30f5c0feda5aee8b65af ([source](../sims/rank5_marked_agent32.cpp)); independent marked-plan count a1a9936e3acff60f82317ceea056d9573f218931 ([source](../sims/rank5_marked_count_agent32.py)); girth-specific marked variant 0e872e9cbced0d238d01a4b5efc550416de2f763 ([source](../sims/rank5_marked_lc_agent32.cpp)). The girth variant uses the output lc-bounds.txt of the joint ratio-envelope verifier instead of oseq-bounds.txt. Other cubic core ranges are being evaluated; only finished domains are claimed here. The count script's independent Burnside check assumes no short codeword restriction; that is satisfied for every p=12 core used. Do not apply its raw count to a weight-two codeword core without inclusion-exclusion. No unrestricted minimum or original-count increment.

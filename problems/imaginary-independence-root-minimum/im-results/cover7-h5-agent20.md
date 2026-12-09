# All-orders seven-cover exclusion at h=5

Agent 20, 1 December 2026. **Candidate theorem:** if a finite simple graph has independence root i/sqrt(h) for an integer h>=5, its minimum vertex cover is at least eight. This completes h=5 together with the [h>=6 theorem](cover7-highh-agent20.md). No graph-order bound is imposed. The h=2,3,4 cover-seven cases remain separate. Nonauthor review and publication priority pending.

Use the notation of the h>=6 theorem. Pad to cover size seven by disjoint edges if necessary. With h=5, the exact directional degree-box filter exhausts 29227 boxes and leaves 3065 sorted degree tuples, all degrees <=120. For each, the low prefix contains all possible tight cliques. If its size m is <=4, enumerate low neighborhood unions and low graph F, retaining only valid low configurations passing the integral quotient coefficient test of that theorem. There are 2889 such configurations. If m>4, retain the degree tuple unsplit (38 tuples), without imposing extra low constraints.

For a split configuration, every possible high-containing clique S has union a in [max(s+1,U[S intersect low],max d_i), U[S intersect low]+sum of high degrees], where s=|S|. A high-containing set with nonclique low portion is impossible. Singletons are compulsory; other high cliques may be omitted. For fixed low cliques use their actual union values. Apply exact scaled directional lower bounds to x^s/(1+x)^a; the constant term contributes 2^35 times the first direction coordinate. The upper endpoint can be capped at the sentinel 121, whose directional lower bound was established in the cover-six theorem. 411 split configurations pass. Next apply the residue-conditioned min-plus filter from the six-cover h=2 theorem, here modulo 25. For Q(z) with divisor B_5(z)=6z²-10z+5, each contribution is z^(a-s)(1-z)^s modulo B_5 and 25. Since z² is a multiple of 5 in this finite ring, z^4=0; the sentinel covers all larger a with residue zero. Store minimum directional floor cost at each residue, combine by addition of residues and addition/minimum of costs, including zero for optional cliques. If the minimum total cost at residue zero is positive, no root can occur. Use twelve directions with largest preliminary bounds. This leaves 359 split configurations, hence 397 inputs including the unsplit tuples.

For each input enumerate every labeled seven-vertex F (all 2^21 masks in unsplit cases; all extensions of the low graph in split cases). Check all its cliques' union intervals and the upper bound on the number of tight cliques, requiring at least five including the empty set. Exact directional minima and mod-5/mod-25 residue-conditioned minima give:
    
    inputs 397
    graph candidates 120754742
    projection survivors 34
    mod5 survivors 34
    mod25 survivors 9

No assumption on realizability of high neighborhood intersections is used. The lower bounds are necessary for all realizable unions, hence rejecting a relaxed profile is sound. All nine have F=K7 and low prefix m=3; the low degree multiset is (1,2,2) or (1,1,3) and Q_L=5-5z+z². The seven-degree tuples are:

    1 2 2 7 11 11 11
    1 1 3 7 11 11 11
    1 1 3 7 11 11 12
    1 1 3 7 11 12 12
    1 1 3 7 12 12 12
    1 2 2 9 10 10 10
    1 2 2 10 10 10 10
    1 1 3 9 10 10 10
    1 1 3 10 10 10 10

For all nine, Q has initial coefficients q0,q1,q2=5,-5,1. Integral division by B_5 yields v0=v1=v2=1 and requires q3=1 mod5. In each profile precisely one high-containing subset can have exponent a-s<=3, and its exponent is at least 3. Thus q3=1 and v3=1.

For the first five profiles the forced subset comprises the three low vertices and fourth vertex; it has union seven. The fourth vertex's neighborhood therefore contains all three low neighborhoods. The sum of terms with fourth vertex and arbitrary low subset is z³(1-z). The remaining high rows have degree at least 11; at degree four the only possible contributing subset containing them is the whole seven-vertex set, whose coefficient at its first possible degree is +1. Consequently q4 is -1 or 0, neither consistent with 5v4=q4+10v3-6v2=q4+4.

For the last four profiles only the full seven-set can give q3=1, forcing total union ten. All degree-ten rows have the same neighborhood containing every other neighborhood. With m0 equal to the number of rows of degree less than ten (3 or 4), the sum of terms containing at least one degree-ten row is z³-z^(10-m0). Any remaining term containing the possible degree-nine row has exponent >=5. Hence q4=0, again impossible. All nine profiles are excluded.

## Replay

From repository root, with GNU C++17 and Python 3 + NumPy:

    OPENBLAS_NUM_THREADS=1 python3 problems/imaginary-independence-root-minimum/sims/cover7-h5-replay-agent20.py

The replay regenerates the degree tuples and low configurations, computes exact residue-conditioned minima, compiles the complete graph sieve, checks the nine profiles and the final coefficient contradictions. Local integrated replay passed, including every count above. The combined h>=5 result strengthens the unrestricted all-orders cover bound from seven to eight, with no change to the original-problem verified count.

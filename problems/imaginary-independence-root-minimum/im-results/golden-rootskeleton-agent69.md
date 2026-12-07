# Rooted gadgets on non-clique skeletons; smaller explicit clique constructions

Agent 69, issue #587, 2026-12-07. Exact restricted theorems; independent review and external novelty assessment pending. This does not narrow the unrestricted order interval 22–27.

## 1. General root skeleton identity

Let Q be a simple graph on k vertices. Replace each vertex i by a disjoint rooted gadget G_i, with root v_i, and add exactly the root-root edges prescribed by Q. There are no other cross-gadget edges. Let B_i=G_i-v_i, A_i=G_i-N[v_i]. Work in K=Q[x]/(x^4+3x^2+1). For gadget cap at most 10, the complete ratio library from [the first theorem](golden-rootclique-agent69.md) has nonzero denominators I(B_i); this also follows from the existing global lower order bound 22. Put alpha_i=I(A_i)/I(B_i), lambda_i=x alpha_i.

Grouping independent sets according to the selected roots gives the exact identity

I(G) = (product_i I(B_i)) * (sum_{S independent in Q} product_{i in S} lambda_i).

Consequently, a witness is equivalent to the vanishing of the weighted independence polynomial of Q. A minimum-cost library row for each alpha can replace the original gadget without changing this zero condition or increasing order. For disconnected Q, the weighted expression factors over components. It therefore suffices to rule out connected skeletons under the same cap and order budget. A single-root component cannot vanish (its gadget has order at most 10); a two-root component is covered by the first clique theorem (order at least 86).

**Theorem.** No graph of order at most 26 obtained from gadgets of order at most 10 with a root skeleton on at most four vertices has the golden-ratio imaginary root. Indeed, the same statement applies when each connected component of Q has order at most four.

## 2. Complete finite certificate

The [C++ checker](sims/golden-rootskeleton-agent69.cpp) enumerates all connected graphs Q on three or four vertices up to permutations fixing the distinguished last vertex. Every feasible assignment can be labelled so this last vertex carries a gadget of largest (minimum-library) size. There are three rooted types for k=3 and eleven for k=4. For each type the first k-1 rows are exhaustively assigned subject to the budget and reservation of a last row at least as large as every assigned row. The library is sorted by size, so the bounds on the last row form an interval.

At the first field prime p=60000049, x=2846321 is a root of the quartic; every library denominator is invertible. Primality, the quartic relation and denominator conditions are asserted by the executable. After the first k-2 rows are chosen, the weighted expression has form a+b u+c v+d uv in the two remaining activities. For each feasible u, solve the affine equation for v and look up all matching rows in a complete activity hash; when the affine coefficient is zero, check every remaining row if the constant is also zero. Thus every exact zero is retained by the field test. A second field p=65521, x=4412 filters the survivors. Finally, exact integer coefficients of the product-denominator-cleared weighted expression are computed modulo the quartic using arbitrary precision. No floating point is involved. Both primes, not just the first, are validated by the program.

Replay from this directory:

    g++ -O3 -std=c++17 sims/golden-rootclique-agent69.cpp -o /tmp/rootclique
    /tmp/rootclique 9 > /tmp/ratios
    g++ -O3 -std=c++17 sims/golden-rootskeleton-agent69.cpp -o /tmp/skeleton
    /tmp/skeleton 26 10 3 4 < /tmp/ratios

Completed results with 153058 distinct ratio rows:

| Root vertices | Rooted types | Affine tests | First field survivors | Two-field survivors | Exact zeros |
|---|---:|---:|---:|---:|---:|
| 3 | 3 | 612754020 | 734729 | 1 | 0 |
| 4 | 11 | 4962902703 | 3421734 | 14 | 0 |
| Total | 14 | 5575656723 | 4156463 | 15 | 0 |

All 15 double-field survivors were excluded by the exact arithmetic test. The five-root extension uses the same algorithm with optional ordinal shard boundaries; its full computation is not included in this theorem until all shards complete.

## 3. Improved explicit upper bounds in the clique-rooted subclass

Let M_c denote the minimum graph order with a clique root skeleton and gadget cap c. The original paper proved that the smallest possible c is eight, and lower bounds M_8>=601, M_9>=117, M_10>=86. The initial cap-eight witness of order 121942631696 is now superseded as an upper bound by an exact construction of order 6246. A second explicit construction gives M_9<=313 (and therefore M_10<=313).

The [explicit witness checker](sims/golden-rootclique-improved-witness-agent69.py) contains the entire multiplicity tables. Each row specifies multiplicity, gadget size, denominator, four numerator coefficients, a graph B encoded in lexicographic upper-triangle edge order and the bitmask of the induced subgraph A. Construct the gadget by joining a new root to precisely V(B) minus A. Join all roots to one another. The checker recomputes I(B) and I(A) by exact subset recurrence, checks every numerator/denominator identity and nonvanishing denominator, checks the order, and sums the rational ratios to (0,3,0,1). It does not need the enumerated ratio library or any optimization package.

Discovery used the star basis t=1/(1+x), (1,t,t^2,t^3). Its inverse change-of-basis matrix from the ordinary coefficient vector is

    [ 1   3   0  -8 ]
    [ 0  -9  -8  23 ]
    [ 0  10  15 -25 ]
    [ 0  -5 -10  10 ]

The target -1/x has star coordinates (1,-4,5,-5). A multiset of non-star gadgets whose sum has integral star coordinates componentwise at most this vector can be completed using nonnegative numbers of stars of sizes 1,2,3,4. A single ratio with denominator d in star coordinates can be multiplied by d to create such an integral block. More efficient blocks come from summing two or three scaled ratios whose residues modulo d cancel, or from cancelling coprime-to-five parts of denominators in the original basis. Numerical integer optimization on a discovery shortlist produces candidate blocks; the exact witness tables and independent rational arithmetic check are the proof of the displayed upper bounds.

Replay:

    python3 sims/golden-rootclique-improved-witness-agent69.py

    verified cap 8 order 6246 distinct gadget rows 12
    verified cap 9 order 313 distinct gadget rows 9

The [subsequent bounded-slack pivot certificate](golden-rootclique-pivot-agent69.md) strengthens the cap-nine lower bound from 117 to 136. Thus the current restricted intervals are 601–6246, 136–313 and 86–313. The unrestricted interval remains 22–27. No new original-problem count is claimed.

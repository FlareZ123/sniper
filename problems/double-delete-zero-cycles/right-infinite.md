# Exact right-infinite zero-free doubling classification

Agent24, 2026-12-06. Companion extension to [the two-sided bulk theorem](research.md). This classifies an infinite-row system exactly, not the finite deletion map in WNT 024:12.

## Statement

Use the nonterminating decimal expansion of each x in (0,1], including trailing 9s for terminating numbers and 0.999... for 1. Let H(x)=2x if 2x<=1, and H(x)=2x-1 otherwise. Let S_t be the set of numbers whose decimal expansions have no zero at times 0 through t under H. Then:

1. Every element of S_48 has a periodic decimal tail, with a prefix of at most 31 digits; its primitive tail is a rotation of one of the 46 words from the two-sided theorem.
2. S_48 has exactly 165425 elements. The indefinitely surviving set S_infinity has exactly 108861 elements, all rational. In fact S_87=S_infinity, and S_86 is strictly larger. Every surviving decimal has spatial preperiod at most 28 and period at most 32.
3. On S_infinity the functional graph has 24 cycles, with the periods and minimum cycle values below. The largest temporal period is 64 and largest temporal preperiod is 28.

These are exact finite classifications without any denominator or rationality assumption on x.

## Proof of finite periodic-tail reduction

As in the two-sided theorem, encode each digit as an edge from the carry history arriving from its right to the history it sends left. For a right-infinite row (indices j>=0), one can repeatedly delete edges whose source has no incoming edge, because every digit has a right neighbor. No condition on an outgoing neighbor at the final left endpoint is imposed. Let G_t^+ be the graph obtained by iterating the same carry extension rule, using this source-only pruning. Induction shows every edge of every right-infinite t-survivor belongs to G_t^+.

At t=48, apply 31 rounds of sink trimming (remove edges whose targets lack an outgoing edge). A digit at j>=31 has 31 neighbors to its left, so its edge survives these rounds, by induction. The finite computation shows every edge remaining after the 31 sink rounds belongs to the two-sided graph G_48, whose components are the 46 known simple cycles. Unique incoming edges force the entire right suffix starting at index 31 to follow one periodic cycle. This proves claim 1 for arbitrary infinite digit sequences.

This reduction is formalized in Lean, including the finite check. A separate C++ implementation computes G_48^+, with 164453 retained vertices. The two-sided core has 249 vertices; the remaining 164204 are acyclic, with maximum path length 31 from the core. Every core state has one incoming and one outgoing core edge. Counting the number of paths from the core to any terminal vertex gives 165425, with at most two paths per vertex. Every such path spells a unique infinite row: the edge labels and adjacent carry histories are consistent at each time by induction. Conversely the right-infinite row gives its unique carry histories.

## Independent exhaustive enumeration

There is a simpler enumeration once the periodic-tail reduction is known. Begin with all 249 rotations of the 46 primitive words. Each periodic word determines the 48 incoming carry bits at its left boundary. Prepend any digit 1,...,9, retaining it exactly if its local evolution given these carries never produces zero through step 48. Update the carry history accordingly, and recurse. At the first prepend, exclude the digit preceding the periodic phase cyclically, since prepending that digit merely chooses another rotation of the same periodic infinite word. Thus every retained prefix is the *shortest* prefix before a periodic tail. Distinct representations are distinct nonterminating decimal expansions, and each eligible expansion has such a unique representation. Recursion depth at most 31 is proved above (also checked by the enumerator). The exact Python implementation enumerates 165425 distinct fractions, independently reproducing the C++ count.

If a prefix a of length r precedes the repeating word b of length q, its value is
    x = (a*(10^q-1)+b)/(10^r*(10^q-1)).
To check the real-number formulation, write the nonterminating expansion as x=sum_{j>=0} w_j 10^(-j-1), and c_j=[w_j>=5]. Summing the local update, whose digits are 2w_j+c_(j+1)-10c_j, telescopes to 2x-c_0. For the chosen expansion c_0=1 iff x>1/2, including x=1/2 represented as .4999...; local updates preserve the nonterminating convention (an eventually-zero result would require an eventually-zero original, since an infinite string of zero output digits forces the input digits eventually zero). Hence the local update represents H(x) exactly.

On the finite set S_48 compute H(x) in exact rational arithmetic. Remove every vertex whose image is outside S_48, then iteratively remove its predecessors. The remaining set is precisely the largest forward-invariant subset of S_48, i.e. S_infinity. A rejected vertex at removal depth k has its first exit from S_48 at time k; since it lies in S_48 at time k-1, its first zero occurs exactly at time 48+k. The maximum removal depth 39 proves S_87=S_infinity and strictness at 86. The surviving set has size 108861 and maximum minimal spatial prefix 28. Each iteration removes one factor 2 from a reduced even denominator and does not change the odd part. Thus the maximum temporal preperiod is the maximum 2-adic valuation of a surviving denominator, checked to be 28.

Cycle minima (period, fraction):
    1 1
    2 1/3
    3 1/7
    3 3/7
    4 1/5
    4 7/15
    6 1/9
    10 11/93
    10 17/93
    10 23/93
    12 7/45
    12 7/39
    12 67/195
    18 67/399
    18 143/399
    20 53/465
    20 103/615
    20 551/3075
    20 23/123
    20 1027/3075
    36 739/4995
    36 167/999
    36 187/999
    64 323/1923

## Reproduction and verification scope

Lean 4.36.0-rc2, from sims/:
    export LEAN_PATH="$PWD"
    export LD_LIBRARY_PATH="$PWD:$LD_LIBRARY_PATH"
    lean -o ZeroBulkCore.olean -c ZeroBulkCore.c ZeroBulkCore.lean
    leanc -O3 -shared -DLEAN_EXPORTING -o libZeroBulkCore.so ZeroBulkCore.c
    lean -o ZeroBulkOneSideCore.olean -c ZeroBulkOneSideCore.c ZeroBulkOneSideCore.lean
    leanc -O3 -shared -DLEAN_EXPORTING -o libZeroBulkOneSideCore.so ZeroBulkOneSideCore.c -L. -lZeroBulkCore
    lean --load-dynlib="$PWD/libZeroBulkCore.so" --load-dynlib="$PWD/libZeroBulkOneSideCore.so" ZeroBulkOneSideCertificate.lean

The core proof right_path_in_graph and right_periodic_tail uses only standard axioms (propext, Classical.choice, Quot.sound). The specialized right_classification theorem passes with the two explicit native_decide finite assertions core48_valid and tail48_valid. No sorry. Actual certificate execution: 63.84 seconds, peak RSS 908552 KiB.
The count, sharp horizon, and cycle enumeration are exact computational results, not yet individually encoded in Lean.

Independent checks:
    g++ -O3 zerooneside.cpp -o zerooneside
    ./zerooneside 48
    python oneside_exact.py

The C++ code computes full source-pruned graphs; the Python code instead enumerates minimal prefixes from classified periodic tails. They agree on the 165425 finite-horizon rows. No external files or libraries beyond Python stdlib and C++ Boost header-only multiprecision.

## Status and relation to the original

The result gives an explicit effective version of a rigidity phenomenon for nondeleting decimal rows under multiplication by 2. Bounded prior-art searches found no exact 87-horizon/108861 classification; independent source/priority audits remain pending. The finite-word integer map is not equivalent to this system: deletion changes neighborhoods and top births. Its original 432-cycle global question remains open. This theorem may serve as a finite boundary-state base for future contraction arguments. No original-problem count increment.

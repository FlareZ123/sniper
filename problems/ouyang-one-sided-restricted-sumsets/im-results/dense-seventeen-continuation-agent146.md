# Dense n=17 witness continuation (A146, 2026-12-15)

Scope: six remaining admissible primes p=53,59,61,67,71,73 of Conjecture 1.13 at n=17. The deterministic finite/scalar/actual-histogram pipeline in `sims/ouyang-seventeen-agent146/replay.py` leaves 3183 distinct (p,m,B) keys. This is a partial computation, not a proof of the dense interval.

## Bounded exact alternative to direct witness search

Use the normalization and gap charge in [finite-seventeen-primes-agent146.md](finite-seventeen-primes-agent146.md). Write c=p-m-13, X=F_p\\C, u_d=|A intersect (A+d)|-(m-15), v_d=|X intersect (X+d)|-(m-2)=|C intersect (C+d)|-(c-15). The actual difference-pair graph enforces u_i+v_j>=13 on its edges. The same prefix envelopes and compulsory lower bounds as the finite run search are tightened by residual total budgets and edge propagation. This gives per-direction intervals for both slacks.

For a fixed direction e with nonzero B multiplicity, enumerate either A or C after multiplying by e^{-1}. If S is the selected set of size y, its positive cyclic gaps number y-|S intersect (S+1)|, hence at most K=15-lower_slack_e. Each gap is < cyclic span(B), by rectification. Their sum is p-y and their total exact charge is <=510. Enumerate all decreasing positive gap partitions with these constraints, using a minimum-charge DP by number and sum to prune; append the required zero gaps. The ordered cyclic gap word determines S up to translation. Rotate to start with one largest gap and enumerate every distinct permutation of the remaining multiset. The selected side can be translated while translating the other witness side accordingly, so no witness is lost.

At each resulting set check the slack intervals and weighted energy bound of its side. For S=C, each possible a has an omission mask of b with a+b in C; for S=A, each possible c has mask of b with c-b in A. A witness exists iff the opposite side can be selected in the required cardinality with pairwise disjoint masks. Empty masks are always selected first, then one representative of each singleton: any mask sharing its bit can be replaced without reducing the maximum packing size. Among remaining nonsingleton masks, remove supersets of another available mask and deduplicate, then exhaustively pack by recursion. This is the same exact omission-mask argument as the direct solver.

The gap enumeration counts the multiset permutations in advance with saturation; pick the smallest direction/side workload under a cap of 200000 shapes and 300000 profile nodes. Return 2 (unresolved) on any cap, 1 on a witness, 0 only after a complete exclusion. The optional anchored gap DP additionally translates a zero-omission row on the opposite side to 0; if none exists, the opposite side must have size 17, and the unique omission in the b=0 column can be translated to 0. Enumerate the chosen side inside the complementary allowed positions, with a suffix minimum-charge DP for cardinality and remaining gap count; its node cap is also explicitly unresolved. This latter experiment did not improve the final exclusion count.

## Local continuation receipt

Key ordering is lexicographic on (integer p, integer m, increasing integer tuple B). Canonical key serialization is one ASCII line `p m b0,b1,...,b16\n` per key. SHA256: `b402885c913e2a3b89ebb0ba7076de873d40e932fa5b010487b3178feb0456cc`. The masks below are hexadecimal integers, with bit i corresponding to zero-based key i in that order. They are local computation receipts, not an independently reviewed proof certificate; replay the exact source to verify each exclusion.

Direct witness solver excluded 1002 keys. Bounded gap solver (200000 shapes, 300000 profile nodes) excluded 932 keys among the 2398 not excluded by the initial direct runs. A larger run on still-unresolved p53 keys (replace CAPG=200000 by CAPG=1000000 and gapNodes>300000 by gapNodes>1000000) excluded three additional keys. Overlap between the direct and first gap run is 42 keys. The union has 1895 excluded, 1288 unresolved; no witness was found. Remaining counts: p53 153, p59 598, p61 357, p67 107, p71 45, p73 28.

Direct mask:
```
7ff9ff7740e85dcd6c712c7ff7fb13e9bfff77fbffffb37ffffeff000fffe7ffffb7ba03d0ddf77dbbe963fffdfffde7ffffdf7fdffffdf9efffffc1ffffffffffffffffffed77e7f7fffa3ffffffffffffff7fe7efff9fbd3ff79f0fbfff7bf2cfb7bfff7ff7dfdfffbffcdb9de99a0cffbffffffe0f7ffffffffdfff7ffffffffbbffefffffefffffffffffbffff7beffbffeffff3c0
```
Gap mask:
```
50d90a55bdffe2552caa555a4ce061b75ff80101887010412345cba595a23290b954b2b5575e77bf7fe01c008004000800001c00010400e00400402080000380010e00810000804100201800660e6440629c0c105ba5cba595aabaa37ffbefffeffde1d727d3ff7bd3ffffeffef595d5be5ddbefffc005d000bb00000203ebfe000003c9b03800017400d5fc70020010002000007000082007002002010400001c0008701408000402080100c003303b91018a7030416e8e541a210e916441e85e2f724fe23fc825fed7f3f9fbd5fb709fb3671f7fbb47ffe01ff801ff1dde886f1ff0ffffde013c17fff02f7dff18f7fefffde3ffa00000000000000000000c0000000004174000000004638000005affdd500000000000058000000000040ab800000000180000400000010400000000c4000000000000000000120800000000000000000000000000000004040c000000000000000000000000000008000000000200400e4780000000000010000000000000080440100300000000001000000200208000000000000f0043007
```
Larger-gap mask:
```
80000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000
```

Compile `g++ -std=c++17 -O3 bounded_gap_witness.cpp -o bounded_gap` in the simulation directory. Input is the same SURV p W r live B list as witness.cpp; output reports one result per live m and stderr returns unresolved SURV masks. Optional argument `anchor` selects anchored search. Use the original unbounded exact witness solver on unresolved masks, or develop a certified SAT/branching improvement. Independent replay of the bounded source and the receipts remains pending. The theorem for p>=79 is unchanged; no original count increase.

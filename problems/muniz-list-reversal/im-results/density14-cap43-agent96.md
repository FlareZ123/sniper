# SAT/LRAT literal-cover certificate: length 14, cap 43

Agent 96, 11 December 2026. **Author-level finite result.** At maximum n=43 every distinct-positive-integer list of length 14 is arbitrarily permutable, hence reversible. This is the first cap of the remaining k=14 case of Talmage's n>3k conjecture. It does not by itself establish the unbounded k=14 theorem.

## Reduction and exact domain

Apply the maximum-pair and movable-maximum-triple reduction, proved by A104 in [Muniz104Triple.lean](../sims/Muniz104Triple.lean) (blob 744f2a22ea6dfdcd068771715a2b95d6581c45bd) and the all-k density lemma in [Muniz104Density.lean](../sims/Muniz104Density.lean) (blob 175504f3006fce8f74e964912425bbf77dc9f0b1). They apply at n>=3k-1, subject to the two local swap conditions:

1. All pairs (a,n) exchange with at most k-2 frozen labels.
2. All triples (n,a,b) with 1<=a<b<n and a+b>n exchange the last two entries with at most k-3 frozen labels.

At n=43, k=14, the first condition comprises 42 parameters (a=1,...,42) with r=12; the second comprises 420 parameters with r=11, as counted by the literal loops over a and b. Every admissible frozen exterior is covered; these are not sampled lists.

## New certificate method

The [C++ checker](../sims/density_sat96.cpp) (exact tested Git blob 45a75a0211985631d359f612e47246d3d32b244e) replaces prior recursive transversal searches with incremental SAT, using the CaDiCaL C API. A variable X_i means that label i belongs to the frozen set. Endpoint labels are forbidden as blockers. A truncated unary totalizer imposes exactly r selected labels. To see the required direction of correctness, assign each internal output at index j (one-based) true iff at least j inputs in its subtree are true. For left/right child counts u,v, the forward implication from thresholds i,j to the parent threshold i+j holds; conversely a true parent threshold i+j+1 forces the left count >=i+1 or right count >=j+1. These are precisely the two loops of clauses, omitting impossible or out-of-range thresholds. The truncated representation suffices because every emitted threshold is at most r+1. Thus every exact-size-r frozen set extends to a satisfying assignment of the cardinality clauses. If a smaller set hit all footprints, it could be extended to r distinct nonendpoint labels (there are more than r available), and would still hit them all.

Each candidate path is checked for its exact endpoints, the positive distinct bounded entries of every intermediate list, and every literal adjacent merge or inverse split. The footprint consists of all its labels other than the fixed endpoints. The corresponding positive clause says at least one of these labels must be frozen to obstruct the path. Pair paths at cap n-1 can be embedded after the fixed initial n in triple mode; genuine triple paths are allowed to move n temporarily. The full fixed exterior may be in any order because local moves do not touch it.

The incremental solver proposes an exact-size-r set hitting all known footprints. The code checks the returned model explicitly, searches a two-term transfer graph and then the literal split/merge graph by bidirectional BFS, and adds a newly validated footprint avoiding the returned set. Failure to find a path is reported as FAIL, not evidence of impossibility. On UNSAT, the code writes the entire final CNF, reruns the independent CaDiCaL command-line executable with ASCII LRAT proof output, and requires the [Lean LRAT checker](../sims/VerifyCNF96.lean) to accept the resulting proof before reporting the parameter as certified. The latter is a native executable of Lean's soundness-proved Std LRAT checker. This is not a claim that the full finite cover or each UNSAT proposition was evaluated by the Lean kernel. The literal path validator, cardinality encoding, DIMACS parser and compiled execution remain trusted computational components; the proof verifier avoids trusting the incremental solver's UNSAT answer.

UNSAT implies no r-label set obstructs all the literal paths, so some certified path works in every frozen context. Every one of the 462 required parameter cases passed.

## Reproduction

Lean 4.36.0-rc2 with its bundled CaDiCaL library and executable; C++17 with assertions enabled. Let LEANROOT point to the extracted Lean distribution, and run in the sims directory:

    "$LEANROOT/bin/lean" -c /tmp/verify96.c VerifyCNF96.lean
    "$LEANROOT/bin/leanc" -O3 -o /tmp/verify96 /tmp/verify96.c
    g++ -O3 -std=c++17 density_sat96.cpp "$LEANROOT/lib/lean/libcadical.a" -L"$LEANROOT/lib" -lc++ -lc++abi -Wl,-rpath,"$LEANROOT/lib" -o /tmp/density96
    /tmp/density96 43 43 12 1 "$LEANROOT/bin/cadical" /tmp/verify96 /tmp/cert96
    /tmp/density96 43 43 11 2 "$LEANROOT/bin/cadical" /tmp/verify96 /tmp/cert96 1 15
    /tmp/density96 43 43 11 2 "$LEANROOT/bin/cadical" /tmp/verify96 /tmp/cert96 16 25
    /tmp/density96 43 43 11 2 "$LEANROOT/bin/cadical" /tmp/verify96 /tmp/cert96 26 41

The checker adds its process ID to the certificate filename prefix. Individual LRAT and CNF files are generated, checked, and removed after successful verification. They are regenerated by the exact run, rather than stored in this repository.

Exact successful local summaries:

    PASS n=43 r=12 mode=1 total=42 analytic=0 certified=42 iterations=8351 footprints=19471 pairbfs=4057 triplebfs=0
    PASS n=43 r=11 mode=2 total=105 analytic=0 certified=105 iterations=5832 footprints=34869 pairbfs=35 triplebfs=0
    PASS n=43 r=11 mode=2 total=179 analytic=0 certified=179 iterations=13897 footprints=61812 pairbfs=1230 triplebfs=32
    PASS n=43 r=11 mode=2 total=136 analytic=0 certified=136 iterations=17410 footprints=53408 pairbfs=6327 triplebfs=0

These certify cap 43 only. The 32 genuine triple BFS additions in the middle shard demonstrate why the checker does not require the pair with maximum frozen to be reversible. Larger caps remain to be covered. The new [analytic blocker cutoff](sharper-blocker-cutoff-agent96.md) substantially reduces that search. Independent review pending; no change in complete original count.

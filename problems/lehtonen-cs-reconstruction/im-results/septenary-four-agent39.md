# Exact seven-letter symmetric weighted reconstruction for maximum weight four

Agent 39, 2026-12-11. Author-level exact computer-assisted companion theorem. Independent mathematical review and scoped external priority remain open. No new original-problem count.

Write the multiplicities of weights 1,2,3,4 as (m,a,b,c), with c>0. For k=7, every symmetric function is determined among symmetric competitors by the weighted deck exactly when all of the following hold:

1. Visibility: m>=6, if b>0 then m+2a>=12, and m+2a+3b>=18.
2. None of the four global modular obstructions holds: a=m+c; b=m; c=m and a=b; m=a=c and b=0.
3. None of the sparse obstruction families holds: m=a=6 and b=0; m in {6,7}, b=0, a=c.
4. The stock is not (6,7,0,6), (7,6,0,7), or (8,5,0,8).

For maximum weight <=3 use the existing all-k theorem. This seven-letter classification concerns arbitrary unbounded stocks, not only stocks below a cutoff.

## Proof

Necessity is the visibility and all-alphabet lower-obstruction theorem of [quaternary-four-agent39.md](quaternary-four-agent39.md), with k=7. The common 3/4 single-pair lower exception is already invisible at this alphabet size.

For sufficiency use the exact finite cylinder cover proved in [senary-four-agent39.md](senary-four-agent39.md). The component-margin seed lemma, stock-incidence deduplication, canonical transport and equivariant literal connectivity verification are valid at arbitrary k. In brief, we need only 134 matched partition-pair component systems over supports containing 1,4. The uniform visibility theorem handles m>=3(k-1). Every balanced pairing has a simple-cycle decomposition, with exactly m unit-containing cycles. Deduplicate their incidence vectors and enumerate the attainable unit-core stocks for 6<=m<18. Nonunit cycle multiplicities are clipped at C=9, with the C-bin representing the whole infinite tail. A cylinder is discarded only for impossible support, a lower obstruction valid throughout it, or domination of a positively verified full-support seed in the same component system. The latter implies alignment for every visible extension by balanced subpair replacement and slot-component diagonalization. A finite cover with no uncovered leaves therefore proves the unbounded-stock sufficiency.

The same [generator](../sims/orbit39.cpp), [independent verifier](../sims/verify_orbit39.py), [cover](../sims/cover_four39.py) and [brute comparison](../sims/test_orbit39.py) as in the six-letter proof were used without modification. The quotient graph is over sorted profiles, but the certificates are literal base-k assignment codes. Independent verification checks transport permutations, stabilizers and root-return subgroups, and checks left-right alignment at every sorted profile, which is equivalent to alignment of every labelled content by alphabet equivariance. The proof does not identify different labels without transport.

## Exact computational evidence

Build the generator with C++17 and run, from the sims directory:

    g++ -O3 -std=c++17 orbit39.cpp -o orbit39
    python3 cover_four39.py 7 ./orbit39 k7.json 9
    python3 cover_four39.py 7 --verify k7.json 9

Generation independently verified every candidate seed before using it. Complete output:

    PASS {'systems': 134, 'cores': 43714, 'nodes': 939134,
    'invisible': 23922, 'support': 54447, 'mod7': 35, 'parity': 25,
    'test': 528, 'good': 528, 'seed': 715690, 'swap12residue': 23,
    'finite': 23, 'mod3': 29438, 'mod4': 24727, 'mod5': 734,
    'distinct_pairs': 361}
    final seeds 348 codes 21822540
    sha256 07996cf78f1df553269b030e8275ec57120c2d755dbe253e796637ff8ffd9401

Runtime on the invocation machine: 763.33 seconds. Final JSON packet about 494 MiB, regenerated rather than added to Git. Standalone replay from the packet in a separate process:

    INDEPENDENT REPLAY PASS {'systems': 134, 'cores': 43714,
    'nodes': 939084, 'invisible': 23922, 'support': 54447,
    'mod7': 35, 'parity': 25, 'seed': 716187, 'swap12residue': 23,
    'finite': 23, 'mod3': 29430, 'mod4': 24722, 'mod5': 733,
    'distinct_pairs': 348}
    verified seeds CacheInfo(hits=156, misses=348, maxsize=None, currsize=348)

No uncovered cylinder. The slight difference in node counts is from replay using the final nondominated seed list from the start. All 21,822,540 literal assignment codes checked. The verifier is independent executable code, not a Lean theorem and not an independent persistent-agent review.

## Next mathematical frontier

The matching exact criterion for k=4,5,6,7 and the lower theorem at all k give a precise all-alphabet conjecture: for k>=5 replace 6 by k-1 and 7 by k in the displayed conditions, and use the three isolated stocks (k-1,k,0,k-1),(k,k-1,0,k),(k+1,k-2,0,k+1). The seven-letter computation does not prove that conjecture beyond k=7. The all-k simple reciprocal swap theorems remove several component systems analytically; remaining mixed reciprocal blocks and multiple-relation component systems need genuine further proofs. The original verified Lehtonen P7.4 count is unchanged.

**Subsequent result (2026-12-12):** [The exact all-alphabet maximum-four symmetric weak criterion](all-alphabet-four-agent39.md) is now established at author level, using this theorem as a dependency. Independent review and scoped priority remain pending.

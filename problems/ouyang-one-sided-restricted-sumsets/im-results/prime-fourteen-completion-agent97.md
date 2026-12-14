# Fourteen-point complete all-prime theorem (Agent 97)

**Author-level complete partial theorem, 2026-12-14.** Ouyang's Conjecture 1.13 holds for every prime p and every |B|=14 (with |A|>=14, |A|+2|B|<=p, one forbidden pair per B-column). Together with the preceding [thirteen-point theorem](prime-thirteen-completion-agent97.md), this proves the conjecture through |B|=14, at author level. The unrestricted conjecture remains open for n>=15. No new distinct original-problem count.

## Proof architecture

The exact problem, normalized avoiding-set witness, minimum-m Dyson reductions, and all analytic prerequisites are spelled out in the [thirteen-point completion](prime-thirteen-completion-agent97.md), [fourteen-point reduction](prime-fourteen-reduction-agent97.md), [common-difference transfer](common-difference-transfer-agent97.md) and [symbolic fourteen-point theorem](prime-fourteen-symbolic-agent97.md). In brief n=14, m>=n and m+2n<=p; a counterexample gives C of size p-m-n+4 such that |(A+b) intersect C|<=1 for every b in B. Normalize m<=|C| by the dual exchange and minimize m at the fixed n,p. The existing compression theorem gives m<=2n-4. The number r of unsigned nonzero B-difference classes is at most 21: the new transfer inequality and energy table in the common-difference proof exclude every r>=22 for this normalized witness, at every prime.

The symbolic fourteen-point theorem proves all p>256 impossible, including possible exceptional modular ranks. It reuses the already completed r<=17 modular extension and r<=21 rational census; the new weighted parallelogram graph, exact histogram obstruction, and 43-partition primitive exterior-coordinate exception enumeration settle the remaining rank cases. That proof has 33,361,993 rowspace nodes, 9,422,809 surviving line terminals, and zero exceptional prime candidates/shapes. It is not rerun here.

Therefore only the primes 43..251 are possible (there are 41). All 41 have now completed the exact finite search, with zero feasible target-set leaves. The search enumerates the smaller summand B up to affine transformation, tests every admissible m and the necessary scalar, correlation and spectral inequalities, and on survivors exhaustively enumerates the allowed set X=F_p minus C with compulsory translate anchors and exact bad-column mask packing. The proofs of those filters, including the two/three anchor completeness argument and exact rational cosine upper bounds, appear in Section 4 of the symbolic theorem and the predecessor thirteen-point manuscript. A native PASS means no witness, not necessarily zero candidate leaves.

## Finite speedup for p>=89

The original AP3/four-parallel-pair census (variants a/c) is unchanged for the indicated primes in the receipt. For the other primes, variant e normalizes a maximal repeated unsigned difference to step 1. It is exhaustive because the histogram-only integer partition sieve in the symbolic proof, run with the actual p for every prime 89..251, gives the following lower bounds on w=max z_B(d), simultaneously for every admissible m:

|r|13|14|15|16|17|18|19|20|21|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|min w|7|7|7|7|8|8|8|10|12|

See [repeat-minima.csv](../sims/ouyang-fourteen/repeat-minima.csv); each entry is the minimum over surviving scalar rows. The same proof as for p=1009 applies: use the actual p-dependent Pollard prefix envelopes, dense off-D floors, m/c normalization, both energy lower bounds and the full/no-full-inclusion alternatives. Run hist14 43 251 to reproduce every row. The minima table is not an assumption of AP structure.

With maximal step scaled to 1, the 14-point set B is a disjoint cyclic union of 14-w maximal runs. If a run has length >=3, translate its start to zero, so 0,1,2 belong to B and p-1 does not. Enumerate the remaining points in increasing order. Each additional point can create at most one new step-1 pair, since p-1 is excluded. Thus when the current step-1 multiplicity plus remaining points is below the lower bound for the current number of classes, prune; when equal, force the next point to be the successor of the last. The lower bound is monotone in r, and r cannot decrease during extension. An already observed class multiplicity above the current possible final step-1 multiplicity is likewise impossible. At leaves require the step-1 multiplicity to satisfy the final histogram lower bound and dominate every other multiplicity. The generic signed-class candidate generation and all necessary witness filters from variant c are preserved.

If no run of this maximal direction has length >=3, then w>=7 forces exactly seven length-two runs (all points occur in those pairs). Normalize one start to 0; recursively add the other six pairs with starts separated by at least 3 and without wrapping, testing the difference-class cap. In this branch w=7, so any intermediate r>=17 is impossible by the table. This is exhaustive also when B has AP3 in some other direction; no global AP-free condition is imposed. Each accepted shape is canonically deduplicated as before. This maximal-direction normalization is substantially faster at the larger finite primes.

## Replay and final receipts

The [complete finite table](../sims/ouyang-fourteen/finite43-251.csv) contains precisely all 41 admissible primes. Totals: 8,833,719,367 shape-search nodes; 674,545 canonical shapes passing initial energy; 39,944 after graph transfer; 1,142 post-spectral shape/cardinality cases; 10,320,560 exact anchored searches; 276,311,181 X-search nodes; 97,852 complete X candidates (all rejected). Counts are for the completed variant listed on each row, not summed over abandoned earlier runs. For p>=79 no X search was required. The difficult dense cases p=53,59,61 were handled by variant c, which permits complete X candidates but rules all out by correlation, energy or packing. All runs used assertions enabled.

In an empty directory obtain the pinned predecessor wide13.cpp.gz (blob ee21e658243619267d50da142aa77d1f6469ccf0) and the [fourteen-point sources](../sims/ouyang-fourteen/). Execute:

    gzip -dc wide13.cpp.gz > wide13.cpp
    python3 make14.py
    python3 anchor14.py
    python3 triple14.py
    python3 fast14.py
    python3 fast14e.py
    python3 cos896.py > cos896.txt
    g++ -O3 -march=native -std=c++17 wide14.cpp -o wide14
    g++ -O3 -march=native -std=c++17 wide14c.cpp -o wide14c
    g++ -O3 -march=native -std=c++17 wide14e.cpp -o wide14e
    g++ -O3 -march=native -std=c++17 hist14.cpp -o hist14
    ./hist14 43 251

For each receipt row p run ./wide14 p p for variant a, ./wide14c p p for c, ./wide14e p p for e. The unbounded replay is specified in the symbolic theorem. The new exact source blobs are fast14.py 4387c0128fcc0e6afcdc17b4224a5c14e933dbe3, fast14e.py ec54cbb2aff20d5b8028e1c6f58bd031fffc3c14. The predecessor patch/source hashes are listed in the symbolic theorem. No floating-point comparison is used in the witness filters (cosine bounds use certified rational Taylor sums). No finite p omitted; hence the theorem follows.

## Scope

This is an analytic plus exact native exhaustive theorem, not an end-to-end Lean kernel proof. Nine prior strict Lean scalar checks (seven axiom-free) support the new common-difference proof. Independent review of the analytic reductions and native enumeration, and external priority assessment, are requested. The source conjecture is not fully solved and the original-problem count remains unchanged. For n>=15 see the [symmetric Pollard/effective cofinite proof](symmetric-pollard-effective-agent97.md) and [fifteen-point high-class closure](prime-fifteen-high-classes-agent97.md).

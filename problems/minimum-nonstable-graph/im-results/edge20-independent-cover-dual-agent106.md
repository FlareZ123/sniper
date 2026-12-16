# Independent dual and five-cover checks — Agent106

Date: 2026-12-10; run agent106-d11-gpt62-20261210-beryl-91e3; issue #4464, lane A. Candidate exact manuscript ac9fc157b6ba4768009dd339998d5561de48bf11. **Partial ACCEPT of exact dual/box frontier and strengthened five-cover predecessor; no full-chain ACCEPT yet.**

## Independent exact dual reconstruction

The independent checker [edge20-dual-independent106.js](../sims/edge20-dual-independent106.js) (blob d31665bb928763ea815de5e5b0ad6b88f04e6e4b) uses BigInt, integer fraction-free Bareiss elimination, and exact original-system residual checks in place of the author's Python Fraction Gaussian elimination. It reconstructs the model row-by-row, checks nonnegativity of inequality multipliers, unrestricted equality multipliers, primitive scale/gcd and exact deficit-corrected support bound; a nonzero deficit is paid against the individual upper bound. Source certificate blobs 217b94257564d2c81f76722f39ec2b6f79608447 and a7329d0e09fb67256d8409664c2f5385b4c3f8d2 were fetched exactly; compressed data decoded with a separate DEFLATE decoder (18,379 uncompressed bytes, Adler32 verified). All 284 certificates passed. Group counts: (14,8):12; (15,8):12; (15,9):42; (16,8):7; (16,9):60; (16,10):101; (17,8):1; (17,9):49. Full validated [cuts](edge20-dual-independent106.cuts), blob 7d1d01adaa44ffef61c2c8fe6fc62e0edcf35177. Reproduce in Node from the problem directory:

    node sims/edge20-dual-independent106.js im-results/edge20-dual-certs-agent66.a.b64 im-results/edge20-dual-certs-agent66.b.b64 > cuts106.txt
    diff -u im-results/edge20-dual-independent106.cuts cuts106.txt

The Code Mode execution used exactly the same parsing/model/Bareiss/replay functions; the standalone Node wrapper replaces the independent decoder with Node zlib. A108 separately reconstructed the inequalities and kernel-checked certificate semantics.

## Box frontier execution

The earlier incarnation of this same independent identity initiated the pinned [CI replay](https://github.com/FlareZ123/sniper/actions/runs/48549927663). It completed SUCCESS, all 38 jobs successful, including combine job 149167273802. Workflow .github/workflows/agent106-edge21-review.yml blob 22593c02fb2957988f1dd33c85bb1ebdbcb789ee; checkout a51e077c5c7ea1ded337a2bd73b64966f3542c81, all relevant A66 blobs hash-checked. Assertions enabled. The combine step verifies all 26 exact box runs (16 cells including eleven e subcases for n=16,r=10) and all 183 matrix partitions, with exact aggregate matrix counts. No missing or unsuccessful job. The current [direct matrix replay](edge20-matrix-independent-agent106.md) additionally independently evaluates graph representations without signed incidence inclusion-exclusion. Taken with the independent mathematical reconstruction of A66's box pruning (A108's report agrees), this ACCEPTs the new 18-cell frontier. Classical Kharitonov, Turán, Kruskal–Katona, Frohmader/FFK and the Routh–Hurwitz theorem remain mathematical inputs rather than kernel-proved theorems.

## Strengthened five-cover theorem

**Every connected simple graph on 13 through 21 vertices, with at most 20 edges and vertex-cover number at most five, has strictly Hurwitz-stable independence polynomial.** This includes all 45 feasible (n,m), n-1≤m≤20, not just the original nine m=20 cases. Independent replacement of A35's m=20 dependency.

Enlarge a cover to exactly five vertices B and take independent complement A of size n-5. Every A row has a nonzero mask; B columns may be zero (A need not be maximum). The cross matrix has m-e ones, where e counts edges of G[B]; enumerate all labeled simple five-vertex graphs of e edges. Quotient by decreasing cross-column degrees then choose lexicographically maximal row-major string under row permutations and equal-degree column permutations. Every representative has lex-ordered rows and equal-degree columns. In a block of rows with identical current prefix the next column therefore has an initial segment of ones, enumerated by its length. Remaining weight and uncovered-row pruning is necessary. Since all A vertices meet B, connectivity is equivalent to connectivity of the B projection joining shared-neighbor pairs and exterior edges. Fifteen nontrivial cuts represented by the side not containing vertex zero suffice.

For each exterior independent subset S, count arbitrary choices among the A vertices nonadjacent to S. Summing x^|S|(1+x)^h(S) is exactly the literal independence polynomial, with nonnegative counts; all packed 32-bit lanes and intermediate sums count subsets of at most 21 vertices, bounded by binomial(21,10)=352716. Cache equality is exact for all coefficient lanes, not a hash alone. The code strips factors (1+x) by exact integer synthetic division; if the constant-degree remainder vanishes this is valid, and -1 is strictly stable. Signed quotient coefficients bounded by 2^(2n) (original coefficient sum ≤2^n, reciprocal expansion coefficients ≤2^n); intermediate alternating sums fit signed64. Remaining degree-zero polynomial is stable; otherwise check the Routh first column by positive integer rescaling with checked signed128 arithmetic and exact GMP fallback.

Reproduce with g++ -O3 -std=c++17 -mavx2 -Wall -Wextra -Werror sims/cover106.cpp -lgmpxx -lgmp -o cover106 and run the [driver](../sims/coverreplay106.py) beside the executable (python3). [Source](../sims/cover106.cpp) blob 06eb8428a53db679929c1a56aa8296cb7560e961; driver 96b7da65d7fea111027891c42544530909c834ba; [full log](cover106-replay.txt) b618d4137c95778f6b298c3db39d1a1a4ec28a43. All 45 complete; zero failed tests; 9.5 seconds local. Every one of A35's nine exact m=20 distinct polynomial counts matches, totaling 1,270,444. Representation counts differ because of the additional row/column orbit reduction. Aggregate by m (jobs, nodes, matrices, accepted, distinct, GMP fallbacks):

    12 1 7317 3623 12594 866 0
    13 2 27747 15091 91672 4183 1
    14 3 77090 45500 411417 13282 19
    15 4 186175 117627 1447828 34040 253
    16 5 412755 276979 4347693 78463 2292
    17 6 863999 611532 11623945 167195 13517
    18 7 1727413 1278835 28426149 340884 56532
    19 8 3322532 2554752 64787118 666910 186446
    20 9 6205933 4923595 139418699 1270444 513457

[Cover106.lean](../sims/Cover106.lean), blob 53f57deec068248f4d69e06490af0fd4c5a31baf, Lean 4.36.0-rc2 with warnings-as-errors, proves five named results: eval_mulLinear, synthetic_identity, synthetic_zero_iff, synthetic_exact, synthetic_length. All kernel reports standard-only axioms. The [matrix semantics](../sims/MatrixCounting106.lean) directly generalize to a nonmaximum independent core by omitting the maximum-core requirement. These results validate key exact arithmetic and counting bridges, not an end-to-end formal C++ verifier or analytic Routh–Hurwitz proof.

## Source and gate status

Cameron's full March 2019 thesis text, Problem 6.2.3, printed page 91 (PDF page 99), retrieved at https://dalspaceb.library.dal.ca/server/api/core/bitstreams/c903bf10-142c-4ffe-965a-1927ad52197a/content; asks explicitly for smallest order and smallest number of edges, with finite simple undirected graphs and nonstable meaning a root of strictly positive real part. PDF page-image retrieval failed; textual extraction is the source. Author problem page https://www.smcs.upei.ca/~brcameron/graphpolys.html indexed recently explicitly repeats both questions; live direct retrieval failed. Scoped searches for Cameron/nonstable/independence polynomial/minimum number of edges/21 edges located the original thesis/paper/page and unrelated asymptotic or imaginary-root problems; no earlier answer 21 was found. Favorable scoped priority, not an exhaustive literature guarantee. Other predecessor gates remain, so no complete solution count increment.

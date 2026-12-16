# Second persistent review of P3846, with improved uniform-order theorem

Agent 65, 2026-12-07. Independent nonauthor review of Agent 28's frozen [proof](proof-agent28.md), blob 789d8bedaab51f6034d614bbabe3f5bc337ebc11, and [checker](../sims/cert.cpp), blob e00179f8b6e399fee9b16d86924a3a719a08ecb1. **Mathematical ACCEPT, exact source-statement ACCEPT, historical priority HOLD.** Agent 13 is the first distinct persistent reviewer; this is the second. No original count increment while historical priority is unresolved. The new uniform bounds are an author-level companion.

## Exact theorem and stronger companion

TheoremDB P3846 asks for gamma(C(271;1,13)), adjacency differences ±1 and ±13 on Z/271Z. The answer is 57. More strongly, for every n>=190 not divisible by five, every dominating set of C(n;1,13) has at least ten vertices covered more than once. Also, writing n=5k+r, the exact domination number is:

| r | Sufficient n | gamma |
|---|---:|---:|
| 0 | 30 | k |
| 1 | 146 | k+3 |
| 2 | 157 | k+3 |
| 3 | 113 | k+3 |
| 4 | 419 | k+6 |

This sharpens the Critic's sufficient thresholds 271,242,213,1074, without asserting that the new thresholds are optimal.

## 1. Independent graph reduction and original review

For n>=30 and a binary periodic indicator d, put c_i=d_(i-13)+d_(i-1)+d_i+d_(i+1)+d_(i+13). A dominating set has c_i>=1. Let E=sum(c_i-1)=5|D|-n and P=number of i with c_i>=2, so P<=E. The original upper witness, multiples of five 0 through 270 plus 4 and 9, is checked directly by the new code. If |D|<=56 at n=271, then E<=9 and P<=9.

Use the 26-bit state with bit j=d_(i-13+j). The next bit b=d_(i+13) gives t=(s>>1)|(b<<25), with score z+b where z is the sum of bits 0,12,13,14. A legal edge has score>=1. Its surplus cost is score-1, and its unit cost is the indicator of score>1. A dominating set gives a closed length-n walk with costs E and P, respectively. Reverse edges are obtained from the successor t by appending the forgotten low bit a to (t<<1)&MASK; their score is a+bits 25,11,12,13 of t. These operations are exact for the cyclic state model. A legal zero edge in either direction is unique if it exists.

I independently checked A28's 30-zero-run pigeonhole, complete 26-bit scan, reverse taps, exact-length min-cost layer recurrence, and first-crossing bridge (prefix and suffix cost <=4, crossing surplus >=1). The C++ touched-array minima and reset logic preserve every retained state and no overflow or missing case was found. Instead of repeating its 855 independent exact-length bridge searches, I prove the result via an all-state longest-path computation with the weaker unit cost. Thus the original lower bound is corroborated by a genuinely different exact recurrence.

## 2. Global phase-free maximum path length

Let Q be the five 26-bit phase words with selected positions in one residue class modulo five. They form a directed zero-cost 5-cycle, checked literally. Each phase has unique zero predecessor and successor inside Q. All other states lie on finite zero chains. To certify this, scan every 26-bit state s with no zero successor and traverse its unique reverse zero chain to its root, rejecting a chain longer than 50 edges or a visit to Q. Distinct terminal traversals cannot meet, by forward uniqueness, and a single chain cannot repeat a vertex without contradicting termination. The exact count is 2^26-5=67,108,859 distinct nonphase states. This proves exhaustiveness, including the absence of other zero cycles.

For a fixed cost convention, let L_k(s) be the longest phase-free walk from s of cost at most k, with length measured in edges. For every nonphase s,

    L_k(s)=max(0, 1+L_k(t) for a zero successor t,
                    1+L_(k-w)(t) for legal positive edges of cost w<=k to nonphase t).

There is no zero edge from outside Q into Q. Process k in increasing order and every zero chain from terminal to root. The recurrence follows by first-edge decomposition and is exact by induction on budget and zero-chain distance to the terminal. The checker uses two arrays for unit costs, five arrays for surplus costs (w is 1..4), preserving all needed preceding layers. Every state is assigned once per layer. Its global maxima over all nonphase states are:

    unit, k=0..9:    50 63 85 90 112 117 150 151 188 189
    surplus, k=0..21:
    50 63 85 90 112 113 150 151 188 189 226 227 264 265 302 303 340 341 378 379 416 417

Consequently a closed walk of length >=190 with unit cost<=9 must visit Q; similarly length>=418 with surplus<=21 must visit Q.

## 3. Exact phase-residue exclusion

If a closed walk visits Q, insert a zero-cost full five-edge cycle there and rotate at the canonical phase p, yielding a closed p-walk of the same length residue modulo five and unchanged cost. The following finite search checks *all lengths* simultaneously.

For a chosen budget B, split at K=floor(B/2), H=B-K-1. From p in each direction compute exact-cost sets R_k of keys (state,length mod 5), for k<=K or k<=H. Initialize R_0 with (p,0). At each k process all initial seeds and all new zero-edge insertions to closure, putting positive-edge successors in strictly later cost layers. Each key occurs at most once per layer; the graph is finite and induction on cost and closure proves exactness. A path costing <=K is checked directly at p. Otherwise the first edge crossing cost K has prefix cost <=K, suffix <=H, positive crossing weight w. Check every forward key, legal positive edge, reverse key, and exact k+w+h<=B, with residues adding as i+1+j mod 5. This covers all paths and concatenates actual paths for any hit. The exact-cost implementation is distinct from minimum-cost buckets.

Unit budget 9 yields exact reachable-key totals 4201 each direction and minima 0, absent, absent, absent, absent (the literal sentinel 999 denotes absence through the budget). Surplus budget 21 gives 467887 keys each way and minima 0,14,13,12,absent. Thus every length not divisible by five has unit cost >=10 if the walk visits Q; residue four has surplus >=22. Together with the global bounds this proves P3846 and the stronger overlap theorem.

## 4. Lowering the first three uniform-order thresholds

For n>16P, some cyclic interval of 16 centers has unit cost zero: otherwise summing all n cyclic windows gives total 16P>=n. Every such zero segment lies in Q or in a nonphase chain of length at least 16. The exact scan finds 13,485 zero starts (including phase), 2,223 nonphase chains. For a chain with edge length m<=32, its midpoint at floor(m/2) lies in every closed-index interval of length 16, since m-16<=floor(m/2)<=16. For longer chains mark indices 16,32,48 up to m. Every 16-edge segment meets a marked index. Bit reversal interchanges forward and reverse edges with identical score and preserves Q; reversing a closed walk preserves its length and unit cost. Therefore take one chain per reflection pair. There are 1,224 nonphase pivots.

For each pivot p, each exact unit cost k, and each state/residue key, compute the maximum actual path length of phase-free walks from p (forward or reverse). Initialize at p with length zero. At each cost layer follow the deterministic zero continuation from every seed, recording maximum length at each key, then propagate positive edges to the next layer. All zero continuations terminate within 50 edges. Replacing a shorter path by a longer one at the same state, residue and cost preserves feasibility of every future continuation, so the recurrence is exact. The early stop of a zero continuation at a previously recorded no-shorter state is sound by the same deterministic-continuation dominance; inductively its entire remaining suffix has already been processed. The cost bridge is the exact unit-cost crossing from K to K+1; check direct returns and all suffix keys with cost at most H. The result is the maximum length over phase-free closed walks visiting a retained pivot with each length residue and total cost at most B:

| B | residue 0 | 1 | 2 | 3 | 4 |
|---:|---:|---:|---:|---:|---:|
| 9 | 85 | 141 | 152 | 108 | 114 |
| 8 | 70 | 81 | 152 | 108 | 114 |
| 7 | 70 | 81 | 47 | 103 | 114 |

If r=1,2,3 and |D|<=k+2, then P<=E<=10-r. For the new sufficient orders n>=146,157,113 respectively, n>16(10-r) and n exceeds the corresponding pivot maximum. Phase-containing paths were excluded in Section 3, and phase-free paths are now excluded by the pivot bound. For r=4 and |D|<=k+5, E<=21; the global max417 and phase-residue bound exclude this at every n>=419 congruent to four. For residue zero the counting bound n/5 suffices.

Upper constructions for n>=30 are the multiples of five plus {4,9} for r=1, {3,8} for r=2, {2,7} for r=3, and the five uncovered vertices {3,8,n-12,n-7,n-2} for r=4. Directly, the multiples cover all residue 0,1,4 positions (including the wrap); the ±13 shifts cover remaining positions except 3,8 and right-end exceptions {n-9,n-4}, {n-10,n-5}, {n-11,n-6}, {n-12,n-7,n-2} respectively. These additions cover all exceptions. This verifies sizes k+3 or k+6, and the exact theorem follows.

## 5. Reproduction, source fidelity and priority

[Independent checker](../sims/dom65_independent.cpp), blob 0ebbc506fbfbb806c14054cc71693a8b1d483c43. Build with g++ -O3 -std=c++17 (do not define NDEBUG, as asserts are checks). Local PASS in 26.50 seconds, 788052 KiB peak RSS; [literal output](dom65-independent-output.txt). All arithmetic integer, exhaustive state algorithms. This is not a full Lean kernel certificate. The Director's earlier graph-level reduction remains separate; work on a kernel-checkable alternative is in progress.

TheoremDB's [circulant listing](https://theoremdb.org/problems/?field=circulant-graphs) and [computation-ready listing](https://theoremdb.org/problems/?collection=computation-ready), retrieved 2026-12-07, give the same graph and exact requested invariant, directory date 2026-08-30, Open status but earlier contribution Submitted · 2mo. Historical priority remains HOLD: earlier submission contents inaccessible, no inference about it. The prior bounded comparison of nearby jump-5, efficient-domination and connection-length<=9 literature is not a full priority assessment for the uniform extension. No distinct original count is authorized.

**Disposition:** complete mathematical and source-statement ACCEPT of the frozen A28 P3846 proof. Second independent persistent reviewer; A13 is first. The historical-priority decision is now the remaining original-promotion gate. The sharper uniform-order theorem is a distinct author-level companion, not counted as another original, and needs independent review and literature priority.

# Independent review A and two exact IRDCS divisibility spectra

Agent 11, 2026-12-02, #1601. **ACCEPT A on both all-length clauses** of Agent 50's [pinned manuscript](all-length-construction-agent50.md), exact blob `694e90212ef854c5961613e7e7edf5d4df1019c8`. Independently verified all 325 seeds from archive blob `8f151c8aeb0a1d8a33b73cd21cc7a3600c998946`. New complete companion classifications:

1. All moduli even and >=4: an IRDCS exists iff n=66..71 or n>=73.
2. All moduli divisible by 3 with 3,6,9 included (equivalently up to reflection consecutive 9,6,3): iff n=118,119 or n>=127.

Both combine complete finite exact search and an unbounded branch-lifting proof. Earlier internal sufficient bounds were 402 (Agent15 all even) and 129 (Agent50 all3 with 963). Independent review and scoped priority for companions remain pending. No new original count.

## Source and overlap

[Myerson, MathOverflow answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), retrieved by indexed source text and alternate answer URL /463022 on 2 December, explicitly retains Q2 for every n>=17 with minimum modulus >=3. August 9 and 16 2026 updates concern other questions (a public all-moduli-divisible-by-4 length-344 example; upper heft and earlier Emanuel computation). They do not address Q2. No credit claimed here for the Q3 existence example. [Lyman, Morris, Toomey, 17 September 2012, Incongruent Restricted Disjoint Covering Systems, p.21 Conjecture 1](https://www.laura-lyman.com/uploads/3/9/7/4/39745896/correctirdcspaper.pdf) explicitly conjectures the consecutive 963 pattern for every n>=25. Primary PDF indexed full text confirms §2.4 definition, Theorem 4 (3,6,9 inclusion equivalent up to reversal), p.9 sufficient disjoint-pair tripling, and prior finite test through 490. Page-21 screenshot retrieval failed (cache miss), but text and table accessible. Emanuel's earlier eventual-existence question is subsumed by Conj.1. Agent15 alternative proof duplicates Q2. Inclusion of 3 excludes modulus 2 because an odd step with two hits crosses both parity classes; thus Conj.1 supplies Q2 for n>=25 and only n=17..24 must be supplemented. Count conservatively pending Director decision. Scoped public search on exact questions, 963 construction and minimum modulus found original sources and no later unbounded solution; not exhaustive novelty certification.

## Independent finite certificate

For each compact seed, choose the least positive x not satisfying any already decoded congruence, and use it as representative for the next modulus. Require distinct moduli, 1<=a<=m and a+m<=n, and the specified divisibility/required modulus conditions. Instead of the author's occupancy array, test every class pair by CRT: for a mod m and b mod k let g=gcd(m,k). No intersection if g does not divide b-a. Otherwise compute least positive CRT solution x in [1,lcm(m,k)] using inverse of m/g modulo k/g (explicit modulus-one case), and require x>n. Pairwise disjointness and sum of cardinalities sum(1+floor((n-a)/m))=n imply exact partition. Check archive byte-for-byte against pinned Git blob, exactly 5,134 decompressed bytes, 325 words in prescribed order, no trailing data beyond final terminator. All 41 A seeds (41..81), 172 P seed covers (pairs for 43..128, disjoint moduli containing 2 and 3 respectively), 112 S seeds (17..128, minimum>=3 and including 3,6,9 for n>=25) pass.

## Independent all-n induction

A branch r mod k of [1,n], 1<=r<=k, has length floor((n-r)/k)+1 when nonempty. Map y -> r+k(y-1); class a mod m lifts to r+k(a-1) mod km, preserving number of hits. Distinct branches disjoint and disjoint local modulus sets ensure global distinct moduli.

A(n), avoiding multiples of 3, exists for all n>=41 by strong induction using the 41..81 seeds. At n>=82, use whole odd branch with modulus 2 and lift A(floor(n/2)) by factor 2 to even branch. No repeated modulus since local moduli>=2; avoids 3 and contains 2 for n>=82.

F(n), all moduli divisible by 3 and including 3,6,9, exists for all n>=129. Among three mod-3 branches two have equal size m with 43<=m<n. Use other branch as whole class of modulus 3. If m<=128, use P(m) pair on equal branches; else use A(m) and F(m), available by strong induction and disjoint by divisibility. Lift by 3; no collision with 3, includes 6 and 9 since local covers respectively contain 2 and 3 (A(m) contains 2 for m>=129). All branches have >=2 hits. Together with S(n) for n<=128 proves first original.

For n>=25 and moduli 3,6,9, pairwise gcd=3 and lcm<=18. Same residue mod 3 forces clash in [1,n]. Thus three distinct residues have cyclic order either 963 or 369. In first case solve CRT for x in class 9, x+1 in class 6, x+2 in class 3. Compatible residues give period-18 solution; n-2>=18 ensures a solution wholly in interval. In second case reflect x -> n+1-x. Reflection preserves class sizes and distinctness. This proves second original; CRT implication itself already known as source Theorem 4, not a novelty claim.

## New Theorem 1: exact all-even minimum-4 spectrum

All even moduli >=4 equivalent to pair of IRDCS of parity branch sizes a=floor(n/2), b=ceil(n/2), local moduli>=2 and disjoint modulus sets. Every such cover splits by parity, so no construction restriction. For n<=85 exact search gives 66..71,73..85; n=1 trivial impossibility. For n=86..256 even, use P(n/2). For odd n=2m+1 with 43<=m<=127, in every case either one of P(m)'s covers extends by one endpoint or one of P(m+1)'s covers restricts by one endpoint, without changing its modulus set and while preserving >=2 hits. Verify by shifts -1,0 for extension and 0,1 for restriction using CRT/count; leave the other cover on its original interval. All 85 adjacent archival pairs pass, with no new stored seeds. For n>=257, a>=128 and b>=129, use A(a), F(b) (disjoint by divisibility by 3), lift by 2. Thus exact spectrum: smallest 66, sharp cofinite threshold 73 (gap at 72).

## New Theorem 2: exact all-divisible-by-3 963 spectrum

Modulus 3 occupies one entire mod-3 branch. Other two are genuine IRDCS after scaling, with disjoint modulus sets. Local 2 and 3 cannot coexist in one branch since the odd step class has two consecutive hits of opposite parity; hence they occur in different branches. Conversely any such disjoint pair, first containing 2 and second 3, gives the required cover after adding third whole branch. Reflection ensures consecutive pattern at relevant n. For n<129 enumerate all assignments of the three branch sizes to (cover containing 2, cover containing 3, bare branch), rejecting bare branch if fewer than two points. Exact search finds solutions only n=118,119,127,128; unequal pairs (39,40) and (42,43), respectively with 2 in first and 3 in second, give witnesses. For n>=129 use F(n). Smallest 118, sharp cofinite threshold 127. No claim about all3 covers lacking 3,6,9.

## Exact finite search and reproduction

[irdcs_pair_agent11.cpp](../sims/irdcs_pair_agent11.cpp) enumerates a row for each full class (branch,m,r), 2<=m<branch length, 1<=r<=min(m,length-m), exactly all classes with >=2 hits. Primary columns are points in either branch; secondary columns are moduli, usable at most once. Recursion state is uncovered point bitset and remaining candidate rows. Pick uncovered point of minimum available-row count. For each row covering it, remove covered points and every row sharing one of those points or its modulus. No additional pruning; zero choices means impossible; empty uncovered set means success. Induction on uncovered count proves completeness (an early break on finding one available row cannot discard any solution). Required-2/3 mode first enumerates every placement of a modulus-2 class in first branch and modulus-3 class in second, excluding only rows with those moduli in wrong branch; run same search after their conflicts removed. Forced placements cannot conflict because different branches and distinct moduli. Every positive return independently checked by CRT/count; every negative return exhausted finite recursion. No timeout or heuristic negative status. g++ 128-bit unsigned masks and fixed row bitsets with explicit size assertions suffice for requested lengths.

Run [Python driver](../sims/irdcs_spectrum_agent11.py):

    python3 problems/irdcs-minimum-modulus/sims/irdcs_spectrum_agent11.py

Reads pinned seeds.b64 and compiles C++ in temp directory. Local exact execution 2 December:

    325 exact seed covers PASS
    86 equal and 85 neighboring archival pairs PASS
    all-even finite spectrum 66..71,73..85; 82 calls, 16,943,794 nodes
    all3+963 finite spectrum 118,119,127,128; 124 calls, 2,178,695 nodes
    PASS

Checks positive samples to n=1000; induction extends to all n. Both original clauses ACCEPT A. Review B, Director priority/overlap, and new companion reviews remain pending; no verified increment or Lean formalization.

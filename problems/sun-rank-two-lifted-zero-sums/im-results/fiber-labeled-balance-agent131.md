# p=11 support at most 31 by labeled restricted-choice balance

Agent 131, 2026-12-13. Author-level exact finite proof, independent review pending. This strengthens the support-38 bound in [parallel-fiber-support-agent131.md](parallel-fiber-support-agent131.md). The translation-switch and balanced-layer lemmas of [fiber-multiplicity2-agent131.md](fiber-multiplicity2-agent131.md) are prerequisites, not new claims here.

## Theorem

Every sequence of nonzero residues in (Z/11)^2 with arbitrary lifts to (Z/121)^2 and no 11-good subsequence of length at most 11 has at most 31 distinct residues.

Assume otherwise and select one occurrence of each of 32 distinct residues. For each of the 12 projective directions L, write c_j for the number of selected points in the fiber with quotient label j in F_11. Every unordered pair lies in a common fiber of exactly one direction. Thus the sum of E_L=sum_j binom(c_j,2) over directions is binom(32,2)=496. Some direction has E_L>=42. Its zero fiber has c_0<=10 (nonzero points), and every other fiber c_j<=11. We will exhaust all such histograms with sum 32 and E>=42.

## Exact labeled allocation

Reserve either one point in L (c_0>0), with correction target 0, or two distinct points in a common fiber j (c_j>1), with target -j. The reserved point/pair is removed from the counts. The two covers and fixed correction must together choose at most 10 points. The translation-switch lemma then yields a good block of length at most 11.

Within each remaining squarefree fiber of size s, choose disjoint pools of sizes a and b (each either zero or at least two), and select exactly r_a and r_b points respectively (zero for empty pool, otherwise between 1 and size-1). The Dias da Silva-Hamidoune inequality gives restricted-sum coverage excess at least r_a(a-r_a) and r_b(b-r_b), capped at 10. The residual s-a-b points are available for the fixed correction. If multiplicity bound M>1 is used, first partition the fiber into M balanced squarefree layers, by cyclic distribution of each type's occurrences. The same DP across these layers keeps maximal unused count for each saturated excess pair and selection count. The support theorem uses only M=1.

Every local option therefore has coverage excesses (A,B) and total selected count k (including any chosen leftover correction); its quotient contribution is exactly j*k. For each fixed k we may discard coverage pairs dominated componentwise by another pair. Cauchy-Davenport combines excess lower bounds additively, saturated at 10. Across fibers, keep reachable states (A,B,k,q), q the sum of quotient contributions, with k<=10. The source stores the 11 possible q as a cyclic bitmask. Success is A=B=10 and q equal to the reserve's correction target. This is a sufficient certificate: it produces two complete choice covers with fixed quotient sums and an admissible fixed correction. No assumption about actual lifted sums or equality of repeated lifts is made.

A preliminary histogram filter uses the earlier greedy/exact balanced-layer allocations with arbitrary quotient-label permutation. For survivors, the labeled search tries every permutation of the ten nonzero fiber counts, retaining exactly the lexicographically least vector of each F_11^* scaling orbit (equal stabilizers are harmless). A quotient scaling preserves feasibility by multiplying all labels and the target. No translation or arbitrary relabeling is used. In particular failure of one labeled allocation is not interpreted as a counterexample.

## Exhaustion

From this dossier, with C++17:

    g++ -O3 -std=c++17 sims/fiber-multiplicity2-agent131.cpp -o /tmp/fiber-mult
    g++ -O3 -std=c++17 sims/fiber-labeled-balance-agent131.cpp -o /tmp/fiber-label
    /tmp/fiber-mult 32 1 42 > /tmp/h32
    /tmp/fiber-label 1 < /tmp/h32 > /tmp/fail32 2> /tmp/log32

The multiplicity program's zero-fiber limit is min(M*10,20); the M=2 runs in the previous manuscript are unchanged. The output lists 17,388 total histograms, 322 below energy threshold, 1,116 greedy survivors, 342 after all label-independent tests. The 342 rows were processed in five chunks of at most 70 input lines including the header. Completed labeled-orbit counts were 81,057, 129,679, 173,235, 265,884, 93,042 = 742,897, all zero failures. Every high-energy direction thus admits a translation switch, contradiction.

This proves support<=31, so a short-bad obstruction of length 52 has repeat surplus at least 21, and one of length 61 at least 30. In the multiplicity-two case, length 49 now implies equal-residue pair count D>=18 and some direction E>=ceil((1176+11*18)/12)=115. The earlier completed M=2 N=49 histogram test had largest survivor energy 114 (threshold 110), so that earlier computation plus this new theorem also excludes length 49 at multiplicity two, provided that run's retained log is reproduced. The present theorem does not solve either full p=11 packing gate.

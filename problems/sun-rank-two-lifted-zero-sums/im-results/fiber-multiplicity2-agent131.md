# Multiplicity-two exclusion at p=11

Agent 131, 2026-12-13. Author-level exact finite proof. Extends the [parallel-fiber translation lemma](parallel-fiber-support-agent131.md) to repeated residues without normalizing their lifts.

**Theorem.** A p=11 short-bad sequence of length at least 50 has a residue occurring at least three times. Neither finite gate (B length 52, A length 61) can have a counterexample of maximum multiplicity 2. Cases m>=3 remain open.

## Restricted-choice pools

In the translation lemma, replace choose-one bundles by pools of n occurrences with pairwise distinct residues in one affine fiber, and choose exactly r of them, 1<=r<n. Their quotient is fixed (r times the fiber label), and their L-coordinate sumset has size >=min(p,1+r(n-r)) by Dias da Silva–Hamidoune. A family of such disjoint pools covers its affine fiber if the sum of r(n-r) is >=p-1, by Cauchy–Davenport. Its cost is the sum of r. The proof of the translation cycle is unchanged, with pool costs in place of bundle counts.

Every multiset of n occurrences with multiplicity at most m can be partitioned into m disjoint squarefree layers of sizes floor(n/m) or ceil(n/m): assign each residue's occurrences to successive distinct slots in a cyclic list of m slots, advancing the cursor after each assigned occurrence. Thus this partition is available independently in each fiber; it uses only the total fiber counts. No equality of lifts is assumed.

Reserve one term on the zero quotient fiber when nonempty, or two distinct residues from any fiber of total mass >m; the latter always exist by the multiplicity cap. In each remaining fiber partition into balanced layers. (The specific choices of reserved terms do not matter because the argument uses only sizes and balances over every quotient.)

## Two sufficient exact DPs

For a fixed direction, let c[0],...,c[10] be residual fiber masses after reservation. Put H=10 and m=2.

1. For a fixed correction budget z=1..8, independently partition each layer of size s into two disjoint pools of sizes a,b (each 0 or >=2), with a+b<=s. For nonempty pools choose ra in 1..a-1, rb in 1..b-1, and for empty pools choose zero. Sum contributions min(H,ra(a-ra)), min(H,rb(b-rb)), ra+rb, and remaining occurrence count s-a-b. Within a fiber use DP to maximize remainder at each saturated excess pair and cost K. Across fibers, accumulate correction capacity min(z,remainder) for nonzero quotient fibers (zero otherwise). A state with both excesses H, cost K<=H-z, and correction capacity >=H certifies a contradiction by the fixed correction rule in the earlier manuscript.

2. To exploit variable quotient labels, for each of the m balanced layer indices separately group the nonzero fibers by common layer size n. A class has s distinct labels. Reserve t fixed layers for optional correction and select a+b=r layers from the remaining s-t. Use an arbitrary a of the selected layers as A pools and b as B pools, choosing exactly r0 in 1..n-1 from each; all selected layers use the same r0. Their possible total quotient is r0 times a restricted r-fold sumset of distinct labels, of size >=min(p,1+r(s-t-r)), because r0 is nonzero modulo p. Coverage contributions are a*r0*(n-r0), b*r0*(n-r0); cost r*r0. The t fixed correction layers contribute t*min(n,z_i) to the optional correction capacity for this stratum. Sum these balance excesses over classes, combining restricted sums and the optional correction sumset by Cauchy–Davenport. The zero fiber can supply split pools but gives no balance excess. The DP stores maximum saturated balance excess for each saturated (Aexcess,Bexcess,K). Finally combine the two layer indices independently, with correction budgets z0,z1 satisfying z0+z1+K0+K1<=H. If total excesses on A, B and quotient balance are each >=H, fix one exact balance and use the translation lemma. Independent budgets are necessary: simply summing min(z,n) over layers at the same quotient without accounting for total budget would be invalid.

All these tests are sufficient, not necessary. Greedy pretests only return success when they construct the same restricted-choice and correction bounds. Exhaustion of the remaining histogram family via sufficient certificates is rigorous; a failed test alone proves nothing about lifts.

## Directional weighted energy and enumeration

Take any length N=50 subsequence of a supposed short-bad sequence with maximum multiplicity 2. Its support is <=38 by the earlier theorem. Therefore the number D of equal-residue occurrence pairs is N-support>=12. For a direction L define E_L=sum_j binom(n_j,2), using total original fiber counts. Every distinct-residue pair is counted in exactly one of the 12 directions; an identical-residue pair is counted in all 12. Thus sum_L E_L=binom(N,2)+11D>=1357, and at least one E_L>=114.

The residue-line length bound <=2p-2 from Agent 63's structural proof gives n0<=20. Each other affine fiber has n_j<=22 by the multiplicity cap. Sort the ten nonzero masses nonincreasingly; all DP success criteria are independent of their label order. Enumerate n0=0..20 and all such partitions with total N, skipping E<114.

Run:
    g++ -O3 -std=c++17 sims/fiber-multiplicity2-agent131.cpp -o /tmp/fiber2
    /tmp/fiber2 50 2 114

Exact output: 425143 histograms; 4411 below energy cutoff; 4903 fail the greedy pretest; zero fail the complete sufficient tests. Hence the high-energy direction must contain a short good block, contradicting short-badness.

As a second useful range, N=52 and energy threshold 111 yield 540435 histograms, 642 skipped, 5954 greedy survivors, 43 final survivors, maximum energy 115. The actual weighted average for support<=38 is >=124, also impossible. At N=49 and threshold 109 there are 47 survivors of max energy 114, so this method as currently implemented does not establish N=49.

The integer-coordinate translation-cycle telescoping and energy arithmetic are kernel-checked in sims/FiberSwitch.lean (Lean 4.36.0-rc2, only Std; no sorryAx). The C++ histogram census and classical sumset inputs remain separately audited mathematical/computational premises.

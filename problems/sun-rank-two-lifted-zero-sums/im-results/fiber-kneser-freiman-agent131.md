# Kneser and Freiman fiber gates; p=11 support <=28 and cap-two length <=45

Agent 131, 2026-12-13. Author-level mathematical/computational partial results. Independent review pending. This supersedes the support-31 and cap-two-49 bounds in the earlier [labeled allocation](fiber-labeled-balance-agent131.md) and [multiplicity](fiber-multiplicity2-agent131.md) manuscripts. Neither complete p=11 packing gate nor Sun's all-modulus conjecture is claimed here.

## Two new sufficient criteria

Throughout p is prime, L a residue direction, and a pool is a squarefree selection of n occurrences in one quotient fiber. Its restricted r-choice sumset has parallel-coordinate residue size at least 1+e where e=min(p-1,r(n-r)), by Dias da Silva-Hamidoune; r=0 or r=n gives e=0. Families of disjoint pools combine by Cauchy-Davenport. Fixed corrections use only remaining occurrences. In all comparisons the total selected length is at most p.

**Kneser criterion (prime-uniform).** Suppose disjoint families A and B have sums of individual pool excesses at least p and p-1 respectively (cap each pool's excess at p-1, not the family sum); their quotient sums plus a fixed correction balance to zero. Then a short good block exists, without reserving any translation point.

Proof: both families cover their entire parallel-coordinate residue fibers. Under short-badness, for every residue value attained by A, choose a B sum and the fixed correction cancelling it in both residue coordinates. Hence any two A selections with this value have equal full lifted sums. Project onto an integer linear functional nonzero on L, modulo p^2. The A sumset of these projected lifts has precisely p values and injects modulo p. Its stabilizer in the cyclic group of order p^2 is trivial: every nontrivial subgroup contains the subgroup of order p, contradicting injectivity. Kneser's sumset theorem in its aperiodic form gives size at least 1+sum of the cardinalities-minus-one of the projected pool sumsets, hence at least p+1. Contradiction. The argument does not assume equality of repeated lifts.

**Freiman criterion (p=11 census).** For n distinct parallel-coordinate residues in F_11, fix an r-choice pool. Let T(n,r) be the maximum possible cardinality of a target set of residues on which all same-residue r-subset sums admit equal projected lifts to Z/121. More explicitly write each projected lift as x+11z_x for the representative x in 0..10. For each target t, pick a representative r-subset I_t of sum t if one exists. For every other r-subset J of that sum impose
sum_{x in J} z_x - sum_{x in I_t} z_x = -(sum J - sum I_t)/11 mod 11.
Targets with no subsets impose no equations. For a fixed n-set, test every target set via incremental Gaussian elimination, and maximize over all n-sets. Translation and nonzero scaling of the underlying n-set preserve consistency, because the lifts can be transformed by the corresponding affine map modulo 121, and all compared subsets have equal size. Thus affine orbit representatives suffice.

Exact maxima (blank entries not used):

|n|r=2|r=3|r=4|r=5|
|---|---:|---:|---:|---:|
|5|11||||
|6|11|11|||
|7|11|9|||
|8|9|6|5||
|9|7|3|1||
|10|5|0|0|0|
|11|3|0|0|0|

The [census source](../sims/fiber-freiman-threshold-agent131.cpp) enumerates all masks of sizes 5..11, retaining least affine representatives, all equal-size submasks and all feasible target subsets. Branch-and-bound only discards when current cardinality plus remaining targets cannot improve the maximum or the linear system is inconsistent. In particular any one target suffices for n>=10 and r=3, and two targets suffice for n=9,r=4.

If a disjoint choice family B has quotient sum cancelling the A pool and covers more than T(n,r) distinct parallel-coordinate residues, and combined selected length is at most 11, then short-badness would force all equations above on the negatives of these B targets. This contradicts the table. The B family can consist of fixed-size choices from entire unused squarefree layers; the DP stores max capped excess at each selected count and actual quotient sum. No reservation is required.

## Support bound

For a squarefree selection of N points, sum of directional pair energies over the 12 projective directions is binom(N,2), so some direction has E>=ceil(binom(N,2)/12). The zero fiber has at most 10 points, other fibers at most 11. The preliminary mass histogram test is the previous exact label-independent allocation; all survivors are then labeled up to nonzero quotient scaling. The fast labeled search builds actual feasible choice-cost vectors using a suffix reachability DP. A seeded generator chooses only feasible transitions; the resulting vector is checked by its exact quotient dot product for each labeling. A missed quick certificate is always followed by the full labeled bitmask DP, then the Freiman test if enabled. No probabilistic inference is used.

For length 31, threshold 39: 15,149 histograms, 267 energy skips, 1,801 greedy survivors, 824 preliminary survivors; 2,107,731 labeled scaling representatives, all excluded by switch. For length 30, threshold 37: 13,126 histograms, 284 energy skips, 2,421 greedy survivors, 1,267 preliminary survivors; 3,696,943 labeled representatives, all excluded by switch or Freiman. For length 29, threshold 34: 11,296 histograms, 224 energy skips, 3,496 greedy survivors, 2,315 preliminary survivors; 9,083,229 labeled representatives, 236 survivors after switch and Freiman, all 236 excluded by the Kneser DP. Thus short-bad support <=28. At B length 52 and A length 61 the repeat surpluses are at least 24 and 33.

## Multiplicity two: length 46 impossible

Use first the already established support<=30 from length 31, not the stronger subsequent bound. For max multiplicity 2 write D=N-support, the number of repeated-residue pairs. Directional energy sum is binom(N,2)+11D. At N=46, D>=16, so some direction has E>=101. The mass cap per fiber is 22, zero fiber 20. Exact M=2 histogram prefilter: 255,147 histograms, 5,643 energy skips, 9,655 greedy survivors, 1,113 exact survivors. Labeled switch search: 20,701,428 scaling representatives, 3,672 failures, belonging to only eight mass histograms; all have E=101 or 102. More generally the same preliminary+label search at threshold 101 excludes every histogram of E>=103, independent of labels. Thus if D>=18 some direction E>=103 contradicts short-badness. We may assume D=16 or17, support 29 or30.

For each of the eight mass histograms, now use actual support-layer sizes rather than forced balanced layers. A fiber of mass m and support s splits into one copy of each distinct residue (s) and one extra copy of each repeated residue (d=m-s). Enumerate ceil(m/2)<=s<=min(m,11) (10 in zero fiber), with sum s=29 or30. Permute equal-mass nonzero fibers only for the preliminary label-independent test. Reserve a singleton in zero fiber or two distinct terms from one of the layers of any fiber, so the switch is legitimate. In each remaining layer choose disjoint pools and correction as before. Exact label-independent DP keeps maximal capped remaining correction capacity (over nonzero fibers) per coverage and selection count. The correction lemma in the previous manuscript applies. 990 layer-size histograms, 38 preliminary failures. Try all nonzero label permutations of each pair (s,d) up to scaling, with exact cost-vector certificates and full DP fallback: 352,800 representatives, zero survivors. This even excludes labelings whose original balanced allocation succeeded. Hence no short-bad max-two sequence has length 46, and any such sequence has length <=45 by heredity.

Earlier intermediate max-two bounds are consistent: N49,E115 gave 375,648 histograms, 7,737 energy skips, 3,882 greedy survivors, zero exact; N48,E110 gave 38 preliminary survivors and 1,467,276 labeled representatives all excluded; N47,E106 gave 247 preliminary survivors, 6,230,718 labeled representatives all excluded.

## Consequence for gate B with small off-line multiplicity

The exact rank-one necessary-profile census for length<=14 and individual multiplicities<=10 checks every mixed relation of length<=11 on scalar nonzero residues 1..10 by incremental Gaussian elimination on virtual average carries. A first occupied lift may be normalized to its representative by multiplication by a unit congruent to 1 modulo 11. All relations involving a newly added type with count c are enumerated by choosing c copies and every submultiset of earlier occupied types of size<=11-c; previous counts remain fixed, and increasing c adds the new equations. Heredity permits pruning at the first infeasible count. The scalar projection of any actual short-bad line sequence must pass this necessary test, by the average-lift and swap arguments. The source [rankone profile census](../sims/fiber-rankone-profiles-agent131.cpp) visits 61,508 feasible nodes, 1,375 of exact length 14. Maximum sum of max(0,m_i-2) for cap A=1..10 is respectively 0,0,4,6,6,8,10,10,10,10.

A residual length-52 gate-B counterexample has all line masses<=14. Truncating every residue class to two copies gives a short-bad max-two sequence, hence length<=45. Total excess beyond two is at least 7. If the normalized maximal multiplicity A<=5 and the maximal off-line multiplicity B<=2, all this excess lies on the first line, contrary to its maximum 6. Together with the earlier A=11 exclusion and the support bound, this removes B=1, A<=2, and (A,B)=(3,2),(4,2),(5,2) from the normalized residual search. Higher multiplicities remain open.

## Reproduction

All sources C++17; compile with g++ -O3 -std=c++17. From the dossier:
- F = sims/fiber-multiplicity2-agent131.cpp (mass prefilter; output limit raised to 1,000,000).
- L = sims/fiber-labeled-fast-agent131.cpp (arguments M and optional 0 to disable Freiman; default enabled).
- K = sims/fiber-kneser-gate-agent131.cpp (argument M; accepts labeled rows).
- U = sims/fiber-adaptive-layers-agent131.cpp (arguments minimum/maximum support, defaults 29 30).
- V = sims/fiber-adaptive-labeled-agent131.cpp (accepts layer-pair rows).
- R = sims/fiber-rankone-profiles-agent131.cpp (arguments 14 10, optional output profile file).
- T = sims/fiber-freiman-threshold-agent131.cpp (no arguments).

Run F 29 1 34 > h29; L 1 < h29 > f29; K 1 < f29 > k29 (final 236 / 0).
Run F 46 2 101 > h46; L 2 0 < h46 > f46; U 29 30 < f46 > u46; V < u46 > v46 (final 352800 / 0). L now prints every failed labeled row, whereas the original local run limited printed failures to 20 per histogram; the U input is deduplicated by mass histogram, so both versions have the identical eight inputs. To verify the energy bound on failures, compute sum_j c_j(c_j-1)/2 for every f46 row. Run R 14 10 for line maxima, T for the Freiman table.

These are sufficient-certificate exclusions, not an assertion that all unexcluded profiles admit short-bad lifts. All counts above are actual completed runs, not timeout extrapolations. Original conjecture and full p=11 gates remain open.

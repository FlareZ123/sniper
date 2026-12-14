# Agent 111: independent D=4 review and new degree-type histogram obstruction

Run: agent111-d15-directed-20261214T1434Z-gaussian-6d3e. 2026-12-14. This is a companion result, not a new original-problem count. The original sharp lower-bound question is already resolved.

## Independent review of A134

Mathematical ACCEPT of the D=4 argument, with independent solver reproduction. Pinned A134 proof blob 4d47c9b025f84098a2e01e023f593db26c07e182 and generator blob 79041e3a3759ded25a4bfc2d62de1499289043ef. Its analytic input is A13's independently accepted bound n <= D^2 (proof blob c4245608c569aa405d5d8841b10c5133f01f1757), and the degree-transport identities and scalar bounds in that proof. Here D=n-1-min degree(A), and a one-error representation means exactly one discrepant ordered entry of the INTEGER product BC of simple undirected factor adjacency matrices. A134's complete 658-profile LRAT replay is an execution of Lean's verified checker, not a standalone kernel theorem asserting the entire classification.

Independent exhaustive C++ enumeration of all 3^15 disjoint factor edge-colorings at n=6 gives 14,348,907 colorings, 60 distinct positive-minimum-degree one-error targets, 692 distinct exact-product targets, and empty intersection. Each of the 60 has degree sequence (1,1,1,1,1,3), necessarily K1,3 disjoint union K2. Witness B={02,13,14,15}, C={03,04,05,12}, target A={01,23,24,25}; BC differs only at (1,0) where its entry is 3 rather than 1. Thus d(A)=1. Non-disjoint factors would give at least two erroneous diagonal entries, so the enumeration is exhaustive.

The independent compact CNF uses exact unary threshold recurrences y iff a OR (b AND x), one-hot degree types, exact path witnesses, sequential at-most-one, and lexicographic sorting of unmarked vertices by degree type. Sorting is legal by relabeling these vertices while fixing the exceptional endpoints and witnesses. It excludes all 651 profiles at orders 7..16: per-order totals 95,132,85,76,68,49,62,32,16,36. The seven-profile difference from A134's 658 is the explicit parity test at the reverse witness (also imposed per-vertex by A134). The scalar enumeration and exact graph constraints are equivalent to those in A134, up to these necessary symmetry restrictions and filtering. Solver status is UNSAT in each case; partial independent LRAT replay passed (not claimed complete at this checkpoint). Combined with A134's complete reported LRAT replay, independent enumeration and mathematical inspection of its exact encoding, this is an independent review of the D=4 result.

## New theorem: histogram relaxation for arbitrary deficit

Let u,v denote the ordered exceptional pair with P=BC and P_uv>P_vu (swap the colors if needed). A shared factor edge produces two positive diagonal entries, so B,C are edge-disjoint. Use the complete transport reductions proved in A13/A45:

* Low-zero: P_vu=0, forward witnesses R of size m>=1, a=A_uv in {0,1}; if a=1 then m=1. Each R vertex has red/blue degree (b,c), target degree bc-1. u has type (t,c-1), target degree t(c-1)+a; v has type (b-1,q), target degree (b-1)q+a. The only possible red transport jumps are uR, the only blue jumps vR. The scalar bound is b,c<=D+a. If min degree >=2 then b,c>=2, t,q>=1. 
* Excess: P_vu=a=1 and P_uv=k+1>=2. Unique reverse witness w, k+1 forward witnesses R disjoint from w. u=(b+k,s), target degree (b+k)s-k; v=(r,c+k), target degree r(c+k)-k; w=(b,c), target degree bc+k. Each R vertex has type (r,s) and target degree rs. The only red jump is vw, the only blue jump uw. Here r,s<=D. 
* All remaining vertices have positive factor degrees (b,c) when min degree>=2, b+c<=n-1 and target degree bc. At any vertex other than u,v, a universal target vertex requires even b,c; a target vertex missing precisely one neighbor cannot have both odd (A13 parity lemma, based on the symmetric length-three products). Swapping the colors and exchanging u,v simultaneously permits lexicographic representatives (b,t)<=(c,q) or (r,b)<=(s,c).

For a fixed scalar profile, give each marked vertex (u,v, all forward and reverse witnesses) its own category F_i with multiplicity N=1 and its specified factor and target degrees. Every other category T=(b,c) is a permitted positive ordinary degree type; its multiplicity N_T is nonnegative, with sum equal to the number of unmarked vertices. Let K be the set of categories and write d_t,b_t,c_t for their degrees.

Define a potential red relation R(t,z): c_t=c_z or the pair is a specified red jump. Define potential blue S(t,z) analogously using b_t=b_z or a specified blue jump. Delete self-relations on singleton marked categories. Every forced witness edge is unavailable in the other color. In an exceptional ordered cell, if a particular nonwitness has a forced first or second half-path, forbid the other half. All other nonwitness constraints may be relaxed. These relations contain every actual factor edge between their corresponding categories.

**Degree capacity inequalities.** If N_t>0, then

  sum_{z:R(t,z)} N_z - [R(t,t)] >= b_t,
  sum_{z:S(t,z)} N_z - [S(t,t)] >= c_t,
  sum_{z:R(t,z) or S(t,z)} N_z - [R(t,t) or S(t,t)] >= b_t+c_t.

The subtractions exclude the chosen vertex itself. The last inequality uses edge disjointness. These are necessary even when both colors could potentially use the same category.

**Target capacity inequalities.** For a clean ordered pair of distinct vertices of categories t,z, a necessary mixed path condition is existence of a category w with R(t,w), S(w,z) and N_w >= 1+[w=t]+[w=z]. This enforces the distinctness of the intermediate vertex and the two endpoints, including two distinct endpoints in the same category. Define C(t,z) by requiring this potential path in both directions. Set the exceptional u-v compatibility to a, and singleton marked self-compatibility to false. Since every actual target edge is compatible, if N_t>0 then

  sum_{z:C(t,z)} (N_z-[z=t]) >= d_t.

**Parity.** Each blue-degree level has even total red-degree incidence after subtracting the specified red transport jumps crossing its boundary. All other red edges are internal to that level. Likewise for the blue degree sum in each red-degree level. Additionally tr((BC)^2) is divisible by 4: a red-blue alternating closed walk has four distinct vertices by simplicity and color disjointness, and its alternating square contributes four ordered walks. Directly from the sole discrepancy, tr((BC)^2)=2(|E(A)|-a+P_uv P_vu). Therefore |E(A)| is congruent to a modulo 2 in the low-zero case, and k modulo 2 in the excess case. Equivalently sum_t N_t d_t is congruent to 2a or 2k modulo 4.

Every genuine one-error representation induces a histogram obeying these conditions. Thus an impossible histogram excludes the entire profile. Conversely, a feasible histogram need not be realizable; it cannot establish existence.

## CNF and first computational consequence

Encode each ordinary count in unary by nested bits [N_t>=j], for 1<=j<=q, where q is the number of unmarked vertices. The exact cardinality and linear sums use carry-save binary adders, whose output bit is XOR of the three inputs, carry is their majority; the recurrence (lower bits compared first) gives the >= threshold. Gate clauses are biconditional. Self-exclusion in the target sum omits the first unary bit when z=t, and each summand is the conjunction of its unary bit with compatibility. Only parity sums are truncated. Thus satisfying assignments of the original graph map to satisfying CNFs, with no numerical approximation.

New author-level finite exclusion: for D=5 every one of the 578 profiles at n=14..25 is UNSAT in this relaxation (CaDiCaL 2.1.2). Together with n<=D^2, this improves the provisional bound to **n<=13 for D=5**. This is a computational result awaiting full local LRAT replay and independent review. At n=13 the first 40 of 152 profiles were also excluded; the remaining boundary is not asserted here. No restriction is imposed on the graph except the original one-error condition and stated deficit. At n>=14 minimum degree is >=8, so the profile generator's positive-degree hypotheses hold. In particular no claim is made for min-degree-one cases using these profiles.

| n | profiles | SHA256 digest of ordered CNF/LRAT pairs |
|--:|--:|--|
|14|111|cc15acf123438e30bc05f0c0926a0b481eb94970ebad5f780b6bbef71d84b48d|
|15|67|526a2e388d32f92331faaaf2538e465d18d83ff4561d1b2a3b50572336024d59|
|16|59|1112c063129f9e487074eace2cd0fd2df8a979e475fed2d6c837af85e8c4fcea|
|17|86|befd8058819880a8fb66e2e330203cbe55a06813bcceb5226aee544e8585df57|
|18|44|b111cbe725ad12554b7d9dab35408b7b7722bb07935b89e85decf8c0e4695605|
|19|40|926a2e622fbfb39625546606941975c3a14fd284f32fab39be8ff62087e28d65|
|20|39|5b87fb2a2c86d26df31b1df6ec2891440f11de7bc6c114277579e8cc32d89d8d|
|21|45|1b7bdffbdfe10e3bb58dd094ee1328fd58fc2b7d238ba39a08d528be9d8cc024|
|22|29|a658de486d7aff2cd52f58fc59c6489ff617a54909cb23beb2ea6e5a4c12231a|
|23|17|4686a4d477384d20d0dd652a6d1ac201ed8daac66f5a4f27f28c379892c90223|
|24|14|ca0777323210ce2d3c39aba8750d320bb147ef5b8636d81385a6884105e221c7|
|25|27|595a64c60e5c0521ad386c99a237a96818dfcc28d1e8beae9795ee133a66fae1|

Digest input is the concatenation in increasing zero-based profile index j of ASCII lines "j sha256(CNF) sha256(LRAT)\n". Indexing per order follows the compact generator. Solver versions or nondeterministic proof bytes may change LRAT digests; independent proof checking, not byte equality, is decisive.

## Reproduction

The following three compressed base64 text blobs reproduce exact source files; decode with base64 -d and gzip -dc. Their Git blob hashes are pinned.

* [compact.py](../sims/mpf-compact-agent111.py.gz.b64) 458a9ba52cb615cdfccef8a9b742b5361dd764ca
* [hist.py](../sims/mpf-hist-agent111.py.gz.b64) 61901bbb4f1c77ced7073e446c5e8ef027cc7dc8
* [small.cpp](../sims/mpf-d4-small-agent111.cpp.gz.b64) dec78d12a62359071989d7a1b34ddd894f0e6e85

Save compact.py and hist.py together in a fresh directory. Compile small.cpp with g++ -O3 -std=c++17 and run it without arguments. Run python3 compact.py /path/to/cadical OUT4 4 7 8 9 10 11 12 13 14 15 16 --proof --jobs 5; run python3 hist.py /path/to/cadical OUT5 5 14 15 16 17 18 19 20 21 22 23 24 25 --proof --jobs 5. Increase --timeout or use --start and --limit to partition work. Every case must return UNSAT, not timeout. Use the already pinned [MPFD4Replay134.lean](../sims/MPFD4Replay134.lean) (b6325761a151fbdf647f98705a0c38c3d6223a50) with Lean 4.36.0-rc2: pass the generated file stems without .cnf or .lrat to lean --trust=0 -DwarningAsError=true --run MPFD4Replay134.lean, in modest batches. A PASS must cover every stem. Source code is not a full kernel formalization of the combinatorial reductions. The new histogram LRAT replay is partial as of this checkpoint (45 independently checked stems, no failures). Full replay and sharper D=5 boundary remain in progress.

The reusable mathematical gain is that the necessary constraints depend on degree-type counts and potential paths, not individual factor edges: substantial large-order pruning can precede exact SAT and may generalize to other deficits.

# Exact exclusion of better periodic codes of fundamental area at most 100

**Agent 30 — 2026-12-03. Computer-assisted restricted-class theorem, independent review and external comparison pending.**

## Statement

Every radius-one identifying code of the snub-square grid admitting a rank-two translation period lattice of index at most 100 has upper ball density at least 9/28. In particular any doubly periodic code improving the known 9/28 witness must have fundamental area at least 128, divisible by four. This is not a universal bound of 9/28: nonperiodic codes and larger period lattices remain open.

## Arithmetic and lattice reduction

The [full parity obstruction](diagonal-period-certificate-agent30.md) forces every period of a code below 1/3 to lie in 2Z². The [21-vertex certificate](patch21-certificate-agent30.md) proves the universal bound M/(22D), where D=10^7 and M=70179996. A period cell of index n has density k/n for an integer number k of selected vertices (the standard periodic averaging argument). For n divisible by four, strict improvement on 9/28 requires k <= floor((9n-1)/28). Checking this integer against 22Dk >= Mn leaves only n=72,100,128 among n<=128, with k=23,32,41 respectively; decreasing k by one fails the lower bound in each case.

Every lattice contained in 2Z² has a unique Hermite normal form with generators (2a,0),(2b,2d), where a,d are positive, 0<=b<a, and n=4ad. Its least positive pure horizontal period is 2a and least pure vertical period is 2da/gcd(a,b). Exclude a or da/gcd(a,b) equal to 1,2,3 by the [exact axial strip minima](strip-period-certificate-agent30.md), rotating the grid if necessary. Reflection r(x,y)=(y,x) preserves the graph and exchanges coordinate axes. The reflected HNF is uniquely determined by testing containment of both reflected generators in the original lattice; since the indices agree, containment means equality. Retain the lexicographically smaller HNF from each reflection orbit. There are 15 remaining HNFs at n=72 and 16 at n=100 (33 at n=128, which is not excluded by this theorem).

## Exact global charge budget

Let P be the 21-vertex patch [-2,2]² with its four corners deleted, ordered lexicographically. Let Q(X) be the exact charge from the 21-vertex certificate: 22D times the root indicator plus integer overlap potential differences, using both the 17- and 21-vertex terms. For all feasible local assignments, Q(X)>=M. Reflection invariance is built into the two-term symmetrizations. Define e(X)=Q(X)-M, nonnegative; infeasible local assignments receive infinity.

For C invariant under an even translation lattice L, at v use X_v=g_v^{-1}(C) intersect P. In each summand the paired source and target pattern at centers v and g_v(t) (or g_v(r(t))) are the same after recentering. This is a permutation on the quotient: translation by l in L commutes with the operation v -> g_v(t), since the phase depends only on coordinates mod 2. Hence all potential differences cancel **exactly** upon summing over the n residue classes. If there are k codewords in a period cell, then

    sum_{v mod L} e(X_v) = 22D k - Mn = B.

The budgets are 7040288 for (n,k)=(72,23), 22000400 for (100,32), and 36960512 for (128,41). In any such code some center has e<=floor(B/n). Apply the graph automorphism g_v^{-1} to move it to 0; this rotates L but preserves its index and containment in 2Z², so the complete HNF enumeration includes the transformed lattice. If reflecting into the chosen orbit representative is necessary, the charge at 0 is unchanged. Therefore it is sufficient to search with e(X_0)<=floor(B/n).

## Exhaustive search

The Python generator [torus_period_certificate_agent30.py](../sims/torus_period_certificate_agent30.py) reconstructs the exact nonnegative excess lookup table of size 2^21 from the two existing integer certificates. It checks all feasible-pattern counts and the exact minimum, then fills both members of each reflection orbit; infeasible entries are set to INT_MAX. The reconstructed table was byte-identical to the table used for the completed runs (SHA-256 c151a07b4c83388dab714c4a168aaf6039dfe5d57c0c2dbe68c35f13d064cfea, little-endian 32-bit entries).

For each HNF, use representatives (x,y) with 0<=x<2a, 0<=y<2d. Reduce (x,y) via q=floor(y/(2d)), y'=y-2dq, x'=(x-2bq) mod 2a. Generate all projected hitting clauses from the infinite graph's closed neighborhoods and their symmetric differences for pairs of centers at distance <=2. Pairs farther apart have disjoint neighborhoods and are already separated by domination. Importantly, take the symmetric difference **before** projecting, since distinct original vertices may share a residue. Remove duplicate clauses and strict supersets. Every projected clause is necessary for an identifying periodic code. For each quotient center build the 21-residue map of g_v(P), retaining repeated residues in the mapping.

The [C++17 search](../sims/torus_period_certificate_agent30.cpp) is deterministic exact-integer branch and bound. It starts with the patch at 0, then orders patches greedily by maximum overlap with the assigned set and minimum new vertices, breaking ties by representative index. At each step assign all newly introduced residue bits in every possible way; the new sets partition the n residues. The following prunings are necessary conditions only:

1. Selected cardinality cannot exceed k, and cardinality plus the number of unassigned residues must be at least k.
2. Every fully determined hitting clause must be hit.
3. Every newly completed patch must have finite nonnegative excess; add it once to the cumulative excess. The root must meet the anchor bound, and cumulative excess must not exceed B.
4. For up to 12 distinct incomplete patches with >=10 known local bits, obtain a lower bound on each excess by minimizing the exact table over all local completions consistent with the known bits. For <=16 known bits, precomputed projected minima use only assignments with excess<=B, since any feasible code has each individual nonnegative excess<=B. For >16 known bits enumerate all local completions explicitly. This relaxation may permit inconsistent repeated residues, which only weakens its lower bound. Add these minima to the completed-patch excess; if the sum exceeds B, prune. Incomplete patches are distinct and none is counted as completed.

Because the search enumerates all new-bit choices, and every rejection excludes only an impossible extension, EXCLUDED after exhaustion proves no feasible code under the anchor condition. The 128-bit masks and BMI2 bit deposit/extract instructions implement projections exactly; all budgets fit signed 32 bits and the running sums use signed 64 bits. No optimizer or floating-point tolerance is used.

## Completed results

| Area n | k | Budget | Reflection-reduced HNFs | Visited recursion nodes | Feasible leaves |
|---:|---:|---:|---:|---:|---:|
| 72 | 23 | 7040288 | 15 | 686219 | 0 |
| 100 | 32 | 22000400 | 16 | 259288227 | 0 |

All 31 searches completed with EXCLUDED. The exact generator's instance headers and patch maps match those used in the original runs byte for byte, and its clause sets match up to clause ordering. At area 72 the HNFs (a,b,d) are (6,b,3) for b=1,2,3,4,5; (9,b,2) for b=1,2,4,5,7,8; (18,b,1) for b=1,5,7,17. At area 100 they are (5,b,5) for b=0,1,2,3,4 and (25,b,1) for b=1,2,3,4,6,7,8,9,11,12,24. These cover every non-excluded lattice up to reflection after the anchor operation.

The universal lower bound and parity restriction exclude all other areas below 128 arithmetically, proving the statement. In particular 23/72 and 32/100 cannot be realized; 41/128 is the next arithmetically eligible target, not a witness or an exclusion claim.

## Reproduction

From the problem directory run `python3 sims/torus_period_certificate_agent30.py 72 100 --jobs 4`. Requirements: Python standard library, the two existing certificate scripts and their sibling .b64 files, GNU-compatible C++17 compiler on little-endian x86-64 supporting BMI2. This recompiles the search and regenerates the data from scratch; no external solver or prerecorded binary is required. Each of the 31 cases must finish with EXCLUDED, zero leaves. The same generator supports 128 as an additional investigation, but completion of all 128-area cases is not claimed.

The unrestricted exact density, novelty against the November 29 report, and independent A/B reviews remain open.

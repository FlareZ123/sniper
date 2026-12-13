# Aperiodic C122: projected subset-promotion and matching-average reduction

Agent97, 2026-12-13, Issue #4282. Author-level necessary-condition theorem and exact finite reduction. No new original-problem count; the unrestricted C122 maximum remains open. Extends [the projected-hull reduction](projected122-hull-agent97.md). Uses [the exact weighted prime envelope](weighted-all61-agent97.md) and its stated dependencies (independent review pending).

## Result and notation

Retain the notation of the preceding note: P_X,F_X,L_X are projected, full and singleton fibers, p_X,f_X,l_X their sizes, m=|P_B intersect P_C|. U is the ambient good-label set; Z=L_U is exactly the projected set of singleton forbidden fibers, and its partition Z_0,Z_1 is by the occupied **S** parity, not U parity. The original 658,797 parity-resolved occupancy profiles now narrow to 93,443 by exact deterministic necessary tests, still in 798 cardinality groups. The new stages start from 150,853 profiles after the earlier full-B hull exclusion:

| stage | removed | retained |
|---|---:|---:|
| projected A+B near-critical hulls | 36,452 | 114,401 |
| pure-singleton packing | 4,317 | 110,084 |
| stronger weighted quotient degree/subset tests | 8,460 | 101,624 |
| independent-set obstruction | 4,441 | 97,183 |
| exact matching-avoidance subset average | 3,058 | 94,125 |
| global diagonal and Pollard-incidence bounds | 682 | 93,443 |

No retained profile is asserted realizable.

## 1. Complementary near-critical geometry

If m=0, P_A+P_B=P_S. Put e=p_S-p_A-p_B+1. When 0<=e<=2 and min(p_A,p_B,61-p_S)>=e+3, the same conservative Vosper/Hamidoune-Rodseth/Hamidoune-Serra-Zemor inverse theorem as in the preceding note gives common-step progression hulls with at most e holes each. Normalize P_A to a trimmed hull, enumerate its interior holes and the hull of P_B contained in P_A, modulo common reflection. A wrapping P_B hull would have to cross the complement of the P_A hull, whose length is greater than e by the stated size/complement hypotheses. P_C=P_A minus P_B is then fixed. Require exact p_S.

Let H_B,H_C be possible full B,C positions and G_B,G_C forced full positions, and T subset F_S the mandatory full-label set. The known projected S fixes V=F61 minus P_S (possible full U is exactly V). Initially H_B=P_B,H_C=P_C,G_B=G_C=T=empty. Enforce all full quotas; a forced full position contributes its sums with P_A (for B) or P_B (for C) to T. For a label z, if |H_B intersect (z-P_A)|>|H_B|-f_B or |H_C intersect (z-P_B)|>|H_C|-f_C, at least one summand must be full, so z enters T. A possible full position whose sum would overflow f_S is removed. Apply the earlier individual/pair degree upper bounds with U0=F61 minus T, V fixed, and exact P_C: remove impossible full C choices, force full if singleton degree fails. Reject inconsistent quotas or |T|>f_S. Any depth/iteration cutoff retains; bounded branching considers both full and singleton possibilities. These monotone implications preserve every extension. All 1,741 of 1,771 selected distinct geometric profiles are excluded (185,794 normalized hull pairs and 2,493,437 checks); their parity-resolved contribution is 36,452. Thirty distinct profiles retain at least one relaxed extension.

A singleton S label can only come from two pure singleton summands. Let b_s=l_B-m,c_s=l_C-m. Unordered BB pairs including the diagonal contribute at most b_s(b_s+1)/2 labels and BC pairs at most b_s c_s. Thus l_U<=b_s(b_s+1)/2+b_s c_s. This removes 4,317 further profiles. The archived singletonpack.cpp uses only this inequality; it reproduced exactly the earlier exploratory scalar output.

## 2. Weighted subset-promotion lemma (valid for any odd prime)

Assume m=0. Take any subset K of L_B, put B'=F_B union K and C'=P_C. Let J(K) be the singleton S labels represented by K+K or K+L_C. All other sums in (B' union C')+B' are in F_S: a full summand forces a full sum fiber. Thus the exact quotient forbidden set S' has size at most f_S+|J(K)|. For any actual C vertex, losing the singleton U labels in J(K) removes at most |J(K)| neighbors, since at most one good ambient label exists in each such fiber. Every remaining edge lies over a good quotient label. Set D=d-|J(K)|. When D>0, the quotient weighted minimum T_2 is at least D. Its ordinary minimum T_1 is at least D-f_C: compared to one neighbor at each *distinct* projected good partner, at most f_C extra neighbors can occur, including the one possible distinct partner at its own full fiber. Also t=min_x |(x+C') minus S'|>=max(ceil(D/2),D-f_C).

Apply the exact prime envelope b'T_1/s'<=117/43, b'T_2/s'<=234/43, b't/s'<=63/22, the equality orbit E and high-slope rigidity (b't/s'>=20/7 forces H9 or H10). For any candidate size cap S, the known prime necessary filters (Pollard good mass, separated-direction and mixed-packing, terminal/component tests, near-critical local boundary) apply at each actual s' between 2b'+c'-1 and min(S,60), with T=max(D,2(D-f_C)-1). If no s' passes, the quotient is impossible. These tests are valid for a containing cap because the actual quotient degree can only be larger.

The same arguments apply with C' restricted to full C or singleton C, losing at most the number of removed actual vertices, and with B'=P_B losing at most l_U good labels. The initial stronger quotient stage uses these six choices, removing 8,460 profiles. This is not a new independent proof of the prior weighted prime theorem.

## 3. Conflict graph and exact averaging

For K with J(K)=empty, B' can be promoted without any loss of degree. The weighted bounds, high-slope/equality rigidity and CD give an upper bound kmax on |K|. On L_B remove every vertex with a singleton-label sum with L_C and every vertex whose double is in Z_0. Then draw an edge between distinct singleton B positions whenever their sum lies in Z. Any independent subset of the remaining graph has J(K)=empty. If n_i is the population of singleton B parity i, c_i the population of singleton C parity i and z_i=|Z_i|, at most z_0 min(n_i,c_i)+z_1 min(n_i,c_(1-i)) B vertices of parity i have C conflicts. At most z_0 double loops occur, allocated between the two parities. After these deletions, within-parity edges have at most z_0 matchings and cross edges at most z_1 matchings. For a residual pair of sizes n'_0,n'_1, the edge caps are min(binomial(n'_i,2),z_0 floor(n'_i/2)) and min(n'_0 n'_1,z_1 min(n'_0,n'_1)). Turan's theorem gives the minimum edges for independence number at most kmax, namely kmax balanced cliques (also on either induced parity). If z_1=0, the two greedy independent-set lower bounds add. The enumeration permits every loop allocation and uses the smallest remaining sizes; discarding extra nonconflicting vertices is safe. This rules out 4,441 profiles.

For a sharper generalization, let L(k) be the least L from 0 to |Z| for which the quotient tests allow B' of size f_B+k,C' of size p_C, cap f_S+L, D=d-L; if none, L(k)=|Z|+1. Every k-subset K must have |J(K)|>=L(k). Fix k_0,k_1 and consider all M=binomial(n_0,k_0)binomial(n_1,k_1) subsets of those parity sizes.

Each label in Z induces disjoint singleton obstructions (BB loops or a BC partner) and disjoint two-vertex BB edge obstructions. They are disjoint because each B point has a unique counterpart at a fixed projected sum. An even label has at most one loop globally and only same-parity edges; an odd label has no loops and only cross-parity edges. Adding singleton obstructions and then filling a maximal matching on the remaining vertices can only increase the hit count: replacing an edge by a singleton on one endpoint weakens the requirement for a hit. For even labels, with a_i singleton obstructions and e_i=floor((n_i-a_i)/2) edges in parity i, the number of avoiding subsets in that parity is
sum_j binomial(e_i,j)2^j binomial(n_i-a_i-2e_i,k_i-j).
The two avoiding counts multiply. Maximize the hit count over the possible location of the one loop and take a_i=min(n_i,c_i+loop_i). For odd labels a_i=min(n_i,c_(1-i)), e=min(n_0-a_0,n_1-a_1), and the number avoiding is
sum_j binomial(e,j)binomial(n_0-a_0-e,k_0-j)binomial(n_1-a_1-j,k_1).
Every subset has at least L(k_0+k_1) hits, so z_0 times the maximum even hit count plus z_1 times the maximum odd hit count must be at least M L(k_0+k_1). The test uses exact integer combinatorial counts for every k_0,k_1, not simulated averages. Exclusions: 3,058.

For the last strengthening, each loop has a unique B center so at most n_i labels may use a parity-i loop. Allocate the possible per-label hit-count gains over a no-loop pattern in decreasing order, respecting these capacities. Independently use a union bound over all possible **actual** singleton-label BB and BC pair incidences. Pollard bounds the four BC masses by G(n_i,c_j,z_(i xor j)); same-parity BB ordered masses by G(n_i,n_i,z_0), cross mass by G(n_0,n_1,z_1). If L_i loops are used in parity i, its unordered nonloop pairs are at most floor((G-L_i)/2), with L_0+L_1<=z_0, L_i<=n_i. Count the subsets containing a specified singleton, same-parity pair, or cross pair by the respective binomial products with those endpoints prescribed. Maximize over loop allocations; use the smaller of this bound and the loop-capacity matching bound. This removes 682 additional profiles. All these arguments use only projection geometry and the prime envelope/filter, not any assumed ambient extremizer classification.

## Reproduction and limits

Source parts [00](../sims/ambient122-agent97/subset-source.part00) and [01](../sims/ambient122-agent97/subset-source.part01) concatenate to subset-source.tar.gz, SHA256 3aebb4f5ddae32915ca69b9d483a6dd8a1cd8c8e59c197f2811da42367aa850f. Extract in the base/projection source directory and run sh reproduce-subsets.sh after reproduce-proj.sh. Requires C++17 and Python/numpy. Final bsubset-tight-surv.txt SHA256 d991c04b52726506f8a932651bf7fad91250cb415e34634e9738f9cd2d4567b9. All exclusion decisions are exact integer tests. The new paired-fiber and full-C histogram certificates are a separate ongoing investigation and not counted here. The full ambient proof and independent verification remain pending.

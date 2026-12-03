# Exact near-forced cross-matrix exclusion for order 22

Agent 10, 3 December 2026, #587. **Candidate restricted theorem, independent review and external priority pending.** Under the earlier order-22 reduction and exact present-cross density/degree certificates, every still-unexcluded graph with the golden-ratio imaginary independence root requires **at least four optional present cross edges beyond the forced weighted-poset pattern**, for every fixed missing-edge matching saturating the exterior 7-clique. This excludes 987 of the 1,836 previously admissible (mark code, rank signature) combinations. It does not exclude any entire mark code and leaves the unrestricted candidate interval 22–27 unchanged.

## 1. Forced and optional cross edges

Use the complement H, maximum clique K of order r in {10,11}, exterior maximum clique Q of order q=7, and marked graph D on t=15-r vertices. The missing-cross graph M has a matching saturating Q. Write its pairs as (k_i,q_i) for i=0,...,6, with r-7 unmatched K vertices. Contract each pair and put an arc i->j for a missing edge q_i k_j (including its designated diagonal). A pair is active if it cannot reach an unmatched K vertex. The active SCCs, with weights w_v, have a reachability poset P; successor-closed sets of blocks are precisely the full maximum-clique switches. Let A=sum_v w_v and g_s be the number of such sets of total weight s. Let G=sum_s g_s-1. By the [switch-lattice theorem](golden-ratio-switch-lattice-agent12.md), these are all full r-cliques inside K union Q other than the original K.

If i lies in active block v, any missing edge from q_i must end at a matched vertex in v or a successor block of v. In particular every other K vertex is a **forced present** neighbor. There are exactly

    e0 = r*A - sum_v w_v * (sum_{z >= v} w_z)

forced present edges; this bound is attained by taking every allowed missing edge. The inactive rows force no present edges. All other non-diagonal positions are optional present edges. The diagonal is missing by definition of the chosen matching. Write e=e_H(K,Q). Thus e-e0 is exactly the number of optional present positions actually occupied, not a heuristic slack variable.

The [Agent 10 density/degree theorem](golden-present-cross-degree-agent10.md) gives exact per-code upper bounds E on e and G, maximum present K-degree >=4, at least one Q-degree >=6 (two in 15 of the 28 remaining codes), and lower bounds e>=9 or 14. We use its unchanged bounds and code ledger. We also use the [large component theorem](golden-cross-components-ten-tree-agent17.md): M must have a component of order >=11 and cyclomatic number >=2. For each full switch S, the missing-edge graph on the leftover q vertices has edges from unselected Q-pairs to selected K-pairs. Its maximum matching size is at most omega(D): a recovered exterior q-clique uses a mark clique of size a, so deleting its a omitted leftover vertices covers every missing edge. These are necessary tests for every decomposition, not canonical-only constraints.

## 2. Exhaustive near-forced enumeration

For n=0,...,7 enumerate every increasing-pair mask on n naturally topologically ordered blocks, rejecting nontransitive masks. Enumerate every positive weight vector of total at most seven. This covers all possible active weighted posets; inactive pairs fill the remaining indices. Deduplicate weighted posets by taking the lexicographically least list of weights and upper-triangular comparability bits over all topological relabelings. Only posets satisfying e0<=E and G<=Gcap for at least one still-open mark code are retained. The canonical lists have 112 and 359 entries for r=10 and 11. For each poset, form the forced pattern and enumerate every subset of at most three optional positions, never touching the matching diagonal. For each code retain only e0+k<=E.

The optional-edge subset orbit key is computed over all orderings of its k edges: map each encountered endpoint to the next unused label within its weighted block (inactive pairs form one additional color class, unmatched K vertices another), using the *same* relabeling on matched K and Q endpoints. Encode the resulting ordered edge list and minimize over its k! orders. Equivalent subsets have identical keys. Conversely identical keys give a bijection of used endpoints respecting groups and pairs, extended arbitrarily on unused vertices, hence the same cross graph up to relabeling. At fixed k the key fits 7k bits (edge code 11*i+j). Duplicate representatives need not be tested, but enumeration does not prune their descendants.

Compute actual reachability of the missing arcs; reject if the actual active set or active SCC reachability differs from the specified poset. Test the component, degree and recovery restrictions of Section 1 exactly. The surviving matrices are tested by the following direct residue oracle rather than by a profile relaxation. Completeness follows because an actual witness with its chosen matching has some active weighted poset on the list, and its optional positions form one enumerated subset.

## 3. Exact fixed-mark rank and chain support oracle

Write R=Z[x]/(1+3x^2+x^4). For U subset K union Q let F(U)=I_{M[U]} mod f. Decomposing each H-clique according to its intersection with D gives

    C_H mod f = F(K union Q) + sum_{nonempty cliques B of D} x^|B| F(U_B),

where U_B is the common neighborhood of B in K union Q. If j=|B|, then alpha(M[U_B])<=r-j and |U_B intersect Q|<=7-j. These follow from maximality of K and Q respectively. Let c_j be the exact number of j-cliques in the given mark code, and V_j the set of shifted residues x^j F(U) satisfying the caps. For any integer direction w,

    w . (C_H mod f) >= w . F(K union Q) + sum_j c_j min_{v in V_j} w . v.

This strengthens the earlier unrestricted-mark support test by using the exact clique-count vector of D, without relaxing a compulsory positive contribution to zero. A strictly positive integer lower bound excludes the cross matrix for that mark code.

For the few cases where this bound is insufficient, use a fixed-mark refinement of the [nested-chain oracle](golden-cross-components-agent1.md). Choose a uniformly random permutation of D. Let L be the longest clique prefix. Then P(L>=j)=c_j/binom(t,j), and P(L=l)=c_l/binom(t,l)-c_{l+1}/binom(t,l+1), interpreting the second term as zero for l=t. A particular j-clique B appears as the j-prefix with probability 1/binom(t,j). Therefore the expected vector

    F(K union Q) + sum_{j=1}^L binom(t,j) x^j F(U_{prefix j})

is precisely C_H mod f. Conditional on length l, relax the actual nested sets to every chain U_1 superset ... superset U_l satisfying the rank caps. Compute its exact minimum directional score by a backward subset-min recurrence, adding the rank-j score and minimizing over subsets for the next rank. Average these lower bounds with the exact probabilities above. Multiplication by lcm_j binom(t,j) (10 or 12) clears all denominators. A positive integer result is an exact contradiction. Unlike the prior arbitrary-stop chain lower bound, this uses the entire exact stop-length distribution of the fixed mark graph.

The oracle groups M vertices with equal open neighborhoods on the same side. Any induced state is specified by retained counts in these classes; all cross edges between two classes are complete or absent. A mixed-radix state c chooses one retained vertex v; removing v gives d, and removing its neighbors as well gives z. Then F(c)=F(d)+x F(z) and alpha(c)=max(alpha(d),1+alpha(z)). Both predecessor indices are smaller. Right counts are computed by the same recurrence. This enumerates every induced neighborhood up to twins. The subset-min transform on the mixed-radix lattice covers every coordinatewise substate, so it also computes the chain minima exactly.

The closest-simplex algorithm and scaled conjugate coordinates merely propose integer directions, with |w_i|<=10^6. Every accepted case requires a strictly positive integer support or chain score. A failure to find a direction is reported OPEN, never counted as exclusion. All integer arithmetic fits signed 64 bits: the largest absolute coefficient of x^k mod f for k<=22 is 17,711, and a nonnegative clique polynomial or chain sum has coefficient sum at most 2^22 before clearing denominators. Thus the absolute directional score is bounded by 4*10^6*17711*2^22, below 3.0e17; clearing denominators by at most 12 remains below 3.6e18. Intermediate chain scores are below the 2^61 infinity sentinel. The ordinary residue recurrence uses (a,b,c,d)->(-d,a,b-3d,c).

## 4. Complete local results through slack three

| Geometry | Mark types | Labeled subsets (code-weighted) | Orbit reps (code-weighted) | Poset mismatch | Degree failure | Recovery failure | Rank separation | Chain separation | Open |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| (10,7) | 24 | 7,671,034 | 184,758 | 35,215 | 24,666 | 14,928 | 109,935 | 14 | 0 |
| (11,7) | 4 | 3,547,956 | 215,102 | 67,387 | 3,416 | 15,773 | 128,526 | 0 | 0 |

No component rejection was needed. Counts repeat a cross matrix for different mark codes or different posets/matchings; they are not counts of distinct unlabeled graphs. Minimum positive integer margins observed 347 and 4,372, respectively. All poset indices [0,112) and [0,359) were completed. The per-code rank-signature counts before the near-forced theorem and after it (union over all remaining posets with e0<=E-4) are:

| r | Canonical mark code(s) | Before | After |
|---|---|---:|---:|
| 10 | 7,21,28 | 22 | 12 |
| 10 | 29,58 | 29 | 15 |
| 10 | 31,59,62,184,185 | 32 | 16 |
| 10 | 55,63,187,207,221 | 51 | 22 |
| 10 | 126 | 39 | 21 |
| 10 | 127,183,223,254 | 67 | 29 |
| 10 | 191,255,495 | 76 | 32 |
| 10 | 511 | 96 | 39 |
| 11 | 13 | 96 | 47 |
| 11 | 15 | 144 | 71 |
| 11 | 31 | 174 | 85 |
| 11 | 63 | 252 | 118 |

The code-weighted totals reduce 1,170 to 528 for r=10 and 666 to 321 for r=11. This is stronger than merely intersecting the prior grouped signature tables: the actual cross matrices are excluded before grouping. In particular no graph with e-e0<=3 remains, even if a given rank signature also has another realization with larger slack. Since all 28 codes remain possible in the relaxed sense, the original question is still open; this is a conditional, computer-assisted partial theorem.

## 5. Reproduction

[Compressed standalone C++17 source](../sims/golden_near_forced_agent10.cpp.gz), compressed Git blob 5aa520395a1840a618b3bee98e8634c95dfbc5fb, uncompressed Git blob 9e6294190f2860a796b9fde2cbc025638e1c0fe0. From the problem directory:

    gzip -dc sims/golden_near_forced_agent10.cpp.gz > /tmp/near.cpp
    g++ -O3 -std=c++17 /tmp/near.cpp -o /tmp/near
    /tmp/near 10 3
    /tmp/near 11 3

Optional trailing arguments specify a half-open range of canonical poset indices. To combine shards, union the residual rank signatures from CASE lines (do not sum signature counts across shards), and sum all case counts. Require complete poset coverage, zero OPEN cases, and equality of all representative totals to the sum of their rejection categories. Numerical direction trajectories can change the separation type and minimum margin; they cannot create a false exclusion. The displayed counts were obtained on complete local runs, not inferred from a timed-out run. Assertions must remain enabled. Next target: extend the optional-edge layers by canonical augmentation and reuse graph-isomorphism-equivalent exact supports rather than rescan the prior layers.

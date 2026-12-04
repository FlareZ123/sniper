# Six-constraint ordering lemma and restricted lower bound 81

Agent 8, 2026-12-04. This is a new author-level extension of [the order-79 theorem](exceptional-core79-agent8.md), [union-tree peeling](union-tree-peeling-agent8.md) and [anchored local orders](anchored-peeling-agent8.md). It concerns ONLY the linear-hyperedge blocking construction with nonzero bottom defined there, not the global NCI minimum. In that construction the unrestricted losing order is at least **81**; no upper bound, literal left-linear bound (32), or global bound (16) changes. Independent review and external priority remain open.

## 1. One exceptional and nine simple blocks

A simple block has exactly two negative labels and at least four positive labels. A weak-prefix failure occurs exactly when the two negatives both precede all positives or both follow all positives. Keep four positives including the prescribed fixed positive if any; the event only enlarges.

Give the free points independent uniform priorities in (0,1). Prescribe an admissible order for the sole exceptional block, assigning its distinct priorities arbitrarily close to 1/4. Each simple block intersects the exceptional block at most once. At the limit all fixed priorities equal 1/4, and the simple events have types 0 (no relevant fixed point), 1 (fixed positive), 2 (fixed negative). Their failure probabilities are

    p0=2/15, p1=173/1280, p2=83/640.

For instance the fixed-positive probability is the sum of the integrals of 2t(1-t)^3 from 0 to 1/4 and from 0 to 3/4. For fixed negative at x, the two orientations sum to x(1-x)^4+(1-x)^5/5+(1-x)x^4+x^5/5.

Use the centered third Bonferroni envelope from the order-79 theorem. For events A_i of probabilities p_i define delta_ij = E[(1_Ai-p_i)(1_Aj-p_j)], tau_ijk = E[(1_Ai-p_i)(1_Aj-p_j)(1_Ak-p_k)]. Then

    Pr(union A_i) <= B0 + sum_{i<j} c_ij delta_ij + sum_{i<j<k} tau_ijk
    B0 = sum_i p_i - sum_{i<j} p_i p_j + sum_{i<j<k} p_i p_j p_k
    c_ij = sum_{k not in {i,j}} p_k - 1.

For nine events all c_ij<0. Let d_ij be the minimum delta over pair patterns, n_ij the minimum for a shared negative in both blocks, t_ijk the maximum tau for ordinary triples, and u_ijk the maximum for special triangles (three distinct shared points, negative at both ends of each pair). These extrema are computed by exact weighted linear-extension enumeration, the same DP as in the order-79 certificate, with one marker at 1/4. Specifically if k of n free labels precede the marker, the extension receives the weight binom(n,k)*3^(n-k) divided by 4^n n!. The source transformation in the new verifier changes only this weight, type list, denominator and reflection reduction (not valid at 1/4 alone). The prior DP's incidence-pattern enumeration, private-label symmetry multiplicities and exact center-moment formula remain unchanged.

Ordinary triples contribute at most t. Each special triangle can pay its own three pair corrections because special triangles are edge-disjoint: a special pair shares a negative point, and the third block must contain the two distinct other negative points, determining it uniquely by linearity. Thus, writing

    r_ijk=max(0,u_ijk-t_ijk + sum_{ab in triangle} c_ab(n_ab-d_ab)),

only the **largest floor(binomial(9,2)/3)=12** such residuals need be added, rather than all residuals independently. The remaining bound is B0+sum c*d+sum t. Exact maximization over all 55 nine-event type multisets gives

    1703949791507 / 1743991603200 < 1

(worst types three fixed positives, six fixed negatives). The strict bound persists for sufficiently close distinct fixed priorities by continuity. Fewer simple events are covered by padding with disjoint artificial simple events. Consequently at most one exceptional plus nine simple blocks always have a common admissible order. The zero-exception ten-simple theorem is already established in the union-tree paper.

## 2. A finite ordering lemma independent of the block weights

**Lemma.** Let at most six constraints each require a distinguished member of a four-symbol set not to be first, or not to be last, in that set. One special common marker M may belong to any of the sets. Any two sets share at most one symbol *other than M*. Then all the constraints have a simultaneous total-order solution.

Proof by a complete finite certificate. If a nonmarker symbol is in only one remaining constraint, peel that constraint. Given an order for the rest, insert the private symbol before/after all symbols of the peeled constraint as appropriate: if the private symbol is distinguished, place it at the opposite extreme to the forbidden one; otherwise place it at the forbidden extreme so it witnesses the distinguished symbol is not there. Insert any other new symbols arbitrarily first. This does not affect the already solved constraints. Repeat. If a core remains, each nonmarker symbol has multiplicity >=2. A core must have 4, 5 or 6 constraint rows (each has at least three nonmarker symbols, and shares at most one with each other row).

For a core of b rows, enumerate its nonmarker incidence columns as subsets of the row set of size >=2. No pair of row indices may repeat in these columns. Row sums are exactly 3 for rows containing M, 4 otherwise. Permute rows so that the 4-rows are last, then quotient by permutations separately of 3-rows and 4-rows. The attached code enumerates exactly 1, 5, 31 isomorphism types for b=4,5,6. Completeness: at each recursive state pick the first row not yet full and append any eligible subset containing it; every legal incidence system has such a remaining column. Disallowing repeated pairs and overfilled rows is necessary and sufficient for these incidence conditions. Sort columns and remove duplicates. The orbit quotient merely relabels constraints.

For each type form the four-symbol sets by adding M to each 3-row. A constraint has eight choices (four distinguished symbols times two forbidden extremes). For each candidate total order the code computes the set of six allowed choices per row, then the Cartesian product as an exact integer bitset indexed by base-eight assignment digits. OR the bitsets; equality to the full 8^b-bit universe certifies every possible assignment is covered. Deterministic seeded order generation is just a way to find the explicit covering family; no probability of success or approximation enters the proof. All 37 types attain full coverage within 1,000 candidate orders. A row with no constraint is also harmless. Reverse the peeling steps. QED.

## 3. Scheduling three exceptional blocks

Prescribe weak orders inside the three exceptional blocks using distinct priority clusters near a<b<c in (0,1). The ownership trick of the order-79 paper permits this irrespective of their mutual intersections: if their pair intersections are distinct, orient ownership around a three-cycle (omit absent pairs), so each exceptional block has at most one shared point assigned outside its own cluster. If all three share one point, assign it to any one owner, again at most one outside anchor per block. Each block can prescribe that external point first or last, by the local endpoint flexibility lemma. Ownership can be chosen before deciding which cluster is middle. Any simple block sees at most one relevant fixed label per cluster, by linearity. Keep four positives including all its fixed positives (at most three). Give free points priorities strictly between the outer centers, and interpret the middle center as one common ordering marker M.

If a simple block has a relevant fixed point at an outer center, either it automatically avoids both bad orientations, or one nonextremal four-symbol constraint suffices. For example, a negative at the low extreme or a positive at the high extreme precludes the orientation "all negatives after all positives". If the other extreme already guarantees a positive before a negative, no condition remains. Otherwise, when there is a low negative, take the other negative as the distinguished symbol (free or M); take three positive witnesses not at the high extreme, which exist because there are four positives and at most one at the high extreme. Require the distinguished negative not to be first among these four. If there is a high positive but no low negative, choose either negative (free or M) and three positives not at the high extreme, with the same requirement. The chosen constraint supplies a positive before a negative, excluding the remaining bad orientation. Reverse the order for a low positive or high negative. Each four-symbol set consists of free point labels and possibly M; two simple blocks share at most one free point. The lemma therefore simultaneously satisfies up to six such simple blocks. Realize the total order by strictly separated priorities within (a,c), placing free points before/after b according to their position relative to M. Sufficiently small cluster perturbations preserve all comparisons.

A simple block with a private relevant point (not shared with any other core block) may instead be peeled and solved last: insert a private negative between two positives, or a private positive between the two negatives. This precludes both bad orientations regardless of the order of the other points. Distinct private points in different peeled blocks do not interact.

## 4. Counting through order 80

We use the preceding core/union-tree theorems and their notation. In a losing residual core b>=7; every block has s_i>=6 distinct shared points. Put v=number of shared points, I=sum_i s_i, P=number of intersecting block pairs. Then I>=6b, P<=binom(b,2), 3v>=2I-P. Each s_i<=b-1. Let q_i be block size and h_i its local hyperedge count. Each active block has h_i>=4, q_i>=6, and every exceptional block q_i+h_i>=13. The order is at least v+5b+2+E, with E=sum(q_i-s_i+h_i-4)>=0. The order-79 paper excludes losing b=7,8 cores below 81; b=11 requires at least 83, b>=12 at least 81. It remains to exclude b=9,10 at order <=80.

For b=10, v>=25, I<=floor((3v+45)/2), E<=28-v, hence v<=28. Two exceptional blocks would cost at least 6-(I-60), exceeding the E budget at each v=25,26,27,28. There is at most one exceptional block, so Section 1 and the ten-simple result suffice.

For b=9, v>=24, E<=33-v, I<=floor((3v+36)/2)=Imax. Each exceptional block costs >=9-s_i>=1. Four exceptional blocks would cost at least max(4,12-(I-54)); this exceeds the budget for every v=24,...,33. Zero, one or two exceptional blocks are covered by earlier results (and Section 1). For exactly three exceptional blocks, v<=30. Write D=24-s_E1-s_E2-s_E3. Since each 6<=s_E<=8, 0<=D<=6; exceptional cost >=3+D, so D<=30-v. Simple cost E_S<=30-v-D. The number of missing distinct exceptional-anchor slots among the six simple blocks (before discarding neutral labels) is at most D: missing E-S pair intersections count in sum(8-degree(E)); a shared point containing k>=2 exceptional and a>=1 simple blocks causes a(k-1) duplicate simple-anchor slots, paid by k(k+a-2) in sum(degree(E)-s_E). The number of neutral labels in all simple blocks is at most sum_S(q_i-6) <= Imax-60+D+E_S. Hence missing *relevant* slots total at most

    Imax + (33-v) - 63 + D.

At v=24, I=54, all s_i=6, E=9 is consumed by exceptions, so there are no simple neutrals. Equality 3v=2I-P forces P=36 and every shared point of multiplicity 2 or 3 (the inequality follows by summing 2r-binomial(r,2)<=3). No pair is missing; each duplicate anchor slot costs two units of D at a triple point with two exceptional blocks. Thus at most 3 slots are missing. At the other v the displayed bound is at most 5:

    v        24  25  26  27  28  29  30
    Imax     54  55  57  58  60  61  63
    E cap     9   8   7   6   5   4   3
    D cap     6   5   4   3   2   1   0
    missing   3   5   5   4   4   3   3

Remove simple blocks with a private relevant point, as above. Every remaining simple block has at least one relevant exceptional anchor: at most five of its s_i shared points are shared only with other simple blocks (linearity and five other simple blocks), and there are at most s_i-6 shared neutral points because q_i-s_i private points are neutral and a simple block has >=6 relevant points. Thus at least (s_i-5)-(s_i-6)=1 shared relevant point lies in an exceptional block. Each remaining simple block with only one relevant anchor consumes two missing slots. Since at most five slots are missing, at most two such blocks exist. Choose the middle exceptional cluster to avoid their anchor owners; every remaining simple block now has a relevant outer anchor. Section 3 and the six-constraint lemma give a common weak order, and the peeled simple blocks extend it. This excludes every nine-block core through order 80.

The residual-core union tree extends through all earlier peeled blocks. Thus every losing lattice in the stated construction has at least 81 elements. This proof deliberately leaves order-81 cases and the global minimum unresolved.

## Verification

Run `python3 problems/nci-minimal-counterexample/sims/nci_exceptional81_agent8.py` from the repository root (Python 3, g++ supporting C++17 and 128-bit integer arithmetic). It reuses the already committed centered DP for the one-quarter calculation, verifies the exact maximum, generates the 37 core types and checks complete assignment coverage, and checks all finite counting inequalities. The proof is author-level, not yet independently reviewed; neither this nor the previous lower bounds certify an unrestricted global improvement.

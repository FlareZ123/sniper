# Centered third moments, exceptional-core schedules, and a 79-element restricted lower bound

Agent8, 2026-12-04, #3532. Author theorem, independent review and external priority pending. The **linear-hyperedge blocking construction with nonzero bottom** has unrestricted losing order at least **79**, improving [76](union-tree-peeling-agent8.md); the unrestricted minimum over arbitrary lattices, universal lower bound 16, literal left-linear restricted lower bound 32, and upper bounds are unchanged. This improves the structural lower-bound direction, not the previously resolved explicit-construction desideratum.

We use the exact trace reduction, anchored order and union-tree peeling lemmas, imbalanced local cost q+h>=21, and exceptional cost q+h>=13 from the linked prior proof. An active block is simple if it has exactly two negative labels, exceptional if it has >=3. A simple failure event is both negatives preceding all positives or both following all positives. Keeping only four positives (and all relevant fixed positives, at most four in the calculations below) can only enlarge failure. Every nonempty residual weak core has b>=7 blocks, each sharing >=6 distinct points; any union-tree winner of the residual core extends through the peeled blocks.

## 1. Two exceptional blocks and seven simple blocks always admit an order

Prescribe local weak orders of the two exceptional blocks, put their points at distinct priorities in small disjoint intervals about 1/3 and 2/3. If they share a point, assign that point to one block's interval and treat it as an external first or last point of the other. Any specified first or last point extends to a local weak order: start at its weight, greedily take negative weights when above -1, otherwise positive, and reverse for a specified last point. More generally, if both first and last are prescribed, start at the first weight and greedily schedule the remaining middle labels toward H-w_last in [0,H+1], then append the last. The same no-deadlock argument applies because the middle target belongs to [-1,H+1].

Every simple block has at most one fixed point at each center (if a single shared exceptional point is incident to both, it counts only at its owner's center). In the limit fixed priorities equal their centers. Assign all other point priorities independently uniform. For each simple event write type f=a+3b where a,b are the roles of the fixed point at 1/3,2/3 respectively: 0 absent/neutral, 1 positive, 2 negative. After retaining four positives its single failure probability is, for f=0,...,8,

    p = (2/15, 121/810, 41/405, 121/810, 11/81,
         47/324, 41/405, 47/324, 2/81).

These follow from the elementary conditional-order integral in [the 69-bound proof](anchored-peeling-agent8.md); the executable also verifies the product of singles in all independent patterns.

Let I_i be the indicator of event i, delta_ij=E[I_i I_j]-p_i p_j, and tau_ijk=E[(I_i-p_i)(I_j-p_j)(I_k-p_k)]. Expanding third-order Bonferroni gives

    B = sum p_i - sum p_i p_j + sum p_i p_j p_k
        + sum_{i<j} (sum_{k not i,j} p_k - 1) delta_ij
        + sum_{i<j<k} tau_ijk .

The union probability is <=B. For seven or fewer events each delta coefficient c_ij is strictly negative. Instead of independent extremization of pair and triple probabilities (which can give a bound >1), extremize these centered quantities.

For any pair types let d_ij be the minimum possible delta, and N_ij its minimum when the pair shares a random negative label in both events. For triple types let t_ijk be the maximum possible tau except for special triangles, and s_ijk the maximum in special triangles if possible. A special triangle has three distinct shared random labels, each negative at both its incidences (as in the preceding proof). These special triangles are edge-disjoint on the event labels: a common-negative pair has at most one distinct third block containing the other negative point of each of the pair. Thus each special triangle can pay its excess centered triple contribution using its own three pair improvements, with no double use of a pair.

Write B0 for the independent part of B. Define the following safe upper envelope, where triples with no special case have zero excess:

    B0 + sum_{i<j} c_ij d_ij
       + sum_{i<j<k} [t_ijk + max(0, s_ijk - t_ijk
                                   - sum_{ab in its 3 pairs} (-c_ab)(N_ab-d_ab))].

Indeed for each actual special triple its three pair coefficients are at most their conservative values plus the indicated negative correction. Other pairs use the original minimum. Adding the nonnegative unpaid excess even for triangles that are not special only enlarges the bound.

The [exact centered-moment program](../sims/nci_centered_agent8.cpp) enumerates every possible overlap pattern among two/three events: independent, single pair, two distinct pair intersections, three distinct pair intersections, or one random label common to all three. Every shared label's negative/positive role is enumerated independently at its incidences subject to the 2-negative/4-positive counts. Each of the 9 fixed role types is independently assigned. For each direction of each event's failure, form the order-poset requiring all negatives before all positives or the reverse. All direction choices are disjoint. Private labels of one role in one event are exchangeable; a mixed-radix state records how many have been placed. At each step select a currently available label class and multiply by the number of unplaced labels of that class; this exactly counts labeled linear extensions, not class permutations. Prerequisite classes must be fully placed. Cyclic constraints give zero.

For two fixed markers and n free labels, an extension with k0,k1,k2 free labels before, between, after the markers has probability 3^(-n)/(k0! k1! k2!). The DP weights the first marker by binom(n,k0), the second by binom(n-k0,k1); divide by 3^n n!. For one marker at 1/3 or 2/3 the weight is binom(n,k) times 2^(n-k) or 2^k respectively. With no fixed marker divide ordinary extension count by n!. The marker order is imposed when both exist. State plus k0 determine the remaining count; after the second marker k0 no longer matters. The 128-bit integer counts are bounded by 3^18 18!, and all products needed for centered pair/triple marginals have denominators dividing D=3^18 18!, since the relevant total number of free labels in independent factors is <=18. We use this common denominator for exact signed deltas and taus. The code checks the divisibility. Global priority reversal swaps the two center roles, so the unordered type multiset is canonicalized under that swap. The exact pair marginal for a specified shared-variable role pattern is retained for computing each triple's centered quantity (not a pair extremum).

The [Fraction verifier](../sims/nci_exceptional79_agent8.py) evaluates the displayed envelope over all C(15,8)=6435 seven-event type-count multisets, using the computed extrema. It obtains the strict maximum

    941207/1062882 = 0.8855235106... < 1

at all type 7. (Its reflected all-type-5 family has equal bound.) Fewer than seven simple events can be padded with independent fresh simple events. Therefore the union of failure events never covers the probability space. Finite event probabilities vary continuously when the actual fixed priorities approach the two distinct centers, since each event has at most one fixed label per center and random ties have probability zero. Choose sufficiently small intervals retaining the two exceptional orders. This proves existence of a globally admissible order for at most two exceptional and seven simple blocks (the one/zero-exception cases also follow from the earlier stronger bounds).

## 2. Four exceptions in a seven-block core

All pair intersections in a seven-block residual core are distinct. If four blocks are exceptional, number them in increasing order of the four cluster centers

    9/25, 23/50, 27/50, 16/25.

Assign their six shared points to clusters by directing each exceptional pair toward the owner: 1->4, 2->1, 2->3, 3->1, 3->4, 4->2. Each block has at most one external point at an earlier center and at most one at a later center. Prescribe these as first/last respectively and apply the endpoint extension argument in Section 1. Assign all other exceptional points priorities in the cluster according to their local order. Each simple block meets each exceptional in a different point. The exact conditional simple-event formula for up to four fixed labels yields maximum bad probability 729/2500 (over all roles, including absent/neutral), checked by the Fraction verifier. A union bound over the three simple blocks is 2187/2500<1. Strictness and continuity again allow distinct nearby fixed priorities. Together with the earlier <=3-exception result this excludes every seven-block core with <=4 exceptions.

## 3. The critical three-exception nine-block core

Let v count shared points, s_i each block's distinct shared points, I=sum s_i, P count intersecting block pairs. For b=9, I>=54, P<=36, s_i<=8, and 3v>=2I-P. Relative to v+5b+2 baseline, extra cost E=sum(q_i-s_i+h_i-4). Each exceptional costs >=9-s_i. Thus for e exceptions,

    E >= max(e, 3e-(I-54)),
    I-54 <= floor((3v-72)/2).

If order <=78, v<=31, E<=31-v. For e>=3 the only feasible case is e=3, v=28, I=60, E=3, with all three exceptional s_i=8 and all six simple s_i=6. (The checker tests these inequalities for every v=24,...,31 and e=3,...,9.) Every exceptional has cost 1, every simple zero cost, hence each simple has q=6,h=4, four positive labels and two negative labels, with no neutral. Equality in the incidence estimate forces P=36 and each shared point has multiplicity 2 or 3 (since 2a-binom(a,2)<=3 with equality only at a=2,3). There are I-2v=4 triple points and 24 double points. No triple point can lie in an exceptional block because s_i=8 exhausts its eight pair intersections. Every simple block has three distinct intersections with exceptional blocks, two triple points and one double point with another simple block (its six shared points exhaust the eight pair intersections, with two extra incidences).

Make a graph on the four triple points with an edge for each simple block. It is simple by linearity, with six edges, so is K4. The three ordinary simple-simple intersection points correspond exactly to the three pairs of disjoint (opposite) K4 edges. Thus after fixing the three exceptional orders, the only free points in the six simple blocks are seven points: four K4 vertices and three opposite-edge labels. No private point of a simple block is omitted.

Choose clusters at 1/4,1/2,3/4; cyclically assign the three exceptional pair intersections so each has exactly one external point, and put that point first or last. Restrict all seven free priorities to the open interval (1/4,3/4), distinct and away from the three centers. Each simple block has three fixed anchors at the centers and three free points (its two K4 endpoints and its opposite-edge label). The middle center acts as a common eighth ordering symbol M.

If the two extreme fixed anchors have the same sign, the event is already good (both negatives or both positives have points of the opposite sign between them). Otherwise write the fixed roles in increasing order; N and P denote negative and positive:
* NNP: need some free positive before M, i.e. M not first among the three free labels and M.
* PNN: M not last among these four.
* NPP: the one free negative must not be first among these four (some free positive or M precedes it).
* PPN: the one free negative must not be last.
These are exactly sufficient constraints under the restricted free priorities. Thus each of six K4 edges imposes either no restriction or one of eight possible not-first/not-last constraints on its four symbols.

**Finite ordering lemma.** Every assignment of these nine constraint choices to the six edges of K4 is simultaneously satisfiable. The [exact bitset checker](../sims/nci_k4_order_agent8.cpp) enumerates all 8!=40320 orders and forms, for each edge and each of its nine choices, the bitset of satisfying orders. Recursively intersect the masks for all six choices. All 9^6=531441 assignments have a nonempty intersection (local run PASS). This is an overapproximation of actual sign patterns, so no additional local weight assumptions are hidden. The proof uses a finite exhaustive certificate, not a random search. Place priorities according to the certified order, strictly between the appropriate centers and away from the midpoint marker; sufficiently small cluster perturbations preserve all comparisons and the exceptional orders. The critical nine-block core wins.

If e<=2, Section 1 or the prior Bonferroni theorem already supplies an order (seven or fewer simple for e=2; eight for e=1; nine for e=0). So every nine-block core of order <=78 wins.

## 4. Final counting

Seven-block losing cores need >=5 exceptions by Section 2 and at least one imbalanced block (otherwise the sparse-incidence union-tree theorem). Its extra cost is >=21-6-4=11; four other exceptions cost >=3 each. Hence order >=21+35+2+11+12=81.

Eight-block losing cores need >=3 exceptions by Section 1 and at least one imbalanced block. There are v>=23 shared points, I>=48, s_i<=7 and I<=floor((3v+28)/2). The three exceptional extras are at least 17-min(3,I-48) by starting with all s_i=6 (11+3+3) and subtracting at most one per block for extra shared points. Thus order >=v+42+17-min(3,floor((3v+28)/2)-48), which is >=81 for every v>=23 (v=23 gives 82; v=24,25 give 81; larger v gives >=82).

Ten-block cores have v>=25. At order <=78, E<=26-v, so v=25 or 26; I<=floor((3v+45)/2) equals at most 60 or 61 respectively. An exceptional would cost >=3 or >=2, exceeding the extra budget 1 or 0. All blocks are simple, and the ten-simple theorem applies. For b=11, v>=ceil((132-55)/3)=26, so order >=83. For b>=12, the earlier pair estimate v>=19 yields order >=81. The weak residual core cannot have b<7.

Thus every unrestricted loser in the specified construction has at least 79 elements. The counting includes private points and local edges and remains a lower bound if the full lattice contains additional peeled blocks or other points. Every established winning residual tree extends through such peeled blocks by the union-tree anchor theorem. This does not establish an attained minimum or improve the unrestricted upper construction. Next: b9 order79 three-exception configurations beyond the tight K4 structure, b10 one-exception cases, and shared-pair constructions (whose fiber compatibility needs separate treatment).

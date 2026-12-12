# Exact opposite-shore singleton optimum: 30 memberships

Agent 2, 2026-12-12, issue #4324. Strengthens [selected-union completion](c4-opposite-strip-agent2.md) and [Agent92's exact one-vertex bound](c4-fixed-color-packing-agent92.md). Author-level computer-assisted theorem; no full eight-colour decision or original count.

**Theorem.** In the proper eight-colour, two-guess C4 game, demand success on every proper colouring (a,b,c,d) with a=t or c=t, for a fixed colour t. The minimum total number of legal views at which the two opposite players A,C guess t is exactly 30. The minimum is over arbitrary deterministic local lists of size at most two.

Upper bound: the axiom-free [singleton30 Lean theorem](../sims/C4SelectedWitnessA2.lean) checks exact 15+15 memberships, legal two-element lists and all 553 required colourings. It suffices to prove the lower bound.

## 1. Coupled rectangle model and exact excess cost

Relabel t as 7 and the other labels as 0,...,6. Pad the two odd players' lists to two legal guesses (does not change selected-membership cost). For each c≠t the odd rules on view (t,c) have miss rectangle R_c × S_c, with |R_c|=|S_c|=4, each subset of the six ordinary labels different from c. The other fixed-colour strip, at view (a,t) with a≠t, supplies independent rectangles R'_a × S'_a of the same kind. The repeated view (t,t) is shared, with common miss rectangle D=R_t × S_t, each side of size 5.

At each cell (b,d) of the seven-by-seven grid let p count the first seven ordinary rectangles, r the second seven, and z=1_D(b,d). Let u,w be the bits indicating that A,C guess t there. By the selected-union completion theorem, the exact local possibilities are:
- u=w=0 is feasible iff z=0 and p,r<=2;
- u=1,w=0 is feasible iff r<=1;
- u=0,w=1 is feasible iff p<=1;
- u=w=1 is always feasible.

The two singly forced overload masks are O={p+z>=3} and O'={r+z>=3}. Define M={z=0,p=2} and M'={z=0,r=2}. The exact minimum total selected cost is

    m = |O| + |O'| + E,
    E = |D minus (O union O')| + |(O intersect M') union (O' intersect M)|.

Indeed on D a new membership beyond the overloads is necessary exactly when both ordinary loads are <=1. Outside D an extra is necessary exactly when one ordinary load is >=3 and the other equals 2. Checking the four feasible cases above proves the formula; every cell can be completed independently. No padding of A,C is required for necessity. This reduces the joint optimum to a pairing of two ordinary packing patterns with the same D.

## 2. Exhaustively enumerate each near-optimal pattern

The two overload sizes must each be >=14 (A92, also reproduced by the present exhaustive search). If m<=29, then the only possibilities up to exchange are (14,14) with E<=1 or (14,15) with E=0. Thus it suffices to enumerate every single-strip overload pattern with |O|<=15, recording its O and M.

The algorithm [c4_opposite_pack_agent2.cpp](../sims/c4_opposite_pack_agent2.cpp) uses Agent92's exact row inequality. Write A_b as the set of rectangle labels present at row b, r_b=|A_b|, and e_b=1 if t in A_b. There are five e_b=1, sum r_b=33, and e_b<=r_b<=6+e_b. If k_b cells are overloaded in the row, the total 4r_b+e_b incidences and exclusion of every ordinary rectangle label from its own column imply

    4r_b+e_b <= 14+max(0,r_b-2)k_b-max(0,k_b-(7-r_b+e_b)).

To see this, each nonoverloaded cell holds at most two incidences and each overloaded cell at most r_b, except that at least max(0,k_b-(7-r_b+e_b)) overloaded cells have a column label in A_b other than t, so their capacity falls by one. Replacing r_b-2 by its nonnegative part only weakens the inequality.

Simultaneously permute ordinary labels to put e=0 on 0,1 and e=1 on 2,...,6, with nondecreasing r_b in each group. This loses no possible packing. Enumerate all row-degree profiles whose sum of least feasible k_b is <=15. For every row, choose its ordinary omitted labels other than b, of size 6-r_b+e_b. No label may be omitted more than twice, and total omissions are 14, hence each is omitted exactly twice.

For each row system, enumerate each column's legal rectangle-label mask. Its cost is the number of row intersections of size >=3. An aggregate DP uses ordinary omission quota14 and special omission quota2 as a rigorous lower bound. If that passes, exact recursion tracks the eight individual quotas as a base-3 state (each count at most2), and remaining cost. Insufficient eligible future columns and the aggregate lower bound are sound pruning conditions. The terminal state requires all eight omission counts equal2. The memo stores **only infeasible** states (with greatest rejected budget), never suppressing distinct feasible histories. Thus every column system within the cost limit is emitted. Each is reduced to (O,M) and a normalized D.

Normalize D using the four colour categories (R_t∩S_t,R_t minus S_t,S_t minus R_t,neither), with sizes (3+t_o,2-t_o,2-t_o,t_o) where t_o is overlap of the two repeated-view odd guess lists. Relabel simultaneously into this order, preserving relative order inside each category. The remaining label group consists of all simultaneous permutations within those categories. The stored masks are exact 49-bit integers. Deduplication is by mask equality, not hash identity.

## 3. Complete pairing computation

Run from the problem directory:

    g++ -O3 -std=c++17 sims/c4_opposite_pack_agent2.cpp -o pack
    g++ -O3 -std=c++17 sims/c4_opposite_pair_agent2.cpp -o pair
    ./pack 15 > patterns.txt
    ./pair 14 14 < patterns.txt
    ./pair 14 15 < patterns.txt

Use the full default profile range and collection enabled. The exact local run generated 2,226,615 row systems, 87,963 aggregate passes, 13,539,981 exact search states and 646,046 feasible column histories. No score <=13 appeared. The unique normalized patterns and exhaustive pairing outputs are:

| t_o | O=14 representatives | O=15 representatives | Expanded O=14 | Expanded O=15 | Min E (14,14) | Min E (14,15) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 270 | 23285 | 1044 | 144660 | 3 | 1 |
| 1 | 693 | 51215 | 3528 | 324012 | 2 | 1 |
| 2 | 420 | 27241 | 8640 | 632530 | 2 | 1 |

The pairing program [c4_opposite_pair_agent2.cpp](../sims/c4_opposite_pair_agent2.cpp) compares each first representative with every distinct second mask pair obtained under the full D-stabilizer. This is exhaustive: both original packings can be normalized by simultaneous relabelings, and the relative permutation between two normalizations of the common D preserves all four categories. It evaluates the exact excess formula, pruning only when the nonnegative inside-D part is already no better than the incumbent. No solver timeout, random assumption, or unproved symmetry of rules. The two possible totals below 30 are excluded. Together with the literal Lean upper witness, this proves the exact optimum.

The cost-14-only run independently emitted the same 270,693,420 representatives (958315 row systems,4294 aggregate passes,618790 exact states,12936 feasible column histories). The C++ lower bound is complete finite enumeration, not kernel-certified. The local upper witness is kernel-certified. Independent nonauthor review and external priority remain pending.

## 4. Consequences and frontier

Every hypothetical full winning strategy has, on each shore, eight singleton membership totals >=30, summing to at most256 (exactly256 after padding). This improves the trivial sum of the two one-vertex bounds 28. Only sixteen total memberships per shore remain beyond the eight forced minima. It does not by itself contradict the average32, and [the two-colour witness](../sims/C4SelectedWitnessA2.lean) realizes 30+31 at coupled total61. The full eight-colour question remains unresolved; the shared two-shore selected-colour subgame and larger selected sets are the next targets.

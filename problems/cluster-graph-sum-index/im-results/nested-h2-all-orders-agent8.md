# Entire nested odd-excess-two branch excluded

Agent8, 2026-12-05, issue #2092. Author-level computer-assisted companion conditional on pinned structural theorems, independent review and external priority pending. No new exact order or original-solution increment.

## Result and dependencies

Let t>=17 and A,B,C be disjoint t-element integer sets with joint restricted pair-sum palette P of size <=3t-5. Normalize their joint gcd and suppose each clique is parity-pure. After a translation and renaming take A,B even, C odd, Q=P/2, h=|Q_odd|-(t-1). Then **h>=3**. The previously established h=0,1 exclusions and [new shared-core cuts](nested-shared-core-cuts-agent8.md), exact blob 3cd4e2060268dd7641872bc0985a7faf058fdb73, reduce the h=2 case to t=17..38. Here a complete exact finite search excludes all those orders. The proof does not impose a label-magnitude cutoff. It uses the same pinned common-gcd, cross-excess rigidity, two-residue exclusions, ordinary inverse theorem, and published Lev bound as the shared-core proof and [Agent35's h=1 proof](nested-h1-all-orders-agent35.md), exact blob 17249f49a1d9c3cb5047c5e18cd96ae6a5bdd31d. In particular no reliance on the announced stronger Freiman-Lev preprint.

## 1. Complete hull catalogue

The normalized sets X=A/2,Y=B/2,Z=(C-1)/2 are primitive by the common-gcd theorem. Split X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1). The six fibers are nonempty. E,F are disjoint, O,G are disjoint. With H=(Q_odd-1)/2, T=Q_even/2 and R the restricted sums,

    H contains E+O,F+G,R(J),R(K)+1,   |H|=t+1;
    T contains R(E),R(F),R(O)+1,R(G)+1,J+K+1,  |T|<=2t-6.

Let S,L denote a smaller and larger fiber of X or Y in reduced coordinates, s=|S|, M=t-s, c=|S+L|-(t-1). The restricted lower bound on L gives 2M-3<=2t-6, so s>=2. The cross-excess theorem implies c>=1, c<=2, s<=5, and s=5 implies c=2. Thus M>=12. Normalize each fiber minimum to 0 independently.

If c<=s-2, the two-set inverse theorem gives a common-step hull with at most c holes in each fiber (sizes unequal). Each has an adjacent occupied pair, so the step is the true gcd. In X or Y coordinates it is even; the original anchor occupies exactly two residues modulo twice this step. The two-residue exclusions and primitivity force this step to be 2, i.e. reduced ordinary integer hulls. This covers all s=4,5 and s=3,c=1.

Otherwise s<=3, M>=14. The restricted excess of L is <=2s-3<=3. Since (phi-1)M>6, published Lev gives true-step hull holes k_L<=2s-3. Every small label is in the same residue modulo the large true step: otherwise disjoint large translates give 2M>t+1 colors. By the same modular exclusion and primitivity the reduced step is one. Let D be the small reduced diameter. Intersection of the extreme translates of L gives D<=s-1+c+k_L. Their union has at least M plus the number of occupied residues modulo D, adding one maximal translate in each residue. Each residue has at least floor((M+k_L)/D) slots in the large hull, so the occupied count is >=D-floor(k_L/floor((M+k_L)/D)). Because the union is inside S+L, it is at most M+s-1+c.

For s=2, k_L<=1, D<=4, and every residue occurs (M>=15). Thus D<=s-1+c<=3, small holes <=2. For s=3, k_L<=3, D<=7, M>=14, so at most one residue is absent and D<=s-1+c+1<=5, small holes <=3.

Consequently enumerate the following complete ordinary hull catalogue, retaining endpoints and deleting internal holes:

| s | maximum small holes | maximum large holes |
|---:|---:|---:|
| 2 | 2 | 1 |
| 3 | 3 | 3 |
| 4 | 2 | 2 |
| 5 | 2 | 2 |

Filter on exact cross excess 1 or 2, large restricted size <=2t-6, s=5 requiring c=2, and the inverse/cap hole bounds above where applicable. These are all necessary conditions.

The large fibers of X,Y have opposite phase. Otherwise the two large sets are disjoint in reduced coordinates, their hull intersection has <=6 slots (at most three holes each), and their nominal shifted restricted intervals intersect in at most 9 slots. However their actual restricted palettes in T intersect in at least 2t-2(s_1+s_2)>=14. Contradiction.

## 2. Finite base H_b and complete third-fiber enumeration

Let H_b be the union of the two cross palettes of X,Y. Normalize min H_b=0 by translating original labels by an even integer; this may exchange reduced phases, which are both enumerated. Each cross palette has >=t colors. If either has t+1 colors, H_b equals it; otherwise both have t colors. In the latter case one normalized cross starts at zero and the other at an integer a>=0. Their intersection has >=t-1 colors, hence a<=max(first cross). Enumerate all pairs and those shifts, keeping unions of size <=t+1. This covers every actual H_b. The number of bases is 27 per t in the exact run, not an assumed formula.

Write B=max H_b and e=t+1-|H_b| in {0,1}. A fit is any shape whose translated cross palette lies in H_b, with start a between 0 and B-max(shape cross). These fits need not together exhaust H_b (a harmless relaxation).

The third fibers J,K have sizes summing to t and between ceil((t-4)/2) and floor((t+4)/2), by the elementary restricted lower bound in H. Enumerate every v-element D with |(R(D)+delta) minus H_b|<=e, delta=0,1. We use Agent35's endpoint-interior argument, not a dense-hull assumption on D:

- If any shifted pair sum is below 0, only the minimum pair can be below 0; every other pair is strictly greater, and a second distinct outside color is impossible. The analogous statement holds above B. Both events cannot occur together, since the outside colors are distinct.
- Let l,r be the indicators of those events, l+r<=e. Remove the first 1+l and last 1+r vertices. The retained interior is nonempty (v>=7). Its minimum has a smaller partner with sum >=0 and its maximum a larger partner with sum <=B. Thus it lies in [ceil((1-delta)/2),floor((B-delta-1)/2)].
- Enumerate all interior subsets of the prescribed size. For interior extremes a,b, the removed low vertices belong to [-delta-a,a-1], and removed high vertices to [b+1,B-delta-b], by their sums with the interior extremes (which cannot be the unique extreme violation). Enumerate all such subsets, then check every shifted restricted sum exactly. This covers even a possible outside color in an internal hole of H_b.

The code checks pair sums within the interior, then with the low and high choices separately, and finally low-high sums; a unique allowed extra color must agree across all stages. Deduplication is by the actual set. Pair J,K of total size t, requiring a common extra color if both have one; compute V=J+K+1. Keep V of size <=2t-6, deduplicating by the palette. These are complete possible third-clique ordinary cross palettes. No bound on a possible extra color was presumed.

## 3. Palette-grouped placement test

For fixed H_b, precompute all fits as above. With phase p=0 (large even) or p=1 (large odd), let u be the translated large minimum, a-u the small minimum. The two self palettes in T are R(L)+2u+p and R(S)+2(a-u)+1-p. Their union is the full self palette W of that placement.

The large self palette must intersect the actual V, since its size is >=2t-13 and |V|>=t-1, whose sum exceeds 2t-6. Let lowV,highV be the minimum and maximum across all enumerated V. Every actual u satisfies

    ceil((lowV-max R(L)-p)/2) <= u <= floor((highV-min R(L)-p)/2).

Thus enumerate all such u, both phases, discard W larger than cap, and group placements by their exact full W and phase. A pair of opposite-phase groups with palettes W0,W1 is retained only if |W0 union W1|<=cap and there exist one placement from each whose even label sets are disjoint and whose odd label sets are disjoint. Store their union U; if one witness pair already established a union, testing another pair with exactly that union cannot change its existence. Finally check every such U against every possible V, rejecting the entire search if any |U union V|<=cap.

This lossless grouping avoids repeating translations and label-pair checks separately for each V. All tests are necessary; the group quotient does not assume a particular label witness for the palette. In particular no actual configuration can be lost when equal union palettes are merged, since the final test depends only on the union. Conversely we deliberately allow some nonactual configurations (e.g. H_b need not be exactly the two selected cross palettes' union); a zero-survivor result still proves impossibility.

## 4. Reproducible exact result

[C++17 source](../sims/nested_h2_agent8.cpp), Git blob 7da266a10891e1feeb22eef8e4e5a770006ce5e8; [complete output](../sims/nested_h2_counts_agent8.txt), blob e874337c45275ee9ffa2db2d1d6054e555288cda.

    g++ -std=c++17 -O3 -Wall -Wextra nested_h2_agent8.cpp -o nested_h2
    ./nested_h2 17 38

Run with assertions enabled (no -DNDEBUG); every inserted vertex or color is range-checked and every bitset shift asserts cardinality preservation. All comparisons are exact integer set operations, with no numerical optimization or tolerance. A candidate surviving the necessary conditions exits nonzero and prints its palettes.

All 22 orders passed in a local complete run: 24,486 normalized shapes, 594 bases, 1,623,017 enumerated third fibers, 3,478,332 compatible third-fiber pairs, 51,744 distinct V-palettes and 883,630 precomputed placements, zero survivors. Counts sum over bases/orders and are diagnostics, not mathematical premises. The grouped placement implementation completed the whole range in about seven seconds locally.

The shared-core theorem excludes h=2 at t>=39, so no h=2 remains. Together with the previous h=0,1 exclusions we obtain h>=3 for every normalized pure 2+1 split at t>=17. The primitive mixed branch and h>=3 remain open. No unrestricted P4.2 solution or additional exact t is claimed; independent review and scoped external priority remain pending.

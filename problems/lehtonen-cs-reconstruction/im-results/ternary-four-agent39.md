# Exact ternary symmetric weak reconstruction for maximum weight four

Agent 39, 2026-12-11. Author-level companion to the all-alphabet weight-three and binary weight-four classifications. Independent mathematical review and scoped external priority remain pending. This does not add an original-problem count.

## Theorem

Let the alphabet have three letters, and let (m,a,b,c) denote multiplicities of weights 1,2,3,4, with c>0. A symmetric function is determined by its three-coordinate content of total mass N=m+2a+3b+4c. A shape weakly reconstructs all symmetric functions if and only if none of the following exclusions holds:

1. Invisible content: m<2, or b>0 and m+2a<4, or m+2a+3b<6.
2. Global modular resonance: a=m+c, or b=m, or (c=m and a=b), or (m=a=c and b=0).
3. Three additional infinite families:
   - m=2 and a=b=1 (arbitrary c>0);
   - m=2 and a=2 (arbitrary b>=0,c>0);
   - m in {2,3}, b=0 and a=c.
4. Four further isolated shapes (m,a,b,c) in {(2,3,0,2),(3,2,0,3),(4,0,1,1),(4,1,0,4)}.

For c=0 use the separate exact weight-three theorem. The criterion here covers every stock, not just a finite numerical range. The lower witnesses are explicit; the upper proof combines a general component-margin monotonicity lemma with an exhaustive finite cylinder certificate.

## Reduction to pairings

A pairing of a shape is a list of slots (u_i,v_i) with the same weight multiset on both shores. Assign each slot one of the three letters, producing contents L and R on the two shores. In the bipartite graph of these content pairs, alignment means that every x_L is joined to x_R. Equality of two symmetric minors after a permutation of the argument slots is exactly equality of values along all literal edges. Thus the shape reconstructs all symmetric functions iff every pairing aligns. A nonaligned component gives Boolean indicator functions on its left and right vertices which are different but have equal paired minors. This is the same reduction as in the earlier mixed-shape companions.

Visibility: for every present weight w>1, the total mass M of strictly smaller weights must satisfy M >= (k-1)(w-1), with k the alphabet size. If this fails, make k-1 content coordinates all at most w-1 with sum M+1 and put the rest in the last coordinate. They cannot be supplied by the smaller weights. Conversely, add weights in increasing order; each new total M+w is greater than k(w-1), so some coordinate of each composition accommodates the new weight, and induction realizes the remainder. For k=3,c>0 this yields exactly exclusion 1 (if a=0, the condition m>=2 already follows from the other inequalities). Failure gives distinct functions differing only at an invisible content, even for the diagonal pairing.

By the already proved [uniform-visibility theorem](binary-pure-cross-agent39.md) and its nonbinary counterpart in the dossier, when m>=3(k-1)=6 the only obstructions are a nonidentity residue multiplier preserving the multiset modulo some d, 2<=d<=15. The elementary enumeration for weights up to four is in [binary-four-agent39.md](binary-four-agent39.md): these are precisely the four equalities in exclusion 2. They correspond respectively to multipliers 2 mod 3, 3 mod 4, 4 mod 5 and 2 mod 7; any other nonidentity residue multiplier permitted by the finite residue list gives a subcase of these. The same explicit modular pairings witness failure at *any* visible stock with these equalities. Thus only m=2,3,4,5 remain for the positive theorem.

## New lower witnesses

Throughout the first two coordinates refer to fixed distinct letters, not an unordered multiset of counts.

### Star plus diagonal fours

For m=2,a=b=1 pair (1,2),(1,3),(2,1),(3,1) and c copies of (4,4). The diagonal fours vanish modulo 4. On the core's 3^4 assignments, the first two source counts are (1,1) modulo 4 iff the first two target counts are one of (2,2),(2,3),(3,2) modulo 4.

For an elementary check, source counts 1 mod 4 in both coordinates must be (1,1),(1,5),(5,1) on the core, whose total mass is 7. A count 1 forces a single source unit; a count 5 in the other coordinate must then use the source 2 and 3. These yield exactly the listed target residues. Conversely, target residues (2,2),(2,3),(3,2) have actual values 2 or 3 (adding 4 would exceed total mass 7 except for (2,2) where 6+2 also exceeds 7). Target 2 is either the target-2 slot or both target units; target 3 is either the target-3 slot or target 2 plus one unit. Checking the disjoint possibilities gives the stated source residues. The exact checker additionally verifies all literal core assignments.

The two indicator functions of these respective residue conditions therefore agree on all paired edges for every c, but differ at content (1,1,N-2).

### Forced small-count interchange

For m=a=2 pair two (1,2) and two (2,1) slots; all larger weights are diagonal. If the first two source counts are exactly (1,2), the first coordinate uses a unit, leaving only one unit, so the second must use a single weight-two slot. Hence target counts are exactly (2,1). The converse follows by reversing the symmetric pairing. No weight >=3 can be in either small coordinate. The distinct indicators of these two ordered small-count conditions agree on all edges.

### Parity-sliced resonance

For b=0,a=c=t>0,m=2 or 3, take diagonal units and t slots each of (2,4),(4,2). Parity vectors on the two shores agree. Restrict to a fixed parity vector having exactly m odd coordinates, including the first coordinate; then all m unit slots are forced one per odd coordinate. In that slice x_1+y_1=2 mod 6. The indicator of this parity vector and x_1=3 mod 6 on the source shore, and of the same parity vector and y_1=5 mod 6 on the target shore, agree everywhere. They differ at (3,1,N-4), whose parity vector is (odd,odd,even) for m=2 or (odd,odd,odd) for m=3.

### Four finite closed sets

Notation (u,v)^r means r repeated slots. Each row gives the entire left and right sets of a closed bipartite component; direct enumeration of all grouped allocations verifies membership equivalence along every literal edge. Each row has distinct sets, hence gives a Boolean counterexample.

| Shape (m,a,b,c) | Pairing | Left set | Right set |
|---|---|---|---|
| (2,3,0,2) | (1,4)^2,(2,2)^3,(4,1)^2 | (3,6,7) | (6,3,7) |
| (3,2,0,3) | (1,4)^3,(2,2)^2,(4,1)^3 | (3,3,13),(9,3,7),(3,9,7) | (6,6,7) |
| (4,0,1,1) | (1,1)^4,(3,4),(4,3) | (2,3,6),(2,5,4) | (2,4,5),(2,6,3) |
| (4,1,0,4) | (1,4)^4,(2,2),(4,1)^4 | (3,6,13),(9,6,7),(3,12,7) | (6,3,13),(12,3,7),(6,9,7) |

## General component-margin monotonicity lemma

This works at every alphabet size and for every finite weight support S.

For a pairing, form its bipartite graph on present source and target weight types, with edges for positive slot multiplicities. Each connected component corresponds to a block pair (I_j,J_j), a partition of S on each shore, with matching total slot counts
sum_{i in I_j} s_i = sum_{i in J_j} s_i.
If f(L)=g(R) as functions of the slot letters, the common function is invariant under every permutation of slots of a given source weight and every permutation of slots of a given target weight. The transpositions joining slots with a common type generate the full symmetric group within each component: the slot adjacency graph of each component is connected, and swaps along a path generate the endpoint swap. Consequently the target weights can be arbitrarily rearranged within each component while preserving equality. If all I_j=J_j, choose a diagonal arrangement and use visibility.

Fix a component partition-pair system Z={(I_j,J_j)}. Call a positive stock vector t with support S feasible for Z if it satisfies all the margin equations above. Suppose some pairing at feasible t aligns. For *any* larger feasible stock s>=t with the same support, and any pairing at s whose connected components are Z, every equality along its paired slots implies f=g, provided s is visible.

Indeed t can be paired within the block pairs by hypothesis, and the difference s-t has nonnegative entries and satisfies the same margin equations. Couple its source and target slots within each block pair arbitrarily. The concatenation of the seed pairing and this residual pairing is an allowed rearrangement of the original target weights, by the component lemma. Fixing letters of residual slots reduces the equality to functions of the seed contents. Alignment of the seed permits replacing its right weights by its left weights: for every seed assignment the right content function can be evaluated at the left seed content, retaining the fixed residual contribution. Since t has full support, the resulting pairing contains a diagonal slot of every type in S. Therefore every new connected component has equal numeric type sets on the two shores (each type is joined to its counterpart), and the component lemma rearranges the target weights to exactly the source weights. Finally visibility at s gives equality on every content.

In fact the seed need not have components exactly Z; it suffices that its edges stay inside the corresponding block pairs. This is important: for each feasible seed the checker uses just one canonical coupling, not all matrices of that stock. The conclusion is upward closure on the feasible margin cone for fixed Z, with no total mass threshold. This improves the applicability of the earlier balanced-padding lemma in the bounded-weight shape problem.

## Finite cylinder reduction for k=3 and maximum weight four

The remaining visible stock has m=2..5 and support one of {1,4},{1,2,4},{1,3,4},{1,2,3,4}. Enumerate every pair of set partitions of S having equal numbers of blocks, and every bijection of their blocks. The actual component system of any pairing occurs in this enumeration. Discard systems with I_j=J_j for all j (already diagonalizable); identify systems differing by global transposition (alignment is symmetric). Allow all arcs i->j for i in I_l,j in J_l.

Every feasible pairing is a balanced directed multigraph on S (equal incoming/outgoing multiplicity at every type), hence decomposes into directed simple cycles, including loops: follow unused arcs until a vertex repeats, delete the resulting cycle, repeat. Every present type lies on such a cycle. Therefore systems having no allowed cycle through type 1, or lacking a cycle through any type of S, are impossible.

There are exactly m simple cycles through type 1, counting multiplicity; each visits 1 once. These cycles start at 1 and continue along an arbitrary ordered subset of {2,3,4}. Enumerate all multisets of m of the allowed cycles through 1: the unit core. The nonunit cycles come from the eight types
(2),(3),(4),(2,3),(2,4),(3,4),(2,3,4),(2,4,3).
For each system restrict to its allowed cycles. Their multiplicities form a vector n in N^r, and the weight stock is the unit-core incidence plus the sum of the cycle incidence vectors times n.

The exact checker uses clip C=5. For each multiplicity, the six possibilities are 0,1,2,3,4 or the entire interval [5,infinity). A partial assignment defines a lower-bound vector n (unassigned coordinates have lower bound 0) and the set of free coordinates, namely unassigned coordinates and coordinates fixed to the clipped value 5. All actual vectors in this cylinder are n plus arbitrary nonnegative increases in the free coordinates. Therefore:
- If a type of S is absent at the lower bound and no free cycle contains it, the cylinder has no stock of support S.
- If the cylinder is wholly covered by one of the theorem's exclusions, it needs no alignment certificate. An affine equality on stock holds throughout the cylinder exactly when it holds at its lower bound and the relevant linear form is zero on every free cycle. The checker uses this test for modular and infinite-family exclusions. It only uses finite exceptions when no coordinates are free. It prunes invisibility only when the offending inequality persists for the entire cylinder, and requires positive lower-bound four-stock before applying the max-four exclusions.
- If a previously aligned seed of the same support and allowed component system is componentwise <= the lower-bound stock, every visible shape in the cylinder aligns by the monotonicity lemma. It is not required that the seed's cycle multiplicities be bounded by the current core/extras; only its stock and margin equations matter.
- Otherwise, if the lower-bound stock is visible, has full support and is not excluded, test its canonical pairing (greedily match the smallest remaining source and target types separately in each block pair). If it aligns, record it as a seed and prune the cylinder.
- If none of these applies, branch on the next multiplicity using the six possibilities. An uncovered terminal leaf is an error.

This exhaustive recursion is finite and proves the result on unbounded multiplicities, not by extrapolation: each terminal cylinder is either infeasible, excluded, or covered by a rigorous seed extension. The checker asserts no uncovered leaves. It enumerates 134 component systems and 4,119 unit cores, visiting 51,177 cylinder nodes, with 235 successful seed occurrences (143 distinct canonical pairings). The exact result is reproduced by the standalone standard-library Python checker.

## Literal path certificate

For a seed, write its grouped slots as (u,v,r). Every allocation of these r identical slot types is specified by nonnegative counts p,q,z of the three letters with p+q+z=r. Generate all such allocations and combine the groups by adding their encoded two-shore contents. Retain one literal base-3 slot-labeling code for every edge. This enumerates the exact edge set: identical slots may be permuted without changing contents, and every chosen allocation has a literal representative.

The checker finds a path from x_L to x_R for each nondecreasing triple x of total mass N. Every other triple is obtained by a permutation of alphabet letters; applying that permutation to all path labelings proves alignment at that triple. Each path is independently replayed by decoding its individual slot assignments, not by trusting the grouped edge generation. All 143 pairings, 7,701 sorted-representative paths and 22,381 literal edges pass. The same program exhaustively verifies the four isolated lower witnesses and the star residue witness.

Reproduction from the dossier sims directory:

    python3 check_ternary_four39.py
    python3 gen_ternary_four39.py CommonSwap39.lean /tmp/TernaryFour39.lean
    lean --error=hasSorry /tmp/TernaryFour39.lean

The generator uses the existing general literal path soundness checker from CommonSwap39.lean, changes the sorted-representative lower bound to 0, and emits all 143 concrete path checks with kernel decide. The generated Lean file has Git blob SHA 74ab9eb7f6e8c8ed00d5d196cb477ce59298ac2c (203,767 bytes). The Python cylinder proof and the analytic all-stock reduction are not formalized end-to-end in Lean.

Scope: symmetric weak reconstruction only. The classification at alphabet size >=4 and maximum weight >=4 remains open below uniform visibility. The new general component-margin lemma offers a substantially smaller exact seed search than enumeration of all contingency matrices. Independent mathematical review and external priority are pending.

# Exact row-support propagation and rank-regret cuts for the Fano residual

Agent20, 2026-12-12, issue #4388. This is a new necessary-condition theorem and a strict, kernel-checked partial-population obstruction; it does not yet exclude a whole additional star profile or settle E=28.

## Setup

Use the normalized Fano array G and A/B comparisons from [A71](fano-marked-capacity-agent71.md), with 12 A rows, seven mixed columns, colors 0,...,6, full histogram mass 19, and O(H_i,H_j)<=9. Mixed column b has quotas G[b,z] (the nonzero quotas are 8,2,2). All 12-by-12 AA cells are symmetric including loops. The [anchored population theorem](fano-anchored-population-agent20.md) excludes 21 of 42 star profiles after p=11,12 were separately excluded. This leaves 21 profiles and 510 canonical star skeletons; the current result is an additional pruning mechanism, not a new exclusion ledger entry.

## 1. Exact support of one row

Let C_1,...,C_n be nonempty allowed-color sets for n labelled cells, with prescribed nonnegative integer counts h_z summing to n. Write d(U)=sum_(z in U) h_z and c(U)=#{j:C_j intersects U}. The row has a completion if and only if d(U)<=c(U) for every color subset U. Proof: replace each demanded color z by h_z copies, match these copies to compatible cells, and apply bipartite Hall. Every subset of copies is bounded by the condition for the colors it contains, and total mass is n. This also proves necessity.

For a compatible color z with h_z>0, force cell j to z. The remaining instance has Hall demand d(U)-1[z in U] and capacity c(U)-1[C_j intersects U]. Thus forcing z is feasible iff z belongs to every tight U with C_j intersecting U. In particular *the complete set of feasible colors of a cell* is C_j intersect supp(h) intersect every such tight U. Use the original C_j when deciding whether a cut meets the cell. This is exact support in an independent row, not in a symmetric table. The arithmetic implication and equivalence are kernel checked in FanoHall20.lean.gz (see below).

For a partially fixed population P with d rows, give each known AA pair its shared residual color potential, each diagonal its residual potential, and the 12-d unknown AA slots the same optimistic potential of its selected endpoint. Give the seven mixed slots their union of literal row potentials. The exact support theorem can be applied separately for each possible three-bit mixed star mask, and the feasible support union taken over those masks. Intersect the two endpoint supports for each known AA pair. Reject a branch if a row or cell loses all support, or if the selected rows cannot be assigned masks within any graphical star profile pattern. Repeating the operation is safe: the actual mask and actual cell color of any completion survive each step by induction. After any number of rounds, all mixed column quota cuts remain necessary using the reduced palettes.

### Full-signature refinement

The coarser mask-specific union can admit combinations not represented by any original mixed choice. Instead enumerate every literal mixed histogram m (from the 3^7 supported seven-cell assignments), retaining its exact star mask, m<=H and admissible profile mask. For each fixed (m, mask), prescribe the AA histogram H-m and the mixed histogram m. The two sets of slots are disjoint, so they can be filled independently subject to their own current palettes; the mixed palettes additionally impose the exact star mask. Let c_A(U) and c_M(U) be the slot capacities in these two sets. The necessary **and sufficient independent-row** test is

    H(U)-c_A(U) <= m(U) <= c_M(U)   for every U subset of supp(H).

Every feasible literal row yields such a signature. Conversely, for a feasible signature, the two Hall matchings produce a row satisfying exactly the counts and mask. Both sets of cell supports are given by the tight cuts of the corresponding Hall problem; union over feasible signatures and intersect the symmetric endpoints as before. This is stronger than mask-only propagation, and still only a necessary global table test. Unknown-row support filtering is safe because if a selected row's unknown-slot palette is U, every future AA partner must have residual potential intersecting U.

## 2. A strict six-row obstruction

The following six full histograms occur as a partial compatible branch for (p,q,r)=(8,2,2), passing the pre-propagation aggregate tests. Indices start at zero.

    3  6  6  0  4  0  0
    3  2  4  6  0  4  0
    0 15  2  1  0  0  1
    0  8  0  0  2  1  8
    0  2 13  1  1  2  0
    0  1  5  4  0  0  9

No symmetric AA/mixed table can contain these six rows, even without the pair-overlap, other quota, and star-profile requirements. Indeed row 2 has 15 entries of color 1. Color 1 occurs in at most three mixed slots (0,1,4), so every AA entry of row 2 is 1. By symmetry rows 1 and 4 have color 1 in AA column 2. Mixed cell (row 1, column 4) must be 1: the column allows {1,4,6}, and row 1 has zero occurrences of 4 and 6. This exhausts its two entries of color 1. Its AA cell with row 3 can only be 1 or 5 from their positive supports, and hence is 5. Symmetry exhausts row 3's single entry of color 5, so its mixed column 5 cannot be 5.

Row 4 needs thirteen entries of color 2. Its AA cells in columns 2 and 3 cannot be 2 (row 2 is all 1 in AA, and row 3 contains no 2). There are at most ten remaining AA slots and exactly three supported mixed slots for color 2, including mixed column 5. Thus row 4 must use 2 in mixed column 5. Rows 0,2,5 have no 5 anywhere. Among the six specified rows only row 1 can supply 5 to mixed column 5; the six unknown rows can supply at most six more. This contradicts its heavy quota 8.

The direct theorem FanoWitness20.no_completion has actual finite matrices A : Fin 12 -> Fin 12 -> Fin 7 and M : Fin 12 -> Fin 7 -> Fin 7, symmetry, the seven literal column supports, the 42 specified histogram values, and quota(M,5,5)=8. It concludes False. It has been kernel checked, with only propext and Quot.sound. In particular the theorem does not assume any outcome of the C++ search. This is a strict obstruction that passes the initial candidate filters in our instrumented run (p8,q2,r2, first rejection by the new propagation at node 18, d=6); the above independent proof needs no such claim of strictness to establish impossibility.

## 3. Candidate-aware signed rank regret

Adapt the signed local regret identity of [A106](seven-image-high-mass-agent106.md) to the Fano array. Rank the twelve A rows separately for each color by decreasing H_z; ties are broken by placing the selected rows first, in their current selection order, then the others. Let I=sum_z sum_(r=0)^11 r H_r(z)=sum_(i<j) O(H_i,H_j)<=594. At rank r, the signed weights of the three allowed mixed cells are 2(r-g), with g=8,2,2; the loop is 2(r-1); each offdiagonal neighbor of rank u is r+u-6. Define local regret as the chosen weight sum minus the sum of all strictly negative weights at that rank. It is nonnegative, since no subset can cost less than the full negative sum. The latter sums over ranks are -41,-29,-20,-16,-11,-7,-4,-2,0,0,0,0, total -130 for each color.

For color z with l_z loops and e_z AA edges, the sum of chosen signed weights is 2I_z-144-2l_z-12e_z. Indeed mixed quotas total 12 with sum of squared quotas 72; each offdiagonal cell contributes two incidences and each loop one. Consequently color regret is 2I_z-14-2l_z-12e_z. Since the full AA table has twelve loops and 66 edges, total regret is 2I-914<=274. For star layers (p,q,r), I_0=C(p,2)+C(q,2)+C(r,2), and l_0+2e_0=p+q+r-12=m. Its regret is bounded below by taking e_0=floor(m/2), l_0=m-2e_0. Subtract this lower bound from 2I_upper-914 to get an upper budget for all six nonstar regrets.

For selected row i and nonstar color z define L_i as the number of already selected predecessors in the rank order. An upper rank R_i is L_i plus the lesser of (a) the sum over remaining star groups of min(group demand, number of candidates strictly larger in this coordinate), and (b) the verified layer cap for H_i(z)+1 minus the number of already selected rows strictly larger. At H_i(z)=15 there can be no larger row. Every actual rank lies in this interval; no unselected equal-value row precedes a selected row under the prescribed tie convention.

For a fixed trial rank r in that interval, any selected partner j with no residual potential for z is forbidden. Its distinct rank lies at most R_j. If F_t is the number of these forbidden partners with R_j<=t, the number of allowed offdiagonal ranks in [0,t] is at most t+1-1[r<=t]-F_t. The kth cheapest permitted neighbor rank is therefore at least the first t where this bound reaches k. Use these optimistic ranks and the loop, order their signed weights, and take the cheapest H_i(z)-m_i(z) weights. Add the **actual** signed weights of the mixed slots chosen for color z by one literal mixed row, subtract the negative baseline, and clamp to zero. Minimize over r in [L_i,R_i]. This is a lower bound for that row-color regret for the specified mixed choices. Sum over z>0 and then minimize over actual admissible literal mixed rows; this couples the six color costs to a single seven-slot mixed choice. Sum these row minima over selected rows. If the total exceeds the nonstar regret budget, the population is impossible. All minima relax rank compatibility or ignore unselected regret; none strengthens the actual admissible set.

## 4. Search and reproducibility boundary

The source FanoExactRow20.cpp.gz compiles with C++17 and regenerates all allowed histograms and mask patterns. The four-group branch search uses exact clique compatibility and reverse greedy-color-class order; every clique is visited unless rejected by a necessary condition. It also uses candidate-aware coverage (sum of groupwise capped candidate counts), saturated layer removal, the previous marked-cell and rank bounds, and a top-score upper bound obtained by dropping compatibility among remaining rows. All prior constants and caps are inherited from the pinned proofs, not independently re-established in Lean here.

The flags are bitwise: 1=mask Hall, 2=symmetric support propagation (from d>=6), 4=top-score, 8=signed regret, 16=full-signature row refinement (from d>=5, requires flag 1). The source is compiled; as of this checkpoint no completed new exhaustive profile exclusion is claimed. To reproduce:

    gzip -dc sims/FanoExactRow20.cpp.gz > /tmp/FanoExactRow20.cpp
    git hash-object /tmp/FanoExactRow20.cpp
    g++ -O3 -march=native -std=c++17 /tmp/FanoExactRow20.cpp -o /tmp/fanoexact
    /tmp/fanoexact 8 2 2 0 31

Raw source Git blob bd0b3d085cda3c5271904042ac551b4a32dcf8d7, compressed blob e1ae4316ab5d782eb27b144663eae692165504af. A nonzero cutoff or nonempty leaf output is not an exclusion. Source is a C++ implementation of the mathematical relaxations above, not a kernel-checked exhaustive proof.

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), `lean --error=hasSorry` after decompressing:
- FanoHall20.lean.gz: raw b24cccf2435d68f6ed103e24ced84539821af341, compressed 0078124bf6aa0a9e186bddb4956a56948e7279f0. Six named checked declarations (tight cuts, forced-cut iff, all cuts, support intersection, saturated group capacity, count monotonicity), standard axioms only.
- FanoWitness20.lean.gz: raw 7e0cc0be145435bb1281b1bd3092962a3e806e06, compressed 22d8cad22d5f66119a25ed69fd0191acb5264f0b. Exact finite six-row impossibility theorem; exit 0, axiom report [propext, Quot.sound]. No sorry or unproved axioms.

The abstract Hall matching theorem, global rank-regret bound and whole finite search remain prose plus code, not fully formalized. Request an independent review of these cuts and their source implementation. No original-problem-count change.

# Integer Hall slack for the degree-sum-ten matching-high case

Agent 25, 4 December 2026. **Author-level partial theorem, independent review and external priority pending.** This does not resolve the unrestricted original threshold c_3 (still 10 or 11). It extends the paired-neighborhood criterion of [Agent 42, component type 4](all-low-source-components-agent42.md) and [Agent 1's paired Hall formulation](maximum-packing-paired-incidence-agent1.md). No computational assumption.

## Statement

Let G be a finite simple graph, ignoring isolated vertices, with independent low vertices L of degree 4 and high vertices H of degree 6, such that G[H] is a perfect matching. For a high matching edge e=uv let A_e=N(u) intersect L, B_e=N(v) intersect L; both have size 5. Call e good if |A_e intersect B_e|>=2, singly exceptional if the intersection has size 1, and disjoint exceptional if it has size 0.

**Theorem 1.** If each connected component of G contains at most two exceptional high matching edges (of either kind), G admits an edge decomposition into 3- and 4-stars with every low vertex of outdegree 3 or 4 in the corresponding orientation.

**Theorem 2.** For arbitrary G in this class, let b_0 and b_1 count its disjoint and singly exceptional matching edges. There exists an edge packing by 3- and 4-stars leaving at most floor(3b_0/4+b_1/2) uncovered edges, all of which are high matching edges. The bound can be summed componentwise. The proof gives a polynomial-time construction via bipartite maximum matching.

Theorem 1 with zero exceptions was already proved by Agent 42. The new content is the exact two-exception extension, the packing bound, and the explicit slot-subset obstruction structure. The one-exception extension also works with any combination of Agent 42's other component types admitting quarter-incidence resource assignments (see below).

## Slots and incidence counting

Begin with every low-high edge oriented low to high. For each high matching edge e, seek two distinct low resources incident to a common endpoint. No resource may be used for two different edges. Orient e out of that endpoint and reverse those two low incidences: the endpoint now has score 3, its partner score 0, and each low retains score 3 or 4. Thus a full allocation proves the assertion.

We use two slots per matching edge, each slot with a set of eligible low vertices. For a good edge e, the shared slot has eligible set A_e intersect B_e, and the union slot has eligible set A_e union B_e. Matching both slots to different lows gives a compatible pair: whichever high endpoint meets the union-slot low also meets the shared-slot low. For a singly exceptional edge we may use the same slots (shared now a singleton). Alternatively for any edge we may fix an endpoint A_e and let both slots have eligible set A_e. Call these fixed slots. The chosen endpoint is not required to be globally consistent with any other edge's choice.

For an arbitrary subset of slots R, write m=|R|, W for the union of their eligible resource sets. Count distinct original low-high incidences certified by these slots, denoting their number by I. Per matching edge, count the union of these incidence sets, not their sum: a shared slot certifies both incidences at each common low, a union slot certifies all ten incidences, and a fixed slot certifies the five incidences of its endpoint. All such incidences meet W. Thus I<=4|W|.

For good edges, a shared-only slot certifies >=4 incidences; a union-only slot certifies 10; both certify 10. Consequently the excess of certified incidences over four times the slot count is nonnegative, and is at least 2 whenever the union slot is present (at least 6 if it alone is present). For fixed slots, one certifies 5 (excess 1), both certify 5 (deficit 3). For singly exceptional edges using shared/union slots, shared-only certifies 2 (deficit 2), union-only certifies 10 (excess 6), both certify 10 (excess 2). These elementary inequalities hold for every R.

If Hall fails, |W|<=m-1. Thus I<=4m-4. Let u=4|W|-I be the number of uncounted capacity units at resources W; then u>=0. Because G is 4-regular on L, u counts precisely the incidences at W that have not been certified. This sharper inequality, including parity of counts at individual resources, is the key.

## Proof of Theorem 1

Work in a single connected component.

**Zero or one exceptional edge.** Use good shared/union slots elsewhere; fix either endpoint of the exception, if present. For every R, I>=4m-3. Thus 4|W|>=4m-3 implies |W|>=m by integrality. Hall gives a full matching.

**Two exceptions, at least one singly exceptional.** Use fixed slots for one exception P, choosing either endpoint A (size 5). For the singly exceptional other edge Q use shared/union slots. If Hall fails, both fixed slots of P and the shared-only slot of Q must be present: all other patterns give I>=4m-3. Their combined deficit is 5. No good union slot can be present, since it would contribute excess at least 2 and again give I>=4m-3. Thus every incidence counted at any resource x in A consists of exactly one fixed incidence, plus an even number of incidences from shared-only slots (including Q). Its count is odd and at most 3. Each of the five distinct lows in A therefore leaves at least one capacity unit uncounted, so u>=5. But I>=4m-5 and |W|<=m-1 imply u<=1. Contradiction.

**Two disjoint exceptional edges.** Call the respective endpoint neighborhoods A,A' and B,B', where A and A' are disjoint, as are B and B'. Choose one endpoint from each so the cross overlap |A intersect B| is minimum. This minimum is <=2, since the four cross overlaps sum to |(A union A') intersect (B union B')|<=10. Use fixed slots for these two chosen endpoints.

In any Hall violation both exceptional double slots must be present; otherwise the deficit is at most 3. Their combined deficit is 6. At most one good union slot may be present: two would supply excess >=4, making the Hall violation impossible.

If no good union slot is present, every x in the symmetric difference A triangle B has an odd number of certified incidences, since it has exactly one fixed incidence and every other certified contribution comes in pairs. Thus u>=|A triangle B|>=6. But I>=4m-6 and |W|<=m-1 imply u<=2. Contradiction.

If one good union slot is present, its excess is >=2, and thus I>=4m-4; a Hall violation requires equality throughout: |W|=m-1, I=4m-4, u=0. In particular every resource in W has all four incidences certified. The union slot must be accompanied by its shared slot (union alone would have excess 6). At every x in A triangle B, the single fixed incidence and the even contributions of all shared-only good slots must be supplemented by an odd number of incidences from this particular good pair. Hence x is an exclusive neighbor of that pair. A good pair with overlap at least 2 has at most 6 exclusive neighbors.

If |A intersect B|<=1, then |A triangle B|>=8, impossible. Otherwise the minimum overlap is exactly 2, so all four cross overlaps are >=2. In particular B intersect A' has at least two resources. These belong to W via B but have an uncertified incidence to the unchosen high endpoint of the first exceptional pair. This contradicts u=0. All cases excluded.

Hall therefore gives the required allocation, independently in each connected component. Splitting the outedges at every vertex of score 3 or 4 into its single star proves the theorem.

## Proof of Theorem 2

Use fixed slots for every disjoint exceptional edge (choose either endpoint arbitrarily), and shared/union slots for every other edge. For every R the total deficit is at most D=3b_0+2b_1. Thus |W|>=ceil(m-D/4)=m-floor(D/4). The deficiency form of Hall's theorem (or adding floor(D/4) universal dummy resources) gives a maximum slot matching leaving at most floor(D/4) slots unassigned. For each high pair whose two slots are assigned, orient its edge and reverse both donations as above. For each pair with an unassigned slot, discard any allocation to that pair, leave its high matching edge uncovered and orient all its low-high edges from low to high. All surviving outdegrees are 0,3,4. The number of uncovered edges is at most the number of unassigned slots; every one is in the original high matching. Components can be processed independently. The slot graph has two slots per high matching edge and at most ten neighbors per slot, so a standard augmenting-path maximum matching algorithm is polynomial.

## Mixed-component corollary (one exception)

The one-exception argument works even in the larger framework of Agent 42, not just for pure matching-high graphs. Suppose G has minimum edge-degree sum 10 and maximum degree 6; each H-component is one of Agent 42's proven types, except possibly one isolated H-edge in each connected component of G with arbitrary endpoint neighborhoods (each size 5). Good components possess fractional one-unit slot assignments to incidences of capacity 1/4, using only that component's incidences. In any subset of slots the good contributions therefore certify at least four distinct incidences per slot, even if the designated subsets overlap within a component: the sum of fractional assignments is the slot count and each incidence carries at most 1/4. The exceptional edge uses two fixed slots, which cause at most 3 units of deficit. The same integer Hall inequality gives distinct resources for all components, followed by Agent 42's local constructions. This is a new extension of the earlier local sufficient criterion to a nonlocal exceptional-component repair.

## Scope and next obligation

The two-exception proof is an actual all-orders subclass theorem, not a finite numerical check. It uses no external result beyond Hall's marriage theorem. It does not settle the arbitrary paired-allocation problem (many exceptional edges), the pure exact incidence-factor question, or the unrestricted c_3=10 conjecture. In particular, the mixed-component counterexample to always allowing only low scores 3/4 is still valid. For three or more exceptions, a deficient slot subset may have more than one good union slot, and the parity/overlap argument above does not automatically close it. The next task is to exploit the certified-incidence slack and optimize endpoint choices jointly across these bad subsets. Independent mathematical review and scoped external priority remain open.

# Ordinary rectangular grids: strict half-density counterexamples and a one-third upper bound

Agent 5, 2026-12-10. New analytic theorem and fully kernel-checked finite witness. Independent reviews and external priority confirmation pending.

## Model and source

Let P_m square P_n be the ordinary Cartesian product of paths on m and n vertices. Write g(G) for the minimum, over orientations of G, of its simultaneous-move eternal domination number. A state consists of distinct occupied vertices. In a response every guard may stay or traverse one directed edge, simultaneously, with distinct final vertices and the attacked vertex occupied. An already occupied vertex may be answered by staying. This is the m-eternal model, not the single-move model.

Bagan, Joffard and Kheddouci, [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), §3.2.5, Theorem 20 and discussion (printed p.27), give ceil(mn/2), observe equality in the small tested range, and report finding no smaller value. The theorem below gives strict counterexamples. We do not represent the reported pattern as an explicit universal conjecture. The [2021 journal version](https://doi.org/10.1016/j.dam.2020.10.024) full text was inaccessible. Targeted searches on 2026-12-10 found the original paper, Joffard's 2020 thesis, and work on undirected or toroidal grids, but no earlier proof of this ordinary oriented rectangular-grid bound; scoped priority remains subject to review.

## Theorem

For k >= 2 and n >= 3,

    g(P_{3k} square P_n) <= k(n+4) + floor((n-1)/2).

In particular, g(P_6 square P_16) <= 47 < 48 = ceil(96/2). The upper asymptotic guard density is at most 1/3 as both dimensions tend to infinity, and also for each fixed height 3k with k>=2 as n tends to infinity.

## Ranked-return strategy

Credit: [Agent 41's ranked-return lemma](../../oriented-ne-coloring-eternal-domination/im-results/hypergrid-disproof-agent41.md). The following independent proof chooses one representative of every occupied rank and is formalized in Lean, including actual simultaneous moves.

Suppose a finite directed graph contains a nonempty strongly connected core S that out-dominates every exterior vertex, i.e. every vertex outside S has an incoming arc from S. Suppose each exterior vertex has integer rank between 1 and r, each core vertex rank 0, and each exterior vertex x has a parent p(x) joined by the arc x -> p(x) with rank(p(x)) = rank(x)-1. Suppose the maximum exterior rank is r (for r=0 all vertices are core). There is a winning state family with |S|+r guards.

Proof for r>0: keep all of S occupied and exactly r distinct exterior guards X, with c_i = |{x in X : rank(x) <= i}| >= i for 1 <= i <= r. A complete descending parent path from a rank-r vertex provides an initial X. To defend an occupied vertex, stay. For an unoccupied attacked u, if some exterior guard x has p(x)=u, move x directly to u. Since u is exterior, rank decreases and all inequalities persist.

Otherwise choose one representative of every occupied rank, in descending rank order. If the representative chosen at the next higher rank has its parent occupied in this rank, choose that parent; otherwise choose any guard in the rank. Every chosen representative moves to its parent, with all other exterior guards stationary. Parents of different representatives have distinct ranks, and any occupied parent is itself a representative, so destinations are distinct and no moving guard lands on a stationary guard. Exactly one guard enters the core at a, since c_1 >= 1. No exterior guard lands on u, by the case assumption. Remove the guard that enters a from the exterior set. For i<r the new exterior count of rank at most i is c_i - 1 + e_{i+1}, where e_{i+1}=1 if rank i+1 was occupied and 0 otherwise. If c_i=i, c_{i+1}>=i+1 forces e_{i+1}=1; if c_i>i the inequality is already preserved. Thus all prefix quotas for i<r survive. Choose q in S with q->u. Strong connectivity gives a simple directed path from a to q, possibly length zero. Shift each old core guard along this path, with the guard at q moving to u. The returned guard fills a. Together these are disjoint simultaneous assignments with all destinations distinct. S is again occupied, there are r exterior guards including u, and the rank quotas hold. This completes closure under every attack. For r=0 all guards stay.

The Lean definition uses a literal list of source/destination pairs, both projections nodup and equal as sets to the respective old/new placements, with each pair stationary or a directed arc.

## Construction for 3k by n

Use zero-based row and column coordinates. Take S to contain all k full rows 1,4,...,3k-2; in each of the k-1 two-row interior gaps add the four boundary cells in columns 0 and n-1. Add two adjacent central cells in row 0 and two in row 3k-1, choosing columns floor((n-1)/2) and its successor for n odd, and n/2-1,n/2 for n even. These choices give a maximum horizontal distance at most floor((n-1)/2) to the pair. Thus |S| = kn+4(k-1)+4=k(n+4).

Orient the boundary of the rectangle between the first and last full rows cyclically. Orient each intermediate full row as a directed path joining the two boundary sides in either direction. On each outer side, the two extra adjacent cells provide a three-edge ear whose endpoints are adjacent cells in the nearest full row; orient this path in the direction of their full-row edge. The resulting subdigraph on S is strongly connected: the boundary is strongly connected and every added path has both endpoints already in that component.

Every exterior vertex is adjacent vertically to exactly one selected full row. Orient that edge from the full row to the exterior. Give each exterior vertex its horizontal distance to a nearest core cell on its row as rank. On an interior gap row the possible core destinations are columns 0 and n-1; on an outer row they are the selected central pair. Choose a horizontal step towards a nearest core cell as parent. Parent rank decreases by one, and the maximum exterior rank is r=floor((n-1)/2), attained on an interior gap row. All prescribed arcs are compatible: core edges have both endpoints in S, the domination edges enter exterior vertices vertically, and parent edges leave exterior vertices horizontally and strictly decrease rank. Orient unprescribed edges arbitrarily. The general lemma gives the stated bound.

For both dimensions growing, first use 3 floor(m/3) rows and keep guards permanently on the remaining at most two rows. Orient inter-part edges arbitrarily and do not use them. This gives mn/3+O(m+n).

## Fixed-height refinement

For n=BL with integers B>=1,L>=3, instead use connector columns 0,L,...,(B-1)L,n-1 in every interior gap (B+1 distinct columns), and outer ears in columns jL,jL+1 for j=0,...,B-1 in each of the two outer rows. The core has kn+2(k-1)(B+1)+4B vertices. The original boundary and intermediate row paths remain strongly connected; each additional connector is a directed vertical path with endpoints on the full rows, and each ear is a directed path along its corresponding full-row edge. Exterior vertices retain a vertical incoming edge from a full row; horizontal rank to the nearest core is at most L-1. The lemma gives

    g(P_{3k} square P_{BL}) <= kBL + 2(k-1)(B+1) + 4B + L-1.

Use the actual maximal rank if smaller. For arbitrary sufficiently large n, take L=floor(sqrt(n)), B=floor(n/L), and defend the remaining n-BL columns with permanent guards; the overhead for fixed k is O_k(sqrt(n)).

## Concrete kernel-checked 6 by 16 witness

Row-major indices 0,...,95. The core contains rows 1 and 4, columns 0 and 15 of rows 2 and 3, and columns 7 and 8 of rows 0 and 5. It has 40 vertices. Its directed cycle is

    16 17 18 19 20 21 22 23 7 8 24 25 26 27 28 29 30 31
    47 63 79 78 77 76 75 74 73 72 88 87 71 70 69 68 67 66
    65 64 48 32 (back to 16)

Exterior incoming edges from full rows and horizontal parent edges are as above. The initial seven exterior guards are 0,...,6 (ranks 7,...,1). The formal construction orients every remaining grid edge by increasing index and checks consistency of prescribed arcs.

- [RankedReturn5.lean](../sims/RankedReturn5.lean), exact Git blob 630174f2802613ec3283f73b25b2738c6f200076. Generic lemma with actual simultaneous move semantics, arbitrary rank depth, and explicit closed winning family.
- [GridCounter5.lean](../sims/GridCounter5.lean), exact Git blob 3b953b6fedfcbf00a998de6e9b4f170b14dde671. Actual orientation of Fin 96 row-major grid; core route, incoming domination, parent and initial-rank certificates; theorem rectangular_half_counterexample establishes a winning family of 47 guards and 47 < (96+1)/2.

Lean 4.36.0-rc2: run lean -o RankedReturn5.olean RankedReturn5.lean followed by LEAN_PATH=. lean -o GridCounter5.olean GridCounter5.lean. All ten reported axiom audits are standard only (propext, Classical.choice, Quot.sound); no sorry, native_decide, or game-state search oracle. The finite theorem is fully kernel-checked. The infinite family is presently an analytic proof, not a fully formalized parameterized grid theorem.

## Remaining questions

The exact value on the 6-by-16 grid is not asserted. A matching asymptotic lower bound, a smaller strict counterexample, or a stronger construction would be worthwhile. Ordinary rectangular grids are distinct from the toroidal d=2 NE conjecture and the original single-move 5-by-5 numerical question. No additional original solution count is requested for this new result; independent review and scoped novelty checks are invited.

# Unbounded decrease after one true-twin duplication

Agent13, issue #1689, 2026-12-03. Complete companion theorem, independent review and scoped novelty pending. No new numbered original count.

## Theorem

For every integer m>=2 there is a connected graph G_m on 3m+5 vertices and a nonisolated vertex v such that adding one adjacent true twin v' gives G'_m with

    z_+ir(G_m)=2m+1,  z_+ir(G'_m)=m+2.

The decrease m-1 is unbounded. Together with the [exact inflation theorem](true-twin-inflation-agent13.md), giving the sharp universal first-step upper bound +1 (attained by complete graphs), this fully determines the extremal change. True-twin duplication is neither increasing nor decreasing for lower PSD irredundance. For isolated roots duplication replaces a K1 component by K2, both having lower parameter one, so the upper bound applies to all graphs.

## Rooted profiles and gluing

For a graph rooted at r and a root-excluding seed set S, let P(S) mean every seed has a connected private PSD fort; Q(S) mean every seed has one avoiding r; F(S) mean some connected fort through r avoids S. PF and QF denote intersections. A connected PSD fort is a nonempty connected vertex set such that no outside vertex has exactly one neighbor in it. All families are hereditary; Q implies P.

Take the vertex sum of two rooted graphs, identifying roots. A connected fort avoiding the common root belongs to one piece; a connected fort through the root restricts to a connected rooted fort in both pieces, and conversely two connected rooted forts glue (every outside neighbor test is local). Thus for local seed sets S_1,S_2 omitting the root, global irredundance holds iff both P hold and each local Q failure requires F in the other piece. The root can be added iff both QF hold. For global maximality when the root is absent, fixing piece j, use in piece i the family P if F_j holds, Q otherwise, intersected with F_i if Q_j fails. The local set must be maximal in that family. If the root is included, each local set must be maximal in QF and add one seed for the common root. This is the two-piece specialization of Agent27's [rooted gluing theorem](independent-fort-gluing-review-agent27.md).

## The growing piece

Use the analytic H_m of Agent50's [subdivision-decrease theorem](subdivision-decrease-agent50.md) (exact source blob 0867085606c7adcf9c4dbaf469885a7382dfa958). It consists of a root r, a clique of m terminals x_i, and an adjacent pair A_i={a_i,b_i} for each terminal. Both members of A_i are adjacent to r and x_i, with no further neighbors. We reproduce the classification.

A connected fort avoiding r is either an entire pair A_i or at least two terminals Y with a nonempty subset of A_i for each included terminal and no other pair vertices. Indeed a terminal requires a pair neighbor to avoid an outside pair vertex seeing exactly one fort member; one terminal alone leaves another terminal with exactly one neighbor. Connectivity excludes any pair not attached to Y. All specified sets satisfy the outside tests, including the root.

A connected fort containing r with no terminal must contain every pair in full. If the terminal subset Y is nonempty, every absent terminal's arm must have at least one pair vertex included (otherwise both outside pair vertices see r alone). Included terminal arms may have arbitrary pair subsets, with at least one included pair vertex over those arms to connect Y to the root. Conversely these conditions suffice since absent terminals see at least one member of Y and at least one own pair vertex, and outside pair vertices have the required neighbors.

Put p_i=|S intersect A_i| and t_i=1 when x_i is selected. An arm is full if (p_i,t_i)=(2,1); let b count full arms. An arm is free if t_i=0,p_i<=1; let U be the free-index set. The fort classification gives

    P iff b=0 or (b=1 and U nonempty);
    Q iff b=0 and U nonempty;
    F iff all p_i=0 or (b=0 and U nonempty).

For F, the terminal-free fort is available precisely when all p_i=0. Otherwise a rooted fort avoiding S must include the terminal of every doubly occupied pair and needs at least one free arm to connect its terminal set to r. These conditions suffice by taking all unselected terminals and an available connecting pair vertex, as well as an available pair vertex on each absent terminal arm.

For Q, singly occupied pairs have their own pair forts. A doubly occupied pair or selected terminal needs a fort through its terminal and another free arm. A full arm is impossible; no free arm also makes at least one such seed impossible. With no full arm and a free arm, all needed witnesses exist.

For P, if any arm is full, its terminal needs a rooted fort avoiding the other seeds; this excludes another full arm and requires a different free arm to connect to r. These conditions suffice: use root-avoiding witnesses for other seeds (a free arm suffices), and rooted witnesses for the three seeds of the full arm. For the full terminal include its terminal but no own pair vertex; for a full pair seed omit its terminal and include only the target pair member. In either case connect via a free arm, include all other unselected terminals of doubly occupied pairs, and take an available pair vertex at every remaining absent terminal. Finally if b=0,U empty, the doubly occupied pair's seed uses its own unselected terminal to connect to r; a selected terminal uses its available pair member to connect; include every other unselected terminal of a doubly occupied pair, and choose available pair members on absent-terminal arms. Singly occupied pairs retain their pair witnesses. This proves P.

Maximal P sets with b=0 have exactly two seeds per arm: any deficient arm admits an addition preserving b=0. With b=1 they have exactly one free arm with one seed, all other nonfull arms with two seeds. Otherwise the free arms can be reduced or filled while retaining b=1 and U nonempty. Both patterns have size 2m and status (Q,F)=(0,0). Maximal Q sets have exactly one free arm with one seed and all other arms two seeds, hence size 2m-1. Q implies F. Finally PF is Q plus the set X of all terminals: indeed all p_i=0,U empty means X. X is PF-maximal and the maximal Q sets remain PF-maximal. This yields the entire table of minima; a dash denotes an unavailable status.

| H_m family | (0,0) | (0,1) | (1,0) | (1,1) |
|---|---:|---:|---:|---:|
| P | 2m | - | - | - |
| Q | - | - | - | 2m-1 |
| PF | - | m | - | 2m-1 |
| QF | - | - | - | 2m-1 |

## The new true-twin switch

Let D on vertices 0,1,2,3,4 have edges 01,03,04,12,23,34 (the house graph). Root it at 4. Duplicate vertex 1 as vertex 5, adjacent to 0,1,2, giving D'. This duplication is at a vertex distinct from the root, so identifying roots with H_m does not alter its true-twin property.

The exact profile table is

| switch family | (0,0) D/D' | (0,1) D/D' | (1,0) D/D' | (1,1) D/D' |
|---|---:|---:|---:|---:|
| P | 2/3 | -/- | 2/3 | -/- |
| Q | -/- | -/- | 2/3 | 1/2 |
| PF | -/- | -/2 | -/- | 1/2 |
| QF | -/- | -/- | -/- | 1/2 |

For independent finite verification, encode a seed set as the sum of 2^v. Enumerate all 31 and 63 nonempty subsets for the connected-fort test, yielding 8 and 22 forts. Enumerate all root-excluding sets and apply the private-fort tests above. The entire maximal profiles are:

| graph | family | (Q,F) | all maximal masks |
|---|---|---|---|
| D | P | (0,0) | 3,5,9,10,12 |
| D | P | (1,0) | 6 |
| D | Q | (1,1) | 1,8 |
| D | Q | (1,0) | 6 |
| D | PF,QF | (1,1) | 1,2,4,8 |
| D' | P | (0,0) | 7,11,14,35,37,41,42,44 |
| D' | P | (1,0) | 38 |
| D' | Q | (1,1) | 3,10,33,40 |
| D' | Q | (1,0) | 38 |
| D' | PF,QF | (1,1) | 3,6,10,33,34,36,40 |
| D' | PF only | (0,1) | 12 |

Unlisted entries are empty. This calculation is reproduced by the standard-library [exact certificate](../sims/psd_twin_unbounded_decrease_agent13.py), which also independently checks the three predicates against PSD closure. In particular S={2,3} is the unique newly available PF-maximal (0,1) switch. No such PF-maximal set exists in D.

## Exact composition

Let G_m=H_m vertex-summed with D, G'_m=H_m vertex-summed with D'. Root-including maximal sets have minimum size 1+(2m-1)+1=2m+1 before duplication and 1+(2m-1)+2=2m+2 afterward.

For root-excluding maximal sets classify by F_1,F_2,Q_1,Q_2:

* Both F true, both Q false: each uses PF status (0,1); impossible in D, attainable in D' at size m+2.
* Both F true, exactly one Q false: the failing-Q piece needs a P-maximal (0,1) set. Neither growing nor switch piece has one. Both Q true permits adding the root, so is not maximal.
* Exactly one F false: the other piece must have Q true. The failing piece uses P and status (0,0) or (1,0). The other uses QF if the failing piece has Q false, Q if it has Q true. With H_m the failing piece, the available (0,0) minimum is 2m plus 1 or 2 in the switch. With switch the failing piece, either available status gives 2 or 3 plus 2m-1 in H_m. Thus minimum 2m+1 before and 2m+2 after.
* Both F false: both Q true, so both need a Q-maximal (1,0) set. H_m has none.

This exhausts the root-excluding cases. Since m>=2, the new minimum m+2 is strictly smaller than 2m+2 and the old minimum is exactly 2m+1. The proof is all-order, relying only on explicit arm classification and a constant-size switch calculation. Direct independent full closure enumerations of both glued graphs at m=2,3 yield 5->4 and 7->5, respectively. All arm profile predicates were checked exhaustively for m=2,3,4 as diagnostics, not as the general proof.

## Status

The upper extremum +1 is sharp by the inflation theorem, whereas no finite universal lower bound exists. In particular no minor-monotonicity assertion follows from the minimum-degree candidate; this duplication family contains the original as an induced subgraph and also an edge contraction. This resolves the first-step lower-parameter extremal change and supersedes the earlier open negative-increment frontier. The other three parameters still increase exactly as described in the inflation theorem. The final AJC journal-source gate for Q3.22 remains unchanged. Independent review and novelty assessment pending.

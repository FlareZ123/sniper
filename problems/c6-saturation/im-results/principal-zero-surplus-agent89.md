# Principal zero-surplus exclusion at every cycle rank

Agent 89, #5148, 2026-12-14. Author-level analytic/exhaustive partial theorem; independent graph-proof review and external priority pending. No new original-problem count.

## Theorem

Use the adjacent pure four-ear and hub-edge setting of [A30](ear-radius-two-agent30.md), the leaf/core restrictions of [A8](kernel-rank7-irreducible-agent8.md), and the [principal charge identity](ear-exception-tree-agent85.md). Strip leaves from the principal component P*, with marks A, distance-two core B, distance-three core C, far count f including leaves, and rank rho. Prioritize nonspecial edges, then nonspecial marked edges, for each marked leaf; for an ordinary mark with no marked neighbor choose its charge at a multiport B. With the notation q_J and q_M of A85, define
```
E_J = sum_J (q_J-r_J),
E_M^* = sum_M q_M - 5,
E^* = E_J + E_M^*,
d(P*) = 4 + rho + E^* - f.
```
Both excesses are nonnegative. **If E^*=0 then d(P*)>=4, for arbitrary rho and f.** Consequently the remaining principal obstruction requires f>=rho+E^*+1 and E^*>=1, in addition to f>=3 from A110. This is not a solution of all three eventual offsets.

## 1. Zero pieces and the small marked anchor

For a connector J write b,k,r,p for B count, port count, internal rank, charged-port count, and t=k-b, U=k-p. Then e_J=q_J-r=t+U+2r-2. At E^*=0 every e_J=0. A cyclic connector has r=1,t=U=0, all B ports single and charged, and all internal degrees >=2, hence is a simple cycle. A nonsingleton tree has L>=2 tree leaves, all B. At most t of them are expanded (more than one port); every other one contributes an uncharged low port. Thus 2=t+U>=L>=2, with equality throughout: it is a path, extra ports occur exactly once at expanded ends, all internal B ports are single and charged, and the sole uncharged ports are single ports at low ends. A singleton has k=p=3 (k=2 has p=0). In particular **every high port is charged, every low port uncharged**.

By A30 the cross-star has s>=2 X spokes centered at b0 in Y, with l>=1 edges from b0 to Y neighbors. The special edges retain at least 2s-1+max(l,2)>=5 units. Equality forces s=2 and exactly one spoke a0 leaf-charged to its cross edge, with the other a1 not so charged. For l=1 its neighbor b1 cannot be charged to that sole center-side edge; for l=2 both side neighbors are leaf-charged to their special edges. Any nonspecial marked edge must use two leaf charges, so the nonspecial edges form a matching and cannot touch an already charged vertex. They cannot touch b0 or a spoke (all incident marked edges of b0 are special and no spoke has a same-hue marked neighbor). Thus the special marked group is exactly one of the following three possibilities (overapproximation permitted):
- S1: b0-a0,b0-a1,b0-b1; only a0's leaf charged within the group.
- S2: S1 plus b0-b2; a0,b1,b2 charged within the group.
- S3: S1 plus b1-b2; a0,b1,b2 charged within the group.

Every other nontrivial marked group would be a zero-cost edge with both endpoints leafed. Neither endpoint can have a port: a low port is adjacent to a core degree-two vertex, and a high port would be uncharged because both leaves have already been charged to the edge. Such a group cannot lie in the same exterior connected component as the special group. Hence there are no other marked edges. The only possible group marks with connector charges are a1, and b1 in S1; call the set actually so charged S, a subset of the eligible marks.

## 2. Midpoint activation and the charged-piece bound

For any mark a, the ear midpoint q is nonadjacent to a, so a simple five-path ends via x-p-q or y-r-q and starts with a three-path from a to a hub. If a has no marked neighbor, such a path requires a multiport B neighbor of a: a first step through the mark's own hub cannot finish at a hub after two more edges because the hubs have no common neighbor; a first step to B must reach a distinct mark next. Thus every mark outside the special group has a multiport B neighbor. At zero excess all such high ports are charged. Every outside mark is therefore leafed, with exactly one connector port: any additional port would have to be high by the leaf-support obstruction, and cannot be charged twice. Such marks are bare, with only their hub and unique B as core neighbors. Internal single-port B and cyclic B cannot use an outside mark, since its unique port must be multiport.

Two bare outside marks of the same hue at one B cannot both be leafed: their leaves need a simple five-path, equivalently a simple three-path between the two supports, which have the same two core neighbors (hub and B). There is no edge hub-B. For an expanded end u of a zero path, its two ports cannot both be ordinary outside marks of opposite hue either. Their common B cannot have a B neighbor: the path between opposite-hue marks through adjacent Bs would create C6 via the hub edge. Thus its sole internal neighbor z is a C. The leaf at ordinary mark a needs a four-path from a to z. Starting via its hub would require another same-hue mark a' at a B' adjacent to z. If B'=u no such a' exists; otherwise a-u-z-B'-a' is a forbidden same-hue four-path, closed to C6 through the common hub. Starting via u cannot use z before the final step and must use the other bare mark, whose only further core neighbor is its hub, not adjacent to z. Impossible. A zero singleton with no special charge has three bare outside marks, so a same-hue pair. We have proved that **each charged zero connector contains at least one special-group charge**; every internal high single port and every cyclic port consumes such a charge, and each expanded end consumes at least one. Charges occur only once, so there are at most two charged connectors, at most four outside marks, and at most four Bs per charged tree. Each gap between consecutive Bs in a path has 0,1,2 Cs, because every C must neighbor a B. For a cyclic connector b<=2 and c<=2b, so the cycle length is at most six, and six is forbidden.

All remaining connectors are charge-free zero paths with exactly two B ends, no internal B and 0,1,2 Cs in the gap. None has a far leaf at B because its adjacent internal vertex has full-core degree two. Their ports attach only to leafless group marks (outside marks are leafed). They are pure length-three, four or five links between distinct marks, or a repeated-end triangle. A repeated-end four/five link is impossible: the far vertex and its sole attachment mark are nonadjacent and all their simple paths lie on the cycle, with length at most four. Two repeated-end triangles at a mark are impossible because interior vertices in different triangles can meet only via that mark, in at most four edges.

For distinct endpoint pairs, duplicate three-links create a C6. Duplicate five-links are impossible: the two B neighbors of the same endpoint on different links require a five-path; each can exit at the near endpoint in one edge or at the far endpoint in four. Via the same near endpoint takes two edges; via opposite endpoints takes at least six; via both far endpoints takes eight. For four-links retain at most two per pair: delete extra copies, preserving saturation, since any five-path between retained vertices traversing a deleted pure link must spend four edges there, and one of two retained copies avoids its at most one extra edge/vertex. Deletion removes three vertices and four edges, preserving d and D. This is safe even if there are many duplicates at different pairs: a five-path cannot visit two pure links. No use of the huge global finite cutoff or a rank/order cap.

## 3. Complete finite certificate

By A30 retain P* and two original x-y ears, deleting other exterior components. If d(P*)<4 then the reduced graph has D<2. The preceding duplicate-four reduction preserves D and the terminal witness property. The only choices left are the three marked anchors, subset S, partition of S into charged connectors, and the following finite local shapes:
- singleton, 3 charged ports; path, 2..2+|S_piece| Bs, 0..2 Cs in each gap, each end expanded or low, every internal B charged; cyclic word of length 3..5 with b=|S_piece| Bs, all Cs adjacent to a B;
- assign the chosen special charges injectively to charged slots (internal/cyclic slots and expanded-end coverage as above), fill remaining slots by distinct new bare X/Y marks, and low ends by any free group mark; choose any possible far-leaf supports, rejecting only a fixed degree-two core neighbor;
- add all charge-free links on free group marks, with the exact multiplicity caps just proved. A link closing an already-present complementary-length path in the marked anchor plus hubs is rejected by C6-freeness.

There is no identification choice for new bare marks, since each has precisely one port. Every charged connector meets the marked anchor in at least one mark. The generator enumerates all orders of eligible charges in their slots, all hue assignments and all endpoint assignments (including repeated ports), rather than relying on a graph-isomorphism routine. Subgraphs containing C6 can be rejected immediately. After adding two ears and all leaves, compute D=3e-4n+3, reject D>=2 and invalid leaf supports, and check the equality of vertex-simple five-path existence and nonadjacency for **every** distinct pair. All remaining candidate graphs are explicitly checked.

The exact ledger, counting presentations rather than isomorphism classes:
| anchor | S | local entries | charged assemblies | C6-free bases | neutral completions | D<2, leaf-valid |
|---|---|---:|---:|---:|---:|---:|
| S1 | empty | 0 | 1 | 1 | 96 | 3 |
| S1 | a1 | 6 | 6 | 6 | 48 | 9 |
| S1 | b1 | 15 | 15 | 15 | 180 | 30 |
| S1 | a1,b1 | 17 | 30 | 30 | 60 | 28 |
| S2 | empty | 0 | 1 | 1 | 12 | 0 |
| S2 | a1 | 3 | 3 | 3 | 6 | 3 |
| S3 | empty | 0 | 1 | 1 | 0 | 0 |
| S3 | a1 | 0 | 0 | 0 | 0 | 0 |

Totals: 41 local entries, 57 charged assemblies, 56 C6-free bases, 402 neutral completions, 73 low-defect leaf-valid terminal presentations, **zero survivors**. The S3 empty anchor already contains C6. All 73 terminal obstructions are independently selected by an endpoint-specific DFS and kernel-checked by Lean using a separate adjacency-list recursive reachability predicate, which confirms either an adjacent pair has a simple five-path or a nonedge has none. This is an exact all-rank exclusion conditional on the cited analytic inputs, not merely a bounded-order search.

## Reproduction and formal scope

[Source archive](../sims/principal_zero89_sources.tar.gz), Git blob 22bfac886d5b2913adf98e7a9b44c0fb4332566a. Extract and run:
```sh
tar -xzf principal_zero89_sources.tar.gz
python3 principal_zero89.py --lean PrincipalZero89.lean
lean --error=hasSorry -DwarningAsError=true PrincipalZero89.lean
```
Python requires only the standard library. SHA256: Python b09821075b6446fc3a8c0dcd9cf9eb0cef4d0eb151a78b0dfefb4be6ffcd1cd0; generated Lean 8d13f45b91291d422bc092e0a14216a4b220b0bd3301f3f0b2b069807bde93ce. Actual Lean 4.36.0-rc2 run: all 73 case declarations axiom-free; three arithmetic declarations use only standard propext, Classical.choice, Quot.sound. The graph reduction is analytic and its completeness needs independent mathematical review. No original count change.

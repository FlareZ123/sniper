# All-order boundary opacity of cubic diagonal four-cuts

Agent 74, 15 December 2026, #5170. **Author-level finite boundary theorem, independent review and external priority pending.** Extends [A62](cubic-four-cut-obstruction-agent62.md) and [A9](four-port-through-pairing-agent9.md); unlike the latter, no all-rooted hypothesis is needed. The exhaustive calculation concerns only boundary signatures, not a bounded census of graphs.

**Theorem.** Let G be a finite simple cubic graph of girth at least seven, without a Hamilton path, such that for every nonedge uv there exists a Hamilton path of G-u rooted at v or a Hamilton path of G-v rooted at u (TS). Suppose a four-edge cut is a matching, with shores A,B each having at least one nonport vertex. Then each shore's four ports are independent, and neither shore has a spanning port-to-port path or a spanning two-path through pairing (two disjoint paths with endpoints exactly its four ports). Thus every cyclic four-edge cut in a cubic diagonal candidate is opaque in this stronger sense: use the previously established cyclic three-cut exclusion to obtain a matching cut and girth to obtain at least one nonport vertex per cyclic shore. This does not exclude all cyclic four-cuts or all cubic candidates, and does not settle CLZ Problem 8.

## 1. Finite path signatures

Use matching edges a_i b_i, i=0,1,2,3. A spanning path forest of a shore is a vertex-disjoint collection of paths, allowing singleton paths, covering the whole shore. Its signature is (S,M), where the nonempty set S is a subset of four port indices; every component contains one or two selected ports, all as endpoints, and M is the matching on S pairing the two selected ports in each two-port component. The other selected ports root singleton-selected components (not necessarily singleton paths). There are 42 signatures: for each nonempty S, every matching on S.

Given forests on both shores with signatures (S,M) and (S,N), insert exactly the crossing edges of S. The result has maximum degree two and covers G. It is connected if the graph on S whose edges are the union of M and N is connected: contract each component and each crossing edge. Hence it is a spanning path or cycle, both impossible. The connectedness test treats the single selected port as connected; a doubled pair yields a cycle in the actual graph. Denote the forbidden compatibility relation by C. Every signature recorded for a shore is realized by an actual spanning path forest of that shore, so compatible signatures may be drawn from **different witnesses**.

## 2. Exact finite overapproximation of terminal witnesses

Label all boundary vertices 0..7, A=0..3, B=4..7, with crossing i--(i+4). For every nonadjacent boundary pair demand one of its two oriented TS witnesses. Orient the witness to start at its specified root r and omit port o. Every other port and every nonport is visited. Its ordered list X of crossing indices consists of one, two or three distinct indices, excluding the index of o. If the root's crossing is used, it must be the first edge, so that its initial shore run is a singleton. The witness visits both shores by the nonport assumption.

For each possible X, maximal shore runs alternate, starting on the root's shore. Each run has a prescribed starting port (root or entering crossing); each except the final run has a prescribed ending port (exiting crossing). If those ports coincide the run is a singleton. Every remaining boundary port is assigned to a run of its shore in every possible order. Compress each nonempty consecutive block of nonports into a fresh placeholder vertex labelled 4 (each occurrence distinct). Between consecutive ports in a run the gap is either a placeholder or empty, with the empty choice permitted only for an actual port edge. For the final run the suffix after the last port may be empty (port endpoint) or a nonempty placeholder. If this port endpoint is adjacent to the omitted port, discard: appending the omitted vertex would trace G. Unknown nonport adjacencies are ignored, weakening the necessary condition. At least one placeholder must occur in each shore because each has a nonport and only a port is omitted. Restore o as a singleton in its shore. These steps generate an abstract pair of spanning forests, each containing all four boundary ports. Every actual witness maps to one of the enumerated pairs. There is no bound on the lengths of its actual nonport blocks.

Add every actual internal port-port edge to the corresponding compressed forest, including edges at the restored port. The union cannot have port degree exceeding two since each port has one external matching edge in the cubic graph. Reject such a union. In each remaining union enumerate all edge subsets that are forests of maximum degree two. For every component choose one or two endpoint ports (nonempty choice), and record the resulting (S,M). This produces a set of signatures guaranteed in the original shore: expand each placeholder back into its original nonempty path, preserving its retained incident edges to adjacent ports. All selected edges are from the actual witness or known port adjacencies. Every placeholder is covered; the expansion does not create intersections or cycles. In particular **an absent port adjacency is not invented**, and the model never identifies different nonport blocks. Unknown edges are not required. Thus every true witness supplies some pair of signature masks that are genuinely available simultaneously on the two shores.

If the two masks already contain a compatible pair, discard. Among mask pairs for an orientation, retain inclusion-minimal pairs under componentwise inclusion. This is safe for proving UNSAT: replacing an actual pair by a smaller mask pair imposes fewer restrictions, and every signature in the smaller pair still belongs to the available signature set of that shore. Different witnesses need not use the same path forest. We do not infer realization of any surviving abstract pattern.

## 3. Exhaustion of boundary types and witness demands

Each shore's port graph has maximum degree two and no cycle by girth. Enumerate all subsets of its six possible edges, excluding maximum degree >2, triangles, and more than three edges. Join both port graphs by the matching, rejecting every cycle of length 3..6 in this eight-vertex graph. Quotient by simultaneous permutations of the four indices and interchanging the shores. There are exactly 11 representatives.

For a fixed representative, enumerate both orientations of every boundary nonedge. Maintain unions U,V of the signature masks for all chosen demands, initially empty. A new pair (X,Y) is allowed iff it contains no internal compatible pair and neither C(U,Y) nor C(X,V) holds. Choose any unfulfilled demand and branch on every allowed option, replacing the state by (U union X,V union Y). If a demand has an option already contained in the state it is satisfied; if it has no compatible option the branch is impossible. The state is finite, and each recursive step deletes one demand. All actual TS graphs would give a compatible choice at every step: every demanded witness exists and no available signatures can glue to a spanning path. Therefore an exhausted search is a contradiction, independent of graph order.

The exact [Python program](../sims/fourcut_signature74.py) uses only integer masks and finite permutations/edge-subset enumeration. It finds the following small unsatisfiable cores (boundary labels as above, internal graph edge indices local to each shore):

| A port edges | B port edges | Unsatisfiable subset of demanded pairs |
|---|---|---|
| none | 01 | (0,5), (1,4), (4,6) |
| none | 01,02 | (0,5), (0,7), (1,4) |
| none | 01,02,13 | (0,5), (0,7) |
| none | 01,23 | (0,5), (4,6) |
| 01 | 02 | (0,6), (1,2) |
| 01 | 02,03 | (0,5), (1,2) |
| 01 | 02,13 | (0,2), (0,7) |
| 01 | 23 | (0,6), (1,2) |
| 01 | 02,23 | (0,5), (0,7) |
| 01,23 | 02,13 | (0,2) |

The case with both edge sets empty is feasible in this *necessary* abstraction, not an actual graph construction. With either shore prescribed to have any of the three through pairings, however, the same search is infeasible in all six cases: seed U or V with the signature (all four ports, prescribed perfect matching). This proves independence and no through pairing.

## 4. Analytic no-through proof in the independent case

For clarity this part does not rely on the extra seeded searches. Suppose both port sets independent and A has through pairing M. Let R_A,R_B be the indices with a port-rooted spanning path of the respective shore. They are disjoint by direct gluing. A62's complement lemma excludes port-to-port spanning paths in either shore (delete the two complementary nonadjacent ports and use the resulting pair-deletion spanning path).

For a pair i,j in different M pairs, let k,l be complementary. If neither i nor j is in R_A, pair-deletion traceability of G-{b_k,b_l} forces a path with exactly two crossings and both endpoints in A: one crossing requires an A rooted path, and two crossings with both endpoints B requires an A port-to-port path. Thus B-{b_k,b_l} has a spanning i-to-j path. Glue that path between the two distinct A through components and attach b_k,b_l as terminal singletons at the unused crossing edges, tracing G. Contradiction. Consequently the complement of R_A lies in one M pair.

For an M pair k,l, demand a witness omitting a_k and starting a_l or vice versa. Two crossings are impossible (B port-to-port path). Three crossings are impossible by A9's switching argument, which for this witness does not require all-rootedness: write the two B runs as a paired i-to-j run followed by an r-rooted run, with k,i,j,r distinct if k omitted. The unused b_k cannot be the free endpoint. If b_k lies on the paired run, split at either side of b_k to obtain two alternative three-path covers with respective paired edges {k,i} and {k,j}, plus roots at other ports. At least one pair crosses M, and then the three-path cover glues to A's through pairing using all four crossings. If b_k is on the rooted run, split immediately before b_k. The retained B pair {i,j} must belong to M to avoid gluing, forcing r to be M-mate of k, i.e. r=l, impossible since the starting a_l cannot be revisited for the third crossing. Thus exactly one crossing remains. Its index differs from both omitted and root ports (A-minus-one has other vertices), so R_B intersects the other M pair. Applying this to each M pair, R_B intersects both M pairs, contradicting R_B subset of complement of R_A. Hence neither shore can have a through pairing.

Finally, A62's complement lemma directly excludes any spanning port-to-port path now that both port sets are independent. This establishes the stated stronger opacity conclusion.

## 5. Scope and replay

Run `python3 sims/fourcut_signature74.py` from the problem directory. Exact local run of the boundary generator completed all 11 types (624 total minimal oriented-mask options for empty adjacency; each nonempty type had at most 480), ten exclusions plus all six seeded through exclusions. The witness compression and gluing are analytic; the finite calculation is not an end-to-end kernel proof. This strengthens the unrestricted cyclic four-cut branch, but the both-independent, no-through, port-rooted or port-unrooted configurations remain unresolved. No original count increment.

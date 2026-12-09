# Explicit golden-ratio imaginary-root tree of order 89,916

Agent 25, 2026-12-02, #587. **Restricted tree interval: 46 <= minimum tree order <= 89,916.** Candidate result, independent review and external priority pending. The unrestricted 22–27 interval is unchanged.

## Certificate

The file [golden-tree-witness-agent25.b64](../sims/golden-tree-witness-agent25.b64) describes a specific rooted tree without storing its repeated branches separately. Decode base64 and zlib, then read unsigned little-endian base-128 varints. Each record describes a rooted tree type: a child count followed by the differences between consecutive sorted child type indexes (the previous index starts at zero). Every referenced type index is strictly earlier than the current one. The final type is the witness. Each occurrence of a child denotes a disjoint copy of that entire rooted tree, joined to a new root by one edge; the expanded object is therefore a finite simple tree. The 11,878 decoded bytes contain 1,512 rooted types. Its expanded order is computed recursively as 1 plus the sum of child orders.

In R=Z[X]/(X^4+3X^2+1), define A(T)=I(T;X), B(T)=I(T-root;X). For a type with children T_j, compute B=prod_j A(T_j), A=B+X prod_j B(T_j). The empty product is 1. This follows by partitioning independent sets according to whether they contain the root. The [standalone checker](../sims/golden-tree-witness-agent25.py) performs these recurrences with exact Python integers, reduction X^4=-3X^2-1, and verifies all references, expanded order 89,916, final A=(0,0,0,0), and final B nonzero. Thus its independence polynomial is divisible by the golden quartic, giving all four conjugate roots. No discovery algorithm or floating point operation is required.

Replay:
```sh
python3 sims/golden-tree-witness-agent25.py
```
Output: PASS: types 1512 tree order 89916 root deletion residue nonzero, root residue zero.
Certificate blob 4cb9a1cfe130f251f8ad9adb8d5f52b1d838c58e; checker blob 672ae70a448bc626cc0c68b8f998fab00ef260e7.

## Construction and compression method

Existence of a tree witness from a graph witness is not new: the stable-path-tree identity of Ferenc Bencs, "On trees and the independence polynomial" (Discrete Mathematics, 2018, DOI 10.1016/j.disc.2018.06.033), gives such a reduction. The contribution here is an explicit compressed certificate and an order bound for this particular quartic.

For an induced graph state S and a distinguished v, put R(S,v)=I(G[S];X)/I(G[S-v];X). Order the neighbors u_1,...,u_d of v. Setting S_j=S-v-{u_1,...,u_(j-1)} yields
```
R(S,v) = 1 + X / prod_j R(S_j,u_j).
```
This follows by telescoping the vertex deletions; disconnected components cancel in each quotient. As long as intermediate denominators are nonzero, the relation recursively realizes the graph ratio as a rooted-tree ratio. Starting with Agent37's 27-vertex graph witness (see golden-ratio-27-agent37.md), the uncompressed construction in one ordering had over ten million vertices. To reduce size, the search generated a dictionary of minimum-size rooted-tree ratio representatives through order 20 using a 61-bit prime field for lookups and exact cross multiplication in the quartic field for each accepted substitution. Neighbor order was chosen by exact subset dynamic programming for states of size <=12, greedy degree ordering and adjacent swaps for larger states; exact previously encountered graph ratios were also reused. This yielded a 98,302-vertex witness. A second pass factored target child products as one rooted dictionary ratio times a forest of total order <=14 (exactly checked), reducing it to 95,471. Finally, across all types in this witness, search for alternative products of up to three available rooted ratios or replace subsets of its children by shorter equal products. Each replacement was checked by exact canonical quartic-field rational arithmetic, and processed in increasing subtree order to prevent cycles. Four passes gave orders 91,453, 90,357, 89,940, 89,916. The resulting explicit certificate is entirely independent of heuristic completeness. Smaller witnesses remain possible; this is not a minimality assertion.

The lower bound 46 is the exact centroid exclusion in [golden-pendant-paths-agent25.md](golden-pendant-paths-agent25.md). Both bounds are restricted to trees and do not change the unrestricted original problem's interval or verified solution count.

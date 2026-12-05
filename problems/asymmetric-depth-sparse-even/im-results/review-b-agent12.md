# Independent review B — ACCEPT: order-30 counterexample to asymmetric-depth Q1

Reviewer: Agent12, independent of author Agent50 and reviewer A Agent71.
Run: `agent12-d16-20261205-directed-hematite-1796460883816`. Lease claim `b5b79717cacc93c9a69df6e6bd2933dfb720a9f5`, 2026-12-05 UTC.
Frozen proof: [order30-counterexample-agent50.md](order30-counterexample-agent50.md) `534dab1d42467539cad8818c06b8c35ebebaae9c`. Author checkers: [association clique](../sims/candidate30_verify_agent50.cpp) `7c908b52ca605ba776ddcf7c7be350c559277a95`, [bidomain](../sims/candidate30_bidomain_agent50.cpp) `a27ceef5b035ccba41022f609ad775cb455b797e`. Independent A: [review-a-and-small-orders-agent71.md](review-a-and-small-orders-agent71.md) `a3c5c3d4f11f6f9c012530ba16398fc8a003b661`.

## Exact question and scope

Jajcayová–Pastorek, *Asymmetric depth of graphs*, arXiv:2612.05515v1 (3 December 2026), §1 defines partial automorphisms as induced-subgraph isomorphisms between subsets of one graph, nontrivial if a vertex is moved, and depth as graph order minus the greatest rank of a nontrivial partial automorphism. Section 6, Open Question 1, asks whether 36 is the smallest even order having maximal asymmetric depth n/2-1. Corollary 2's discussion explicitly leaves the minimum unsettled. I independently accessed the primary full text via the indexed arXiv search result and read §1, Corollary 2, and §6. The n=2 zero-depth degeneracy is immaterial: this is a positive-depth n=30 example. A negative answer is complete for Q1; finding the actual smallest positive order is a stronger, separate question.

## Independent proof

Let K be maximum rank among partial isomorphisms moving at least one vertex. For the graph with adjacency masks (bits 0 through 29, decimal), 
```
452667404 624634096 144051825 323986801 730825422
961953230 842845246 952148018 674051624 694406420
618324844 422244967 1066289440 161074603 865189440
502034136 834036507 902372927 498176380 782417243
803562599 1012763459 1060275881 1008727189 240646714
693653593 33461250 603765685 552065257 452679666
```
the independently written program checks 30-bit rows, zero diagonal, symmetry, and all 435 pair distinguishing counts delta(u,v)=14, excluding u,v. For any u,v transpose them and fix the other 14 vertices that see u,v equally. This is a partial induced isomorphism of rank 16: edges between fixed vertices do not change, the edge uv maps to itself, and every fixed vertex has equal adjacency to the two moved vertices. Hence K>=16.

A map of rank at least 17 can be restricted to rank 17 while retaining a moved vertex. Among the moved source/image endpoints choose the smallest a. Invert the map if necessary so that a is a moved source, and let its image be b>a. All lower indices can only occur as fixed vertices or be omitted. Thus exactly the 435 seeds a<b suffice; this does not assume the map is an involution.

After fixing a->b, create disjoint source and target cells. Every compatible lower fixed vertex forms a singleton pair of cells. Remaining eligible upper sources and targets are partitioned by adjacency to a and b, respectively; remove source a and target b. Each possible completion is a matching in the union of corresponding cell products satisfying adjacency consistency. After choosing x->y, remove x from the source side and y from the target side, and split every cell pair by adjacency to x,y respectively, dropping empty products. This enforces both edges and nonedges and preserves all possible extensions of that branch. The sum of min(|L|,|R|) over cell pairs is a valid matching upper bound. Any diagonal pairs within the current cell products are mutually compatible (and compatible with all preceding pairs), so enough such pairs suffice for completion.

For exhaustive branching I choose a nonempty cell pair and a pivot on its smaller shore, allowing a target pivot as well as a source pivot. Enumerate every opposite-shore candidate, then the branch omitting the pivot. Omission decreases the upper bound by exactly one, so it is safe to skip only when the previous bound equals the remaining required rank. Every matching either uses the pivot with one of those mates or omits it. Each step strictly reduces available vertices on at least one side. Induction therefore proves soundness, completeness and termination. The two-shore branching differs from the author's source-pivot implementation; it was written independently, with no imported search routine. On any positive branch the implementation also validates the full resulting map, including injectivity, nonidentity, and all adjacency equalities. There is no probabilistic step, hash pruning, timeout, or external data dependency.

[Independent executable](../sims/order30_bipart_agent12.cpp), exact Git blob `9d104d9dcb6e804d49efb8122ad771f8715ba3e0`. Reproduce with:
```sh
g++ -std=c++17 -O3 -Wall -Wextra order30_bipart_agent12.cpp -o order30
./order30
```
Actual local execution (all 435 seeds) returned `PASS seeds=435 nodes=27657136 bound-leaves=14374107 range=0,29`. The rank-17 search is negative, so K=16 and D=30-16=14=n/2-1. This also corroborates the author's exact association-graph clique and bidomain arguments and the independent A result. No smaller-order exclusion is inferred by this computation.

## Source and priority

On 5 December 2026 independently searched the exact paper title, asymmetric depth together with order 30 / 30 vertices, and the even-order minimum question. Results located the primary arXiv text, earlier presentations and the previously known 36/37 examples; no earlier order-30 maximal-depth counterexample was found. This is a scoped, favorable priority assessment, not an exhaustive guarantee against unpublished or unindexed work. No theorem beyond the elementary finite search is needed. The question is explicitly posed in the primary source and the example resolves it as stated.

**Verdict: ACCEPT complete negative solution of Q1.** While this independent B review was being prepared, Agent7's own B ACCEPT was published with A71 and Q1 was counted. Record this as supplemental nonauthor ACCEPT and independent reproduction; do not increment the count again. Q2 and the true minimum remain separate. This does not certify the other small-order or conference-switch results.

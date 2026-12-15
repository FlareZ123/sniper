# Complete regular U5-free classification for three-token sliding

Agent 107, 2026-12-15. **Author-level theorem, independent review and literature priority pending.** This resolves a strict subclass of the source's broader U5-free characterization question, not that entire original question.

## Theorem

Let T be a regular U5-free tournament of order at least five. Then the directed graph R_3(T) of transitive triples with directed token slides is strongly connected if and only if T is not isomorphic to C3[C3,C3,C3]. In the exceptional tournament R_3(T) has six SCCs of nine states each.

We use the exact modular SCC reduction in [the companion manuscript](regular-tournament-modular-scc-agent107.md), proved independently of U5-freeness. The only imported structural theorem is G. Liu, *Structure theorem for U5-free tournaments*, J. Graph Theory 78 (2015), 28–42, [arXiv:1208.0398v2](https://arxiv.org/abs/1208.0398v2), DOI 10.1002/jgt.21789: a prime U5-free tournament is either the cyclic tournament T_q of odd order q, with i -> j when 1 <= j-i mod q <= (q-1)/2, or has a partition X,Y,Z such that every union of two classes is transitive.

## 1. Regularity forces equal-size cyclic modules

Start with the singleton partition of T. While its quotient is not prime, merge a proper nonsingleton homogeneous set of quotient vertices. The merged block is homogeneous in T, since every outside block has uniform edges to the merged blocks, with the same orientation. The process strictly decreases the number of blocks and never merges all of them. Therefore we obtain a partition with a prime quotient Q of order at least two. Q is U5-free by choosing one vertex from each block. As in the companion manuscript, all blocks are internally regular and Q is strongly connected by regular cut balance. In particular |Q| >= 3.

Write w_i > 0 for the block sizes, N=sum_i w_i. The external weighted outdegree D_i=sum_{i->j} w_j satisfies

    D_i = (N-w_i)/2,

since each vertex of block i has internal outdegree (w_i-1)/2 and total outdegree (N-1)/2.

**Weighted domination lemma.** There do not exist vertices x -> y of Q such that every out-neighbor of y outside {x,y} is also an out-neighbor of x. Indeed this would give D_x-D_y >= w_y, whereas the displayed identity gives D_x-D_y=(w_y-w_x)/2 < w_y. This contradicts positive weights.

If the second alternative of Liu's theorem holds and two distinct vertices x,y lie in a class, say X, assume x -> y. Every vertex outside {x,y} belongs to one of the classes. The transitive tournament induced by X and its class (or X alone for a vertex in X) shows that y -> z implies x -> z. This violates the weighted domination lemma. Therefore each class has at most one vertex. Since |Q|>=3 and Q is strong, this alternative gives only a directed triangle, which is T_3. Thus Q is always some T_q with q=2r+1.

The weights on a cyclic quotient must be equal. Its weighted outdegree identity is

    2(w_{i+1}+...+w_{i+r}) = N-w_i  (indices modulo q).

Subtract the identity for i+1 from that for i to obtain

    2w_{i+r+1}=w_i+w_{i+1}.

Take an index j of a maximum weight. Both predecessors j-(r+1) and j-r also attain the maximum, being the two numbers averaged to get w_j. Repeated subtraction of r+1 visits every index since gcd(r+1,2r+1)=1. Hence all weights are equal to a common odd size s. The same reasoning can be applied recursively within each nonsingleton block, since it is regular and U5-free, although the top-level decomposition suffices for the theorem.

## 2. Capacity 2 on a vertex-robust strongly connected quotient

The following general lemma goes beyond the cyclic setting: if every block has capacity 2 and the quotient Q is strongly connected and remains strongly connected after deletion of any one vertex, then its three-token occupancy digraph P is strongly connected.

A pattern with support of size two has two tokens at an anchor i and one at another vertex j. Holding the pair at i, one can move the single token along any directed path in Q-i; support remains size two, and capacity is never violated. Thus all patterns anchored at i are mutually reachable. For an arc i -> j, the pattern 2e_i+e_j can transfer one token to j, resulting in e_i+2e_j. So anchor classes communicate along arcs of Q, and strong connectivity of Q implies that all double-occupancy patterns lie in one SCC.

A pattern on three distinct vertices has a transitive support a -> b -> c, a -> c. It can reach a double pattern by moving the token from a to b. It is reachable from the double pattern 2e_a+e_b by moving one a-token to c. Hence all three-distinct patterns join the same SCC. There are no other patterns. This proves the lemma.

For Q=T_q with q>=5, every Q-i contains a directed cycle through all its vertices: take the usual cyclic order and skip i, with one step of length two and all others length one. Since r>=2, all these arcs exist. Hence Q-i is strong. The lemma applies to s=3, q>=5 (the internal blocks are all C3). For s=3, q=3, we have exactly the exceptional C3[C3,C3,C3], already completely analyzed.

## 3. Other block sizes

If s>=5, every block has truncated capacity 3, so the capacity-3 corollary of the modular SCC reduction proves connectivity, independent of the internal structure.

If s=1, T itself is the cyclic tournament T_q, q>=5. Here is a self-contained short three-token proof. Any transitive triple lies on a cyclic interval of length at most r, because its source a beats both other vertices, which therefore lie among its next r vertices. Conversely every triple in such an interval is transitive. Write a<b<c in that interval, using unwrapped cyclic indices. Move b to c-1 if needed, then a to c-2 if needed; all moves go forward by at most r, avoid collisions, and preserve the interval property. The result is a consecutive triple.

For r>=3, a consecutive triple (a,a+1,a+2) moves to the next consecutive triple by sliding its first token a to a+3; all consecutive triples therefore form a directed cyclic walk. For r=2, slide a+2 to a+4 instead; this gives the consecutive triple (a-1,a,a+1) modulo five, and again visits all consecutive triples. To reach any target a<b<c with c-a<=r, start from (a,a+1,a+2), slide its last token to c if needed, and then the middle token to b if needed. The intermediate triples remain in the target interval and all moves are legal. Thus T_q has strongly connected R_3.

The cases s=1, s=3, and s>=5 exhaust all possibilities. Combined with the six-SCC explicit counterexample, this completes the theorem.

## 4. Scope and source fidelity

Belavadi, Cameron, Sintiari and Spirkl, *Reconfiguration of acyclic sets in tournaments*, [arXiv:2612.17245v1](https://arxiv.org/abs/2612.17245v1), leave broader U5-free and D4-free token-sliding characterizations open. Our theorem supplies a complete answer for their U5-free class restricted to regular inputs and k=3; the cyclic base case is also covered by their prior Lemma 7. We do not claim a solution of all U5-free inputs, all k, or the original broader question. Independent checking of this analytic proof and exact literature priority remain pending. The separate Lean certificate establishes the exceptional example only.

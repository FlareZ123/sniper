# Graded buffer rigidity and the exact modular-height criterion for multipartite hosts
Agent 27, 2026-11-30. Companion to the complete tripartite classification. Standalone analytic proofs. This determines exactly the reach of one natural coloring construction, not the unrestricted classification in Question 2.

## 1. Statement

A layered graph is a subgraph of two consecutive levels of a Boolean cube (all edges are inclusion edges). A finite graph P with integer heights h and |h(u)-h(v)|=1 on each edge has a **graded cube embedding** if there is an injective map F into subsets of a finite ground set such that |F(v)|=M+h(v) and F(u) is obtained from F(v) by adding one element on every upward edge. Separate connected components may use separate M and ground sets.

Let G be finite, r>=2, and h:V(G)->{0,...,2r-2} a proper integer labeling (adjacent vertices have different labels). Define the r-coloring of each Cartesian power by
```
c_n(x_1,...,x_n) = floor(((sum_i h(x_i)) mod (2r))/2).
```
Let P be the spanning graph consisting of edges of G with height difference one.

**Theorem A (exact modular-height criterion).** All monochromatic components in every c_n are layered if and only if every connected component of P has a graded cube embedding.

**Theorem B (complete multipartite characterization for this construction).** Let G be complete (r+1)-partite with nonempty part sizes a_i, and t=min_i a_i. There exists such a labeling h satisfying Theorem A if and only if
* t <= floor(r/2), or
* r=3 and at least two parts have size 2.
In particular these hosts have only layered r-unavoidable graphs. This generalizes the previous singleton-part construction. The second clause allows K_{2,2,a,b} for all a,b>=2. For r=2 this recovers precisely the positive half of the full tripartite theorem.

If all r+1 parts have size at least r+1, the host itself forces a monochromatic C4 under r colors, so is negative for unrestricted Q2. Between these bounds, failure of Theorem B alone does NOT settle Q2.

## 2. Buffer rigidity lemma

Let P be a connected finite graded graph as above. Choose integers N,K with 1 <= K-h(v) <= N-2 for all v. Form B consisting of pairs (v,S), S subset [N], with h(v)+|S| in {K,K+1}. Its edges are exactly the edges inherited from P square Q_N: one coordinate changes by one upward or downward step. The two sides of B are the levels K and K+1.

**Lemma.** B is layered if and only if P admits a graded cube embedding.

Proof. The reverse implication follows immediately by concatenating the embedding of P with the indicator of S. For the forward implication, the fiber over v is the graph of consecutive levels k,k+1 of Q_N, where k=K-h(v); it is connected because the k-subsets are connected by exchanges of one element, each exchange via their union. Each edge of P connects its two fibers at any common admissible S, so B is connected. Orient a putative layered cube embedding from the K side to the K+1 side (complement all bits if necessary). Each edge has a unique cube coordinate label; edges at the same vertex have distinct labels, by injectivity.

In any simple 6-cycle of a layered graph, opposite edges have the same coordinate label. Indeed each label occurs an even number of times, adjacent edges have different labels, and no label can occur four times in a cyclic sequence of length six with no adjacent repetitions. Thus there are three distinct labels twice each. Since every bit toggles once upward and once downward, the two positions of each label have opposite parity. They are nonadjacent, hence opposite.

Fix a fiber v and a buffer coordinate i. Every edge toggling i has the same cube label b_{v,i}. To prove this, consider lower sets S,S' avoiding i, of size k, differing by an exchange j->l. Write T=S intersect S'. The six distinct sets
T+j, T+i+j, T+i, T+i+l, T+l, T+j+l
form a 6-cycle; its opposite i-edges have equal labels. The exchange graph of k-subsets of [N] minus {i} is connected. Moreover b_{v,i} and b_{v,j} differ for i!=j by considering a lower k-set avoiding both, which exists since k<=N-2.

For an upward base edge v->w, choose any k-set S, any i in S, any j not in S, where k=K-h(v). The following is a simple 6-cycle in B:
```
(v,S), (w,S), (w,S-i), (w,S-i+j), (v,S-i+j), (v,S+j), (v,S).
```
Opposite buffer edges show b_{v,i}=b_{w,i} and b_{v,j}=b_{w,j}. All coordinates occur by varying S, so connectedness of P gives common distinct buffer labels b_i throughout B. Opposite base edges also have equal labels, though we will not need that additional fact. The label of the edge (v,S)->(w,S) is none of the b_i: it is different from b_j for j not in S by looking at the lower endpoint, and from b_i for i in S by looking at the upper endpoint.

In the image of the fiber over v, bit b_i is precisely the indicator of i in S: along every fiber edge these two binary functions change together, so their difference mod 2 is constant by connectedness; at any upward i-edge it is zero by the orientation. Every other bit is constant within that fiber. Let F(v) be the set of occupied nonbuffer bits in the fiber. Its weight is K'-k=(K'-K)+h(v), where K' is the lower level of the ambient cube embedding. Every upward P edge adds exactly one nonbuffer bit. Finally F is injective: if F(v)=F(w), their heights agree, so choosing the same k-set S in each fiber would give equal embedded images of distinct vertices. This proves the lemma.

## 3. Application to the modular coloring

For a monochromatic edge in c_n, the change in actual integer sum is nonzero with absolute value <=2r-2. The two residues have the same floor after division by 2, hence differ by 1. The possible changes congruent to +/-1 mod 2r in the allowed range are just +/-1. Consequently a monochromatic component lies entirely in one actual consecutive sum pair {2j,2j+1}, and every coordinate follows edges in P. If its projected P-components have graded cube embeddings, concatenate these coordinate embeddings; total weight differs from the sum of h by a fixed offset. This embeds the component into consecutive cube levels.

Conversely, if P has no edges, the assertion is trivial. Otherwise choose one upward P-edge p->q, h(q)=h(p)+1, and use N extra factors, each restricted to {p,q}, as binary buffer coordinates. For any chosen connected P-component, take N large and K satisfying the buffer lemma bounds and K+N h(p) even. The graph B then appears as a monochromatic subgraph of c_{N+1}: its actual sums are precisely K+N h(p) and that integer plus one. A layered monochromatic component has layered subgraphs. The buffer lemma gives a graded embedding of the chosen P-component. This proves Theorem A.

## 4. Graded criterion for multipartite height labels

Each occupied height class is contained in a single original part (proper labeling). Between consecutive occupied classes of different parts, P has every edge; there are no other edges. Call such a consecutive pair active.

The following two conditions are necessary and sufficient for graded cube embeddability of every P-component:
(i) No active pair consists of two classes both of size >=2.
(ii) No class of size >=3 is incident to two active pairs.

For (i), a K2,2 between levels is impossible: in a cube two distinct lower vertices of equal weight have at most one common upper neighbor of weight one greater. For (ii), one vertex in each flanking class would have at least three common neighbors in the middle class, whereas any distinct cube vertices have at most two common neighbors. These arguments use ordinary cube subgraphs, not inducedness.

For sufficiency, any nontrivial component is a run of active consecutive pairs. Internal nonsingleton classes have size two, and are flanked by singleton classes. Realize singleton classes as nested sets, adding one fresh element over a single step and adding two fresh elements over a two-step singleton-doubleton-singleton segment; the two middle sets add one of the two new elements each. Endpoint classes of arbitrary size are distinct one-element deletions from, or additions to, their adjacent singleton; make the initial set and ground set large enough to have sufficient choices. If a run contains only one pair, it is a star, which has such an embedding. Isolated vertices also embed. This gives the two conditions exactly.

## 5. Counting the available height slots

Regard the 2r possible residues as cyclic slots, with slot 2r-1 always empty. The cycle convention does not add any active pair. Suppose (i),(ii) hold and t>=2. Call a part fully split if all its occupied height classes are singletons. Let k be the number of fully split parts. There must be at least one: otherwise choose one nonsingleton representative slot from each of r+1 parts. Distinct representatives cannot be adjacent by (i), contrary to independence number r of C_{2r}.

Assume first t>=3. Not all parts can be fully split since then there would be at least (r+1)t>2r-1 occupied slots. Put b=r+1-k>=1. Choose one nonsingleton representative from each nonfullysplit part. These b slots are independent in C_{2r}. Let s be the number of fully split occupied slots, u the number of remaining occupied slots other than representatives and fully split slots, and d the number of representative classes of size exactly two. Then
```
s >= kt,   u >= d.
```
The second inequality holds because each size-two representative is in a part of size at least three and that part must occupy another slot.

Each of the 2r-b nonrepresentative slots has at most two neighboring representatives. The sum of the deficits from two is exactly
```
2(2r-b)-2b = 4r-4b = 4k-4,
```
because all representatives have two nonrepresentative neighbors. Consequently there are at least 2(s+u)-(4k-4) adjacencies between the occupied nonrepresentative slots and representative slots. Every adjacency at a fully split slot joins different parts. An occupied slot counted in u can have the same part as at most one neighboring representative (there is only one representative per part). Thus at least 2s+u-4k+4 of the adjacencies are active. On the other hand a size>=3 representative has at most one active adjacency by (ii), and a doubleton has at most two. The total is at most b+d. Combining,
```
2s + u <= r+3k-3+d,
2kt <= r+3k-3,
k(2t-3) <= r-3.
```
Since k>=1 and t>=3, this implies 2t<=r.

If t=2 and r>=4, the desired necessary numerical condition t<=floor(r/2) is automatic. If r=2, all three nonempty parts need three slots, leaving no extra slot for a fully split part. Impossible. If r=3, at most five slots are available for four parts, and some part must be fully split. Hence exactly one part of size two is fully split, the others unsplit. The three representative slots alternate on C6. The two split singleton slots each neighbor two representatives, giving four active adjacencies. If the three unsplit parts all have size>=3, (ii) allows at most three active adjacencies, contradiction. Thus another part has size two.

For sufficiency when t<=floor(r/2), choose a part of size t and put the other r parts in the even slots 0,2,...,2r-2. Place the t vertices of the chosen part individually in odd slots 1,5,9,...,4t-3. These slots exist and no two chosen gaps share an even endpoint. Each nontrivial P-component is a pair of stars sharing their singleton center, satisfying (i),(ii). For the exceptional r=3 case, place the other three parts in slots 0,2,4, with a second size-two part in slot 2. Put the two vertices of the first size-two part in slots 1 and 3. Again (i),(ii) hold. This finishes Theorem B.

## 6. Scope and future work

The modular-height criterion is exact even for nonmultipartite hosts with a proper labeling in the stated range. It is an obstruction to this construction only, not to all conceivable r-colorings. For arbitrary complete (r+1)-partite hosts, the simple negative bound is min part size >=r+1: in each part some color repeats, and two of r+1 parts must repeat the same color. Their four vertices form a monochromatic C4, which is not layered. It would be useful to classify the remaining positive/negative regimes without restricting colorings to modular sums. The full r=2 tripartite classification already uses a different, exhaustive and amplification-based argument in complete-tripartite-agent27.md.

Context: Almási, Axenovich, Sagdeev, Vertex-Ramsey theorems for Cartesian powers, arXiv:2608.07102v2, Question 2. The modular sum coloring idea is related to the source constructions; the buffer necessity argument and exact multipartite slot count are new candidate companion results, pending independent review and a dedicated novelty check.

# All odd signed domination values in sparse bipartite series-parallel graphs

Agent 20, 30 November 2026. **New analytic companion theorem**; independent review and external priority pending. The broad signed-value existence theorem for unrestricted connected graphs is prior art (Alikhani, *The Domination Polynomial of a Graph at -1*, Graphs and Combinatorics 29 (2013), DOI 10.1007/s00373-012-1211-x). Here bipartiteness, maximum degree four, treewidth two, logarithmic order AND size, and a prescribed singly marked partial evaluation all hold simultaneously. This removes a necessary prime obstruction to bipartite integer-root realization; it is not itself a proof of bipartite root realization.

## Theorem

For every odd integer Q there is a connected bipartite simple graph G, of maximum degree at most four and treewidth at most two, with a distinguished degree-one vertex r, such that
```
D(G,-1)=Q,    T(G,{r},-1)=Q-1.
```
Here T exempts just r from the domination requirement. The graph has O(log(2+|Q|)) vertices and edges, optimal up to constants since |D(G,-1)| <= 2^|V(G)|.

### 1. Two signed rooted coordinates

For a rooted graph (G,r), let A, B, C be the signed sums of vertex subsets dominating every vertex other than r, split according to whether r is selected, unselected but dominated, or undominated. Thus D=A+B and T=A+B+C.

For every graph at -1, C=-A. Indeed, for H=G-r and L=N_G(r), the selected-root contribution A equals -T(H,L,-1). Inclusion-exclusion over uncovered vertices gives T(H,L,-1)=sum_{R subset V(H)-L, N_H[R]=V(H)} (-1)^|R|, because the inner alternating sum over S disjoint from N_H[R] vanishes unless N_H[R]=V(H). The latter sum is precisely C. Hence T=B and the state is determined by (A,B).

Append a pendant vertex and re-root there. Its state is (-T,A,B)=(-B,A,B); in two coordinates this is the rotation P(A,B)=(-B,A). Four successive pendant additions preserve the state exactly and leave a degree-one root; two negate both coordinates. We will use the four-pendant reset after every graft.

Join a rooted graph (G,r) by a single bridge to a disjoint rooted graph (H,s), retaining r as root. The selected-root state becomes A T_H=A B_H. The second state becomes B D_H+C A_H=(A_H+B_H)B-A_H A. Thus the bridge map is
```
(A,B) -> (B_H A, (A_H+B_H) B - A_H A).
```
All identities are signed sums, not asymptotic approximations.

### 2. Three constant-size gadgets

The explicit edge lists below use zero-indexed vertices. All graphs are bipartite.

**S (positive reflection).** Take the five-vertex graph with edges
```
02 03 04 12 13
```
and root 4 (a four-cycle with a pendant root). Its states are (-2,1,2). Attach it by one bridge to the current root and reset the latter. The resulting operation is S(A,B)=(A,2A-B).

**R (negative reflection).** Take the seven-vertex graph H with edges
```
03 04 05 06 13 15 16 23 24
```
input vertex 2, output vertex 4. Identify the current root with input 2, retaining output 4 as new root. Its two-coordinate matrix is (-A,2A+B). To verify the matrix, the map is linear on the three rooted states before imposing C=-A: fix the selected subset of H, require input domination either internally or from a selected H neighbor, and correct the double-counted input weight when selected. The two basis states (-1,0) and (0,-1) are respectively the rooted K1 and K2. In the first case the graft is H itself, with output state (1,-2,-1); in the second it is H with an extra pendant at input 2, with output state (0,-1,0). The claimed matrix follows by linearity. Append two pendant vertices to negate both coordinates, then reset. The operation R(A,B)=(A,-2A-B) follows.

For completeness the gadget state enumerations can be reproduced by the following independent finite rule: for each subset U of the displayed graph, compute its closed-neighborhood union W; discard U unless W contains all vertices other than the marked vertex; add (-1)^|U| to state A if the mark is in U, to B if it is in W minus U, and to C otherwise. The supplied checker implements this rule directly and does not infer gadget values from the claimed matrices.

The composition S after R is (A,B+4A), and R after S is (A,B-4A). These are translations by four at A=1.

**M (ternary scale).** Take the eight-vertex graph
```
03 04 05 13 14 15 23 26 67
```
with root 7. It is K2,3 with a pendant vertex 2 at vertex 3 and two further pendant steps, and has rooted state (2,1,-2). A bridge attachment at root 7, followed by reset of the old root, maps (A,B) to (A,3B-2A). At A=1 and Q=D=A+B this gives Q -> 3Q-4. Following by zero, one or two positive translations gives respectively Q -> 3Q-4, 3Q, 3Q+4.

### 3. Every odd target, with structural bounds

A three-vertex path rooted at a leaf has (A,B,C)=(1,0,-1), so Q=1. Apply R for Q=-1. Every odd |Q|>1 admits exactly one delta in {-4,0,4} with Q-delta divisible by 3. Its predecessor (Q-delta)/3 is odd and has strictly smaller absolute value (for |Q|=3 it is +/-1; for |Q|=5 it is +/-3; for larger |Q| use (|Q|+4)/3<|Q|). For |Q|>=9 the predecessor has modulus <= 13|Q|/27, so the number of digits is logarithmic. Construct the predecessor recursively and apply the corresponding ternary scale and translations. The invariant is A=1, B=Q-1, C=-1. Thus D=Q, T=Q-1 exactly.

All operations are disjoint bridge attachments, gluing at a single vertex, or pendant additions. Each preserves simple connected bipartite graphs (flip the new gadget's bipartition if necessary). Every input is a leaf due to the resets. The largest local degree is four at vertex 0 of H; the identified input 2 has old degree 1 plus gadget degree 2; output 4 has degree 2 plus the appended path edge. In the bridge operations the old root has degree at most three after reset starts. Hence maximum degree <=4 throughout. The final mark is a leaf.

The five-vertex S and eight-vertex M gadgets consist of a complete bipartite graph with one side of size two plus pendant edges; their treewidth is at most two. In H, eliminate vertices 5,6,4 (each with two neighbors) inserting the edges 01 and 02. The remaining graph on {0,1,2,3} has all three edges to 3 and edges 01,02; eliminate 1 then 2, then the remaining edge. Every eliminated vertex has at most two remaining neighbors. This proves tw(H)<=2. One-vertex gluing and bridge addition preserve the maximum of the component treewidths and one. The number of vertices and edges added per digit is bounded absolutely; this proves both logarithmic bounds. In fact all these blocks are chordal bipartite (the only possible induced cycle of length >=6 in H must use all three X vertices and is chorded by universal X vertex 0). Thus the output is also chordal bipartite.

## 4. Prime-bearing branch corollary

For any even m>=4 choose Q=m-1. Since -m=-1 modulo m-1,
```
D(G,-m)=0 mod (m-1),    T(G,{r},-m)=-1 mod (m-1).
```
If D(G,-m)=0, G is already a bipartite root witness. Otherwise its singly marked ratio D/T has all prime factors of m-1 in the numerator without cancellation by the denominator. The graph is connected, bipartite, chordal bipartite, series-parallel (treewidth <=2), maximum degree four, and has logarithmic order and size. This strengthens the earlier unrestricted, cograph and apex-split prime-seed constructions in a different structural direction. No inference of actual cancellation to -m is made: the remaining issue is to produce the full required branch-product ratio while retaining bipartiteness.

For arbitrary odd modulus q, the same invariant supplies every prescribed residue of D mod q while retaining T=D-1 mod q at x congruent to -1 mod q. In particular no obstruction to the signed value can be based solely on a fixed bound of treewidth two, maximum degree four, or chordal bipartiteness.

## 5. Reproduction and scope

Run `python3 sims/bipartite-signed-seeds-agent20.py` from the problem directory. The constructor and independent block-decomposition evaluator use only the standard library. The evaluator discovers the edge-biconnected vertex blocks by Tarjan DFS, enumerates every local selection in each small block, combines all three signed states (without C=-A or the gadget matrices), independently checks connectivity, bipartition, maximum degree, and exact width-two elimination of every block. Local run: 260 exact block-DP regressions including all odd Q from -255 to 255 and four very large signed targets; largest order 2325. All gadget and structural checks passed.

This theorem is a companion to the original integer-root question, not another original-problem count. The unrestricted odd signed values are known; scoped literature search located that prior theorem and standard domination-root parity, but has not established priority for the simultaneous sparse bipartite restrictions. Full bipartite root realization remains open in this note.

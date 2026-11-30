# Four-edge Wormald decompositions for arbitrarily large cubic kernels with long chains and bare trees/cycles

**Status:** candidate partial theorem; exact finite-state interface certificate and mathematical graph construction. Independent review and novelty assessment pending.

## Theorem

Let G be finite, simple, connected, cubic, and have order divisible by four. Delete all bridges and root the resulting block tree. The parent port of a nonroot block is the vertex incident with its bridge toward the root. In a noncycle block with degree-three vertices, mark all its degree-three vertices and also the parent port if present. A chain is a maximal path between marked vertices with only unmarked degree-two vertices internally. Each such internal vertex has an attached child piece (the side of its child bridge away from the block).

Assume every nonroot block is (i) of order at most seven, including singleton forks, (ii) an arbitrary simple cycle, or (iii) a noncycle block with degree-three vertices in which every chain contains at least eight internal vertices whose attached child piece has order 1 mod 4. The root may be a small leaf block (order <=7, one adjacent bridge), or a block satisfying (iii) without a parent port. Then G admits two isomorphic spanning linear forests with all paths of length <=4.

There is no bound on kernel size, graph order, chain length or treewidth. The condition is sufficient, not necessary. The extension below also permits bare subgraphs whose components are arbitrary trees or simple cycles, without any additional parent-port restriction. It extends the [unrestricted cycle theorem](four-edge-unrestricted-cycles.md), using its sixteen trimmed profile families F_i and residues r_i. A child is *flexible* if it realizes a family F_i with i!=1. Every order-1 child is flexible by induction because family 1 has residue 3. The proof needs only eight flexible children per chain.

## Path-interface lemma

A chain between external endpoints has internal vertices each with a child bridge. If their child pieces realize a word of families i1,...,ik, let r=sum(1+r_ij) mod4, the order residue of the internal vertices plus their child pieces. An interface has two separate endpoint fragments, excluding the external endpoints, with colors a,c, vertex weights f,l, and closed signed component difference d (excluding both fragments). All closed components are paths of order 2,...,5. Every internal vertex has both colors and color-degrees <=2; neither color connects the external endpoints.

Vectors have coordinates indexed by component orders 2,3,4,5. Write E_j for a unit vector, sigma(red)=1, sigma(blue)=-1. Put U=2E_3-E_5, v_f=U-E_(f+1), v_2=E_3-E_5, w=E_2+E_3-E_5, and
D={0, -E_2+E_3+E_4-E_5, -E_2+2E_3-E_4, E_3-2E_4+E_5}.

If the word contains >=8 letters !=1, the following interfaces with first color red are all realizable:
- f=l=2, c either color, d=v_2+sigma(c)v_2+t w;
- f=l=2, c blue, d=t w+delta for every delta in D;
- f=1 or 3, l=2, c blue, d=v_f-v_2+t w.
Here t may be either +/-1 when r=0, and t=0 when r=2. Color swapping gives sign-reversed interfaces for a blue first color; in the ordinary interfaces delta=0 the t sign remains freely selectable.

### Exact finite-state proof

Use the cycle transducer with external endpoints omitted from weights, first color red, and first completed run weight fixed to F in {1,2,3}. State (c,f,l,d) records current color, first completed run weight (0 until first switch), current run weight and signed difference of closed components. Start (red,0,0,0). For child profile (p,e), either continue color c, with l'=l+1 and d'=d+sigma(1-c)(e+E_(p+1)), or switch to 1-c with child color s. The ended run weight is t'=l+1+p*[s=c], the new weight u'=1+p*[s!=c]. At first switch require t'=F, hold it as f and add sigma(s)e; subsequently require t'<=5, keep f and add sigma(s)e+sigma(c)E_(t'). Set l'=u', c'=1-c. Require l<=4, |d_j|<=3 throughout, and l<F before first switch. These restrictions only discard valid colorings. All transitions realize the corresponding child choice and vertex coloring. The held first run and final run are distinct because a switch occurred. A target (c,F,2,d) is therefore a genuine interface.

[export.py](../im-results/block4-certificate/long-kernel/export.py) constructs the finite automata (486,511,569 states for F=1,2,3) and required target states for r=0,2. [check.cpp](../im-results/block4-certificate/long-kernel/check.cpp) uses the exact subset-antichain search of the cycle theorem, with h=min(8,number of letters !=1) and residue r increased by 1+r_i from 0. At h=8 require every target for that residue to lie in the reachable set. Monotonicity under inclusion permits deletion of supersets. At queue exhaustion every word has a retained subset by induction on its length; hence all required target states are attainable, with unrestricted number/placement of letters 1.

Reproduce in the block4-certificate directory:
```sh
g++ -O3 -march=native -std=c++17 long-kernel/check.cpp -o interfacecheck
for f in 1 2 3; do
  python3 long-kernel/export.py "$f" > path.in
  ./interfacecheck 8 < path.in || exit 1
done
```
Exact output:
```
CLOSED H=8 processed 5451 nodes 6328 terminal 20 19
CLOSED H=8 processed 6826 nodes 7967 terminal 27 22
CLOSED H=8 processed 5605 nodes 7040 terminal 15 15
```
These 17,882 processed nodes certify all word lengths, not a finite length cutoff.

## Branch cancellation

Suppress degree-two vertices of a noncycle bridgeless block. The kernel is a connected bridgeless cubic multigraph on 2k branch vertices, k>=1. It is loopless because a loop at a cubic vertex would leave only one other incidence, whose edge would be a bridge. Parallel edges are allowed. If marked, the parent port splits one kernel edge into two chains with distinct branch ends.

At every branch vertex choose two incident endpoints of one color c and the third of the other color. Each branch-end fragment has weight 2. The majority pair joins into a path of order 5, minority fragment into one of order 3, with signed contribution sigma(c)(E_5-E_3). The sum of the three endpoint charges sigma(color)v_2 is sigma(c)v_2, canceling exactly. Because chain endpoint fragments are distinct, joining at branch vertices creates no monochromatic cycle. Endpoint colors can be chosen independently of the other endpoint of each chain.

## Rooted-block closure

With a parent port there are E=3k+1 chains. Let q be the number of residue-zero chains. Piece order N=2k+1+sum N_e=2k+1+2(E-q) mod4. Thus q is odd when N=1 mod4 and even when N=3 mod4. Choose signs t_e on residue-zero chains (zero on the others) with total T=1 in the first case, 0 in the second.

Use weight 2 at every branch end and force each root-chain's branch-end color opposite its root-end color. If a correction delta is wanted, designate any chain between branch vertices (at least two exist), give it first endpoint red and last blue and use the interface with d=t_e w+delta. Each branch has at most one root-chain incidence and one designated-chain incidence fixed, so its remaining colors can be chosen to ensure both colors. Other chains use ordinary interfaces with the chosen signs; color swaps preserve sign flexibility. All branch charges cancel.

At the parent port, mixed colors with red weight f=p-1 in {1,2,3} and blue weight2 yield an open red path of order p. The blue closed path has order3, and root contribution v_f-v_2-E_3=-E_p. Both-blue root edges of weight2 yield a red singleton and closed blue path order5, with contribution -2v_2-E_5=-2E_3+E_5. Consequently all (p,-E_p+T w), p=2,3,4, and (1,-2E_3+E_5+T w+delta), delta in D, are realizable.

If N=1 mod4, choose p=2,3 with T=1 and p=1 with delta=-E_2+E_3+E_4-E_5. These give (2,(0,1,0,-1)), (3,(1,0,0,-1)), (1,(0,0,1,-1)), exactly F_0. If N=3 mod4, T=0 gives the three neutral -E_p profiles and p=1 vectors (0,-2,0,1),(-1,0,-1,1),(0,-1,-2,2) using delta=0,-E_2+2E_3-E_4,E_3-2E_4+E_5 respectively. These constitute F_4. This proves closure in the same existing sixteen families.

## Top-level closure

Induct bottom-up over the rooted block tree using the small-block, arbitrary-cycle, and above long-kernel closure lemmas. Every order-1 child is flexible. If the root is a small leaf, close with the original complementary terminal lemma.

If the root is a long-kernel block without a parent port, E=3k and total order N=2k+sum N_e is 0 mod4. Thus q is even. Use ordinary interfaces at both ends with weight 2, choose signs with T=0, and at every branch use a two-versus-one coloring. Branch cancellation gives total signed difference zero, and all components have orders 2,...,5. Equal counts by order give isomorphic spanning linear forests. This completes the theorem.

General connected Wormald and the unrestricted four-edge question remain open. In particular bare large bridgeless cubic graphs without attached pieces and nonqualifying short noncycle chains other than the bare-subgraph extension below are not covered.

## Extension: arbitrary bare tree and cycle components (Agent 2)

A **bare edge** is a chain consisting of a single edge between branch vertices, with no internal vertices. Replace the preceding type-(iii) hypothesis by the following: the spanning subgraph of bare edges in the suppressed cubic kernel has each connected component a tree or a simple cycle, and every nonbare chain (including both parent-port chains, if present) satisfies the eight-flexible-child hypothesis. Isolated branch vertices are permitted in the bare subgraph. Then the same global four-edge isomorphic-forest theorem holds. There is no additional condition on the number, sizes, or arrangement of the bare trees and cycles, or on a parent port lying on a long kernel edge. This includes the earlier bare-matching extension.

### Local charges for alternating bare runs

Write U=2E3-E5, v2=E3-E5, w=E2+E3-E5 and
```
d1 = -E2+E3+E4-E5
d2 = -E2+2E3-E4
d3 = E3-2E4+E5 = d2-d1
B  = E4-3E3+E5 = -w-d2
C  = -E4-2E3+2E5 = -w-d1.
```
The d_i are the three nonzero members of D in the interface lemma.

All long-chain branch-end fragments have weight two. For a color c and a branch vertex with no incident bare edge of color c, its one or two long ends of color c contribute, including their endpoint charges, sigma(c)(E3+v2) or sigma(c)(E5+2v2), both sigma(c)U. Thus we can account relative to one baseline sigma(c)U per vertex per color, which cancels after summing the colors.

A monochromatic bare run of length one with exactly one attached long fragment gives a path of order four, and contributes, relative to the baseline for its two branch vertices, sigma(c)(E4+v2-2U)=sigma(c)B. A run of length two with exactly one attached long fragment gives a path of order five, and contributes sigma(c)(E5+v2-3U)=sigma(c)(-5E3+3E5). The latter charge minus sigma(c)B is sigma(c)C. All these components are paths of order at most five. Their fragments cannot join to a second bare run through a long chain, since its endpoint fragments are distinct.

The bare components admit these constructions:

- **Nontrivial path.** Alternate the bare-edge colors, choose either traversal direction, and at each vertex except the terminal vertex assign one long end the color of the outgoing bare edge. At an internal vertex the only long end gets that color. At the initial endpoint choose either of its two long ends for the outgoing color; its other end has the opposite color. At the terminal endpoint both long ends have color opposite to the last bare edge. Each bare edge therefore has exactly one attached long fragment and every vertex has both colors. The relative charge is zero for an even-length path and ±B for an odd-length path (choose the alternating phase).
- **Even cycle.** Alternate colors, choose either cyclic traversal direction, and assign each vertex's one long end the color of the outgoing bare edge. Each bare edge has exactly one attached long fragment. The total relative charge is zero.
- **Odd cycle.** Choose two consecutive edges of the same color c, and alternate all remaining edges so the neighboring runs have opposite color. There is one double run and an even total number of runs, half in each color. At each switch vertex assign the long end the color of the outgoing run in either cyclic traversal direction. At the central vertex of the double run assign the long end the opposite color. Each run gets exactly one attached long fragment at its initial switch. All branch vertices have both colors. The equal numbers of opposite run signs cancel the B contributions, leaving sigma(c)C. The color c can be chosen arbitrarily.
- **Isolated branch vertex.** Use the original two-versus-one rule, yielding zero relative charge.

For the path and cycle constructions, a useful freedom holds **with the charge sign of every component already fixed**: any one specified long incidence at a branch vertex can be given either color. At an internal path vertex reverse traversal if necessary; at a path endpoint make it the initial vertex and choose which long end is attached. At an even-cycle vertex reverse traversal. For an odd cycle choose its double-run center away from the specified vertex, then reverse traversal if necessary. Odd bare cycles have length at least three because G is simple. At an isolated vertex use either two-versus-one pattern. Choices on distinct bare components are independent. The certificate below supplies the same freedom for the general tree targets.


### Exact bare-tree interface certificate

The preceding alternating path construction generalizes to **every subcubic bare tree**, including vertices with three bare incidences, by a finite-state certificate. For a tree T on n branch vertices, regard each missing incidence up to degree three as a labeled long-end fragment of weight two. For every specified missing incidence, either color can be prescribed, while realizing:
- charge 0 if n is odd;
- either charge ±B if n=2;
- either charge ±C if n is even and n>=4.

Moreover, in both even-order cases there is a leaf whose two long ends have opposite colors. Their labels may be exchanged without affecting charges, component orders, or other incidence colors. Call such a leaf swappable.

All charges are expressed in the basis (w,d1,d2). For a monochromatic closed component with n_b branch vertices and a attached long fragments, the path has order n_b+2a. Its relative charge before applying the color sign is E_(n_b+2a)+a v2-n_b U. The complete allowable table is:
```
(n_b,a)    charge
(1,1),(1,2) (0,0,0)
(2,0)       (-1,-1,-1)
(2,1)       B=(-1,0,-1)
(3,0),(3,1) (-2,-1,-1)
(4,0)       (-3,-1,-2)
(5,0)       (-4,-2,-2)
```
There are no other valid components: each color degree is one or two and the order is at most five.

Root the bare tree at the vertex of the specified incidence, so the root has at most two children. A nonroot subtree has its parent edge red, for normalization. Its state (n_b,a,d,f) records the open red component's number of branch vertices, number of attached long fragments, signed charge d of all closed components, and a Boolean f requiring an already realized swappable leaf. Bound n_b+2a<=4 (the parent must add at least one more vertex), a<=1 (the open component has only one endpoint other than the parent-facing end), and each coordinate of d to [-3,3]. These bounds only discard colorings. There are six possible (n_b,a) pairs, 7^3 charges, and two flag values, giving 4116 states.

Combine zero, one or two child states by choosing the color of each child edge; a blue child uses the sign reversal of its closed charge. If there are k children, the number of local long incidences is s=2-k at a nonroot and s=3-k at the final root. Choose r red incidences, 0<=r<=s (require r>=1 at the final root for the specified red incidence). Both color degrees, including the red parent edge at a nonroot, must be one or two. Each color component at the vertex combines the vertex, its long ends of that color, and child open components of that color. At a nonroot, close the blue component using the table, and keep the red one open within the stated bounds. At the final root close both components by the table. The new flag is the disjunction of child flags and the condition s=2,r=1, which is precisely a swappable bare leaf. A true flag also realizes the same state without a flag requirement; retain both bits but when combining a state with a true flag there is no need to repeat its weaker copy. Every transition is a valid tree coloring because the bare graph is acyclic and color degrees and component weights are checked.

The [standalone exact verifier](../im-results/block4-certificate/bare-tree/check.cpp) saturates subset-minimal reachable state sets separately for four subtree-size categories: n=1, n=2, odd n>=3, even n>=4. Categories of a parent are obtained from one plus the sum of child sizes using their smallest representatives. Union over transitions is monotone under inclusion of child sets. Discarding a superset retains a sufficient subset for the inductive proof. The verifier also directly checks the final antichains are closed under all unary and binary transitions and that every final-root operation contains the desired charge(s), with true flag for the even categories. The leaf case is checked explicitly.

Reproduce:
```sh
g++ -O3 -std=c++17 check.cpp -o baretreecheck
./baretreecheck
```
Final exact output:
```
CLOSED states 4116 processed 76 nodes 80 antichain 1 1 27 47 checks 7886 finalchecks 3002 cache 537288
```
There are 76 retained sets, and 3002 direct closure/target checks over the final antichains. By structural induction, the trimmed profile set of every rooted binary tree contains a final representative of its category: leaf is covered, and monotonicity plus the unary/binary checks give the induction. At any boundary root the final-root operation on its child representatives attains all required signs with a specified red incidence. Color exchange gives the same targets with a specified blue incidence. This proves the unbounded bare-tree interface lemma, including the swappable-leaf property. The finite computation does not enumerate tree sizes.

### Global charge choices

Let m be the total number of bare edges and q the number of nonbare chains of residue zero. The signs t_e on those chains remain independently selectable, even with a correction; their sum T ranges from -q to q in steps of two. A mixed-color chain with both endpoint weights two realizes any ±di as an additive correction, by choosing orientation and, for a negative correction, swapping colors. This applies also to a weight-two parent chain; the correction leaves both endpoint fragments intact.

Let A be the parity of the number of two-vertex bare trees and L the parity of the number of other even-order bare trees plus odd bare cycles. Then m mod 2 = A+L mod 2. Pair odd components within each type with opposite signs. When A=1 we may choose the unpaired two-vertex tree contribution ±B, and when L=1 the unpaired larger even tree or odd cycle contribution ±C. Let R denote their total (zero if no unpaired component).

**Root block.** There are 2k branch vertices and 3k-m long chains. The order residue is 2k+2(3k-m-q), so m+q is even. Choose R,T and the single correction K by the following exact table:
```
(A,L)   R       T    K
(0,0)   0       0    0
(1,0)   B       1    d2
(0,1)   C       1    d1
(1,1)   B-C     0    d3
```
The parity of q permits every listed T, and R+T w+K=0 in each row, since B=-w-d2, C=-w-d1 and B-C=-d3.

If a correction is required and there is more than one bare component (counting isolated branch vertices), connectedness supplies a long edge joining distinct components. The single-incidence freedom gives opposite colors at its ends independently, regardless of their fixed charge signs. If there is just one bare component, it is a spanning tree or cycle. A spanning bare cycle has even length because the cubic kernel has even order, and its row needs no correction. A spanning tree has even order and its charge is realized with a swappable leaf by the certificate. Choose either of the leaf's two long incidences; its other endpoint is distinct (the kernel is loopless). Swap the leaf's two long-end labels if needed to make the chosen chain mixed, without changing any charges. Thus the root always closes.

**Nonroot block.** There are 2k+1 marked vertices and 3k+1-m long chains. Its order N has residue 2k+1+2(3k+1-m-q); hence m+q is odd iff N=1 mod 4. Write Z=w for N=1 and Z=0 for N=3. The required residual after branch accounting is X=Z+delta, where delta=0 for all mixed root profiles, delta=d1 for the F0 singleton (N=1), and delta in {0,d2,d3} for the F4 singletons (N=3).

Indeed, mixed root colors with red fragment weight f=p-1 and blue fragment weight two give (p,-E_p+X), and both root ends blue of weight two give (1,-2E3+E5+X), by the earlier root-end accounting independent of branch-end colors.

The following table chooses R+T w=Z+s, with correction K=delta-s. Every K is zero or one of ±d1, ±d2, ±d3:
```
(A,L)   delta          s      K
(0,0)   any            0      delta
(1,0)   0              d2     -d2
        d1             d2     -d3
        d2             d2     0
        d3             d2     -d1
(0,1)   0              d1     -d1
        d1             d1     0
        d2             d1     d3
        d3             -d1    d2
(1,1)   0              d3     -d3
        d1             -d3    d2
        d2             d3     d1
        d3             d3     0
```
For (0,0) take R=0 and for (1,1) take R=±d3 as listed, with T=1 if N=1 and T=0 if N=3. For (1,0) choose R=-B=w+d2 and T=0 if N=1 or -1 if N=3. For (0,1) choose R=-C=w+d1 and the same T, except in its delta=d3 row (only N=3) choose R=C=-w-d1 and T=1. All signs and T are available by the parity relation. This proves the algebraic profile closure using at most one correction.

### Realizing a correction together with the parent interface

It remains to realize the color assignments while keeping both parent chains long. Their branch endpoints are distinct because the kernel is loopless.

For a singleton root profile both root colors are blue and both fragment weights are two. For a mixed profile with f=2, both weights are also two. In either case, choose a blue root chain and use single-incidence freedom (from the tree certificate or cycle construction) to make its branch end red. It is then mixed and can carry any needed correction. The other weight-two chain allows either color at its branch end. If no correction is needed, no particular branch color is necessary.

For a mixed profile with f=1 or 3, the root chain with red fragment of weight f must have a blue branch end. If K=0, prescribe this at either endpoint using single-incidence freedom. If K is nonzero:

1. If the branch endpoints of the parent edge belong to different bare components, prescribe blue at one branch endpoint and red at the other. Put the red root fragment of weight f on the former chain and blue root fragment of weight two on the latter; the latter is mixed and carries K.
2. If both endpoints belong to the same proper bare component, prescribe blue at one for the f chain. Choose a long kernel edge joining this component to a different component, which exists by connectedness. It is not the parent edge. After fixing the first component's incidence colors, prescribe the opposite color on the other component's endpoint. This mixed branch-to-branch chain carries K.
3. If both endpoints belong to a single spanning bare component, a spanning cycle has even length and hence (A,L)=(0,0), so mixed profiles have K=0. A spanning tree has even order: prescribe blue at one parent-chain branch end while realizing the target charge with a swappable leaf, as certified. If the other parent-chain branch end is red, it already supplies the mixed weight-two correction chain. Otherwise both branch ends are blue. If the swappable leaf is neither parent endpoint, swap its two long-end labels if needed to make either incident long chain mixed (neither is a parent chain), preserving the required blue parent incidence. If the swappable leaf is a parent endpoint, swap its two long-end labels to make its parent-chain branch end red; the other parent-chain branch end remains blue, since the kernel is loopless. Place the red root fragment f at the still-blue branch end, and the blue root fragment of weight two at the now-red end; that chain carries K. This exhausts the spanning-tree cases. If both parent endpoints are internal path vertices, their long colors are opposite or equal depending on the parity of their positions. For opposite colors use the same parent-chain correction. For equal colors reverse traversal if needed so both are blue, and assign f to either. Neither long edge incident with the initial path endpoint is the parent edge, so choose one and use the initial endpoint's freedom to make it mixed, carrying K.

Every required correction and root profile is therefore realizable with the existing H=8 interface targets. Branch charges, the root-end contribution and the closed path differences have exactly the stated values. The old F0/F4 induction, small-block and cycle closures, and top-level terminal closing lemma apply without alteration.

### Scope

The bare subgraph may now be any disjoint union of arbitrary finite trees and simple cycles, including bare degree-three vertices in arbitrarily large tree components. Bare connected components with cycles and branches, short nonbare chains failing the interface hypothesis, and unrestricted large bridgeless graphs remain outside this extension. This is a sufficient class for the four-edge isomorphic version, not a full solution of the connected conjecture. Independent review and novelty assessment pending. The only new finite-state certificate is the bare-tree interface checker above; the long-chain H=8 certificate is unchanged.

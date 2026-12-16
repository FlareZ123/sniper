# Four-edge Wormald decompositions for arbitrarily large cubic kernels with long chains and bare trees and unicyclic components

**Status:** candidate partial theorem; exact finite-state interface certificate and mathematical graph construction. Independent review and novelty assessment pending.

## Theorem

For bare-free kernels, the complementary [four-attachment theorem](five-attachment-kernel-theorem.md) improves the branch-to-branch threshold to four and the parent-port threshold to seven by global orientation reconfiguration and split-incidence interfaces. Its weighted certificate also proves the full score-eight interface used throughout this theorem (families 7,8,9,13,14,15 count twice when individually certified). The bare-component extensions below retain their original hypotheses.

Let G be finite, simple, connected, cubic, and have order divisible by four. Delete all bridges and root the resulting block tree. The parent port of a nonroot block is the vertex incident with its bridge toward the root. In a noncycle block with degree-three vertices, mark all its degree-three vertices and also the parent port if present. A chain is a maximal path between marked vertices with only unmarked degree-two vertices internally. Each such internal vertex has an attached child piece (the side of its child bridge away from the block).

Assume every nonroot block is (i) of order at most seven, including singleton forks, (ii) an arbitrary simple cycle, or (iii) a noncycle block with degree-three vertices in which every chain contains at least eight internal vertices whose attached child piece has order 1 mod 4. The root may be a small leaf block (order <=7, one adjacent bridge), or a block satisfying (iii) without a parent port. Then G admits two isomorphic spanning linear forests with all paths of length <=4.

The [cactus extension](cactus-bare-component-theorem.md) further admits arbitrary bare cactus components, with any number and lengths of cycles, without an extra parent-port restriction.

There is no bound on kernel size, graph order, chain length or treewidth. The condition is sufficient, not necessary. The extension below also permits bare subgraphs whose components are arbitrary trees, simple cycles, or the admitted unicyclic components described below, without any additional parent-port restriction. It extends the [unrestricted cycle theorem](four-edge-unrestricted-cycles.md), using its sixteen trimmed profile families F_i and residues r_i. A child is *flexible* if it realizes a family F_i with i!=1. Every order-1 child is flexible by induction because family 1 has residue 3. The proof needs only eight flexible children per chain.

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

The bare subgraph may now be any disjoint union of arbitrary finite trees and simple cycles, including bare degree-three vertices in arbitrarily large tree components. The hairy-cycle extension below covers some bare connected components with cycles and branches. Other such components, short nonbare chains failing the interface hypothesis, and unrestricted large bridgeless graphs remain outside this extension. This is a sufficient class for the four-edge isomorphic version, not a full solution of the connected conjecture. Independent review and novelty assessment pending. The only new finite-state certificate is the bare-tree interface checker above; the long-chain H=8 certificate is unchanged.

## Extension: bare cycles with pendant bare leaves (Agent 12)

The bare subgraph may also contain **hairy cycles**: a simple cycle of length at least three with a single pendant bare leaf attached to each vertex in an arbitrary chosen subset. Exclude only the shape consisting of a four-cycle and exactly one pendant leaf. Components with no pendant leaf are the simple cycles already covered. All nonbare chains retain the existing eight-flexible-child condition, including the parent chains. There is no bound on the cycle length or on the number of such components. This adds cyclic bare components containing degree-three vertices, not just trees and simple cycles.

### Hairy-cycle charge lemma

For each specified missing incidence, either color can be prescribed while realizing each of the following charges:
* If the number of bare vertices is even, charge 0.
* If the number is odd and the component is a triangle with two pendant leaves, either charge ±B.
* For every other admitted odd hairy cycle, either charge ±w.

Here the charges, fragment weights, and basis (w,d1,d2) are as in the preceding bare-tree section. Since a unicyclic component has as many bare edges as vertices, its charge parity agrees with its bare-edge parity. The statement prescribes one missing incidence, not simultaneous arbitrary colors at all incidences.

### Exact finite-state proof of the lemma

A missing incidence is either at a cycle vertex without a leaf, or at a pendant leaf. In the latter case mark the cycle vertex adjacent to the leaf; otherwise mark the cycle vertex with the specified incidence. Remove the marked vertex temporarily and traverse the remaining cycle vertices in order. Each traversed vertex has exactly one side incidence. Its local option is a virtual long fragment (n,a,d)=(0,1,0) when no leaf is present, or a pendant leaf with pending red parent edge, having either (1,0,0) or (1,1,0). These options are realized by respectively two blue long ends or one red and one blue long end at the leaf. Both have zero closed relative charge, as follows from the component table above. Swapping colors changes the sign of d and the orientation of the pending component.

Normalize the marked vertex's external incidence (or its edge to the marked leaf) to red. The traversal state is (c0,c,f,g,n,a,d): c0 is the first cycle-edge color, c is the current cycle-edge color, (f,g) is the held first run's bare-vertex and attached-fragment counts (f=0 means not yet held), (n,a) is the active run's counts, and d is the signed relative charge of all closed components, in the (w,d1,d2) basis. Neither first nor active run yet contains the marked vertex. Start with both possible c0=c and zero counts. A side option (u,v,e) with color s adds signed charge sigma(s)e. Use the component charge table Q(n,a) from the bare-tree section.

At a traversed vertex, if the outgoing cycle-edge color equals c, the side incidence must have the opposite color: close its component of counts (u+1,v), add its signed charge, and increment n. If the outgoing color changes to 1-c, either side color s is legal. End the old run with counts (n+1+u*[s=c], a+v*[s=c]), and start a new run with counts (1+u*[s!=c], v*[s!=c]). The first ended run is held without adding its charge; later ended runs must occur in Q and are charged with sign sigma(c). In either transition, bound the unfinished run weight n+2a and the first held run weight f+2g by four, since each must eventually acquire another bare vertex. Bound each coordinate of the running d by three in absolute value. These trimming restrictions discard possibilities only. Every retained transition realizes a legal partial coloring: at each vertex both colors occur and degrees are at most two. Paths on the cycle cannot close into a monochromatic cycle because closing requires a switch.

At the marked vertex reject states with no switch, and reject both incident cycle edges red (the external red incidence would make degree three). If both cycle incidences are blue, join the first and final runs with the marked vertex into a blue component (f+n+1,g+a), leaving the red singleton open. If they are opposite, the marked vertex adds one bare vertex to each run; close the blue component and keep the red one open. In each case the blue component must occur in Q. If the specified incidence is at this cycle vertex, add one red long fragment to the red open component and require its counts to occur in Q. If the specified incidence is at the pendant leaf, connect the open cycle profile to that leaf in either orientation. Give r in {1,2} of its two long ends red, including the specified one, check both color degrees in {1,2}, and close both color components using Q. The result is a valid realization with the specified incidence red. Global color exchange gives the blue specification because the required charge set is sign-symmetric.

The standalone [certificate](../im-results/block4-certificate/hairy-cycle/check.py) builds the reachable finite state space and exact transitions for the two-letter alphabet (no leaf / leaf). A word of length l-1 describes the nonmarked vertices of an l-cycle. For l=3,4 check every word and both possible marked-vertex types, excluding pure cycles and the four-cycle with one leaf. For l>=5, retain subset-minimal reachable sets grouped by (length capped at 4, parity of the number of no-leaf letters, whether a leaf letter occurs). The total vertex parity equals 1 plus that letter parity if the marked cycle vertex has no leaf, and equals the letter parity if it has a leaf. In the former case require at least one leaf in the word. Check every relevant final reachable set for charge zero or both signs of w as required. These target predicates are monotone under inclusion. At termination, explicitly check every retained set's target and that each one-letter extension contains a retained representative of the correct group. Induction on word length then proves the target for all words, with no upper length cutoff.

Reproduce with Python 3, without optimization flags disabling assertions:
```sh
python3 im-results/block4-certificate/hairy-cycle/check.py
```
The execution on 2026-11-30 gave 36,100 automaton states, 18 small rooted-word checks, 372 retained subset representatives, and 744 direct final closure checks, all passing. This is an exact finite-state certificate plus a mathematical graph correspondence, not a census of bounded-size graphs. No graph-level Lean formalization is claimed.

### Global gluing with hairy-cycle components

Keep A and L as the parities of the B-type and C-type components in the earlier proof, now including odd triangle-with-two-leaves components in A. Each odd hairy cycle of the other admitted types contributes an independently selectable ±w, even with one prescribed incidence. Let h count those components. Replace q by q'=q+h in the earlier global charge tables, since the q residue-zero chains and h components provide independently selectable ±w terms. The total bare-edge parity is A+L+h modulo two, so the same parity relations hold with q': for the root A+L+q' is even; for a nonroot it is odd iff N=1 mod 4. Pair B and C components as before. Every algebraic row and every single correction remains valid with this replacement.

For a proper bare component the lemma supplies exactly the old single-incidence freedom at its already chosen charge sign. Consequently all correction-placement arguments between distinct components go through unchanged. If a single hairy-cycle component spans the kernel, it has even order (the cubic kernel has even order), so A=L=h=0 and no correction is needed at a root or in any mixed nonroot profile. For singleton nonroot profiles, both parent ends have weight two and blue root color; prescribe red at one branch end to realize any needed correction, exactly as in the earlier proof. Thus the previous rooted-family induction and terminal closing lemma prove the claimed enlarged subclass.

The excluded four-cycle with one leaf is a limitation of this charge lemma, not a counterexample to a four-edge decomposition. Different missing incidences can require different charge types. This hairy-cycle proof alone does not cover general attached bare trees; the following extension handles arbitrary such trees on cycles of length at least five. Components with multiple cycles, short nonbare chains, and general bridgeless graphs remain unresolved. Independent review and novelty assessment pending; no original problem is claimed solved.

## Arbitrarily branching unicyclic bare components (Agent 12)

**Extension.** The bare subgraph may also contain arbitrary unicyclic components whose unique cycle has length at least five. The attached bare trees may have arbitrary order, shape and depth. Even-order unicyclic components have charge 0; odd pure cycles have charges ±C as before; an odd cycle with exactly one attached two-vertex path has charges ±B; every other odd nonpure component in this extension has charges ±w. Every listed charge is realizable with either color prescribed at any one missing incidence. The earlier hairy-cycle certificate still covers its stated small-cycle cases.

### Effective weights and profiles

In the basis (w,d1,d2) let Q(p)=E_p-pU and V=2U+v2. The four Q values, for p=2,3,4,5 respectively, are (-1,-1,-1),(-2,-1,-1),(-3,-1,-2),(-4,-2,-2), and V=(2,1,1). A monochromatic path with n bare vertices and a attached long fragments has weight p=n+2a and unsigned relative charge Q(p)+aV. Thus all attached fragments can be counted in advance without tracking their number on unfinished paths. In a rooted piece with pending red bare parent edge let the open red path have weight p<=4 and a attached long fragments; the remaining paths have signed relative charge d. Put e=d+aV and z=e+Q(p+1). A profile is (p,z). A virtual long fragment has p=2,e=V,z=0. For a real child, swapping colors negates its effective charge e and changes its open-path color. These formulas retain exact charge information.

At a rooted tree vertex with k child pieces there are s=2-k free long incidences (the pending red bare parent edge occupies the remaining incidence). Choose a profile (p_i,z_i) and color c_i for each child; choose r of the s long incidences red. The pending edge counts in red degree but not weight. Both color degrees must be 1 or 2. If a,b are the resulting red and blue path weights including this bare vertex (weight 1 in each color), require a<=4 and 2<=b<=5. The new profile is (a,z), where

z = sum_i sigma(c_i)(z_i-Q(p_i+1)) + (2r-s)V - Q(b) + Q(a+1).

All paths stay acyclic because the children are disjoint and joined at a new vertex. If the pending incidence is actually a prescribed red long fragment, close by adding it, giving charge z-Q(p+1)+V+Q(p+2) provided p<=3. Color reversal handles a prescribed blue incidence. Trimming |z_j|<=2 only discards choices.

The Python checker saturates minimal profile families by rooted-tree order category 1,2,odd>=3,even>=4. The category transition is determined by representative sizes 1,2,3,4. Monotone unary and binary joins and explicitly verified final closure prove coverage by induction on the actual tree. It retains 19 sets (1,1,7,10). Restricting to |z_j|<=1 and minimizing within each category leaves 17 sets. Each contains a template of the right parity among the six fixed real-tree templates F1,...,F6 in the checker. F0 is the virtual long fragment. The unique order-two rooted tree realizes F1, as seen directly from the tree join, needed for the special case below.

### Cycle core and ancestry certificate

If the prescribed incidence is at a cycle vertex, mark it; otherwise mark the cycle vertex whose attached tree contains that incidence. Temporarily remove the marked vertex. Traverse the other cycle vertices in order. Each has one side incidence, either a virtual long fragment F0 or an attached rooted tree represented by F1,...,F6. Normalize the first cycle edge red (both overall color choices are considered on closure). State (c,f,l,D') records current color, held first run weight (0 until first switch), active run weight, and effective accumulated charge. Let H(0)=0 and H(t)=Q(t+1) for 1<=t<=4. If D is the sum of signed closed Q contributions and signed effective side charges, then D'=D+H(f)+sigma(c)H(l). Initialize c=f=l=0 and D'=0. On continuing color c, the side must have color 1-c; add sigma(1-c)z to D and increment l. On switching, choose side color s, add sigma(s)(z-Q(p+1)) to D, set ended weight t=l+1+p*[s=c] and new weight u=1+p*[s!=c]. At first switch hold t<=4 as f; later close t in 2,...,5 and add sigma(c)Q(t). Require active weight <=4 and |D'_j|<=3. Every retained transition is a valid partial coloring.

At the marked vertex reject a monochromatic cycle (f=0). If both cycle incidences are red, reverse all colors: their common blue path has weight f+l+1 and the red open path has weight 1. If the incidences differ, both orientations are legal; both runs gain the marked vertex, giving red and blue weights f+1,l+1 or l+1,f+1. Require red weight <=4 and blue weight 2,...,5; subtract Q(blue weight) from the oriented D and add Q(red weight+1) to obtain the rooted profile. The first and final runs are distinct because a switch occurred. No monochromatic cycle remains.

For cycle lengths >=5, the C++ core checker groups reachable subsets of the 17,150-state automaton by word length capped at 4, order parity including the marked vertex, and whether any letter denotes an attached real tree. The transition adds a bare vertex and the parity of its side tree. Subset-minimization and explicitly checked final closure prove coverage for all lengths. If the marked vertex itself has the prescribed incidence and there is at least one attachment, charge closure gives zero for even order and both signs of w for odd order. For the exceptional odd cycle with exactly one attached order-two path, a separate alphabet {F0,F1} restricted to precisely one F1 proves both signs of B as well. The cycle core without side attachment is also retained; pure cycles themselves use the earlier analytic cycle lemma.

If the specified incidence lies in an attached tree, root the unicyclic piece toward this incidence. Starting at the marked cycle vertex, the unique ancestry path adds vertices one by one, each with at most one additional rooted tree child. Each addition is exactly the rooted-tree join above. If the core already has another attachment, use the nonpure core profile families directly as ancestry seeds. If the core is pure, first use the 17 size-aware tree templates and track the number of off-cycle vertices capped at three. At count one, check zero or ±w by parity; at count two, check zero if even and ±B if odd (the only possible attachment of order two is the two-vertex path); at count >=3 check zero or ±w by parity and pass the resulting sets to unrestricted ancestry closure. This generates 138 additional seeds. Thereafter only parity is needed. For every retained family verify the required root charges and closure under the seven ancestry transitions (no additional tree or one of the six templates). Induction along the actual ancestry path proves the required charges at every specified incidence. The exceptional two-vertex attachment does not enter unrestricted closure before count three.

### Reproduction and consequence

From the problem directory, with assertions enabled and shell pipefail:

```sh
cd im-results/block4-certificate/unicyclic
g++ -O3 -std=c++17 check.cpp -o check
set -o pipefail
./check core | python3 tree-seeds.py | ./check ancestry
```

The [C++ checker](../im-results/block4-certificate/unicyclic/check.cpp) and [Python checker](../im-results/block4-certificate/unicyclic/tree-seeds.py) passed on 2026-11-30: general core 5652 final sets, special core 34 final sets, rooted trees 19 sets, 17 size-aware templates, 138 pure-core seeds; final ancestry closure 173 even and 199 odd minimal sets and 2604 explicitly checked transitions. The core has 1,70,1,140 minimal output families in the four terminal groups. This is exact induction closure, not bounded-order sampling. Independent review and novelty assessment pending.

Global gluing is exactly the hairy-cycle extension: each odd unicyclic component contributes to the B, C or w count according to its type, with sign freely selectable and one prescribed incidence. Its edge count equals its vertex count, so the same parity identity applies; increment q by the number of w-type components. If a single such component spans the kernel, its order is even and charge zero, so the spanning-component argument above applies. Arbitrarily branching trees on arbitrarily long cycles add no new correction cost. The full short-cycle extension below handles arbitrary branching on cycles of length three or four. General multicyclic components remain outside. The full Wormald and unrestricted bounded-length problems remain open.


## Full unicyclic extension: the charge type may depend on the prescribed incidence (Agent 12)

**Theorem (2026-11-30).** Every bare component may be an arbitrary tree or an arbitrary unicyclic graph, without any restriction on cycle length or on the attached trees. This includes the previously excluded four-cycle with one pendant leaf and arbitrary trees on triangles and quadrilaterals. All other strong-chain and parent-port assumptions are unchanged. The extension also applies to the mixed bare/short-chain theorem.

The crucial weaker interface is sufficient: for each specified missing incidence of an odd-order unicyclic component, at least one of the three sign-symmetric charge pairs {+/-w}, {+/-B}, {+/-C} can be attained with either prescribed color. The choice of pair may depend on the *location* of the incidence, but not on its color (by global color reversal). For even order the charge is zero with either prescribed color. There is no assertion of a single charge type common to every incidence. Long cycles and pure cycles already satisfy the stronger earlier lemma. It remains to prove the weaker interface for cycle lengths three and four.

### Short-cycle exact closure

Use the effective profiles (p,z), Q, V and rooted join of the preceding section. The six real-tree templates, plus virtual long fragment (2,0), suffice. The [standalone short-cycle checker](../im-results/block4-certificate/short-unicyclic/check.py) verifies their coverage via the exact monotone rooted-tree closure, with 1,1,7,10 retained sets in the four size categories. It then uses a direct cycle coloring, rather than a run transducer.

Remove the attachment at the marked cycle vertex 0, leaving a pending normalized red incidence there. At each of the other l-1 vertices choose a tree template or virtual long fragment and one of its profiles. Enumerate the 2^l cycle-edge colorings, excluding monochromatic cycles and those with both cycle edges at vertex 0 red. At any other vertex with equal adjacent cycle-edge colors the side incidence must have the opposite color, and with distinct colors either is permitted. These conditions enforce degree one or two in both colors at all cycle vertices, counting the pending incidence at vertex 0.

For each color take the connected components of its cycle edges, including singleton cycle vertices. Each has initial weight its number of vertices. Add the open weight of every side piece to the component containing its cycle vertex in that piece's chosen color, and add its signed effective charge e=z-Q(p+1) to the running vector. All these pieces are disjoint before attachment, so no additional monochromatic cycle is created. The red component at 0 is open: require weight a in 1,...,4. Every other component must have weight 2,...,5; add its signed Q of the weight. The resulting effective rooted profile is (a,e+Q(a+1)), with coordinates trimmed to [-2,2]. This is exactly the semantic profile of the expanded graph. Replacing the pending incidence by a prescribed red long fragment gives z-Q(p+1)+V+Q(p+2), as before.

There are 7^2=49 triangle and 7^3=343 quadrilateral template words. At every such core the terminal target is checked: zero if total bare order even, or both signs of at least one of w,B,C if odd. The parity is l plus the sum of the actual tree-side orders (virtual long fragments have order zero). For a specified incidence on the cycle this proves the interface directly.

If the specified incidence is outside the cycle, mark the cycle vertex whose tree contains it, then root along its unique ancestry path. Every step adds one bare vertex, with either no other tree or one side tree, and is the existing rooted join. The parity changes by one plus that side tree's order, regardless of its shape. Retain inclusion-minimal profile subsets by parity; check all core seeds are dominated, every retained set satisfies the terminal target, and every allowed one-step join contains a retained representative of the resulting parity. Since all transitions and the target are monotone in available profiles, these finite checks prove the interface for arbitrary ancestry depth and arbitrary attached trees.

Exact local output, with Python 3 assertions enabled:
    
    tree sets [1, 1, 7, 10]
    templates 7
    cycle 3 cases 49 core antichains [(4, {'0': 4}), (4, {'C': 1, 'B': 2, 'WBC': 1})]
    cycle 4 cases 343 core antichains [(12, {'0': 12}), (15, {'WB': 3, 'WC': 5, 'W': 1, 'WBC': 5, 'BC': 1})]
    CLOSED 109 [56, 50] 742

The final 106 representative sets and 742 direct closure checks prove the all-size claim; the finite calculation is not a bounded-size graph search.

### Global gluing without a uniform charge type

Preselect the **locations** where incidence freedom will be needed before selecting the charge types, signs, or the correction vector. This removes the earlier need for a uniform type. Every odd unicyclic component not selected for an incidence may choose a type at any of its missing incidences (one exists, since its total degree deficit is its order). For selected components, choose a sign-symmetric type guaranteed at the selected location. Color reversal shows the type is independent of which color will eventually be prescribed. Then use exactly the preceding global parity tables: A,L count the B,C types modulo two and h counts the w types. Their sum has the required bare-edge parity, because each unicyclic component has as many edges as vertices, and every odd component contributes precisely one type. Replace q by q+h. Thus the original tables select the signs and at most one correction K in {0,+/-d1,+/-d2,+/-d3}.

Here is a noncircular order of incidence-location choices. At a root with more than one bare component, choose any nonbare chain joining distinct components, and select its two incidences in advance. It can carry K even if K=0. After the types and signs are selected, prescribe opposite colors on its ends. The mixed interface admits either sign of each correction by reversal of traversal orientation. At a root with a single spanning unicyclic component the order is even, so its charge is zero and no correction is needed. A spanning tree continues to use the old swappable-leaf argument.

For a nonroot profile with both parent fragment weights two, choose a parent chain whose root color is blue and select its branch incidence for red, whether or not a correction will ultimately be needed. The other branch color is free. For a skew mixed profile (f=1 or 3), preselect the branch incidence facing the red root fragment for blue. If the two parent branch endpoints are in different components, select the other endpoint for red and designate its weight-two chain as the correction carrier. If they lie in the same proper component P, select a long chain leaving P for another component Q, and select its incidence at Q. Determine types and signs using these locations; color P with the already specified skew incidence; then give the selected Q incidence the opposite color from the now-determined P end. The chosen charge type at Q supports either color, so there is no circular dependence. If the bare component spans the kernel and is unicyclic, it has even order and zero charge, hence no correction is needed for skew mixed profiles. Spanning trees retain the original argument.

All other components and chain signs can be chosen independently. The correction carrier can also be designated if K=0, using its ordinary mixed interface. This yields exactly the old F0/F4 residuals and root closure. The same location-first modification works for mixed strong/weak chains: choose a strong intercomponent chain at root or a strong parent chain or strong chain leaving P in the respective nonroot cases. The weak signed balance is valid for any one or two fixed isolated incidences allowed by that theorem; it does not depend on the bare charge type choice. Hence every bare unicyclic graph is admitted in both the all-strong and mixed theorems.

This resolves the full short-cycle/attached-tree gap, but not general multicyclic bare components, short chains incident to nontrivial bare components, or the full connected Wormald conjecture. Independent review and novelty assessment pending.

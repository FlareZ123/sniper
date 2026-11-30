# Four-edge Wormald decompositions for arbitrarily large subdivided cubic kernels

**Status:** candidate partial theorem; exact finite-state interface certificate and mathematical graph construction. Independent review and novelty assessment pending.

## Theorem

Let G be finite, simple, connected, cubic, and have order divisible by four. Delete all bridges and root the resulting block tree. The parent port of a nonroot block is the vertex incident with its bridge toward the root. In a noncycle block with degree-three vertices, mark all its degree-three vertices and also the parent port if present. A chain is a maximal path between marked vertices with only unmarked degree-two vertices internally. Each such internal vertex has an attached child piece (the side of its child bridge away from the block).

Assume every nonroot block is (i) of order at most seven, including singleton forks, (ii) an arbitrary simple cycle, or (iii) a noncycle block with degree-three vertices in which every chain contains at least eight internal vertices whose attached child piece has order 1 mod 4. The root may be a small leaf block (order <=7, one adjacent bridge), or a block satisfying (iii) without a parent port. Then G admits two isomorphic spanning linear forests with all paths of length <=4.

There is no bound on kernel size, graph order, chain length or treewidth. The condition is sufficient, not necessary. It extends the [unrestricted cycle theorem](four-edge-unrestricted-cycles.md), using its sixteen trimmed profile families F_i and residues r_i. A child is *flexible* if it realizes a family F_i with i!=1. Every order-1 child is flexible by induction because family 1 has residue 3. The proof needs only eight flexible children per chain.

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

General connected Wormald and the unrestricted four-edge question remain open. In particular bare large bridgeless cubic graphs without attached pieces and nonqualifying short noncycle chains are not covered.

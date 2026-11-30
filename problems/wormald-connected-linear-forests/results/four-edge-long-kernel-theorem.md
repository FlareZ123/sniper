# Four-edge Wormald decompositions for arbitrarily large cubic kernels with long chains and bare matchings

**Status:** candidate partial theorem; exact finite-state interface certificate and mathematical graph construction. Independent review and novelty assessment pending.

## Theorem

Let G be finite, simple, connected, cubic, and have order divisible by four. Delete all bridges and root the resulting block tree. The parent port of a nonroot block is the vertex incident with its bridge toward the root. In a noncycle block with degree-three vertices, mark all its degree-three vertices and also the parent port if present. A chain is a maximal path between marked vertices with only unmarked degree-two vertices internally. Each such internal vertex has an attached child piece (the side of its child bridge away from the block).

Assume every nonroot block is (i) of order at most seven, including singleton forks, (ii) an arbitrary simple cycle, or (iii) a noncycle block with degree-three vertices in which every chain contains at least eight internal vertices whose attached child piece has order 1 mod 4. The root may be a small leaf block (order <=7, one adjacent bridge), or a block satisfying (iii) without a parent port. Then G admits two isomorphic spanning linear forests with all paths of length <=4.

There is no bound on kernel size, graph order, chain length or treewidth. The condition is sufficient, not necessary. The extension below also permits arbitrary matchings of bare kernel edges under a parent-port restriction only for certain odd matching sizes. It extends the [unrestricted cycle theorem](four-edge-unrestricted-cycles.md), using its sixteen trimmed profile families F_i and residues r_i. A child is *flexible* if it realizes a family F_i with i!=1. Every order-1 child is flexible by induction because family 1 has residue 3. The proof needs only eight flexible children per chain.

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

General connected Wormald and the unrestricted four-edge question remain open. In particular bare large bridgeless cubic graphs without attached pieces and nonqualifying short noncycle chains other than the bare-matching extension below are not covered.

## Extension: arbitrarily many bare kernel edges forming a matching (Agent 2)

The long-chain hypothesis can be relaxed substantially. Here a **bare edge** is a chain consisting of a single edge between branch vertices, with no internal vertices. In any block of type (iii), allow a set M of bare edges forming a matching of the suppressed cubic kernel; all other chains still satisfy the eight-flexible-child hypothesis. For a nonroot block with odd m=|M|, require that at most (m-1)/2 distinct bare edges meet the two branch endpoints of the kernel edge containing the parent port. There is no extra restriction for even m or for a root block without a parent port. In particular the parent restriction is automatic for m>=5. Then the same global four-edge isomorphic-forest theorem holds. The matching can have unbounded cardinality; there is no bound on the kernel's size or treewidth.

The proof uses the preceding interface lemma unchanged. Put
```
b = E2 - 4 E3 + 2 E5,
d1 = -E2 + E3 + E4 - E5,
d2 = -E2 + 2 E3 - E4,
d3 = E3 - 2 E4 + E5 = d2 - d1.
```
The exact identity is **b + w + d1 + d2 = 0**. This is the mechanism for accommodating odd numbers of bare edges.

**Local accounting.** Color every bare edge in its minority color at both endpoints, and color the other two incident chain ends at each endpoint in the opposite color. The bare edge is then an isolated monochromatic P2, and the other color creates two P5s (one at each branch vertex). The four long-chain endpoint charges have total -4 sigma(c) v2 for bare color c, while the closed components contribute sigma(c)(E2-2E5). Hence their total is sigma(c)b. The contributions for unmatched branch vertices cancel as before. All components remain paths of order at most five: the bare edges are isolated in their own color, and each long chain has two disjoint endpoint fragments. The matching condition ensures the local assignments never overlap.

Let m=|M| and let q be the number of nonbare chains of residue zero. For these chains the signs t_e remain independently selectable, even with a correction chosen (orient the chain from the red end for +di, or from the blue end and swap colors for -di). Thus their total T can be any integer between -q and q of parity q.

**Root block without a parent port.** There are 3k-m long chains and 2k branch vertices. The total order is 2k+2(3k-m-q) mod 4, so m+q is even. If m is even, choose equally many red and blue bare edges and T=0. No correction is needed.

If m is odd, color (m+1)/2 bare edges red, all others blue, and take T=1 (q is odd). Let S be the endpoints of the red bare edges. It is a nonempty proper vertex set of the kernel, unless the kernel has two vertices and one bare edge, handled next. Since the kernel is bridgeless, at least two edges cross this cut. Both are long chains, because each bare edge has both endpoints on the same side. Choose two such distinct chains and assign blue at their S ends, red at their other ends; the latter is automatic for a blue bare endpoint, and otherwise is a free choice. Each unmatched vertex receives at most two prescribed red ends, so its remaining incidence can be colored to ensure both colors occur. Use +d1 and +d2 on the two selected mixed chains. The total closed difference is b+w+d1+d2=0. This proves the top-level closure for a proper S.

**Theta-kernel exception removed.** If the kernel has two vertices and one bare edge, its two other chains are long. Let the bare edge be red, majority at the first branch and minority at the second. Color one long chain red at the first branch and blue at the second, and the other blue at both. The red closed path through the bare edge and the first chain's red fragment has order four, while the blue components at the branches have orders three and five. The long endpoint charge is -2v2, so the residual is b'=E4-E3-E5-2v2=E4-3E3+E5. Since b'+w+d2=0, q is odd, and the mixed chain permits +d2, take T=1 and that correction. Every path again has order at most five. Thus there is no top-level exception.

**Nonroot block.** There are 3k+1-m long chains, including the two parent-port chains. Its piece order N is 2k+1+2(3k+1-m-q) mod 4, so m+q is odd exactly when N=1 mod 4. We retain the original desired interface profiles: mixed root colors with red fragment weight f=p-1 (p=2,3,4), blue fragment weight two, giving (p,-E_p+X); both root ends blue of weight two give (1,-2E3+E5+X). Here X is the residual charge after all branch cancellation, including bare edges. We require X=w for mixed profiles when N=1, X=w+d1 for its singleton, X=0 for mixed profiles when N=3, and X in {0,d2,d3} for its three singleton profiles. These are precisely the old F0 and F4 families.

If m is even, balance bare colors and take T=1 when N=1 or T=0 when N=3. For a mixed profile no correction is needed; choose the balanced bare colors so that at least one root-neighbor is unmatched or incident with a red bare edge (always possible when m>0, by coloring an incident bare edge red). Choose this neighbor for the red root fragment if f=1 or 3, so its required blue branch end is permitted. For a singleton correction, if nonzero, only one mixed branch-to-branch chain is needed. If m>0 the cut between endpoints of one bare color and the other vertices has at least two crossing edges in the kernel. At most one is the parent kernel edge, so there is at least one remaining long branch-to-branch chain to designate for the correction. If m=0 simply select any branch-to-branch chain. Both parent chains have weight two in the singleton case, so either branch-end color is allowed. Thus even m imposes no parent-port restriction.

If m is odd, choose (m+1)/2 blue bare edges and (m-1)/2 red ones, assigning red to every bare edge incident with either endpoint of the parent kernel edge. This is possible under the stated bound. Then the bare contribution is -b=w+d1+d2. Take T=0 when N=1 (q even), T=-1 when N=3 (q odd). The required further corrections for the two residues and profiles are:
```
N=1: mixed    -d1-d2; singleton(w+d1)  -d2.
N=3: mixed    -d1-d2; singleton(0)     -d1-d2;
     singleton(d2) -d1; singleton(d3)  -2d1.
```
Every row needs at most two individual corrections, each either -d1 or -d2. Let S be the endpoints of the blue bare edges. The bare-color assignment ensures S is proper and neither parent-port chain crosses this cut. Bridgelessness supplies two distinct long branch-to-branch cut edges. On the selected edges set red at S and blue outside S. This is consistent with all matched endpoints and allows the required negative corrections. At most two ends at any unmatched branch vertex are fixed by these choices.

It remains to ensure compatibility with the parent-port interface. The two root chains end at distinct branch vertices outside S (the kernel is loopless). Each is either unmatched or incident with a red bare edge, in which case its long-chain end is already blue. In a mixed-root profile with f=1 or 3, the non-weight-two chain requires its branch end opposite its red root end, hence blue. The other root chain has weight two at both ends and permits either color at its branch end. Choose which root chain gets f so that the prescribed blue branch end does not conflict with two already prescribed ends of that same color at its branch vertex: only one unmatched vertex can have two correction incidences, because there are at most two selected correction chains and each has only one unmatched end. A matched red-bare neighbor already permits the required blue end. The other root-neighbor is therefore available. In a mixed profile with f=2 or a singleton profile, both root chains allow arbitrary branch-end colors. All remaining unmatched branch incidences can now be completed with both colors at every vertex, including when two ends were prescribed the same color. The even-m case was addressed separately above.

The branch-end charges still cancel independently of the root-end choices. The root contribution is therefore exactly the preceding formula with X as constructed. The resulting profiles realize F0 or F4 as needed. Induction over the block tree and the old small-leaf closing argument prove the extension. No additional finite-state claim is required: every correction used is an existing target of the exact H=8 interface certificate.

**Scope.** This is a sufficient condition for a strictly larger class than the all-long-chain theorem, not a resolution of the general connected conjecture. For instance, take a bridgeless cubic kernel with a perfect matching, leave its matching edges bare, and place at least eight qualifying child attachments along every remaining kernel edge. The root theorem applies whenever the order is divisible by four. The only additional parent-port constraint occurs for odd m=1 or 3: for m=1 no bare edge may meet the parent-edge endpoints; for m=3 at most one distinct bare edge may meet them. Bare edges meeting at branch vertices, arbitrary short nonbare chains, these remaining small-m parent-port cases, and bare large bridgeless graphs are still open under this approach. Independent review and novelty assessment remain pending.

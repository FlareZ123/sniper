# Four-edge Wormald decompositions for arbitrarily large cubic kernels with long chains and bare matchings

**Status:** candidate partial theorem; exact finite-state interface certificate and mathematical graph construction. Independent review and novelty assessment pending.

## Theorem

Let G be finite, simple, connected, cubic, and have order divisible by four. Delete all bridges and root the resulting block tree. The parent port of a nonroot block is the vertex incident with its bridge toward the root. In a noncycle block with degree-three vertices, mark all its degree-three vertices and also the parent port if present. A chain is a maximal path between marked vertices with only unmarked degree-two vertices internally. Each such internal vertex has an attached child piece (the side of its child bridge away from the block).

Assume every nonroot block is (i) of order at most seven, including singleton forks, (ii) an arbitrary simple cycle, or (iii) a noncycle block with degree-three vertices in which every chain contains at least eight internal vertices whose attached child piece has order 1 mod 4. The root may be a small leaf block (order <=7, one adjacent bridge), or a block satisfying (iii) without a parent port. Then G admits two isomorphic spanning linear forests with all paths of length <=4.

There is no bound on kernel size, graph order, chain length or treewidth. The condition is sufficient, not necessary. The extension below also permits arbitrary matchings of bare kernel edges without any additional parent-port restriction. It extends the [unrestricted cycle theorem](four-edge-unrestricted-cycles.md), using its sixteen trimmed profile families F_i and residues r_i. A child is *flexible* if it realizes a family F_i with i!=1. Every order-1 child is flexible by induction because family 1 has residue 3. The proof needs only eight flexible children per chain.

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

## Extension: arbitrary bare kernel matchings (Agent 2)

The preceding theorem holds with a set M of bare edges (chains consisting of a single edge between branch vertices) forming an arbitrary matching of the suppressed cubic kernel. Every other chain, including both parent-port chains, must satisfy the eight-flexible-child hypothesis. There is no additional restriction on the root, matching size, or location of the parent port.

### Local accounting

Let b=E2-4E3+2E5, b'=E4-3E3+E5, d1=-E2+E3+E4-E5, d2=-E2+2E3-E4 and d3=d2-d1=E3-2E4+E5. These d_i are the nonzero elements of D in the path-interface lemma. The key identity is b'+w+d2=0.

For a bare edge of color c, either use the **ordinary pattern**, making c the minority at both ends, or the **modified pattern**, making c the majority at exactly one chosen end. The ordinary pattern joins two opposite-color fragments of weight two at each endpoint into a P5, leaving the bare edge itself a P2. Its four endpoint charges and closed components contribute sigma(c)(-4v2+E2-2E5)=sigma(c)b. In the modified pattern, one long-chain end at the majority vertex has color c and the other has opposite color; both long ends at the minority vertex have opposite color. The bare edge extends its color-c fragment into a P4, and the opposite color gives a P3 and a P5. Its total contribution is sigma(c)(-2v2+E4-E3-E5)=sigma(c)b'. All components remain paths of order at most five because long chains have disjoint endpoint fragments and bare edges are a matching. Unmatched branch vertices cancel by the original two-versus-one rule.

Write m=|M| and q for the number of nonbare chains of residue zero. Their signs t_e can be chosen independently even when a correction is used. Their total T ranges from -q to q in steps of two. A mixed-color chain with both fragment weights two supplies any +di when oriented from red, or -di when oriented from blue with colors swapped. This also applies to a parent chain with both weights two: the correction contributes to closed difference without changing its endpoint fragments.

### Root block

With 2k branch vertices and 3k-m long chains, the total order is 2k+2(3k-m-q) mod 4, so m+q is even. If m is even, balance red and blue ordinary bare edges and take T=0, with no correction.

For odd m, color (m+1)/2 bare edges red and (m-1)/2 blue, modify just one red edge and take T=1 (q is odd). Let S be the endpoints of the red bare edges. If S is proper, choose a long chain crossing S, with its S-end blue and outside end red. Its outside end is already red at a blue bare edge or freely assignable at an unmatched vertex. Choose the modified red edge and its changed incidence so as not to change the S-end of this correction chain: at each bare endpoint two long incidences are available, so this is possible. All unmatched vertices can complete their colors with both colors present. Use +d2 on the mixed chain. The residual b'+w+d2 vanishes.

If S is the entire kernel, there is no blue bare edge or unmatched vertex, hence m=1 and the kernel has two vertices. Modify the sole red bare edge at one endpoint; one long chain is red there and blue at the other vertex, the other long chain blue at both ends. Use +d2 on the mixed chain and T=1. The same cancellation applies.

### Nonroot block

There are 3k+1-m long chains and 2k+1 marked vertices, so N=2k+1+2(3k+1-m-q) mod 4; m+q is odd iff N=1 mod 4. Mixed root colors with red fragment weight f=p-1 and blue fragment weight two yield (p,-E_p+X); both root ends blue of weight two yield (1,-2E3+E5+X). Here X includes the residual bare charge, T w and corrections. The root contribution follows by adding the root-end charges and blue closed root component independently of the colors at branch ends. If f=1 or 3, the red root chain requires a blue branch end. If both weights are two, either branch-end color is permitted.

The target F0 profiles for N=1 require X=w for mixed profiles (p=2,3) and X=w+d1 for the singleton. The target F4 profiles for N=3 require X=0 for mixed profiles (p=2,3,4) and X in {0,d2,d3} for singletons.

**Even m.** Balance ordinary bare colors and take T=1 if N=1, T=0 if N=3. Mixed profiles require no correction. Choose the balanced bare colors so at least one parent-edge branch endpoint is unmatched or has a red bare edge (if both are matched, m>=2 and at least one incident bare edge can be red). Use this root chain for f=1 or 3; its branch end can be blue. For a singleton correction, if m>0 take the cut between endpoints of one bare color and remaining vertices. The bridgeless kernel has at least two crossing edges, at most one containing the parent port. Thus there is a long branch-to-branch chain whose ends can be colored opposite, forced at matched endpoints and freely assignable at unmatched endpoints. When m=0 choose any branch-to-branch chain and prescribe opposite colors; there is one since the loopless cubic kernel has at least three edges. Singleton root chains have weight two and allow all branch-end colors compatible with local rules. This realizes all even-m profiles.

**Odd m.** Color (m+1)/2 bare edges blue and the remainder red. Modify one blue edge, leaving all others ordinary, so the bare contribution is -b'=w+d2. Take T=0 when N=1 (q even) and T=-1 when N=3 (q odd). The needed further corrections are:
- N=1: mixed -d2; singleton(w+d1) -d3.
- N=3: mixed -d2; singleton(0) -d2; singleton(d2) 0; singleton(d3) -d1.
Thus at most one negative correction is needed.

Let S be the endpoints of the blue bare edges. If S is proper, select a long branch-to-branch edge crossing S, excluding the parent kernel edge; this is possible by bridgelessness, as at least two kernel edges cross and at most one contains the parent port. Set red at its S-end and blue outside S. Its outside end is forced blue at a red bare edge or can be prescribed blue at an unmatched vertex.

For a mixed profile with f=1 or 3, if either parent-edge branch endpoint is outside S, assign the exceptional red root fragment to that chain (its branch end can be blue, since the endpoint is unmatched or has a red bare edge). Modify any blue bare edge at a long incidence different from the correction incidence. If both parent-edge endpoints are in S, choose one of them as the modified endpoint of its blue bare edge, and make its parent-chain incidence blue; use that parent chain for the red fragment of weight f. The correction chain is not a parent chain, so its red S-end is preserved. For f=2 and singleton profiles simply choose any modification avoiding the correction incidence. At unmatched vertices at most two ends have prescribed colors (one correction and one f=1 or 3 chain), leaving a feasible two-versus-one assignment. All other branch ends and weight-two root chains can now be colored as required. Supply the prescribed correction on the selected mixed chain.

If S is the entire kernel, m=1 and the kernel has two vertices. The parent port splits one of the two long kernel edges. Modify the blue bare edge at one vertex, making its parent-chain incidence blue and the other long incidence red. Both long incidences at the second vertex are red. For a mixed root profile assign the red root fragment of weight f to the parent chain with blue branch end. The other parent chain has blue root end, red branch end and both weights two, and supplies the needed negative correction. For a singleton both root ends are blue, so the same parent chain supplies its negative correction. Use no correction if zero is required.

This gives F0 or F4 for all matching sizes and all parent-port locations on long chains. The previous small-block and cycle closures, block-tree induction and terminal closing lemma apply unchanged. No new finite-state claim is needed: every correction used is an existing target of the H=8 certificate.

### Scope

This is a strictly larger sufficient class: for example any bridgeless cubic kernel with a perfect matching can leave its matching edges bare while meeting the qualifying-attachment condition on the other chains. The theorem permits arbitrarily many bare edges and arbitrary kernel size/treewidth. Adjacent bare edges, arbitrary short nonbare chains, and bare large bridgeless graphs remain outside this proof. The general connected conjecture remains open. Independent review and novelty assessment pending.

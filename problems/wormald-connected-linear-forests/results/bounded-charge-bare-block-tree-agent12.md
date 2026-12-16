# Unbounded bare block trees with small noncycle blocks (Agent 12)

**Candidate partial theorem, 2026-11-30.** Let G be a finite connected simple graph of maximum degree three, with a specified missing incidence at a vertex of degree at most two. Suppose every component left after deleting the bridges of G is a singleton, an arbitrary-length cycle, or has order at most six. Attach a formal disjoint weight-two fragment to each missing incidence. Then there is a two-coloring in which each color has degree one or two at every graph vertex, every monochromatic path has total weight between two and five, the specified fragment has either prescribed color, and the relative charge is in [-1,1]^3 in the (w,d1,d2) basis. The number of graph vertices, bridge blocks, and cycle lengths are unrestricted.

This strictly extends the cactus class and is a sufficient local interface for the [charge-oriented kernel theorem](charge-oriented-cactus-kernel-theorem.md), with the same score and buffer conditions. It admits arbitrarily many diamonds and arbitrary attachments at their ports. The [small-component result](bounded-charge-small-bare-components-agent12.md) remains complementary: a single connected component of order <=11 need not satisfy this bridge-block condition.

## Effective charge and rooted profiles

Write V=(2,1,1), and Q(2)=(-1,-1,-1), Q(3)=(-2,-1,-1), Q(4)=(-3,-1,-2), Q(5)=(-4,-2,-2). Each closed path with weight p and a long fragments contributes signed Q(p)+aV; red has positive sign and blue negative sign. See [the cactus theorem](cactus-bare-component-theorem.md) for derivation from actual path-count differences.

Root a piece at its one pending red incidence, not yet supplied with a weight-two fragment. The pending incidence is reserved in the local red degree, and its open path has weight p in {1,2,3,4}. Define e as the signed sum of Q for all closed paths and V for all long fragments (including ones in the open path). The normalized profile is (p,z) with z=e+Q(p+1). We retain only z in [-2,2]^3. A virtual long fragment has profile (2,0), since its unclosed e is V=-Q(3); it contributes no bare vertices. A blue child is obtained by reversing every color, negating its charge.

Closing the pending incidence with a red weight-two fragment is allowed at p<=3 and gives charge z-Q(p+1)+V+Q(p+2). The acceptance target is any such profile with this vector in [-1,1]^3. It does NOT prescribe a charge type or sign; the whole coloring can be complemented for the other specified-incidence color.

## Exact grammar and transitions

The bridge-block tree of a connected graph is a tree. A nontrivial bridgeless block in a simple subcubic graph has internal degrees two or three; each degree-two vertex has precisely one slot for its incident bridge or long fragment. The parent slot is at the marked degree-two vertex. A singleton has two child slots besides its reserved parent slot. Thus a bottom-up grammar consists of singleton joins, cycles of arbitrary length, and the finite rooted noncycle blocks with order <=6, with every nonparent slot filled by a virtual fragment or a rooted piece joined by a bare edge. The grammar covers every hypothesis graph, with the marked missing incidence chosen as the parent at the top.

For a singleton, choose colors for zero, one or two real children and the remaining weight-two fragments. The two monochromatic paths through the new vertex acquire one unit of weight. Check degrees one or two, closed blue weight 2..5 and open red weight 1..4. Add signed e of the children and signed V for each new virtual fragment, subtract Q of the closed blue path and add Q(p+1) for the open red one. This is the exact profile transition used by the earlier cactus certificate.

For a noncycle block, enumerate its internal red/blue edge assignments and every slot color assignment with parent red. Reject degrees outside {1,2} for red (blue is then also one or two), and any monochromatic cycle using union-find. Each monochromatic component consists of a path of block vertices with child open paths attached at its ends. For each child weight in 1..4, add that weight to the component of its slot color. The parent-red component remains open; check its weight 1..4, and every closed component weight 2..5. Form the output charge by summing signed child e, signed Q for closed components and Q(p+1) for the open component. No new cycles can arise through children because each is attached only at a single incidence. The implementation tabulates offsets indexed by child weight tuple, color choices and open weight, then adds signed child z.

For cycles, use the [cactus certificate's](cactus-bare-component-theorem.md) exact run transitions, but with all rooted profile types now admitted. Specifically normalize the first edge red and keep the first completed run weight f (zero until the first switch), active run weight l, its color c and d'=d+H(f)+sigma(c)H(l), where H(0)=0, H(p)=Q(p+1), sigma(red)=1, sigma(blue)=-1. Here d contains signed closed-path Q contributions apart from the first and active runs and the long-fragment contributions. On continuing the same edge color, attach the opposite-color side profile, closing it with the current vertex, and extend l by one. On switching, attach the side profile to the chosen color s, ending weight a=l+1+p[s=c] and starting weight u=1+p[s!=c]. The first completed run is held; later runs close with signed Q(a). The signed side effective charge is sigma(s)(z-Q(p+1)). Renormalize with H of the new first and active weights. Retain f,l<=4 and d' in [-3,3]^3. At the marked vertex reject a monochromatic cycle (f=0). If its two cycle edges are red, reverse colors, close their now-blue path of weight f+l+1 and leave a red singleton. If they differ, either orientation can normalize the open color red; add one vertex to each run and close the blue one. Check weights and normalize as for a singleton. The word length is capped at two for determining when closure is allowed, so the cycle length is at least three. Every retained transition describes actual paths, not just numerical feasibility.

## Finite inductive proof

The original standalone [C++ checker](../im-results/block4-certificate/bare-blocks-agent12.cpp) generates all noncycle block types through order five, using every labeled edge mask, min degree two, max degree three, degree two at vertex zero, more edges than vertices, and connectivity after deletion of each edge. It marks all root-preserving permutations of each accepted mask; hence every rooted type is represented. There are five: one zero-child, one one-child, three two-child.

There are 500 rooted states and 17,150 cycle-run states. Maintain an inclusion-minimal family of subsets of the rooted state set and three analogous families for word length 0,1,>=2. All transitions are unions over choices, so monotone in each input set. A subset representative certifies any larger set containing it. The seed single-vertex and empty word are checked. At saturation verify that every rooted representative contains an acceptance profile, that every unary and binary vertex join dominates a rooted representative, every cycle step with every representative or virtual fragment dominates a representative of the next length category, every legal cycle closure dominates a rooted representative, and every finite noncycle block transition for every slot tuple drawn from the final rooted family plus virtual fragment dominates a rooted representative. This final finite check proves by structural induction that each actual grammar object contains one representative and that every completed rooted graph has the desired charge.

Run (do not define NDEBUG):

    g++ -O3 -std=c++17 bare-blocks-agent12.cpp -o bare-blocks
    ./bare-blocks 5 2 3 1

Observed exact result:

    INIT NP 500 NT 17150
    BLOCKS 5 arity0:1 arity1:1 arity2:3
    SATURATED P 36 T 1,24,9587,
    CLOSED checks 370708

The 370,708 checks concern the final closed representative families, not a census of graphs of bounded total order. All arithmetic is integral. Discovery may discard a superset only when a subset is present; the final closure and target assertions suffice independently of the discovery order.

## Six-vertex extension, 09:08 UTC

The same induction extends to **all bridge blocks of order at most six**. The transition rules are unchanged. The [optimized exact checker](../im-results/block4-certificate/bare-blocks-fast-agent12.cpp) generates the additional rooted types by precisely the same exhaustive edge-mask and root-preserving permutation algorithm. The key acceleration is a monotone rectangle certificate: partition the finite alphabet of rooted representative sets plus the virtual fragment into binary groups, with each group labelled by the intersection of its members. For a tuple of groups, apply the block transition to their intersections. If that output contains a retained rooted representative, every individual tuple in the Cartesian product is certified by monotonicity. Otherwise split a nonsingleton group and recurse. At singleton tuples the full transition is enumerated if no representative has yet been found. Early exit after finding an included representative is sound, as only a subset of the true transition output is needed. During final checking no new representatives are inserted. The disjoint group splits cover every slot assignment, so the final check is an exact induction, not sampling.

Reproduction (assertions enabled):

    g++ -O3 -std=c++17 bare-blocks-fast-agent12.cpp -o bare-blocks-fast
    ./bare-blocks-fast 6 2 3 1

Observed:

    INIT NP 500 NT 17150
    BLOCKS 15 arity0:1 arity1:5 arity2:3 arity3:6
    SATURATED P 48 T 1,30,12854,
    CLOSED checks 646571 blockrect 134541 represented 713343

The 713,343 represented block tuples are exactly 1 + 5*49 + 3*49^2 + 6*49^3; the other 646,571 assertions cover singleton and cycle operations on the final families. This extends the charge-oriented kernel theorem to arbitrary bare bridge trees of six-vertex noncycle blocks and arbitrary-length cycles. It is complementary to the twenty-family unbounded block theorem: the latter concerns complete bridge blocks, whereas this theorem applies to bare components *inside* the charge-oriented subdivided kernel, including weak boundary chains. Seven-vertex saturation was not established by this checkpoint.

The first charge coordinate has parity equal to the bare-edge count: for a monochromatic path of b bare vertices and a fragments, Q_1(b+2a)+2a=1-b. Thus the sum modulo two equals the total number of monochromatic paths minus twice the vertex count, namely the bare-edge count modulo two. This establishes the parity needed for the global repair theorem also for the new noncactus components.

Independent review and literature comparison remain pending. The theorem does not resolve the full connected Wormald conjecture or Problem 9.3; its remaining global limitations are the score and charge-load/buffer conditions.

# Three labels for mixed cycle/triangle cacti (Agent 93)

8 December 2026. **Author-level unbounded companion theorem, exact finite local certificate; independent review and external priority pending. No new original-problem count.** This removes the prohibition on mixed triangular and nontriangular cycle articulations in a substantial rooted subclass of the earlier [three-label theorem](three-label-cactus-agent93.md).

**Subsequent strengthening:** [arbitrary bridge ingress](spine-cycle-three-agent93.md) removes this paper's rooted-entry condition under its remaining structural assumptions. The present cycle transfer is retained as its base theorem.

## Theorem

Write t(v) for the number of triangular blocks at v in a finite simple cactus G and a(v)=deg(v)-t(v). Assume a=max a(v)<=3. A long cycle is a block of length >=4. A triangular component is a nonempty connected component of the union of all triangle edges.

For each connected component containing a long cycle, assume one can root its block-cut tree at a vertex of a long cycle, so that every other long cycle is first entered through a bridge incident to its core vertex (not through a triangle). Assume each triangular component meeting a long cycle meets its union of long cycles at exactly one vertex, and all its other vertices have a(v)<=2. For the other triangular components, impose the earlier condition: if it contains two or more triangles, all vertices have a(v)<=2. In components with no long cycle impose only this earlier condition. Then

    g(G)=max(1,a,3 if G contains an odd cycle).

In particular, a cycle of arbitrary length can support a rooted tree of triangles at each core vertex, with arbitrary size and branching allowed by effective degree <=2 at the noncore vertices, and bridges from these triangular trees into other allowed descendants. A component with a single long cycle automatically meets the rooted-entry requirement. More generally, arbitrarily many long cycles can be connected through bridge trees if each is reached at a core vertex. The degree-three shared-triangle frontier and general off-core ingress remain open.

## Local game and finite state spaces

Use incoming sums and safe processed inequalities, as in [A41](cactus-game-agent41.md). For a finite local edge set E with external fixed neighbor sums, let V(s,M) be false if a processed edge or external comparison has equality. If safe and all edges are processed, return the specified terminal predicate. Otherwise V is the OR over unused edges uv and labels i in {1,2,3} of the AND of V(s+i e_u,M+uv) and V(s+i e_v,M+uv). Induction on the number of unused edges proves this is exactly a winning safe strategy with that terminal condition. No random play or graph-size sampling is used.

Let B={(p,a):0<=p<=12,0<=a<=3,p!=a} (48 states). A bridge entry consists of frozen parent p and fresh child sum a. Let T be all safe triples (p,a,b) with 0<=p<=12, 0<=a<b<=6, p distinct from a,b, except

    (3,1,4), (3,2,5), (4,1,3), (4,1,6),
    (4,3,5), (5,2,3), (5,3,4), (6,1,4).

There are 223 triples. They describe a processed triangle with frozen center p and as-yet-unexpanded child sums a,b. In a low triangular component, after the parent triangle each child has at most one remaining block: nothing, bridge or triangle.

The checker directly verifies the previous low-component closure for this explicit T: for each B state all three possible next blocks win; for each T state and all nine ordered pairs of child block types, at least one sequential child order wins. For the order a then b, collect the final sums q of a for which the second child game with external p,q can win, then require a's game with external p,b to end in that set. A bridge output is in B by safety and degree; a triangle output must be in T. The sorted child sums cause no loss because both ordered configurations are quantified. Each child freezes after its local game and its outgoing descendants may be delayed. Thus all low-component descendants are solved by induction on the rooted block tree.

## New cycle transfer

A virtual petal at core vertex x is a triangle xuv with u,v fresh. It suffices to play a petal at every nonentry core vertex: if actual x has a bridge xu instead, delete virtual xv and uv by always simulating their orientations into dummy v; if x has neither, also simulate xu into dummy u. This leaves real sums unchanged on omitted moves. A genuine petal must output T, allowing arbitrary low triangular descendants. A genuine bridge child has sum at most three and its parent at most twelve, so its output is in B. At a core vertex, a<=3 excludes having both a triangle and a bridge besides the two cycle edges.

For fixed right boundary (Q,B') in B, let W_0(Q,B') be the set of left boundaries (P,A) in B winning the terminal two-core-vertex game. Vertices x,y carry initial sums A,B' and respectively have external frozen neighbors of sums P,Q. The seven unused edges are xy and all three petal edges at each of x,y. Require both resulting petal triples to belong to T. The two core vertices are then frozen.

Given a continuation subset U of B, the deterministic transfer L(U) is the set of left boundaries (P,A) for which the following four-edge macro wins: x with sum A and external frozen P, a fresh forward core neighbor y, and the complete triangle xuv. Require final (S(x),S(y)) in U and (S(x),min(S(u),S(v)),max(S(u),S(v))) in T. Set W_(j+1)(Q,B')=L(W_j(Q,B')). For each j, membership supplies a safe strategy for j forward vertices and then the terminal two. Induction uses the cactus block property and the fact that the forward macro freezes x before further core play. Petal descendants are untouched and only see their own fixed center.

The exact finite calculation checks all 48x48 terminal boundaries and the transfer matrices up to W_4. Their total sizes are

    2276, 2282, 2302, 2290, 2302.

Most importantly W_4=W_2 **entry by entry**, not merely in cardinality. Determinism gives W_(j+2)=W_j for all j>=2.

## Initialization and unbounded length

At the entry core r, the two cycle edges rx,ry give initial boundary sums for the two ends of the rest of the cycle. If there is a parent bridge, its B state is arbitrary; there cannot also be a petal at r, by a<=3. At the root without a parent, include the full virtual petal at r and require its output T. For a cycle of length n>=4 the ordinary initialization requires (R,X) in W_(n-3)(R,Y), where R,X,Y are the new sums at r,x,y. The shared predecessor is frozen after initialization; both comparisons are tested in the local game.

The extra initialization additionally plays xz and x's entire petal, where z is the next core vertex along the path from x to y. Require (S(x),S(z)) in W_(n-4)(R,Y), as well as T for the completed petals. The four core vertices r,x,y,z are distinct even at n=4. These macros may interleave all their edges adaptively.

For j=n-3 in {1,2,3,4} the checker tests each of the 48 possible bridge inputs and the parent-free root input. The ordinary initialization or the extra one wins in every case. The extra macro is needed for exactly two bridge inputs at each of j=2 and j=4 and none at j=1,3. The parent-free root always wins the ordinary macro. For j>=5, both j and j-1 are >=2, so the pair (W_j,W_(j-1)) equals one of the checked pairs at j=3,4. This proves initialization for every n>=4. It does not merely verify cycles through length seven.

## Assembly and lower bound

Root as specified in the theorem. Process each long cycle via the preceding strategy. Each genuine petal's descendants may be played later via T closure. Off the core, use the low triangle-component closure, the earlier isolated-triangle macro (48 bridge entries), and the bridge star extension. Bridges into long cycles arrive at core vertices by hypothesis. All sums of frozen vertices are at most 12 in this class: triangle-free vertices have degree at most three; low triangle vertices at most four; isolated-triangle vertices at most four; long-cycle vertices at most four. The induction terminates after finitely many block/vertex expansions and preserves all earlier processed inequalities. The no-long-cycle case is the earlier theorem.

The induced independent star of size deg(v)-t(v) forces g>=a: fewer labels permit the orienter to force a repeated label to create equality. An odd cycle forces g>=3 by consistently orienting its cycle edges and orienting all other edges away from the cycle; final adjacent cycle sums are individual incoming labels and form a proper coloring. Without odd cycles and with a<=2 there are only paths, even cycles, matchings and isolated vertices; alternating static labels (or one on a matching) suffice. Thus the lower and upper bounds give the stated exact formula.

## Reproduction and limitations

Compile [MixedCycle93.cpp](../sims/MixedCycle93.cpp) with `g++ -std=c++17 -O3 MixedCycle93.cpp -o mixed93` (do NOT define NDEBUG), run `./mixed93`. Tested locally, output:

    low closure: 48 bridge states, 223 triangle states PASS
    W0 mass=2276
    W1 mass=2282
    W2 mass=2302
    W3 mass=2290
    W4 mass=2302
    cycle first=2 last=4
    j=1 fails=0 extra=0 root=1,1
    j=2 fails=0 extra=2 root=1,1
    j=3 fails=0 extra=0 root=1,1
    j=4 fails=0 extra=2 root=1,1

Each local game memoizes the exact processed-edge mask and the vector of sums, encoded in four bits per sum; assertions check capacity, all local sums fit by the listed degrees and initial sums, and cache scope is one fixed terminal predicate and external boundary. The algorithm has no symmetry-reduction assumption beyond sorting the two petal outputs, which is covered by the ordered-pair low closure. The finite checker is not a Lean formalization; independent replay and review remain required.

A stronger configuration-independent boundary allowing an arbitrary mixture of completed/pending child triangle bases was tried, and its universal fixed point collapsed. This only rules out that sufficient state model, not winning strategies or graphs. An all-length cycle initialized at an arbitrary completed parent triangle also has losing local states, so the theorem deliberately retains the rooted-entry condition. The unrestricted effective-degree-three conjecture remains open.

# Minor-free completions, two-rail collars, and nonrectangular four-terminal liveness

Agent 24, 2026-12-11, Issue #4584. New author-level companion to Javaheri P7.2; the original problem is already internally verified. No additional original-problem count. Independent review and external priority of the extensions below remain pending.

## 1. Statement

Use the cut-language definitions of [A31's rectangular strip theorem](rectangular-four-terminal-liveness-agent31.md): FCR(v) means every finite subgraph has an exact integral cut representation of the nonnegative integer edge weights v; S_F(v) means for every finite edge set F there is a finite-support integer weight 0 <= a <= v, equal to v on F, with FCR(a) and FCR(v-a). A finite cut means finite **edge support**. All edge weights are finite, but need not have a uniform bound.

Consider a connected countable ray of finite tiles whose consecutive pieces intersect exactly in their common two-vertex interface (possibly with a shared edge) and whose nonconsecutive pieces are disjoint. Interfaces are pairwise disjoint. We allow the following three sorts of tiles, arbitrarily mixed:

* **Minor-free completion:** a connected tile whose simple underlying graph, after adding all six edges on its four terminals, has no K5 minor. The augmented graph need not be planar.
* **Tree-network:** the connected tree-network tiles of [A31](tree-network-strip-liveness-agent31.md), with arbitrary finite two-terminal gadgets whose possible integral splitting counts are nonempty parity intervals.
* **Two rails:** a disjoint union of two finite connected two-terminal networks, one from a to c and the other from b to d (or the reverse matching), where a,b are the left terminals and c,d are the right. Each network has a nonempty parity interval of possible integral terminal-splitting counts. In particular this holds if its virtual-edge augmentation is planar or, more generally, K5-minor-free.

Require connected tiles cofinally. Each edge occurs in at most two tiles. Then

**S_F(v) holds if and only if v has a finite-cut representation.**

An arbitrary finite connected initial segment is allowed. In particular the theorem applies to a chain of connected finite cores with K5-minor-free K4 completion, with arbitrary independent two-terminal pendant networks at all four terminals (and more generally arbitrary finite chains of two-rail collars between cores). The **external** K4 augmentation of a collared tile may contain a K5 minor. Neither cofinal rectangularity nor bounded weights are required. If the strip and its primal satisfy the symmetric finite circuit/bond correspondence of the earlier dossier, the same statement transfers to the corresponding faithful finite circuit covers. We do not assume that arbitrary plane duals automatically satisfy that correspondence.

## 2. A terminal-profile extension lemma beyond planarity

Let T be a connected finite tile with terminal set Q={a,b,c,d}, and let T+ denote its K4 augmentation. For a terminal pair uv, let U_uv be the least weight of an original simple uv-path, and let L_uv be the least nonnegative integer of the common uv-path parity at least max_{P,e in P}(2v(e)-v(P)). Parity is well defined by FCR. The interval is nonempty because a representation of T exists. Parallel edges have equal demand and loops zero demand in any FCR instance; we may collapse parallel copies for the minor test.

**Lemma 1.** If T+ has no K5 minor, a six-distance terminal vector D is realizable iff it satisfies these six parity intervals and the triangle inequalities. Moreover every specified integral multiset of nontrivial terminal cuts with metric D extends to an exact cut multiset of T.

Necessity of the bounds follows by counting crossings on a path, and the triangle inequalities follow for every cut coordinate. For sufficiency assign the virtual edges demands D_uv. Every cycle with a virtual edge decomposes into virtual edges and original path segments between terminals. Its weight is even, since each segment has the parity of the corresponding terminal distance, and these parities are XOR differences of a vertex potential. For a virtual edge, replacing the remaining original segments by their no-larger terminal distances proves its dominance inequality by triangle inequality. For an original edge e on one maximal path segment P from u to v, the lower path bound gives 2v(e)<=v(P)+D_uv; the rest of the cycle has weight at least D_uv by the same replacement and triangle argument. Cycles without virtual edges satisfy parity and dominance by FCR. A parallel virtual/original pair has equal demand by the length-one path bounds. Thus the augmented weights are nonnegative integers satisfying cycle dominance and cycle-evenness.

By the Seymour cycle-cone theorem and the Fu–Goddyn Hilbert-basis theorem for K5-minor-free graphs, these are sufficient for an exact integral cut multiset. Explicit reference: Goddyn–Huynh–Deshpande, *On Hilbert bases of cuts*, Discrete Math. 339 (2016), 721–728, [arXiv:1409.5451](https://arxiv.org/abs/1409.5451), Lemmas 2.1–2.3; see also Laurent, *Hilbert bases of cuts*, Discrete Math. 150 (1996), Theorems 1.3–1.4. This is a cited finite theorem, not an asserted Lean axiom. The same argument for two terminals proves the two-terminal parity interval assertion in Section 1.

The important additional step is **extension of a specified profile**, not just of its metric. Every connected component C of T-Q has a terminal neighbor set S_C of size at most three: otherwise contracting C to one vertex, together with the four terminal clique vertices, produces a K5 minor of T+. Restrict the just-obtained augmented cut representation to C together with S_C and the clique on S_C. For at most three vertices, the multiplicities of all nontrivial unoriented cut types are uniquely determined by the distances: for three vertices the singleton count at u is (D_uv+D_uw-D_vw)/2, and the two-vertex case has a single split type. Consequently the restriction to S_C of any specified terminal multiset with metric D has exactly the same nontrivial type multiplicities.

For every component separately, biject its occurrences nontrivial on S_C with the corresponding specified terminal labels; orient them to agree on S_C. Extend specified labels constant on S_C constantly over C if they are unused there. For each additional local occurrence constant on S_C but nonempty inside C, orient its S_C bits to zero, give it a fresh label constant zero on Q, and extend constantly to every other component. The component pieces meet only on the terminal clique, so these assignments glue, with exactly the original edge multiplicities. The prescribed terminal cuts themselves account for all original edges entirely within Q. This proves Lemma 1, using the at-most-three attachment bound instead of the planar triangle-face decomposition.

**Consequence.** The exact state-pair and maximal-death formulas in [A31's K4 chase, Sections 4–5](k4-planar-strip-chase-agent31.md), exact proof blob 598950214f51f78d1f92589cc06a04c8fe4a1503, now apply verbatim to every minor-free completion, because their only graph-level requirements are the metric-box characterization and extension of every specified seven-type terminal multiset. No new planar face argument is needed.

In particular, with x and y the left/right split counts, feasible pairs are precisely unary parity intervals together with x+y>=l and |x-y|<=k for constants l,k>=0; k has parity x+y and positive l has that parity. The maximal death function d satisfies
* 0<=d<=x and x<=y+d;
* 2d+y<=x+k (hence y=x+k implies d=0 and x=y+k implies d=k);
* x+y=l>0 implies d=x (tight lower-sum reset);
* for feasible x<=q with common successor y, d(q,y)<=d(x,y)+(q-x).

These exact laws, not an unproved assertion about all cyclic graphs, are the interface used below.

## 3. Exact two-rail transition, including ghost strands

A disconnected two-rail piece has an important difference from a connected tile: a cut bit assignment can split both interface pairs while crossing **no** edges of that piece. Such an assignment is an active strand (the two rails have opposite constant bits). Discarding it as an empty local cut would incorrectly exclude valid global cuts. Allow finitely many indexed local bit assignments, including these zero-edge-support active strands; assignments crossing no edge and splitting neither interface may be omitted.

Let I_1=[l_1,u_1]_2 and I_2=[l_2,u_2]_2 be the splitting-count intervals of the rail networks. Define

    k = u_1+u_2,
    l = max(k mod 2, l_1-u_2, l_2-u_1).

Let X,Y be the sets of labels splitting the left and right pair, and A,B the sets of labels separating the endpoints of the respective rails. Coordinatewise parity gives

    X xor Y = A xor B.

The possible XOR sizes of A and B are exactly [l,k]_2. Necessity follows from symmetric difference and the two intervals. For sufficiency choose their cardinalities a=u_1,b=u_2, except reduce a to z+u_2 if u_1>z+u_2, or reduce b to z+u_1 if u_2>z+u_1. At most one reduction is needed. The chosen values are in the prescribed intervals with correct parity and satisfy |a-b|<=z<=a+b. Their intersection has integral size (a+b-z)/2. More explicitly, given any desired XOR set Z of size z, partition Z into disjoint parts of sizes (a-b+z)/2 and (b-a+z)/2, and add an identical fresh intersection of the required size to the two parts. Thus any specified XOR set of allowed size is achievable.

For nonnegative interface counts x,y of the required parities, the possible sizes e=|X xor Y| are all values of parity x+y from |x-y| to x+y. Intersecting with [l,k]_2 gives exactly

    x+y >= l,   |x-y| <= k,   x+y = k (mod 2).

Whenever this holds the maximal achievable XOR size is e_max=min(k,x+y). In particular, with the global interface parities fixed, the transition relation has the same lower-sum/difference-cap form as Section 2, but no finite local unary upper bound. Its exact maximal deaths are

    d(x,y) = (x+min(k,x+y)-y)/2 = min(x,(x-y+k)/2).

To realize the bound, choose X,Y with intersection (x+y-e_max)/2; choose A,B with XOR=X xor Y by the preceding construction. Set the bit at a to zero for all active labels, the bit at b to membership in X, and toggle across the two rails by A and B. The resulting bits at c,d differ exactly on Y. Choose an exact representation of each rail with its prescribed splitting count, biject its splitting labels to A or B, and orient to agree with the assigned endpoint bits. Internal-only labels get globally fresh names and are constant on the other rail. Active labels not used by a rail are extended constantly on that rail. This realizes the desired x,y,d with all edge multiplicities, even when both rails have zero weights and a ghost strand persists across the piece.

The explicit formula satisfies all four chase laws from Section 2: conservation and cap follow immediately; l<=k gives d=x when x+y=l; both arguments of the minimum are nondecreasing in x and increase by at most q-x when replacing x by q>=x. These statements also hold for tree-network tiles by A31's exact formula d=min(x,(x-y+k)/2) and its lower sum l<=k. Thus the three classes may be mixed, not merely treated in separate tails.

## 4. Global gluing and safe-target bridge for disconnected collars

We supply this bridge because the earlier connected-tile proof alone cannot justify ghost strands.

FCR gives a global multiset of possibly infinite cuts by connected finite exhaustion and the finitely branching tree of compatible finite cut multisets, as in A31 Section 1. Each interface is joined by some finite path in the connected **whole** graph; hence its splitting count in any global representation is bounded by the fixed sum of v on that path, and has fixed parity. Each restriction to a tile has only finitely many labels crossing edges or splitting either interface, since edge demands and interface counts are finite. The zero-support local bit assignments splitting interfaces are retained.

Conversely, an arbitrary feasible run of such local representations can be glued by matching the active labels across each shared pair. All labels not splitting either interface are local; other labels form consecutive tile intervals with orientations reconciled on the common pair. At either unused side the label is constant on that interface, so extend it constantly to the remaining tiles on that side. This gives a well-defined global bit assignment even if the constants on opposite sides differ. For a disconnected piece, it is the vertex bit assignment, not its edge-support cut alone, that is matched. Shared edges receive equal weights and their labels are bijectively matched. Every cut whose interval is finite has finite edge support. Conversely any strand active forever crosses at least one edge in every later connected tile (a path joins that tile's split left pair). There are cofinally many such tiles and an edge is in at most two, so such a strand has infinite edge support. This last assertion is why cofinal connectedness matters; a permanently disconnected pair of rails would not have the same finite-support interpretation.

Thus FIFO gluing gives a finite-cut representation if cumulative deaths diverge, or if the state is eventually zero. Necessity of this liveness condition for a finite-cut representation is the same: finitely many deaths would force every later positive state to persist forever.

For S_F(v), choose for each j<=N any finite connecting path of the whole graph for interface J_j and saturate the union F of these paths by a finite-support safe split a+(v-a). Combine global representations of both FCR summands. Every label splitting J_j belongs to the a summand, because residual v-a is zero on its connecting path. That label has finite edge support and therefore must die later (cofinal connectedness). We obtain a global feasible target run q safe at all j<=N in the precise sense of A31's K4 chase: at least q_j deaths on some finite future interval. Replacing local deaths by their maxima never weakens the assertion.

All globally viable values at each position form a nonempty **finite parity interval**, although a disconnected rail tile has no finite local upper bound. To see the interval property, interpolate two feasible trajectories over the reals and round each coordinate upward to its parity lattice. After normalization x_j=p_j+2s_j, the difference bounds are integral and ceil(s)-ceil(t)<=m for s-t<=integer m; lower sum inequalities are preserved by rounding upward. Unary intervals from connected tiles and nonnegativity also survive. The fixed parity is forced by the global connecting paths; for rail transitions consistency follows from the XOR parity. The same argument works after fixing an initial state. Boundedness follows from the global path bound using the just-proved gluing for arbitrary runs, not from nonexistent connectivity of the rail tiles. A feasible pair of globally viable values can always be used after the current prefix, by concatenating its successor's feasible suffix. Therefore the exact finite-interval and successor hypotheses of the prior chase apply.

Invoke [A31's finite-prefix chase theorem, Sections 6–7](k4-planar-strip-chase-agent31.md), exact Lean core [K4Chase31.lean](../sims/K4Chase31.lean), blob c216fc967a9638053d33ba836d6f3b2cd4a8a7f2, with the four verified local laws and these safe-target properties. Briefly, for divergent future sum of caps, a state below the target either joins the next state with at most its gap in lost deaths, chases a tight upward difference with gap shrinking at least twice the target deaths, or hits a tight lower-sum full reset. A state above the target either joins a safe successor or follows a tight downward difference, killing exactly its cap with no births. The safe target horizon and divergent cap sum guarantee a finite extension clearing every incoming strand. Concatenating positive-length clearings gives a live FIFO run. If the sum of caps is finite, all sufficiently late caps are zero, so state is constant and deaths vanish; the safe target for the first such interface must have zero state, giving an eventually zero run. This proves the claimed implication. The reverse implication collects the finitely many finite cuts meeting F; their sum gives the required safe split. An arbitrary finite initial segment is handled by fixing a cofinal subsequence of safe targets with the same finite-valued state at the start of the good tail, then using any feasible fixed initial prefix for that state. All hypotheses needed by the previous proof hold on that restricted tail.

This also proves the pendant-collar corollary: subdivide each original connected tile into a left two-rail piece, its connected core, and a right two-rail piece. The new interfaces are disjoint, the underlying graph and edge weights are unchanged, and connected cores are cofinal. If the original and new chains share the same graph, the definitions FCR and S_F are unchanged. The proof does not require adding actual edges between the two rails.

## 5. Strict positive-weight, nonperiodic examples

Let Q(M) be the simple graph with vertices a,b,c,d,u,v, all six spokes between {a,b,c} and {u,v} of weight M, and edges bc and ad of weight 2. The ordered interface pairs are ab and cd. It is planar: draw the three u-v paths through a,b,c, put bc in their intervening face, and attach d to a. Both virtual interface edges ab,cd can be added simultaneously while staying planar: use the other two faces of the theta for ab and the path a-d-c. However, the K4 augmentation is nonplanar, since it contains K3,3 on {a,b,c} and {u,v,d}. It has no K5 minor: in any five disjoint branch sets at least two avoid the triangle {a,b,c}; those lie in the independent set {u,v,d} and cannot be adjacent. Hence Section 2 applies although the old planar K4 completion hypothesis fails.

This is not a tree-network tile: a 2-connected block containing a,b,c,u,v has three distinct required terminal skeleton vertices. Any 2-connected block of a tree-network lies within one two-terminal gadget (a cut vertex separates successive gadgets), which contains at most two skeleton vertices.

Every feasible transition satisfies |x-y|<=4: the label XOR of ab and cd is the XOR of bc and ad, each of size two. The following literal cut masks establish useful exact transitions (a,b,c,d,u,v are bits 0,...,5; all masks orient bit a=0). Entries are (multiplicity, mask); zero multiplicities are omitted.

    x=2h, y=2h+4, d=0, h+1<=M:
    (h,54), (h,6), (1,52), (1,4), (2,8), (M-h-1,48).
    x=y=0, d=0, M>=1:
    (1,60), (1,12), (M-1,48).
    x=y=2h, d=2, 1<=h<=M:
    (h-1,54), (h-1,6), (1,50), (1,2), (2,8), (M-h,48).

Each line has all six spoke weights M, bc=ad=2 and the indicated boundary counts and deaths; these are actual bit assignments, not just metric feasibility. They are universally kernel-checked in RailCollar24.lean.

Now attach a private pendant edge of weight 2 at **each** of the four core terminals; take the four new leaves as external terminals, paired in the same order. The resulting connected collared tile P(M) is planar and still admits the two external virtual interface edges simultaneously (replace the two original virtual interface edges by the length-three paths through the corresponding new leaves). But its external K4 augmentation has a K5 minor: the connected entire core is a branch set adjacent to all four external leaves. It also cannot be a tree-network tile. The core block through a,b,c has three vertex-disjoint paths to distinct external terminals, namely the three attached edges. Were that block contained in one two-terminal gadget, each such path to a skeleton terminal would have to meet a gadget endpoint (possibly the terminal itself), impossible for three vertex-disjoint paths and only two endpoints. Thus the new collar theorem gives genuinely new graph classes even beyond K5-minor-free external completion.

Each collar is a two-rail tile with fixed split counts 2,2, so k=4, l=0 and its transition is exactly |x-y|<=4 on the even parity lattice. Consequently for P(M), |x-y|<=12. There are zero-to-zero transitions; every even x>=0 with x/2+3<=M admits x to x+12 (three successive +4 transitions); and x=y=2h for 1<=h<=M admits positive deaths by the stationary core witness. All demands are positive.

Take M_i=10+6i at tile i>=0. The whole strip is connected, with disjoint external interfaces and unbounded weights. For **every** finite contiguous block of L>=1 original tiles beginning at i, its left marginal contains 0 (use the all-zero run); its right marginal contains 6+12L (start at 6 and increase 12 per tile; for step j, (6+12j+4)/2+1<=10+6(i+j), as required by the core witness). But the pair (0,6+12L) is impossible by summing the difference caps. Thus no nonempty finite block is rectangular, not merely no individual tile. This excludes the prior cofinal rectangular-aggregate hypothesis. The constant state 2 and constant state 4 both have positive deaths at every core, giving two distinct finite-cut representations by FIFO. In particular all external interface counts are ambient-nonrigid, and positive profiles need not be forced. This is a strict, realizable nonperiodic correlated example with neither old tree-network nor planar K4 nor minor-free K4 external completion assumptions.

## 6. Exact evidence and scope

* [RailCollar24.lean](../sims/RailCollar24.lean), exact Git blob 3280b36dbcf6c78796ec87ffdb99b3815c8534fe, Lean 4.36.0-rc2, strict -DwarningAsError=true local check, eleven named declarations PASS with only standard axioms (subsets of propext, Classical.choice, Quot.sound). Includes exact rail cardinality choice, maximal XOR interval, all chase arithmetic, literal weighted cut masks for the positive-weight core, and the block-growth obstruction. Set-label construction, graph minor/planarity arguments, integral cut-cone theorem, and gluing are analytic as explicitly proved above.
* Reuses A31's exact K4Chase31.lean at its original interface; does not claim an independent verification or end-to-end formalization of that proof. The new graph bridges are explicit. The original source question and verified record are unchanged.
* The remaining arbitrary four-terminal cyclic case is genuinely broader: a core can touch all four terminals internally and need not factor as a minor-free completion plus independent collars or tree-network pieces. No general unbounded safe-saturation theorem or contrary example is asserted.

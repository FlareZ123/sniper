# All internally 3EC egg-free terminal four-shores are bounded

Agent17, 2026-12-01, directed issue #1003. Candidate partial theorem, independent review pending. This completes the internally 3-edge-connected shore case of the central-piece reduction, including all articulation vertices and arbitrary port multiplicities. It combines the [2VC theorem](four-port-2vc-agent17.md) and [articulation-block theorem](four-shore-articulation-agent17.md) with a new bypass-interval argument below. No conditional far-three-shore, crossing-degree, ring-length, WQO, or rooted-K4 hypothesis is used.

## Theorem

Let G be globally 3-edge-connected and multi-topological-minimal with scramble number >=5, F a fixed order-five scramble, and S its nonempty center bag in the oriented global-three-cut tree. Let A|B be a capacity-four cut splitting S, with every egg meeting A. If B is internally 3-edge-connected, then

    |B| <= 67890804.

The four-distinct-port case is the substantive residual. When no block has four gates, the previous articulation theorem gives |B|<=21543 for four distinct ports, and the same two-/three-gate bounds apply to repeated multiplicities at most two. If a block has four gates, every gate has stub weight one. Its exterior in B consists of at most four singleton triple arms: each gate x_i either is the original port r_i or is joined by exactly three occurrences to a separate original port r_i with no other B neighbor. The four original ports are distinct. Denote the four-gate block by H; it is internally 3EC and 2-vertex-connected. We bound H in this situation, including when some or all arms are present and without any rooted K4 model.

The sole new complication relative to the 2VC proof is that deletion of an arm gate x_i leaves its actual port r_i alive but trapped. We show that all potentially unbounded critical singleton-cut families caused by this are two-rail intervals with a fixed bypass edge. Such intervals are bounded directly by the minimum protected-union argument, not by a ring-length theorem.

## 1. Protected paths and finite traps

All internal H three-cuts are compatible minimum cuts, with connected shores. Singleton-gate shores for each x_i are nested, and those for distinct gates are disjoint. A singleton-gate shore contains exactly that gate among the four. The only possible unordered pair partition of the gates by a three-cut is unique. The proofs are in Section 1 of the [3VC theorem](four-port-3vc-agent17.md).

Explicitly protect the boundary of the largest singleton shore for each gate (if any), at most twelve occurrences. A nonprotected edge crosses singleton cuts for at most one gate (the bad gate), and cannot cross a singleton cut all of whose outgoing occurrences end at other gates. For each gate x with a singleton shore having a nongate outgoing endpoint, demand a path from x to a nongate vertex outside the largest such shore, avoiding all three other gates. Existence and escape from every such shore follow as in the 3VC proof. There are at most four such original escape demands.

Choose a 2VC subgraph T0 of H through the four gates (cycle through two, then at most two ears adding the other gates), and label its at most four branch vertices and four gates, forming Z0 of size <=8. Fix its subdivision topology with those labels. For each pair X of distinct Z0 vertices, if some component of H-X contains two surviving gates, demand one path between such gates in H-X. Otherwise every surviving gate is in a separate component; call this a fan pair. There are at least two surviving gates. Every component of H-X attaches to both deleted vertices, by 2VC.

For a surviving gate x, let C_x be its component of H-X. A trapping singleton-x shore U contains C_x. There are at most two trapping shores:

* If neither deleted vertex lies in U, connectedness implies U=C_x.
* If both deleted vertices lie in U, neither is another gate. Then all four gates survive, and each other rooted component's nonempty outside portion has internal H boundary at least three, all crossing U. This is impossible.
* If the deleted vertices split, there must be exactly three surviving gates: four rooted components would consume >=4 crossings by their gate-to-gate paths, while if both deleted vertices are gates neither belongs to the singleton-x shore. With three surviving gates, each rooted component consumes exactly one crossing, no other crossings occur, and the deleted gate is on the outside. The orientation is fixed. Two nested shores with this orientation and distribution cannot differ in any component: their nonempty local difference would have boundary contained in the two local crossing occurrences, of size <=2, contrary to internal H 3EC. Thus at most one split-gate trapping shore.

Explicitly protect all these trapping boundaries. If some singleton-x shore fails to contain C_x, demand a path in H-X from x to a vertex of C_x outside the largest such shore. It escapes all nontrapping singleton shores.

Now consider a deleted gate x which has a singleton arm r (so r survives X). Every singleton-x H cut traps that actual port. We classify these cuts without assuming any bound on their number.

Let y be the other deleted vertex. If y is not a gate, all three surviving gates are in separate rooted components. A singleton-x shore cannot contain y, since the nonempty outside portions of these three components would each have boundary >=3. With x,y split, all three rooted components consume exactly one crossing occurrence and there is no other crossing; by the preceding local-difference argument there is at most one such cut. Protect its boundary.

If y is another gate, x is inside and y outside every singleton-x shore. Let t be the number of components of H-{x,y}, each connecting the two gates, and let d be the number of direct xy occurrences. There are at least two rooted components. Every such cut has at least t+d crossings. If t+d>=3, a cut can exist only with t+d=3, with exactly one crossing in each component and the d fixed direct occurrences. Again at most one cut exists, and protect its boundary.

The remaining case is t=2,d=0. Each component contains one of the two surviving gates. The three crossings split between the two components as (1,2) or (2,1). In each of these two classes, the one-crossing component has a fixed local shore and hence a fixed crossing occurrence f: two distinct local shores would have a nonempty difference with boundary <=2, as above. All cuts in the class are nested singleton-x cuts and share f.

For each nonempty such class take its first and last singleton shores U^- contained in U^+. Include in its bypass interval every singleton-x cut between these endpoints, including those not originally in the class. The fixed edge f crosses all these intermediate cuts (one endpoint in U^-, the other outside U^+). Protect all occurrences crossing the first or last cut. A class of just one cut is thereby entirely protected. There are at most 4*3*2=24 bypass intervals, indexed by ordered deleted gate pair and the choice of one-crossing component.

Finally, call a pair cut matched if its 2+2 gate partition is realized by an internal two-cut of A on the corresponding actual stubs. All matched pair cuts form one nested chain after orienting consistently. Protect the first and last cut boundaries if this chain exists.

There are at most 28 deletion pairs, at most four escape demands per pair, plus the four original escape demands (a pair with a connected surviving pair needs only one demand). Thus N<=116 path demands, each forbidding at most three labeled vertices. The finite trapping/blocked cuts require at most 28*4*6=672 protected occurrences (at most two finite cuts per surviving or blocked root; a blocked gate in a bypass class is handled separately). Including maximal singleton boundaries, bypass interval endpoints and pair chain endpoints, the explicitly protected H occurrences number at most

    12+672+24*6+6=834.

Use the bounded-branching augmentation of Section 2 of the 2VC proof: start from T0, and for each demand choose a simple path minimizing new occurrences in the graph with its forbidden vertices deleted. After j augmentations the union has maximum degree <=4+2j; after at most three forbidden deletions it has <=13+6j components. A minimizing path meets each such component in one contiguous interval of old edges (otherwise replace the excursion by an old path and erase cycles, strictly reducing new occurrences). Thus at most 26+12j existing attachment sites need marking. Mark Z0, the at most 116 additional demand endpoints, both endpoints of all explicitly protected occurrences, and these attachment sites. The mark set Z satisfies

    z=|Z| <= 8+116+2*834+sum_{j=0}^{115}(26+12j)
           = 84848.

Every unmarked vertex of the union has degree two. With this fixed Z choose T minimizing the number of occurrences among connected unions of a subdivision T0' of the fixed labeled T0 topology and paths satisfying all demands in their allowed graphs, with every unmarked T vertex of degree two. Existence was just proved. Call H occurrences protected if in T or explicitly protected. All singleton arms are left untouched.

## 2. Adaptive deletion: the complete edge cover

Let e be an unprotected H occurrence crossing neither a matched pair cut nor any cut in a bypass interval. We prove it deletable.

In G-e select a side of every cut of capacity <=4 as follows. If A is uniform, choose its side. If A splits and B is uniform, select an old side meeting all old eggs (e does not cross). If A and B split, the old capacities must be a=2,b=3, zero stub mismatches, and e crosses. Because H is internally 3EC and e is in H, H splits with capacity three and every singleton arm is uniform (splitting an arm would cost another three). The gate partition is nontrivial, because otherwise an A side with no stub has global boundary two. Since e crosses no matched pair cut, this is a singleton gate partition, and thus the corresponding actual singleton-stub partition. Select the triple-stub side. The singleton A-side is a global three-shore disjoint from S, since B contains a vertex of S; no A-only egg lies wholly there. Hence all old A-only eggs meet all selected sides. By maximal-singleton-boundary protection e crosses singleton cuts for at most one bad gate, with corresponding bad actual root r.

For X of size <=4 write X_A,X_B and k=|X_B|. A gate group consists of its gate and actual root (one vertex if equal). At most k groups are blocked by X_B. If X_B deletes at most one H vertex, T0' minus that vertex is connected, and contains all surviving gates of unblocked groups. Their actual roots are connected to it through retained arms. Hence a component of B-e-X_B contains at least 4-k roots for k<=2. If k=2, both deleted vertices lie in H, and at least one is not in Z0, at least three gates survive. Either a deleted vertex is outside T0', or the non-Z0 deleted vertex has degree two there. Since T0' is 2VC, removing the other vertex first and then this one gives at most two components. Some component contains at least two surviving gates, hence two actual roots. If X_B is a pair in Z0 with a component of H-X_B containing two surviving gates, the demanded pair path survives e and supplies two connected actual roots.

In all these cases choose a component C of B-e-X_B with root set R of size at least 4-k and at least two. Choose an old egg avoiding X_A union (P-R), where P is the four actual roots. Preserve its A part; if it touches B replace its entire B part by C. Every original A component which attaches to B attaches at a permitted root, so the result is connected, avoids X, retains its A part and B-touch bit, and meets every new selected triple side via its at least two roots.

It remains for k=2 to handle a fan pair X_B in Z0. All surviving actual roots belong to separate components of B-X_B: surviving gates are separated, and any actual root of a deleted arm gate is isolated in B-X_B. Choose an old egg avoiding X_A union X_B. Every component of its B part contains a surviving actual root, and hence precisely one. Replace each such component by the corresponding root component of B-e-X_B. Connectivity and the A part and B-touch bit are preserved. If the egg is A-only or enters B via any good actual root, it meets every selected triple side (the A endpoint of a good attachment is on that side). If it enters only via bad r, consider its gate x. If x survives, all trapping singleton-x boundaries were explicitly protected, and the demanded escape path in H-X_B survives e and reaches outside every singleton-x shore crossed by e. The root component contains this path via its retained arm, if any. If x is deleted, all singleton-x cuts were classified either as explicitly protected finite cuts or as bypass interval cuts. The hypothesis on e forbids it crossing any of them, so x cannot be bad in this case.

For k=3, if any good actual root survives X_B, choose an old egg avoiding X_A union the other three actual roots and replace its B part, if present, by its surviving root component. If no good root survives, X_B consists of exactly the three good actual roots. The bad gate survives (groups are disjoint), and its original escape demand avoids all other gates, hence all deleted actual roots, using its untouched arm to reach the bad root. Thus the same witness construction escapes every crossed singleton shore. For k=4 choose an old egg avoiding all four actual roots; it is wholly in A.

Every witness avoids X, is connected and nonempty, and meets all selected shores (the old uniform cuts are handled by preserving the A intersection and B-touch bit). The orientation criterion gives sn(G-e)>=5, contradiction. We have proved:

    Every H occurrence is protected, crosses a matched pair cut,
    or crosses a singleton cut in one of <=24 bypass intervals.

## 3. Bypassed intervals: only two active flow labels

Fix a bypass interval with endpoints U^- proper subset U^+, and its fixed occurrence f. Put L=U^+-U^-. It has no gates. For any distinct nested singleton-x shores U,W in the interval,

    |delta_H(W-U)| = 6 - 2*|delta_H(U) intersect delta_H(W)| >= 3.

Since both cuts contain f, their intersection is exactly {f}. In particular L has boundary exactly four, two occurrences at each end; f bypasses all of L. Partition L into consecutive nonempty atom layers between all singleton-x cuts in the interval (ordered by inclusion). Other singleton masks are uniform on L, since their shores are disjoint from the singleton-x shores. Every pair cut is uniform on L: compatibility forces each singleton-x shore to lie wholly in the side of any pair partition containing x, since the other three gate labels witness the other nonempty corners of any attempted crossing. Any same-mask cut outside the interval is uniform on L by nesting. Thus by the edge cover, every intra-atom H occurrence is in T or has both endpoints marked.

Take a three-unit acyclic integral flow in H from x to the other three gates (sink arcs of capacity three). Existence follows from internal H 3EC. All singleton-x three-cuts in the interval are saturated, and each path crosses each once forward. The flow label containing f cannot visit L, because f crosses the first and last cuts at once. The other two labels traverse every layer; the seams consist of their two occurrences. There are no skipping edges within L, since an edge skipping a layer would cross two cuts and would have to be f. Consequently every layer has at most four interlayer/boundary incidences, and each flow path visits it in one contiguous segment.

Marked layers (those meeting Z) have total order <=5z: any unmarked vertex has internal layer degree <=2 and overall degree >=3, hence consumes one of the at most four interlayer incidences, and there are at most z marked layers. An unmarked layer has its internal edges in T; these form a forest of paths, because T is connected and all unmarked T vertices have degree two (a cycle would be a whole component without marks). Each connected component of order n visited by a flow labels has exactly 2a interlayer incidences. Degree summation gives 3n<=2(n-1)+2a, so n<=2a-2. Each component requires at least two labels; only two labels are available, hence the layer is connected and has at most two vertices.

A maximal consecutive run of unmarked layers is therefore an actual two-rail ladder with four boundary occurrences: each layer is a singleton with coalesced rails, or two vertices with exactly one rung, in T. The two labels cannot swap rails in a rung (both would need the one occurrence), and incoming/outgoing incidences must be one each at both vertices. The same minimum protected-union rerouting from Section 4 of the 2VC proof applies: the intersection of T with this unmarked run consists of at most two disjoint segments between boundary incidences, with all demands and T0' traversing entire segments. One segment can be rerouted with <=1 rung; two spanning segments use no rungs, or two same-end segments can be rerouted within their end layers using <=2 rungs. All endpoints, forbidden vertices and labels lie outside the run, so a shortening preserves the admissible union. Thus at most two rung layers exist. Three consecutive singleton layers are impossible by the double-link smoothing lemma of the 2VC proof (the middle vertex has exactly two distinct neighbors, two occurrences to each, and every egg meets A). At most six singleton layers remain, giving <=10 vertices per run.

There are at most z+1 runs. Thus every bypass interval satisfies

    |U^+-U^-| <= 5z+10(z+1)=15z+10.

This argument works even for overlapping bypass intervals: for each interval take all same-mask cuts between its endpoints, and all other selected cut masks are uniform on its interior. No disjointness of different interval interiors is needed for summing upper bounds. It also handles a single-cut interval, whose interior is empty.

## 4. Matched pair chain and the final bound

If the matched pair chain has at least two distinct cuts, let L_pair be the difference of its last and first consistently oriented shores. No singleton mask splits this region: if its gate is in the oriented pair, compatibility places the whole singleton shore inside the first pair shore; otherwise it is disjoint from the last. The region has no gates. Partition it into atom layers by all matched pair cuts. Every intra-atom occurrence is in T or has both endpoints marked. The three-flow pair argument of Sections 4-5 of the 3VC proof and Section 4 of the 2VC proof applies to these interior atoms, counting the boundary incidences as interatom incidences. For clarity, take an acyclic integral three-unit flow between the two pairs of gates (artificial endpoint arcs of capacity two, so each gate is used), saturating all matched cuts. All interatom occurrences are on the flow, and each atom has at most six incidences. Two exterior returns exist through the four actual attachments and internally bridgeless A, using one edge of each retained singleton arm if present. Every gate used by the returns has a corresponding flow prefix/suffix label. Five ordered disjoint connected gate-free sets meeting all three labels would form an order-five scramble (three direct plus two exterior return connections between each pair), surviving deletion of the first occurrence of the label unused by the two prefixes. Therefore there are at most four unmarked triple-label atoms and a maximal mixed-ordinary-edge matching has size <=12. As before each unmarked atom is connected of order <=2 for two labels or <=4 for three, by degree summation on its internal T-path components. Exceptional atoms (marked, triple and mixed-matching endpoints) have number <=z+28 and total order <=7z+64. Adjacent ordinary atoms have total order <=12(z+28). All remaining clean components are homogeneous two-rail ladders with four boundary occurrences: two common-label predecessors must coincide by the acyclic order of the two paths, likewise successors. The first/last chain boundary endpoints were marked, so these components cannot attach directly to the exterior of L_pair without a marked atom. At most 42(z+28) clean components exist (each has an incidence to the exceptional or adjacent set, at most six incidences per atom). The preceding minimum-union rerouting and no-three-singletons lemma give <=10 vertices per component. Hence

    |L_pair| <= 7z+64+(12+420)(z+28)=439z+12160.

The bound also holds when there is no pair chain or just one cut (empty interior).

Any vertex v of H outside all the interval interiors and L_pair is marked. Otherwise an incident occurrence e not in T and not explicitly protected must cross a selected cut by Section 2. If v is outside that cut's interval interior, crossing an intermediate cut also crosses the first or last cut (v is either in the first shore or outside the last shore). Those boundary occurrences are explicitly protected and both endpoints marked. This is a contradiction. Thus all occurrences incident to an unmarked outside vertex would lie in T, giving degree at most two, impossible.

Sum the outside marks, at most 24 bypass interiors, and the pair interior:

    |H| <= z + 24(15z+10) + 439z+12160
         = 800z+12400
         <= 67890800.

At most four singleton arms add four vertices, giving |B|<=67890804. This completes the four-distinct-port case, including the formerly outstanding articulated four-gate cores.

## 5. Repeated actual port multiplicities

There can be no four-gate block if fewer than four distinct actual ports exist (each gate weight is positive, and each actual port contributes its full multiplicity to one gate group). When all port multiplicities are at most two, the bounded articulation count and two-/three-gate block theorems apply directly, yielding |B|<=21543 (or the stronger earlier special-case bounds). A single actual port forces B to consist of that port by the port-free component trimming argument.

For completeness the 1+3 two-port case, already handled by the [prior adaptive two-port theorem](port-adaptive-deletion-agent33.md), has a short direct proof in the internally 3EC setting. Let p be the singleton port and q the triple port. B-q is connected, since every component must contain the remaining port p (otherwise trim that component). Protect the boundary of B-q if it has size three. Among singleton-p three-shores strictly inside B-q choose the largest, if any, and protect a simple path in B-q from p to a vertex outside it. All nontrivial B port cuts have only the singleton partition. For an unprotected edge e, orient new cheap cuts splitting A and B toward q, exactly as in Section 2. For a <=4 deletion set with >=2 B vertices deleted choose an old egg avoiding p,q and all deleted A vertices, wholly in A. With no B vertex deleted, replace a nonempty B part by all B-e, connected. With one B vertex z deleted, if z differs from q choose an old egg avoiding p and the deleted A vertices, and replace its B part by the surviving q-component. If z=q, choose an old egg avoiding q and the deleted A vertices, and use the surviving p-component of B-q-e. The protected escape path reaches outside all singleton shores crossed by e (the full B-q boundary was protected if a three-cut). These witnesses preserve A intersections and B-touch bits and meet all selected sides. Thus e is deletable. Minimality implies every B occurrence is protected, so q has internal degree exactly three and B-q is a single simple path if nontrivial. If that path had two or more vertices, its two endpoints would each require at least two occurrences to q by internal 3EC, impossible. Therefore B consists of p,q joined by a triple link. This agrees with the prior theorem and does not claim novelty for this special case.

Together these cases give the stated uniform bound for all port multiplicities.

## 6. Diagnostics and scope

[Finite checker](../sims/check-four-gate-bypass-agent17.py) enumerates singleton mincuts for all relevant marked fan pairs in small internally 3EC, 2VC simple graphs and explicit multigraphs, including long genuine bypass chains. NetworkX output:

    PASS graphs=235 root_sets=6975 fan_pairs=1446 finite_traps=14 bypass_classes=136 bypass_cuts=214 max_chain=8 pairwise_interval_checks=146 interval_cuts=214

This checks the new trap/bypass classification and interval boundary identity, not the entire theorem. The analytic proofs above handle arbitrary size. No Lean formalization, independent review or comprehensive novelty assessment yet.

**Residual:** internal two-cuts in B (internally bridgeless but not 3EC), and the number of central branches, remain. The full global-connectivity-three threshold-four classification and global-2EC case remain open. No original verified-count increment. The internally 3EC shore case no longer needs a conditional ring-length or far-shore-order bound.

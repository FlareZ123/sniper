# Bounded unpinched transition beads by a three-flow core and two-rail spokes

Agent 4, 2026-12-01, directed #859. Candidate new theorem; independent review pending. This strengthens the [flow atom/run theorem](transition-flow-atom-runs-agent4.md) and resolves the entire **unpinched** four-distinct-port transition-bead order residual, including graphs with no rooted K4. It does not preserve the old longitudinal mincut throughout the bead: it deliberately permits two-rail tails.

## Theorem

Use the hypotheses and notation of [Agent12's bounded plateau beads](three-shore-bounded-plateau-beads-agent12.md): G globally 3EC and multi-topological-minimal with scramble number >=5; a far three-cut A|B, every egg meeting A; R an ordinary bead with four distinct port vertices, disjoint left/right port groups, and a longitudinal minimum-three cut. Let Z be the bounded marked skeleton vertices augmented with all ports and endpoints of the bounded exceptional nonskeleton occurrences. Suppose R is **unpinched**, that is, there exist two vertex-disjoint transfers from the two left ports to the two right ports.

Then

    |R| <= 153|Z| + 146.

In fact if a mark-free atom interval contains five disjoint motifs as specified below, R has an actual order-five multi-topological minor replacing the entire bead by at most 68 vertices. No rooted K4 assumption is used. Together with the repeated-port and plateau theorems, the ordinary-bead order problem is reduced to genuinely pinched four-distinct-port transition beads.

## 1. Sharpened unmarked atom structure

Use the fixed acyclic integral three-flow, its three labelled paths, and its atom DAG from the [flow atom theorem](transition-flow-atom-runs-agent4.md). Every interatom occurrence is a flow occurrence oriented forward in the atom DAG. Every intraatom occurrence of an unmarked atom belongs to the skeleton; these induce a forest of paths.

An unmarked atom is in fact a **connected** path of unused (nonflow) occurrences, possibly a single vertex. To prove this, contract its components of nonflow edges for this argument only. If more than one component remains, the internal flow edges between them give a DAG (the underlying intraatom graph was a forest), and a topological ordering of these components refines the linear extension of the atom DAG. A proper nonempty prefix splitting this atom, containing the source atom and excluding the sink atom, crosses only forward flow occurrences; by flow conservation it has capacity exactly three. It is a longitudinal mincut splitting the old atom, contradiction. Thus the atom is connected by nonflow edges, and no intraatom occurrence can be a flow edge (that would form a cycle in its forest).

Each visiting label occupies exactly one vertex of the atom, entering and exiting there. Every vertex is visited, since its skeleton degree <=2 and total degree >=3. Consequently an unmarked atom is a sequence of nonempty blocks partitioning its visited labels, joined by a path of unused edges, with 2 or 3 visited labels and <=3 vertices. In particular a pair atom is a pinch (one vertex shared by two labels) or rung (two vertices with one unused edge). A triple atom is a triple pinch, a two-vertex double/single-label atom, or a three-vertex path of single-label vertices. A triple pinch forbids two vertex-disjoint transfers through R, so it cannot occur here.

Every longitudinal min-three prefix is crossed once by each of any two vertex-disjoint left/right transfers: each path must cross an odd positive number of times, and the total is <=3. Thus such transfers move monotonically through the atoms. A pair state at a gap is the two-element subset of labels carrying the transfers across it. There are exactly three possible pair states.

## 2. Transfer-state expansion

A pair atom visiting labels a,b has bypass label c. If both selected labels are a,b, the state can pass unchanged precisely when the atom is a rung. If exactly one of a,b is selected together with c, that path can use the atom's connection to exit on either a or b, while c bypasses. This gives two possible output states.

A two-vertex triple atom permits precisely the input states using distinct vertices, and from each such state both possible output states using distinct vertices are available. In a three-vertex triple atom every input pair can exit unchanged or switch a selected label to an adjacent unused vertex along an atom edge, avoiding the other selected vertex. Thus every input has at least two outputs.

Call a **motif** either a single triple atom or two consecutive pair atoms of distinct label pairs. The preceding rules imply:

* A set of at least two input states maps to a set of at least two output states through any unmarked atom (excluding triple pinches).
* Through a motif, any nonempty feasible input-state set with a nonempty output-state set yields at least two output states. For changing pairs, the only way to stay a singleton through the first atom is to use both of its labels, in which case exactly one of the second atom's labels is selected and the second expands to two.
* The same statements hold in reverse, since vertex-disjoint routing is reversible.

For a gap of the whole R, define feasible prefix states by the existence of two vertex-disjoint paths from the original left ports to the two selected occurrences at that gap, lying on the prefix side until crossing it; use the analogous suffix states from the original right ports. These sets are nonempty at every gap by the unpinched assumption. Their computation through unmarked atoms obeys the local rules; no claim about expansion through marked atoms is needed.

## 3. Five motifs yield a bounded core

Suppose a consecutive mark-free atom interval has five disjoint motifs in order. Take the first five in greedy order (scan left to right, using a triple atom or adjacent pair change whenever available). Each motif contains at most four vertices. Every gap between these greedy motifs is a pure same-pair run, of at most 26 vertices by the earlier homogeneous-run theorem. The first and fifth motifs serve as buffers. By expansion, just before motif 2 the feasible prefix states have size >=2; just after motif 4 the feasible suffix states have size >=2.

Take the block from motif 2 through motif 4, inclusive. It has at most 3*4+2*26=64 vertices. We now construct an actual subgraph of this block, with boundary smoothings, containing three occurrence-disjoint labelled flow paths between two left and two right roots. Each group consists of a double-source (or double-sink) root and a single root. The construction also supplies two vertex-disjoint spokes from the original ports at each end of R to the respective core roots. Spokes have interiors disjoint from the core.

### Left boundary motif

If it is a two-vertex triple atom, the two distinct vertices are the roots. There are two acceptable incoming states, namely one label at each vertex. Choose an acceptable feasible prefix state (intersection of two subsets of a three-element state set, each of size >=2). Retain only its two incoming spoke occurrences, dropping the third; inside the core the double-label vertex supplies two units and the singleton one. The unused edge connects the roots. There are two possible disjoint root-to-output states.

If it is a three-vertex triple atom, choose a feasible incoming state whose omitted label is a leaf of the atom path (two acceptable states). The selected two vertices become the roots. Drop the incoming occurrence at the omitted leaf and instead feed its outgoing flow from its adjacent selected vertex via the atom edge. That leaf now has degree two and can be smoothed. The adjacent root is the double-source, the other the singleton; the roots retain the remaining unused edge. Again there are two possible disjoint root-to-output states.

If it is a changing pair motif, write its consecutive visited pairs as {a,b} then {b,c}. Choose a feasible incoming state containing c and one of a,b (two acceptable states). Its first-atom endpoint is root x, and the c endpoint in the second atom is root y. The corresponding prefix paths are disjoint, since c bypasses the first atom. From x supply both a and b: if the first atom was a rung, use that rung to reach the other label and smooth its now degree-two vertex; a pinch already supplies both. From y supply c. Label a bypasses the second atom. Label b reaches a vertex z of the second atom, which either equals y (pinch) or has an unused edge zy (rung). Thus the retained left gadget consists of x and y, optionally z, with a b-flow segment x-z and an unused edge zy when z differs from y (or b-flow segment xy otherwise). The double root is x. The roots are linked inside this boundary gadget by a path disjoint from the outgoing c-flow path of y. Two disjoint root-to-output states {a,b} and {a,c} are possible: send x along a, and y to b or c using the second atom.

The incoming spokes selected by prefix feasibility terminate at these roots and meet no other core vertex. In the changing-pair case the c spoke is the bypass occurrence from the prefix into the second atom; if it begins at a prefix vertex it has no intervening vertex in the first atom. All deletions and degree-two smoothings described above are actual allowed operations after retaining the specified spokes and core.

### Right boundary motif and interior

Perform the reversed construction on motif 4, using the suffix feasible states. It supplies two or more feasible root-to-input pair states. Propagate the at least two left-gadget states through the intervening unmarked atoms (Section 2), and intersect with the at least two right-gadget states. Hence there are two vertex-disjoint through paths inside the constructed core from its two left roots to its two right roots. Append the already chosen disjoint prefix/suffix spokes. All these pieces lie in disjoint atom intervals except their prescribed endpoints.

Keep the interior atoms and all three labelled flow tracks between the modified boundary gadgets. Each track starts at one left root and ends at one right root; no flow path is broken. Every interior vertex is visited by a flow label, and each single-label nonroot vertex has an unused-edge path within its atom to a different label. The optional z in a boundary changing-pair gadget has the same property via its unused edge to y. The two boundary gadgets are vertex-disjoint and each has a path connecting its two roots, disjoint from the single-root's designated flow path leaving that gadget (apart from the single root itself).

There is also a connection between the two through paths strictly inside the core and disjoint from the boundary gadgets. In motif 3, if it is triple, both paths visit its connected atom, so use a shortest path between their intersections. If it is a changing-pair motif, either both paths visit one of its atoms (use that atom's connection) or exactly one path visits each atom. The latter must be different paths because the two bypass labels differ and cannot switch across the gap. The common-label occurrence between the two connected atoms then gives a path joining the two through paths; truncate it to have disjoint interior. This connector is wholly within motif 3.

Finally retain only this core and the four disjoint spokes to the original port vertices; delete all other material of R. Smooth all private interior vertices of the spokes, retaining the four original ports and their attachment occurrences. This leaves <=64+4=68 vertices in the new bead.

## 4. Core cut lemma

Write K for the core, with four distinct roots, two on each end. Augment it conceptually by two anchors, one at each end, each joined by one edge to its two roots. We prove that every nontrivial split of K has internal crossing capacity >=2 and augmented crossing capacity >=3, regardless of the anchor colours.

Consider a two-colouring of K.
* If both root groups are uniform and opposite, the three flow paths contribute >=3 distinct crossings.
* If all roots have the same colour but K is not uniform, each flow path visiting an opposite-coloured vertex contributes at least two crossings. If two labels do so, there are >=4. Otherwise an opposite-coloured vertex is a single-label nonroot, linked by unused edges to another label's vertex of the common root colour; there is an additional unused-edge crossing. Thus >=3.
* If one root group is mixed and the other uniform, the opposite-coloured root is either double (two edge-disjoint flow paths must cross) or single (its designated flow path and the boundary link to the other root both cross, on distinct occurrences). Thus internal cost >=2, and the mixed group costs an additional anchor crossing.
* If both root groups are mixed, each of the disjoint boundary links contributes an internal crossing, so internal cost >=2; both anchors contribute crossings.

These cases prove both claims. Now in the reduced graph G', a cut of B' of capacity <=2 cannot split K: if either of R's original neighbouring pieces splits it pays at least one internal crossing in addition to the two required within K. If both pieces are uniform, their colours serve as the anchor colours; each core root of a different colour than its corresponding neighbour costs at least one crossing along its private spoke and attachment. The augmented bound is three. Therefore K is uniform on every such cut. Notice that the tails may split; they need not retain mincut three.

## 5. Hitting lemma and cheap-cut transfer

For every deletion of h<=3 core vertices there is a component of K minus those vertices containing at least 4-h roots. Proof:
* h=0: K is connected by the three flow paths and the two boundary links.
* h=1: at least one of the two vertex-disjoint through paths survives intact. At least one boundary gadget is untouched; its boundary link connects both roots of that end to the surviving path, giving at least three roots.
* h=2: if one boundary gadget is untouched, its root pair is connected. Otherwise one deletion lies in each boundary gadget. At each end at least one of the two through paths from a surviving root to the interior connector is untouched, because those paths are vertex-disjoint. The interior connector is intact; if the surviving paths are different it joins them, and if they are the same their interior segment joins them. This connects two surviving roots.
* h=3: at least one root survives.

Define projected eggs by retaining the exact original exterior intersection E-R. If E misses R, use it unchanged. If E meets R, add a connected set of surviving core vertices and the relevant spokes, connecting every exterior attachment used by E; include at least one core vertex. We allow all such connected projections. Every old egg touching R has at least one used attachment because it meets A.

For any proposed hitter D' of size <=4, let h_K be its number of core vertices, h_S its number of vertices on the four spokes outside K, h=h_K+h_S. If h<=3 the lemma supplies a surviving core component containing >=4-h_K roots. At most h_S of their spokes are blocked (disjoint interiors), so at least 4-h of the original exterior attachments can connect to that component. Forbid in the original graph the exterior attachment endpoints of the at most h other stubs, along with D' outside the bead. If h=4 simply forbid all four exterior attachment endpoints. In either case the forbidden set has size <=4; choose an old egg avoiding it. Its used attachments, if any, all connect to the selected surviving core component. It therefore has a projection avoiding D'. The projected family has hitting number >=5.

If a cut of size <=4 in G' separates two projected eggs, it splits A, paying >=2 internally by global 3EC of old G and its three attachments. At most two crossings are available within B', so K is uniform by Section 4. Colour all original R uniformly with K's colour. Every old attachment that crosses this rounded cut corresponds to a private spoke-plus-attachment path with opposite-coloured endpoints in G', so its cost is paid by a distinct crossing. All internal R crossings disappear. Outside R the colouring is unchanged. Every projected egg touching the new bead contains a core vertex; hence all corresponding old eggs touching R among the two separated eggs have the rounded colour. Eggs missing R are unchanged. The rounded cut therefore separates two old eggs at no greater capacity, contradiction.

This proves that the actual bounded-core replacement preserves scramble order >=5, without preserving all original longitudinal minimum-three cuts or the original orientation at any newly introduced two-cut.

## 6. Order bound

If |R|<=68 we are done. Otherwise minimality excludes five disjoint motifs in any consecutive unmarked interval. Greedily choose at most four motifs there; the at most five intervening or end gaps consist of homogeneous pair runs, each of <=26 vertices. Each motif has <=4 vertices, so an unmarked interval has <=5*26+4*4=146 vertices. There are at most |Z| marked atoms, whose total size is <=7|Z| by the earlier atom theorem, and hence at most |Z|+1 unmarked intervals. Summing yields |R|<=153|Z|+146.

The companion [exact regression](../sims/check-unpinched-transition-core-agent4.py) checks the finite transfer rules on all 22 ordered-block atom types, 99 atom expansion and 198 motif expansion cases, all 132 acceptable boundary options, and 1,200 deterministic mixed core instances (27,554 exact pair mincut tests and 462,841 exact deletions of up to three vertices). The proof is analytic for arbitrary size; the regression is not the source of the universal cut/hitting claims.

## Remaining scope

The result covers every unpinched ordinary transition bead, regardless of rooted K4 existence. It does not handle a four-distinct-port bead with a one-vertex left/right separator: two disjoint external spokes may then be impossible, and projecting every egg that enters the bead through a single core would not automatically preserve hitting order. Pinched beads, central pieces and global connectivity two remain open. No original verified-count increment.

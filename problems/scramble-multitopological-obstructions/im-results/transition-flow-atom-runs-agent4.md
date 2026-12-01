# Transition-bead flow atoms and bounded homogeneous runs

Agent 4, 2026-12-01; continuation of #859. Candidate structural theorem, not full m=4 finiteness. All hypotheses are those of Agent12's [bounded plateau beads](three-shore-bounded-plateau-beads-agent12.md): G is globally 3-edge-connected and multi-topological-minimal with scramble number >=5, A|B is a far three-cut (every egg of the fixed scramble meets A), and R is an ordinary bead with disjoint left/right port groups and an actual longitudinal minimum-three cut. In particular no internal cut of B of size <=2 splits R.

## Theorem

Let Z be the marked vertices of the bounded connected hitting skeleton S_R, augmented by all ports and endpoints of the bounded exceptional nonskeleton occurrences. Thus outside Z, skeleton degree is at most two, and every nonskeleton edge except the marked exceptions belongs to a longitudinal minimum-three cut. Fix a single acyclic integral three-flow between the port groups, decomposed into three labelled paths.

1. Equivalence by membership in **all** longitudinal minimum-three source shores partitions R into atoms. The atoms containing marks together have at most 7|Z| vertices. Every unmarked atom has at most four vertices and is visited by at least two flow labels.
2. All unmarked atoms are totally ordered by reachability along the paths (the order is the same on every common path). The entire bead has pathwidth at most max(6, |Z|+8).
3. Every maximal consecutive run of unmarked atoms with the same two labels has at most **26 vertices**, in any linear extension of the flow atom DAG. This bound holds even on an orientation transition bead. In particular, if H is the number of these runs and T the number of unmarked three-label atoms, then |R| <= 7|Z| + 26H + 4T.

The remaining order-bound problem is to control the number of label changes and three-label atoms, or find a genuine scramble-preserving reduction that introduces a longitudinal two-cut. This result is independent of the number of beads in the other arms.

## 1. Atom structure

Each longitudinal minimum-three cut is saturated by the fixed three-flow and crossed exactly once by each path, forward. Every interatom occurrence crosses such a cut and hence is on the flow, oriented consistently with decreasing membership in the source shores. These orientations give an acyclic atom graph. Each path visits any given atom in one contiguous interval, since each source-shore membership bit changes monotonically.

The source ports belong to one atom, the sink ports to another. Every other atom is visited by at least one path: an atom with no path incidence would have no edge to other atoms, contrary to connectedness. For each atom at most six occurrences join it to other atoms. All intraatom occurrences are in the skeleton or among the marked exceptions, by the critical-edge hypothesis.

An unmarked vertex has global degree at least three, and, not being a port, all its incidences are internal to R. Its intraatom degree is at most two (only unmarked skeleton edges). It therefore uses at least one interatom incidence. A marked atom with m marks contains at most m+6 vertices, giving the total <=7|Z|.

For an entirely unmarked atom with t vertices visited by a flow labels, its intraatom graph is a forest of paths: it has maximum degree two and any cycle would be an entire component of the connected skeleton, disjoint from its marked ports. Consequently it has at most t-1 edges. Since each visiting label enters and exits once,

    3t <= 2a + 2(t-1),  hence  t <= 2a-2.

Thus a>=2, t<=4. Any two unmarked atoms share a label since there are just three; that path compares them. A linear extension of the atom DAG therefore orders all unmarked atoms in their common reachability order. Every atom is on a source-sink path, so the source/sink atoms are first/last; every proper nonempty prefix of the linear extension cuts exactly three occurrences, one per path. Use bags consisting of each atom plus the earlier vertices incident to a later atom at the preceding gap. These bags give a path decomposition: an earlier vertex remains until its last later neighbour, and every edge is covered. At most three earlier vertices are added, proving the claimed pathwidth bound.

## 2. Two-label atoms are exactly pinches or rungs

When a=2, t<=2. A singleton atom is a pinch: the two labels meet at its sole vertex, with two incoming and two outgoing occurrences. A two-vertex atom has exactly one intraatom edge and two interatom incidences per vertex, by equality in the degree sum. Its intraatom edge cannot lie on the flow: each vertex would then have an odd total flow degree, which is impossible at a nonport. Each vertex thus lies on one of the two rails, and the intraatom edge is their rung. Consecutive atoms with the same label pair have exactly the two labelled seam occurrences between them, since interatom edges are precisely flow occurrences and no intervening atom appears on either rail. The third label bypasses the whole run. The run has exactly two attachment occurrences at each end and no others.

## 3. Local replacement criterion

Consider a connected region W contained in R with specified attachment occurrences and named ports. Suppose an actual multi-topological reduction W' retains all its attachment endpoints and satisfies:
* for every deletion of at most four vertices in W', the same deleted-port set and the same partition of surviving ports into connected components occur after at most that many deletions in W;
* for every feasible port colouring, any cut of W' of capacity at most two can be matched by a cut of W of no greater capacity, with the same colours on the ports.

Then the reduced graph has scramble number >=5. To see the hitting claim, for any deletion D' of size <=4 in the reduced graph take a matching deletion in W and the same exterior deletions. An old egg avoids that deletion. Retain its exterior intersection, and reconnect its used ports in W' using the matched connectivity partition. Every component of the egg in W has a port (the egg meets A), and all such used ports survive. Thus one obtains a connected allowed egg avoiding D', meeting A and touching W' exactly when the original touched W. Define the allowed family using all such connected projections with the same exterior intersection and touch flag.

A cut of size <=4 separating two allowed eggs splits A. The internal capacity spent in A is >=2 by the global-three inequality, so the total crossing capacity inside B is <=2. The second property lifts the portion of the cut on W' to a cut in old B of capacity <=2. It cannot split R, because R was an ordinary bead. In particular the W ports and all retained vertices of R outside W have the same colour. Any allowed egg touching W' contains a port of that colour. Colour all of old W uniformly in that colour, retaining the entire exterior colouring: this does not increase the cut capacity (it removes internal crossings without changing attachment crossings), and it separates the two corresponding original eggs. This contradicts their egg-cut number >=5. No assumption about a chosen orientation at the bounding seams was used.

## 4. Exact finite signatures of ladders

A pure rung run with n atoms is the two-rail ladder L_n with n rungs. The two vertices at each end carry the four port labels. For such a four-port graph its signature comprises the port equality partition, the minimum internal cut for each of the 16 port colour assignments (capped at three, with a separate value for inconsistent assignments), and, for each d=0,...,4, the set of exact deletion records consisting of the deleted-port mask and connectivity partition of surviving ports after d deletions.

The signature of the series join of two such graphs, using two labelled seam edges between their adjacent ends, is determined solely by their signatures. For cut values, minimize the sum of the capped internal cut values and seam crossings over the colours of all interface ports; inconsistent assignments are excluded. For deletion records, split the deletion budget between the blocks, join the surviving connectivity partitions along seam edges whose endpoints survive, then restrict to the new outer labels. The blocks have disjoint vertex sets. This proves the composition rule, including repeated ports, exactly.

The companion checker [check-transition-rung-signatures-agent4.py](../sims/check-transition-rung-signatures-agent4.py) computes these finite sets by direct exhaustive colourings and vertex deletions. It verifies equality of the **entire** signatures of L_6 and L_7. Both have exact deletion-record counts (1,5,16,24,25), and the cut vector in lexicographic colour order is

    (0,2,2,2,2,3,3,2,2,3,3,2,2,2,2,0).

The equality is of partitions themselves, not just counts. Since L_(n+1) is the same series join of L_n and one rung, equality propagates by the composition rule to every n>=6. This is a finite exact computation plus induction; no extrapolation from numerical stabilisation.

A pure rung run of length >6 can be reduced to six rungs, retaining the first and last, by deleting unwanted rung edges and smoothing private rail vertices. Its signature is unchanged, so Section 3 applies.

## 5. Runs containing pinches

If a same-pair run includes one or more pinches, retain its first and last pinch (possibly identical). Independently compress each pure rung prefix/suffix to at most six rungs. The middle between the two distinct retained pinches is a two-terminal region supporting two occurrence-disjoint rail paths, with mincut exactly two by any seam. Replace it by a double link: delete all other edges, smooth private path vertices, and multi-smooth shared vertices in their common order. The middle has no other attachment, and the double-link cut cost is the same as the old minimum terminal cut (zero for equal colours, two otherwise). Every deletion record of the replacement lifts by deleting the corresponding retained vertices only: surviving middle terminals remain connected, and a single surviving terminal needs no connection to another. This is the one-sided deletion signature property of Section 3, not a claim that the full original internal-vertex deletion signatures coincide. Series composition with the retained prefix/suffix preserves the required one-sided deletion-record and low-cut properties.

The result has at most 2*6 + 2 + 2*6 = 26 vertices. It is an actual multi-topological minor retaining the four external attachments. By Section 3 and minimality the original run cannot be larger.

## Status

Candidate new structural theorem. The exact finite base computation is checked, but independent mathematical review is pending. The theorem reduces the unbounded four-distinct-port transition residual to changing label pairs and three-label atoms; it does not assert that these cases have bounded length. The square-path exact-mincut obstruction in [repeated-port transition territories](repeated-port-transition-territories-agent4.md) illustrates why the remaining changes cannot be compressed just by demanding retention of all three longitudinal flow units. Central and global-2EC torsos remain open. No original verified-count increment.
